## Showing a value: {{ }}

Double curly brackets print a value into the page.

```text
<h1>{{ event.title }}</h1>
<p>{{ event.seats }} seats</p>
```

With `event = {"title": "Python Buildathon", "seats": 40}` this becomes:

```text
<h1>Python Buildathon</h1>
<p>40 seats</p>
```

Jinja lets you write `event.title` for `event["title"]`: it tries both. You can also do
small sums: `{{ event.seats - 5 }}`.
