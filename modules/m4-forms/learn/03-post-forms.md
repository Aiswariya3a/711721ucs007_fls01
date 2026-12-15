## A form that changes data sends POST

Registering saves something, so the form uses **POST**. The data travels inside the
request, not in the URL.

```text
<form method="post" action="/events/1/register">
  <label for="name">Name</label>
  <input id="name" name="name">
  <button type="submit">Register</button>
</form>
```

```mermaid
flowchart LR
    I["input name='name', typed Asha"] --> P["POST body: name=Asha"]
    P --> R["request.form['name'] is 'Asha'"]
```

The `name` attribute of each input becomes a key in `request.form`, holding what the
visitor typed.

`action` is where the form goes. A `<label for="name">` tells screen readers which box
is which.
