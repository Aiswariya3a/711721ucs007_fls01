## Your first Flask app

```python
from flask import Flask        # 1. bring in Flask

app = Flask(__name__)          # 2. make the app

@app.route("/")                # 3. this function answers "/"
def home():
    return "Hello!"            # 4. the response

if __name__ == "__main__":
    app.run(debug=True)        # 5. start the server
```

```mermaid
flowchart LR
    U["GET /"] --> M{"URL map"}
    M -- "/" --> H["home()"]
    H --> R["Hello!"]
```

A request for `/` goes to the URL map, which calls `home()`, and its return value
becomes the page.

The function is a **view**: whatever it returns is the response. A string becomes a
page with status `200 OK`.

:::image{src="assets/step1-home.png" alt="The Preview tab at the address /, showing the words 'Welcome to Campus Events'."}
:::
