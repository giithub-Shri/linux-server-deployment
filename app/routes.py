from flask import Blueprint, jsonify

main = Blueprint("main", __name__)


@main.route("/")
def home():
    return jsonify({
        "application": "Linux Server Deployment",
        "status": "running",
        "developer": "giithub-Shri"
    })


@main.route("/health")
def health():
    return jsonify({
        "status": "healthy"
    }), 200
