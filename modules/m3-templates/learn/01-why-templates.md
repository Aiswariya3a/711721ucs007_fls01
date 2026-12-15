## Why templates

A **template** is an HTML file with gaps. The view picks the data; the template decides
how it looks.

```mermaid
flowchart LR
    D["data: EVENTS"] --> V["view: events()"]
    T["templates/events.html"] --> R["render_template"]
    V --> R
    R --> H["finished HTML page"]
```

The view passes the data to `render_template`, which fills the gaps in
`events.html` and returns the finished page.

Python code stays short, the HTML stays readable, and a designer can change the page
without touching Python. Flask's template language is called **Jinja**.
