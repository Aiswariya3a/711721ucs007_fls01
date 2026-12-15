# Templates and style

HTML inside Python strings gets messy fast. **Templates** keep the page's HTML in its own
file, with gaps that Flask fills in. By the end of this module Campus Events has one
shared layout, a navigation bar and a real design.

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

## Showing a value: {{ }}

Double curly brackets print a value into the page.

```text
<h1>{{ event.title }}</h1>
<p>{{ event.seats }} seats</p>
```

With `event = {"title": "Python Buildathon", "seats": 40}` this becomes:

```text
<h1>Python Buildathon</h1>
<p>40 seats</p>
```

Jinja lets you write `event.title` for `event["title"]`: it tries both. You can also do
small sums: `{{ event.seats - 5 }}`.

## Loops: {% for %}

Curly bracket and percent sign, `{% … %}`, is a **statement**: it does something
instead of printing.

```text
<ul>
{% for event in events %}
  <li>{{ loop.index }}. {{ event.title }}</li>
{% endfor %}
</ul>
```

```mermaid
flowchart LR
    L["for event in events"] --> A["li: 1. Python Buildathon"]
    L --> B["li: 2. Web Design Workshop"]
    L --> C["li: 3. Git and GitHub FDP"]
```

The loop writes the `<li>` line once per event. `loop.index` counts 1, 2, 3 as it
goes.

Every `{% for %}` needs an `{% endfor %}`. Indentation doesn't matter in templates; the
end tag does.

## Conditions: {% if %}

```text
{% if seats_left == 0 %}
  <p class="full">Full</p>
{% elif seats_left < 5 %}
  <p>Hurry: only {{ seats_left }} left</p>
{% else %}
  <p>{{ seats_left }} seats left</p>
{% endif %}
```

```mermaid
flowchart TD
    S{"seats_left"} -- "0" --> F["Full"]
    S -- "1 to 4" --> H["Hurry: only N left"]
    S -- "5 or more" --> N["N seats left"]
```

Exactly one branch is shown: Full at zero, a hurry message under five, and the plain
count otherwise.

It reads like Python's `if`, with an `{% endif %}` at the end.

## Filters change how a value looks

A **filter** comes after a `|` bar and transforms the value before it is printed.

| Template | Prints |
|---|---|
| `{{ "asha" \| title }}` | `Asha` |
| `{{ "lab 3" \| upper }}` | `LAB 3` |
| `{{ events \| length }}` | `4` |
| `{{ note \| default("No notes") }}` | `No notes`, when `note` isn't set |

Filters can be chained, left to right: `{{ " web " | trim | upper }}` gives `WEB`.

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

```mermaid
sequenceDiagram
    participant V as events()
    participant J as Jinja
    V->>J: events.html, events=EVENTS
    J-->>V: finished HTML
    V-->>V: return it as the response
```

The view hands Jinja the file name and the data, and returns the HTML that comes back.

## One layout for every page

Every page of the site needs the same `<head>` and navigation bar. **Template
inheritance** writes them once, in `base.html`, with **blocks** that each page fills.

```mermaid
flowchart TD
    B["base.html: head, nav, block content"] --> I["index.html"]
    B --> E["events.html"]
    B --> D["event.html"]
```

`base.html` holds the parts every page shares. Each child page extends it and fills
only the `content` block.

```text
{# base.html #}
<nav>…</nav>
<main>{% block content %}{% endblock %}</main>

{# events.html #}
{% extends "base.html" %}
{% block content %}
  <h1>Upcoming events</h1>
{% endblock %}
```

`{# … #}` is a comment: Jinja leaves it out of the page. `{% extends %}` must be the
first line of the child.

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

## CSS in one minute

**CSS** says how things look. A rule picks elements, then sets properties:

```css
.card {                     /* every element with class="card" */
  background: #ffffff;
  border-radius: 12px;
  padding: 16px 20px;
}
```

In HTML, `class="card"` connects an element to the rule. Your designer already wrote
`static/style.css`. Your job is to link it and use its class names: `card` and `meta`.

:::image{src="assets/step5-events.png" alt="Before: the events page with no styles, plain black text and blue underlined links in a bulleted list."}
:::

:::image{src="assets/step6-events.png" alt="After: the same page styled, with a navy navigation bar, and each event in a white rounded card showing its title, date and place."}
:::

Same HTML, one stylesheet: the second picture is the first one after linking
`style.css` and adding the class names.

## Jinja escapes what visitors type

Visitors type names, emails and search words, and some will type HTML on purpose. Jinja
**escapes** every `{{ value }}`: it turns `<` into `&lt;` and `>` into `&gt;`, so the
browser shows the characters instead of running them as tags.

```mermaid
flowchart LR
    A["name typed: #lt;b#gt;Asha#lt;/b#gt;"] --> J["Jinja escapes it"]
    J --> P["page shows the tag as text"]
```

A name typed with an HTML tag in it reaches the page as harmless text, because Jinja
escapes it.

This is why you build pages with templates, not f-strings: an f-string copies the text
as it is.
