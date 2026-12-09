from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route("/")
def index():
    return jsonify(service="devops-mini-project-7", status="running")

@app.route("/health")
def health():
    return jsonify(status="healthy", user=os.getenv("USER", "appuser")), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
