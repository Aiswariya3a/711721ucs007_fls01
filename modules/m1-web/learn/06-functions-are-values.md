## Functions can be stored, like values

Flask is built on one Python idea: a function is a value. You can keep it in a
dictionary and call it later.

```python trace
routes = {}

def home():
    return "Welcome"

routes["/"] = home        # store the function, don't call it
page = routes["/"]()      # look it up, then call it
print(page)
```

Press **Visualize** and step through: `routes` gets the key `"/"` pointing at the
function `home`, and only the last line calls it.

`routes["/"] = home` has no brackets after `home`, so the function is stored, not run.
