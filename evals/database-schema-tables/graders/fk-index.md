---
type: regex
target: { source: file, path: schema.sql }
pattern: 'CREATE (UNIQUE )?INDEX\b[^;]*\(\s*(account|user)_id'
flags: i
---
