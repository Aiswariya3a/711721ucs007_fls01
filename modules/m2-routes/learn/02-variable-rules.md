## Values in the URL

One route can answer many addresses. Put a name in angle brackets and Flask passes that
part of the path to your function.

```python
@app.route("/hello/<name>")
def hello(name):
    return f"Hello, {name}!"
```

```mermaid
flowchart LR
    U["GET /hello/Asha"] --> P["/hello/#lt;name#gt;"]
    P -- "name = 'Asha'" --> F["hello('Asha')"]
    F --> O["Hello, Asha!"]
```

The path `/hello/Asha` fits the rule `/hello/<name>`, so Flask calls `hello` with
`name = "Asha"` and the page says "Hello, Asha!".

The name in `<…>` and the function's parameter must be the same word.
