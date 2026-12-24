from flask import Flask

app = Flask(__name__)


@app.route("/")
def home():
    return "Welcome to Campus Events"


@app.route("/about")
def about():
  return "We run buildathons, workshops and FDPs."

