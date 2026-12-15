## The registration page

After the next step, every event page ends with a form. Each registration goes into
`REGISTRATIONS`, and the page counts them.

:::image{src="assets/step8-event.png" alt="The Python Buildathon page after two registrations: '2 registered · 38 seats left', then a Register form with Name and Email boxes and an orange Register button."}
:::

The picture shows the page in a browser after two students registered. Preview starts
your app fresh on every run, so there it shows 0 registered. The tests do the
registering, with the test client.

```mermaid
flowchart TD
    F["form on /events/1"] -- POST --> R["register(1)"]
    R --> S["REGISTRATIONS.append(...)"]
    S --> D["redirect to /events/1"]
    D --> P["page shows the new count"]
```

The form posts to `register`, which saves the registration and redirects back, so the
page shows the new count.
