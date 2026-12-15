## Static files: CSS and pictures

Files that never change, such as stylesheets and pictures, go in a folder called
`static`. Flask serves them at `/static/…` with no route of your own.

```text
campus-events/
├── app.py
├── static/
│   └── style.css        → served at /static/style.css
└── templates/
```

In a template, link it with `url_for`:

```text
<link rel="stylesheet" href="{{ url_for('static', filename='style.css') }}">
```

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Flask
    B->>S: GET /events
    S-->>B: HTML with a link tag
    B->>S: GET /static/style.css
    S-->>B: the CSS file
```

The browser gets the page, finds the `<link>` tag, and asks for the stylesheet in a
second request.
