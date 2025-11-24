from flask import Flask, request
app = Flask(__name__)

@app.route('/messages', methods=['POST'])
def handle():
    payload = request.json
    print('notify', payload)
    return {'status': 'ok'}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)
