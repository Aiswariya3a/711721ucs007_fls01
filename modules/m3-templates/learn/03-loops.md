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
