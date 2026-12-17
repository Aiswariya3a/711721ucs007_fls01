## GET and POST

Each request also has a **method**, a verb that says what the browser wants.

- **GET**: "show me". Typing an address, clicking a link, opening a picture.
- **POST**: "take this". Submitting a form that changes something, such as registering
  for an event.

:::interactive{type="scene" id="get-and-post"}
:::

The browser first GETs the event page, then POSTs the form with Asha's name. The server
saves it and answers with a 302 that sends the browser back to the event page.

A GET should never change anything, so it's safe to repeat. A POST can change data.
