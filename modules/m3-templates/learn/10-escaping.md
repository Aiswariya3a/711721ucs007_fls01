## Jinja escapes what visitors type

Visitors type names, emails and search words, and some will type HTML on purpose. Jinja
**escapes** every `{{ value }}`: it turns `<` into `&lt;` and `>` into `&gt;`, so the
browser shows the characters instead of running them as tags.

```mermaid
flowchart LR
    A["name typed: #lt;b#gt;Asha#lt;/b#gt;"] --> J["Jinja escapes it"]
    J --> P["page shows the tag as text"]
```

A name typed with an HTML tag in it reaches the page as harmless text, because Jinja
escapes it.

This is why you build pages with templates, not f-strings: an f-string copies the text
as it is.
