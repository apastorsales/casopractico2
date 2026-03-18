import os
import sqlite3
from pathlib import Path

from flask import Flask, redirect, render_template_string, request, url_for

app = Flask(__name__)
DB_PATH = os.environ.get("APP_DB_PATH", "/data/app.db")

HTML_TEMPLATE = """
<!doctype html>
<html lang="es">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>AKS Persistent Notes</title>
    <style>
      body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f8fafc;
        color: #0f172a;
      }
      main {
        max-width: 900px;
        margin: 40px auto;
        padding: 24px;
      }
      .card {
        background: white;
        border: 1px solid #cbd5e1;
        border-radius: 16px;
        padding: 24px;
        box-shadow: 0 12px 32px rgba(15, 23, 42, 0.08);
      }
      h1 {
        margin-top: 0;
      }
      form {
        display: grid;
        gap: 12px;
        margin-bottom: 24px;
      }
      input, textarea, button {
        font: inherit;
        padding: 12px;
        border-radius: 10px;
        border: 1px solid #94a3b8;
      }
      button {
        cursor: pointer;
        background: #0f172a;
        color: white;
      }
      article {
        border: 1px solid #cbd5e1;
        border-radius: 12px;
        padding: 16px;
        margin-bottom: 12px;
        background: #f8fafc;
      }
      .muted {
        color: #475569;
      }
    </style>
  </head>
  <body>
    <main>
      <section class="card">
        <h1>AKS Persistent Notes</h1>
        <p class="muted">Esta aplicación guarda notas en SQLite usando un volumen persistente montado en <code>/data</code>.</p>
        <form method="post" action="{{ url_for('create_note') }}">
          <input type="text" name="title" placeholder="Título" required>
          <textarea name="content" rows="4" placeholder="Escribe tu nota aquí" required></textarea>
          <button type="submit">Guardar nota</button>
        </form>
        {% if notes %}
          {% for note in notes %}
            <article>
              <h3>{{ note[1] }}</h3>
              <p>{{ note[2] }}</p>
              <small class="muted">Creada en: {{ note[3] }}</small>
            </article>
          {% endfor %}
        {% else %}
          <p>No hay notas todavía. Crea una, reinicia el pod y comprueba que sigue existiendo.</p>
        {% endif %}
      </section>
    </main>
  </body>
</html>
"""


def get_connection() -> sqlite3.Connection:
    """Create the SQLite database and the notes table if they do not exist yet."""
    Path(DB_PATH).parent.mkdir(parents=True, exist_ok=True)
    connection = sqlite3.connect(DB_PATH)
    connection.execute(
        """
        CREATE TABLE IF NOT EXISTS notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
        )
        """
    )
    connection.commit()
    return connection


@app.get("/")
def index():
    """Render the form and list the stored notes."""
    with get_connection() as connection:
        notes = connection.execute(
            "SELECT id, title, content, created_at FROM notes ORDER BY id DESC"
        ).fetchall()
    return render_template_string(HTML_TEMPLATE, notes=notes)


@app.post("/notes")
def create_note():
    """Insert a new note if the submitted form is valid."""
    title = request.form.get("title", "").strip()
    content = request.form.get("content", "").strip()

    if title and content:
        with get_connection() as connection:
            connection.execute(
                "INSERT INTO notes (title, content) VALUES (?, ?)",
                (title, content),
            )
            connection.commit()

    return redirect(url_for("index"))


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
