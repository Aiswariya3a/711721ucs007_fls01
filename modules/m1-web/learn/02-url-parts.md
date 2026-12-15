## The parts of a URL

A **URL** is the full address of one page.

```mermaid
flowchart TD
    U["http://127.0.0.1:5000/events?q=python"]
    U --> A["http:// is the scheme: how to talk"]
    U --> B["127.0.0.1 is the host: which computer"]
    U --> C[":5000 is the port: which program on it"]
    U --> D["/events is the path: which page"]
    U --> E["?q=python is the query: extra details"]
```

The URL `http://127.0.0.1:5000/events?q=python` splits into five parts: the scheme
`http://`, the host `127.0.0.1`, the port `:5000`, the path `/events` and the query
`?q=python`.

In Flask you write code for the **path**. `127.0.0.1` means "this computer", so while you
build, the server and the browser are on your own laptop.
