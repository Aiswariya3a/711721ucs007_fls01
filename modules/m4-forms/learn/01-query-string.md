## The query string: request.args

The part of a URL after `?` is the **query string**: `name=value` pairs joined by `&`.

```text
/events?q=python&day=fri
```

Flask puts them in `request.args`, a dictionary-like object:

```python
from flask import request

@app.route("/greet")
def greet():
    name = request.args.get("name", "friend")
    return f"Hello, {name}!"
```

:::interactive{type="dsa" id="request-args"}
:::

`.get("name", "friend")` gives the value, or `"friend"` when the URL has no `name`.
Never use `request.args["name"]` for optional values: a missing key fails the request.
