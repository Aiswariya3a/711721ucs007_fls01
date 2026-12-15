## Filters change how a value looks

A **filter** comes after a `|` bar and transforms the value before it is printed.

| Template | Prints |
|---|---|
| `{{ "asha" \| title }}` | `Asha` |
| `{{ "lab 3" \| upper }}` | `LAB 3` |
| `{{ events \| length }}` | `4` |
| `{{ note \| default("No notes") }}` | `No notes`, when `note` isn't set |

Filters can be chained, left to right: `{{ " web " | trim | upper }}` gives `WEB`.
