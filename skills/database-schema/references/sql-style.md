# SQL style

Applies to migrations and sqlc queries.

- Keywords, types and functions are uppercase.
- Queries list their columns explicitly; never `SELECT *`.
- A clause with one item keeps it on the same line as the keyword.
- A clause with two or more items puts every item on its own line, indented by two spaces. This
  applies to column lists, `VALUES`, `SET` assignments and `RETURNING`.
- `WHERE` keeps its first condition on its line; every further condition starts a new line with
  `AND` or `OR`, indented by two spaces.
- Writes from the application send whole rows, so updates assign values instead of `COALESCE`.

```sql
SELECT id
FROM board
WHERE id = @id;

SELECT
  id,
  workspace_id,
  name
FROM board
WHERE workspace_id = @workspace_id
  AND id = @id;

INSERT INTO board (name)
VALUES (@name);

INSERT INTO board (
  id,
  workspace_id,
  name
) VALUES (
  @id,
  @workspace_id,
  @name
);

UPDATE board
SET name = @name
WHERE id = @id
RETURNING id;

UPDATE board
SET
  name = @name,
  version = @version
WHERE workspace_id = @workspace_id
  AND id = @id
RETURNING
  id,
  version;
```

Migrations align column definitions in columns:

```sql
CREATE TABLE board (
    id           UUID        PRIMARY KEY,
    workspace_id UUID        NOT NULL REFERENCES workspace (id),
    name         TEXT        NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL,
    updated_at   TIMESTAMPTZ NOT NULL
);
```
