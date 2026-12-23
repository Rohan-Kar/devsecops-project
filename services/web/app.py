import os
from flask import Flask
from flask_wtf.csrf import CSRFProtect

app = Flask(__name__)
app.config["SECRET_KEY"] = os.environ.get("SECRET_KEY", "change-me")
csrf = CSRFProtect(app)

@app.route("/")
def home():
    return "Hello from DevSecOps project!"

if __name__ == "__main__":
    debug = os.environ.get("FLASK_DEBUG") == "1"
    app.run(host=host, port=5000, debug=debug)