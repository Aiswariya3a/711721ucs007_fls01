## GET and POST

Each request also has a **method**, a verb that says what the browser wants.

- **GET**: "show me". Typing an address, clicking a link, opening a picture.
- **POST**: "take this". Submitting a form that changes something, such as registering
  for an event.

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Server
    B->>S: GET /events/1
    S-->>B: the event page with a form
    B->>S: POST /events/1/register (name=Asha)
    S-->>B: 302: go back to /events/1
```

The browser first GETs the event page, then POSTs the form with Asha's name. The server
saves it and answers with a 302 that sends the browser back to the event page.

A GET should never change anything, so it's safe to repeat. A POST can change data.
