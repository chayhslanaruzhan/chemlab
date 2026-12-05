import os
import math
from datetime import date

from flask import Flask, jsonify, render_template
from flask import redirect, request, url_for
from flask_sqlalchemy import SQLAlchemy
from sqlalchemy import text

app = Flask(__name__)

app.config["SQLALCHEMY_DATABASE_URI"] = os.getenv(
    "DATABASE_URL", "sqlite:///chemlab.db"
)
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False

db = SQLAlchemy(app)


class Reagent(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(150), nullable=False)
    formula = db.Column(db.String(50), nullable=False)
    hazard = db.Column(db.String(50), nullable=False)
    weight = db.Column(db.Float, nullable=False)
    expiry = db.Column(db.Date, nullable=False)

    @property
    def expired(self):
        return self.expiry < date.today()


def read_form(reagent):
    name = request.form["name"].strip()
    formula = request.form["formula"].strip()
    hazard = request.form["hazard"]
    weight = float(request.form["weight"])
    expiry = date.fromisoformat(request.form["expiry"])

    if not name or not formula:
        raise ValueError("Атауы мен формуласы міндетті")
    if not math.isfinite(weight) or weight <= 0:
        raise ValueError("Салмақ оң сан болуы керек")
    if hazard not in ["1", "2", "3", "4"]:
        raise ValueError("Қауіптілік класы қате")

    reagent.name = name
    reagent.formula = formula
    reagent.hazard = hazard
    reagent.weight = weight
    reagent.expiry = expiry


@app.route("/")
def index():
    search = request.args.get("search", "").strip()
    query = Reagent.query

    if search:
        query = query.filter(
            Reagent.name.ilike(f"%{search}%")
        )

    reagents = query.order_by(Reagent.id.asc()).all()
    total = Reagent.query.count()

    expired = Reagent.query.filter(
        Reagent.expiry < date.today()
    ).count()

    dangerous = Reagent.query.filter(
        Reagent.hazard.in_(["1", "2"])
    ).count()

    hazard_counts = [
        Reagent.query.filter_by(hazard=h).count()
        for h in ["1", "2", "3", "4"]
    ]

    return render_template(
        "index.html",
        reagents=reagents,
        total=total,
        expired=expired,
        dangerous=dangerous,
        search=search,
        hazard_counts=hazard_counts
    )


@app.route("/add", methods=["POST"])
def add():
    reagent = Reagent()
    try:
        read_form(reagent)
    except (ValueError, KeyError):
        return "Енгізілген мәліметтер қате", 400

    db.session.add(reagent)
    db.session.commit()
    app.logger.info("Reagent added: %s", reagent.id)
    return redirect(url_for("index"))


@app.route("/edit/<int:reagent_id>", methods=["POST"])
def edit(reagent_id):
    reagent = db.get_or_404(Reagent, reagent_id)

    try:
        read_form(reagent)
    except (ValueError, KeyError):
        return "Енгізілген мәліметтер қате", 400

    db.session.commit()
    app.logger.info("Reagent updated: %s", reagent_id)
    return redirect(url_for("index"))


@app.route("/delete/<int:reagent_id>", methods=["POST"])
def delete(reagent_id):
    reagent = db.get_or_404(Reagent, reagent_id)
    db.session.delete(reagent)
    db.session.commit()
    app.logger.info("Reagent deleted: %s", reagent_id)
    return redirect(url_for("index"))


@app.route("/health")
def health():
    try:
        db.session.execute(text("SELECT 1"))
        return jsonify(status="healthy", database="connected")
    except Exception:
        app.logger.exception("Database health check failed")
        return jsonify(status="unhealthy"), 503


@app.route("/api/reagents")
def api_reagents():
    return jsonify([
        {
            "id": r.id,
            "name": r.name,
            "formula": r.formula,
            "hazard": r.hazard,
            "weight": r.weight,
            "expiry": r.expiry.isoformat(),
            "expired": r.expired
        }
        for r in Reagent.query.all()
    ])


with app.app_context():
    db.create_all()


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
