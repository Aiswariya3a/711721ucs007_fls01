## One route per page

An app can have as many routes as it needs. Each one is a decorator plus a function.

```python
@app.route("/")
def home():
    return "Welcome"

@app.route("/about")
def about():
    return "We run events for students"
```

```mermaid
flowchart LR
    R1["GET /"] --> H["home()"]
    R2["GET /about"] --> A["about()"]
    R3["GET /contact"] --> X["404 Not Found"]
```

Requests for `/` and `/about` each reach their own function. `/contact` has no route, so
Flask answers 404 by itself.

Each view function needs its own **name**. Flask uses that name to tell the routes apart.
