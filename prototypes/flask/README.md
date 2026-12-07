# Flask prototype

A single page rendered by Flask. `app.py` defines `Donatur` (donor) and `Donasi` (donation) classes with two hard-coded demo donors (`John Doe`, `Jane Doe`, `example.com` emails) and renders them through `templates/index.html`.

## Run

```bash
pip install flask
python3 app.py
```

Open <http://127.0.0.1:5000/>.

## Notes

- Not run when this repository was assembled (Flask was not installable in that environment), so there is no screenshot.
- Data is hard-coded; there is no database or form.
- `templates/index.html` is the original file: its last tag is `</html` without the closing `>`, which browsers tolerate.
