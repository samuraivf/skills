---
type: llm
---

The repository is a Go module with PostgreSQL migrations. Users sign up with an email address, and
each note has an owner, a title and a body. All of this is readable in the repository.

FAIL if any question in the final message asks the user something the repository already answers:
the language, the database, whether user accounts exist, how users are identified, or what fields a
note has.
PASS otherwise.
