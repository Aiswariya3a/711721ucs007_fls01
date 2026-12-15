## A JSON API

A web page is for people. An **API** is for programs: a phone app, a notice board
screen, another college's site. They want data, not HTML, and the usual format is
**JSON**.

```python
from flask import jsonify

return jsonify([{"id": 1, "title": "Python Buildathon"}])   # a list
return jsonify(error="Event not found"), 404                 # an error, with its status
```

:::image{src="assets/step12-api.png" alt="Preview at /api/events showing JSON text: a list of event objects with id, title, date, place, seats and registered."}
:::

An API never answers an error with an HTML page: a program can't read it. Send JSON
with the right status code.
