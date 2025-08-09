from flask import Flask, request, jsonify

app = Flask(__name__)


@app.route('/remote/denon', methods=['POST'])
def remote_denon():
    data = request.get_json()
    print(f"DENON Received: {data}")
    return jsonify({'device': 'denon', 'received': data}), 200

@app.route('/remote/benq', methods=['POST'])
def remote_benq():
    data = request.get_json()
    print(f"BenQ Received: {data}")
    return jsonify({'device': 'benq', 'received': data}), 200

if __name__ == '__main__':
    app.run(port=1234)
