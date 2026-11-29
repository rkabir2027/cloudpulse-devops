import os                                           # Allows python to read environement variables
import time                                         # Provides time related functions

from flask import Flask, render_template

app = Flask(__name__)

# Record application start time
START_TIME = time.monotonic()

# Application configuration
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")
ENVIRONMENT = os.getenv("APP_ENV", "Development")


@app.route("/")
def home():
    uptime = int(time.monotonic() - START_TIME)

    return render_template(
        "index.html",
        version=APP_VERSION,
        environment=ENVIRONMENT,
        uptime=uptime
    )


@app.route("/health")
def health():
    return {"status": "healthy"}, 200


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)