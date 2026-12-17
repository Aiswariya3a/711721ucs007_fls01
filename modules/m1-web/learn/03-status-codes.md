## Status codes

Every response starts with a three-digit **status code** that says how it went.

| Code | Means | You'll see it when |
|---|---|---|
| `200 OK` | Here is your page | The page exists |
| `302 Found` | Go to another address | After you submit a form |
| `404 Not Found` | No page at this address | You mistype a URL |
| `500 Internal Server Error` | The server's code crashed | Your Python has a bug |

:::interactive{type="scene" id="status-codes"}
:::

Switch between the three examples to see how a server picks the code: no matching route
gives 404, a crash gives 500, and a finished page gives 200.

Codes in the 200s mean success, 300s mean "look elsewhere", 400s mean the request was
wrong, and 500s mean the server failed.
