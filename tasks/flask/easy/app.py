from flask import Flask

app = Flask(__name__)

# TODO: Implement the task requested in the issue description
@app.route('/')
def hello():
    return "Hello, Flask!"

@app.route('/about')
def about():
    return "This is a simple Flask app."

if __name__ == "__main__":
    app.run(debug=True)