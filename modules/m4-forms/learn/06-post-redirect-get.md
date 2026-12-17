## Post, redirect, get

If a POST answers with a page, pressing refresh repeats the POST, and the visitor
registers twice. So after a successful POST, **redirect**:

:::interactive{type="scene" id="post-redirect-get"}
:::

The server saves the data, then answers 302 with a new address. The browser follows it
with a GET, so refresh only reloads the page.

```python
return redirect(url_for("event_detail", event_id=event_id))
```

This pattern is called **Post/Redirect/Get**.
