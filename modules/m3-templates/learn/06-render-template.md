## render_template and the templates folder

Flask looks for templates in a folder called `templates`, next to `app.py`.

```text
campus-events/
├── app.py
├── data.py
└── templates/
    ├── events.html
    └── event.html
```

```python
from flask import render_template

@app.route("/events")
def events():
    return render_template("events.html", events=EVENTS)
```

Each `name=value` you pass becomes a variable inside the template. Here the template
gets `events`.

:::interactive{type="scene" id="render-template"}
:::

The view hands Jinja the file name and the data, and returns the HTML that comes back.
