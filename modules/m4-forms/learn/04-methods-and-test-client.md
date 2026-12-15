## Methods on a route, and the test client

A route answers only GET unless you list more methods:

```python
@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        return "Saved"
    return "Show the form"
```

`@app.post("/path")` is a short way to write a POST-only route. A method the route doesn't
list gets **405 Method Not Allowed**.

Preview can only send GET. To try a POST, use Flask's **test client**, a pretend
browser inside Python:

```python
client = app.test_client()
r = client.post("/register", data={"name": "Asha"})
print(r.status_code, r.get_data(as_text=True))
```

Press **Run** and the results appear in the output. Every test in this course uses the
test client.
