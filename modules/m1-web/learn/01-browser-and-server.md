## A browser asks, a server answers

When you open a website, your browser sends a **request** to another computer, the
**server**. The server runs some code and sends back a **response**: usually a web page.

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Server (your Flask app)
    B->>S: Request: GET /events
    S-->>B: Response: 200 OK + the events page
```

The browser sends a request for the page `/events`. The server replies with the status
`200 OK` and the page itself.

One request, one response. A page with a picture and a stylesheet makes three requests:
one for the page, one for the picture, one for the styles.
