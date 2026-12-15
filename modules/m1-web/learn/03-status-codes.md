## Status codes

Every response starts with a three-digit **status code** that says how it went.

| Code | Means | You'll see it when |
|---|---|---|
| `200 OK` | Here is your page | The page exists |
| `302 Found` | Go to another address | After you submit a form |
| `404 Not Found` | No page at this address | You mistype a URL |
| `500 Internal Server Error` | The server's code crashed | Your Python has a bug |

```mermaid
flowchart LR
    R[Request] --> Q{Is there a route for this path?}
    Q -- no --> N[404]
    Q -- yes --> C{Did the code finish?}
    C -- crashed --> E[500]
    C -- yes --> O[200]
```

The flowchart shows how a server picks the code: no matching route gives 404, a crash
gives 500, and a finished page gives 200.

Codes in the 200s mean success, 300s mean "look elsewhere", 400s mean the request was
wrong, and 500s mean the server failed.
