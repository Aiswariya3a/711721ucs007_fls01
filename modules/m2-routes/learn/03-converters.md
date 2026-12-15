## Converters check the type

A **converter** says what kind of value a part of the URL must be.

| Rule | Matches | Your function gets |
|---|---|---|
| `<name>` | any text without `/` | `str` |
| `<int:event_id>` | whole numbers only | `int` |
| `<float:price>` | decimal numbers | `float` |
| `<path:file>` | text, slashes too | `str` |

```mermaid
flowchart LR
    A["/events/3"] -- "fits int" --> V["event_id = 3"]
    B["/events/abc"] -- "not a number" --> N["404 Not Found"]
```

With `<int:event_id>`, `/events/3` calls the view with the number 3, but `/events/abc`
doesn't fit and gets 404 without your code running.

`int` also turns the text `"3"` into the number `3`, so you can compare it with ids.
