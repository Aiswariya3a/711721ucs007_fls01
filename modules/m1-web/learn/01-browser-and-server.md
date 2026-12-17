## A browser asks, a server answers

When you open a website, your browser sends a **request** to another computer, the
**server**. The server runs some code and sends back a **response**: usually a web page.

:::interactive{type="scene" id="request-response"}
:::

The browser sends a request for the page `/events`. The server replies with the status
`200 OK` and the page itself.

One request, one response. A page with a picture and a stylesheet makes three requests:
one for the page, one for the picture, one for the styles.
