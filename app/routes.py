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
@main.route("/info")
def info():
    return jsonify({
        "application": "Linux Server Deployment",
        "version": "1.0.0",
        "environment": "production"
    })
