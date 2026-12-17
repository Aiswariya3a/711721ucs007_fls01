## Cookies and the session

HTTP forgets: every request arrives on its own. To remember a visitor, the server gives
the browser a **cookie**, and the browser sends it back with every request.

:::interactive{type="scene" id="session-cookie"}
:::

After the login, the browser carries the session cookie, and Flask reads
`session["admin"]` from it on every later request.

:::interactive{type="dsa" id="session"}
:::

Flask's `session` works like a dictionary. It is stored in the cookie and **signed**
with `SECRET_KEY`, so a visitor can read it but can't change it. Never put passwords in
it.
