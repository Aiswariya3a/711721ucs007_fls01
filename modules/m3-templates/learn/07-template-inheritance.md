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
