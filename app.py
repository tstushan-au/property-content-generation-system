from flask import Flask, render_template, request, redirect, url_for, session, jsonify, flash
from models.db import db
from models.property import Property
from models.generate_content import GeneratedContent
from models.property_image import PropertyImage
from models.video_content import VideoContent
from routes.add_property import add_property_bp
from routes.content_generation_routes import content_bp
from routes.video_generation_routes import video_content_bp
from routes.saved_content_routes import saved_content_bp

import uuid
from functools import wraps
import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

# Create the Flask app
app = Flask(__name__)
app.register_blueprint(content_bp)
app.register_blueprint(video_content_bp)
app.register_blueprint(saved_content_bp)
app.register_blueprint(add_property_bp)
app.secret_key = str(uuid.uuid4())

# ═══ DATABASE CONFIGURATION ═══
app.config['SQLALCHEMY_DATABASE_URI'] = os.getenv('DATABASE_URL')
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

#Configure upload folder
UPLOAD_FOLDER = os.path.join("static", "uploads")
app.config["UPLOAD_FOLDER"] = UPLOAD_FOLDER

#Config video folder
app.config["VIDEO_OUTPUT_FOLDER"] = os.path.join("static", "generated_videos")

# Initialize db
db.init_app(app)

# ═══ CREATE DATABASE TABLES ═══
with app.app_context():
    os.makedirs(app.config["UPLOAD_FOLDER"], exist_ok=True)
    os.makedirs(app.config["VIDEO_OUTPUT_FOLDER"], exist_ok=True)
    db.create_all()

# ═══ HOME PAGE ═══
@app.route("/")
def home():
    return render_template("index.html")

#═══ LOGIN/LOGOUT ═══
@app.route("/login", methods=["POST"])
def login():
    data = request.get_json(silent=True)

    if not data:
        return jsonify({"success": False, "message": "No data received"}), 400

    username = data.get("username")
    password = data.get("password")

    if username == "admin" and password == "admin123":
        session["logged_in"] = True
        return jsonify({"success": True})

    return jsonify({"success": False, "message": "Invalid credentials"})

def login_required(f):
    @wraps(f)
    def wrapper(*args, **kwargs):
        if not session.get("logged_in"):
            flash("Please login first!", "error")
            return redirect(url_for("home"))
        return f(*args, **kwargs)
    return wrapper

@app.route("/logout")
def logout():
    session.clear()
    return redirect(url_for("home"))

# ═══ PAGES ═══
@app.route("/properties")
def properties():
    all_properties = Property.query.order_by(Property.id.desc()).all()
    return render_template("properties.html", properties=all_properties)

@app.route("/detail/<int:id>")
@login_required
def detail(id):
    prop = Property.query.get_or_404(id)
    return render_template("detail.html", prop=prop)

@app.route("/add")
@login_required
def add():
    return render_template("add.html")

@app.route("/saved-contents")
@login_required
def saved_contents():
    return render_template("saved_contents.html")

# ═══ RUN THE APP ═══
if __name__ == "__main__":
    app.run(debug=True)