from flask import Flask, request, jsonify
import datetime

app = Flask(__name__)

data_store = []

@app.route("/")
def home():
    return "Bayer Practice App Running"

@app.route("/health")
def health():
    return {"status": "healthy"}

@app.route("/metrics", methods=["POST"])
def add_metrics():
    data = request.json
    data["timestamp"] = str(datetime.datetime.utcnow())
    data_store.append(data)
    return {"message": "Data stored"}

@app.route("/metrics", methods=["GET"])
def get_metrics():
    return jsonify(data_store)

@app.route("/alerts", methods=["GET"])
def get_alerts():
    alerts = [d for d in data_store if d.get("temperature", 0) > 90]
    return jsonify(alerts)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

