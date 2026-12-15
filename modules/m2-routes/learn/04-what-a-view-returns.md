## What a view can return

Flask turns whatever the view returns into a response.

| You return | The browser gets |
|---|---|
| `"Hi"` | a page with the text Hi, status 200 |
| `"<h1>Hi</h1>"` | the same, as a heading |
| `{"seats": 40}` | JSON: `{"seats": 40}` |
| `("Not here", 404)` | the text, with status 404 |

```mermaid
flowchart LR
    V["view returns"] --> S{"what type?"}
    S -- "str" --> H["HTML page"]
    S -- "dict or list" --> J["JSON"]
    S -- "(body, code)" --> C["body + that status"]
```

A string becomes an HTML page, a dictionary or list becomes JSON, and a pair
`(body, code)` sends the body with the status code you chose.

**JSON** is how programs talk to each other. A phone app would read `/api/status`, not a
web page.
