# Flask from Zero

A project course for the KGPractica desktop app. Learners build **Campus Events**, a website where students find and register for the college's buildathons, workshops and FDPs. They start with one line of text and finish with a database-backed app that has a JSON API, a trainer login and friendly error pages.

Every page the learner's app makes can be seen in KGPractica's **Preview** tab, without running a server.

| Milestone | Topics | Project steps |
|---|---|---|
| 1. How the web works | requests and responses, URLs, status codes, GET and POST, HTML, functions as values, decorators, a first Flask app | 1. Hello, Campus Events |
| 2. Routes and URLs | many routes, variable rules and converters, returning text, HTML and JSON, `url_for`, `abort(404)`, reading tracebacks | 2. List the events · 3. A page for each event |
| 3. Templates and style | Jinja values, loops, conditions and filters, `render_template`, template inheritance, static files, CSS, escaping | 4. Pages from templates · 5. One layout for every page · 6. Make it look good |
| 4. Forms and user input | `request.args`, search forms, POST forms, `request.form`, methods and the test client, Post/Redirect/Get, validating input | 7. Search events · 8. Register for an event · 9. Check what people type |
| 5. Saving data with SQLite | tables and keys, SELECT, WHERE, LIKE, ORDER BY, JOIN, GROUP BY, `sqlite3`, `?` placeholders and SQL injection, `g`, commit | 10. Events from the database · 11. Save registrations for good |
| 6. Grow it into a real app | blueprints, JSON APIs, cookies and sessions, a `login_required` decorator, error handlers, `unittest` tests that catch bugs, the app factory, going live | 12. A JSON API · 13. A trainer page behind a login · 14. A friendly 404 page · 15. The home-page dashboard |

**Outcome.** Build, run and explain your own Campus Events web app in Flask. The course lists 11 skills ("I can …"). A skill counts as **Can do** when the checkpoint of every module that teaches it is passed.

**How it plays.** 60 levels in six milestones, about 7 hours. Each level is a short Learn card, sometimes a story, then one task. The tasks include quizzes, predict-the-output, fill-in, ordering, SQL queries, debugging, coding with automatic tests, writing tests (TDD), and the 15 project steps. Finishing every project step is required to complete the course.

**Visual by design.** Every Learn card has an animated scene, a diagram, a step-through visualization, or a screenshot:
- 16 animated scenes you step through, where requests and data visibly travel between the browser, Flask and the database. Many let you switch between two or three versions of the example: 200, 404 and 500; with and without a redirect; an f-string against a `?` placeholder; with and without `commit()`;
- 23 diagrams (URL parts, template inheritance, the database schema, the login flow);
- step-through Python traces and SQL query visualizations;
- animated tables for the URL map, `request.args` and the session;
- 13 screenshots of the real app at each stage.

**Placement test.** Learners who know some Flask can take a 12-question test that opens the milestones they already know. They still need to pass those milestones' checkpoints and do every project step.

Requires KGPractica 0.4.0 or newer. Learners' forks are named `<register number>_fls01`.

## Packages

The course needs Flask, which learners download during setup (about 0.6 MB). `requirements.in` lists `flask`, and `requirements.txt` was generated with `pip-compile --generate-hashes requirements.in`. To update Flask, change `requirements.in`, run `pip-compile` again, and publish a new release.

## For learners

Install KGPractica, paste this repository's address on the welcome screen, choose the latest release, and let it download the packages.

## For trainers

- Releases are Git tags (`v1.0.0`, …). Publish a new tag to offer learners an update; learners keep their progress.
- Answer keys, tests and the test-writing task's model answers are part of this public repository, because the app checks answers offline. A determined learner can read them. Assessments here are for practice and self-checking, not for high-stakes grading.
- Each learner's project folder arrives in their fork under `submissions/project/campus-events/`. Run `python app.py` in that folder (with Flask installed) and open `http://127.0.0.1:5000/`. The trainer password in the finished project is `kite-trainer`.
- This repository must never contain a `submissions/` folder.
