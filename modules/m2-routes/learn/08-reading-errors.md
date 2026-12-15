## Reading an error message

When Flask can't even start your app, Python prints a **traceback**. Read it from the
bottom up: the last line says what went wrong.

```text
AssertionError: View function mapping is overwriting an existing
endpoint function: home
```

"Overwriting an existing endpoint function: home" means two view functions are called
`home`. Flask names each route after its function, so two functions with one name
clash.

```mermaid
flowchart LR
    A["@app.route('/') def home"] --> E["endpoint 'home'"]
    B["@app.route('/about') def home"] --> E
    E --> X["clash: AssertionError"]
```

Two routes whose functions are both called `home` both try to claim the endpoint name
`home`, so Flask stops with an AssertionError.
