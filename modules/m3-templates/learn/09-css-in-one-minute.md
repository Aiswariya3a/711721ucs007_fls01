## CSS in one minute

**CSS** says how things look. A rule picks elements, then sets properties:

```css
.card {                     /* every element with class="card" */
  background: #ffffff;
  border-radius: 12px;
  padding: 16px 20px;
}
```

In HTML, `class="card"` connects an element to the rule. Your designer already wrote
`static/style.css`. Your job is to link it and use its class names: `card` and `meta`.

:::image{src="assets/step5-events.png" alt="Before: the events page with no styles, plain black text and blue underlined links in a bulleted list."}
:::

:::image{src="assets/step6-events.png" alt="After: the same page styled, with a navy navigation bar, and each event in a white rounded card showing its title, date and place."}
:::

Same HTML, one stylesheet: the second picture is the first one after linking
`style.css` and adding the class names.
