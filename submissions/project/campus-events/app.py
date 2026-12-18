from flask import Flask

app = Flask(__name__)


# Step 1: add a route for "/" that returns "Welcome to Campus Events".
@app.route("/")
def home():
    return "Welcome to Campus Events"


if __name__ == "__main__":
    app.run(debug=True)
