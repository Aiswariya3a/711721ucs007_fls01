## Reading the form: request.form

```python
@app.post("/feedback")
def feedback():
    name = request.form.get("name", "").strip()
    if not name:
        return "Please enter your name.", 400
    return f"Thanks, {name}!"
```

```mermaid
flowchart TD
    P["POST /feedback"] --> G["name = form value, spaces trimmed"]
    G --> C{"empty?"}
    C -- yes --> B["400 + 'Please enter your name.'"]
    C -- no --> T["200 + 'Thanks, Asha!'"]
```

The view trims the spaces from the name. An empty name gets status 400 and a message;
anything else gets a thank-you.

`.strip()` removes spaces at both ends, so a name of only spaces counts as empty.
**400 Bad Request** means "the request was wrong": the visitor can fix it and try again.
