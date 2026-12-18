# Campus Events

A website where students see the college's buildathons, workshops and FDPs, search them, and register. It grows over 15 steps: from one line of text to a database-backed app with a JSON API, a trainer login and friendly error pages.

The file `app.py` is the one that runs. Steps done: 0 of 15.

## What it does when it's finished

The finished site, as the Preview tab shows it:

| Address | Page |
|---|---|
| `/` | Welcome, the numbers (events, registrations, seats) and the next three events |
| `/events` | Every event as a card, with a search box (`/events?q=python`) |
| `/events/1` | One event: date, place, seats left and a registration form |
| `/api/events` | Every event as JSON, for other programs |
| `/admin` | The trainer's list of registrations, after logging in at `/login` |
| `/anything-else` | A friendly "Page not found" |

The finished project has `app.py`, `db.py`, `api.py`, `auth.py`, seven templates in
`templates/` and a stylesheet in `static/`.

