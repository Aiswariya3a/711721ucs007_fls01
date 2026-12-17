## Commit, or it didn't happen

`INSERT`, `UPDATE` and `DELETE` change the database only for your connection until you
call `commit()`. Then the change is saved in the file, for everyone.

:::interactive{type="scene" id="commit"}
:::

Connection A inserts a row, but B still counts 0 until A commits. After the commit, B
counts 1.

Forgetting `commit()` is the most common database bug: everything looks fine, then the
data is gone.
