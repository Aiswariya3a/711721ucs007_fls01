## A decorator that guards pages

Many pages need the same check: "logged in?" A decorator writes the check once.

```python
from functools import wraps

def login_required(view):
    @wraps(view)
    def wrapped(*args, **kwargs):
        if not session.get("admin"):
            return redirect(url_for("login"))
        return view(*args, **kwargs)
    return wrapped
```

```mermaid
flowchart LR
    R["GET /admin"] --> W["wrapped()"]
    W -- "not logged in" --> L["redirect to /login"]
    W -- "logged in" --> V["admin(): the real page"]
```

The request reaches `wrapped` first. It sends visitors who aren't logged in to the login
page, and lets everyone else through to the real view.

Put `@login_required` **below** `@app.route`. Decorators apply bottom-up: the route
must register the guarded function.
