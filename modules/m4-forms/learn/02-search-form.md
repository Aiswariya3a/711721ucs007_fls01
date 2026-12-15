## A search form sends GET

A `<form>` with `method="get"` turns its inputs into a query string.

```text
<form method="get" action="/events">
  <input name="q" value="{{ q }}">
  <button type="submit">Search</button>
</form>
```

```mermaid
sequenceDiagram
    participant B as Browser
    participant F as Flask
    Note over B: types "work", presses Search
    B->>F: GET /events?q=work
    F-->>B: only the events matching "work"
```

The input's `name` becomes the key in the URL. Searching for "work" makes the browser
load `/events?q=work`, which you can bookmark and share.

:::image{src="assets/step7-search.png" alt="Preview at /events?q=work: a search box containing 'work' and a single matching card, Web Design Workshop."}
:::

In Preview, forms don't submit. Type the address with the query yourself, such as
`/events?q=work`.
