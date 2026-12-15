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
