# ---- Base image ----
FROM python:3.12-slim

# ---- Set working directory ----
WORKDIR /app

# ---- Copy dependency file first (layer caching) ----
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ---- Copy application code ----
COPY app/ .

# ---- Expose application port ----
EXPOSE 5000

# ---- Start with Gunicorn (production WSGI server) ----
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "app:app"]
