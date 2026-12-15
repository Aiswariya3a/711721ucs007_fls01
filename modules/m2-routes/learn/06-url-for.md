## Build links with url_for

`url_for` takes a **view function's name** and gives back its path.

```python
url_for("events")                        # "/events"
url_for("event_detail", event_id=2)      # "/events/2"
url_for("events", q="python")            # "/events?q=python"
```

:::interactive{type="dsa" id="url-map"}
:::

Flask keeps a table from view names to paths, the **URL map**. `url_for` looks up the
name and fills in the values. If you rename a path later, every link still works,
because no path was typed twice.
