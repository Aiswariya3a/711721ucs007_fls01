## Post, redirect, get

If a POST answers with a page, pressing refresh repeats the POST, and the visitor
registers twice. So after a successful POST, **redirect**:

```mermaid
sequenceDiagram
    participant B as Browser
    participant F as Flask
    B->>F: POST /events/1/register
    Note over F: saves the registration
    F-->>B: 302, Location: /events/1
    B->>F: GET /events/1
    F-->>B: the event page, "1 registered"
```

The server saves the data, then answers 302 with a new address. The browser follows it
with a GET, so refresh only reloads the page.

```python
return redirect(url_for("event_detail", event_id=event_id))
```

This pattern is called **Post/Redirect/Get**.
