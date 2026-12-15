## Your own error pages

Flask's default 404 page is plain and has no way back. `errorhandler` replaces it:

```python
@app.errorhandler(404)
def page_not_found(error):
    return render_template("404.html"), 404
```

```mermaid
flowchart LR
    A["abort(404) in a view"] --> H["page_not_found"]
    B["no route matches"] --> H
    H --> P["404.html with the nav bar, status 404"]
```

Both a missing route and your own `abort(404)` end up in `page_not_found`, which shows
the site's own page.

Keep the status code: a "not found" page that says `200` confuses search engines and
programs. The same works for `500`, the page shown when your code crashes.
