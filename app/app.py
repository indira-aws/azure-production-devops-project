from flask import Flask, jsonify

app = Flask(__name__)

VERSION = "1.0"


@app.route("/")
def home():
    return "Production AKS Application Running"


@app.route("/health")
def health():
    return jsonify(status="Healthy"), 200


@app.route("/version")
def version():
    return jsonify(version=VERSION), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
