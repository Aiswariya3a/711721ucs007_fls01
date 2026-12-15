## Going live

The development server is for your laptop only. To put Campus Events online:

```mermaid
flowchart TD
    B["Browsers"] --> N["Web server, HTTPS"] --> G["gunicorn or waitress"] --> A["your Flask app"] --> D["campus.db"]
```

Browsers talk to a web server that handles HTTPS. It passes each request to a
production server such as gunicorn (Linux) or waitress (Windows), which runs your app.

Before going live:

- `debug=False`. The debugger lets anyone who sees an error page run code on your server.
- A long random `SECRET_KEY`, read from an environment variable, never written in the code.
- Passwords read from the environment too, not left in the code.
- `requirements.txt` lists the exact package versions, so the server installs the same ones.
- Back up `campus.db`.
