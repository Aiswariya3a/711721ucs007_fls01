## Never trust what visitors type

Code that assumes the input is right crashes when it isn't, and a crash is a **500**
error for the visitor.

```python
seats = int(request.form.get("seats", ""))   # "abc" → ValueError → 500
```

Check first, then use:

```python
text = request.form.get("seats", "")
if not text.isdigit():
    return "Seats must be a number.", 400
seats = int(text)
```

```mermaid
flowchart LR
    A["'abc'"] --> Q{"isdigit()?"}
    Q -- no --> E["400, clear message"]
    Q -- yes --> U["int(text), carry on"]
```

Text that isn't all digits gets a 400 with a clear message; digits are safe to turn
into a number.

A 400 with a message tells the visitor what to fix. A 500 tells them nothing.
