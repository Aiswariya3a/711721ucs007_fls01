## Running it: your laptop and the Preview tab

On your own laptop, `python app.py` starts a **development server**:

```text
 * Running on http://127.0.0.1:5000
 * Debugger is active!
```

You then open `http://127.0.0.1:5000/` in a browser. `debug=True` reloads the app when you
save a file, and shows the error in the browser when your code crashes. Never use it on a
real public server.

In KGPractica, the **Preview** tab does the browser's job without starting a server.
`app.run()` just prints "Your app is ready". Type a path in Preview to see the page.

```mermaid
flowchart LR
    A["Your laptop: python app.py"] --> B["Server on port 5000"] --> C["Browser"]
    D["KGPractica: Run"] --> E["Preview tab"]
```

On a laptop, the app runs as a server on port 5000 and a browser shows it. In
KGPractica, Run prepares the app and the Preview tab shows its pages.
