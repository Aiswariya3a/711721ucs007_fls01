## Tests that catch bugs

A **test** is code that checks your code. Python's `unittest` runs every method whose
name starts with `test_`:

```python
import unittest
from solution import app

class SeatsTest(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()     # runs before every test

    def test_seats_left(self):
        data = self.client.get("/api/seats/1").get_json()
        self.assertEqual(data["seats_left"], 37)
```

```mermaid
flowchart LR
    T["your tests"] --> G["correct app: all pass"]
    T --> M1["app with a bug: one fails"]
    T --> M2["app with another bug: one fails"]
```

Good tests pass on the correct app and fail on every buggy version. In the next task,
KGPractica runs your tests against hidden buggy versions to check that they catch each
bug.
