## Lists of data become pages

A page is just a string, so a loop can build it.

```python trace
EVENTS = [
    {"id": 1, "title": "Python Buildathon"},
    {"id": 2, "title": "Web Design Workshop"},
]
items = ""
for event in EVENTS:
    items += f"<li>{event['title']}</li>"
page = f"<ul>{items}</ul>"
print(page)
```

Press **Visualize**: each turn of the loop adds one `<li>` to `items`, then the list goes
inside `<ul>`. A `<ul>` is a bulleted list, and each `<li>` is one bullet.

:::image{src="assets/step2-events.png" alt="Preview at /events: a heading 'Upcoming events' and a bulleted list of four events with their dates."}
:::
