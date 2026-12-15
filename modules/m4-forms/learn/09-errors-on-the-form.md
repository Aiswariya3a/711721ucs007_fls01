## Show the error on the form

The friendliest answer to bad input is the same page, with the message above the form.

```python
if error:
    return render_template("event.html", event=event, error=error), 400
```

```text
{% if error %}<p class="error">{{ error }}</p>{% endif %}
```

:::image{src="assets/step9-error.png" alt="An event page with a pink box above the registration form saying 'Please enter a valid email.'"}
:::

Check in order, and stop at the first problem: an empty name, then an email without
`@`, then whether seats are left. Save only when everything is fine.
