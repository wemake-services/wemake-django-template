# Model schema

This diagram is generated from the `django` models
each time the documentation is built.

```mermaid
erDiagram
  BlogPost {
    CharField title
    TextField body
    DateTimeField created_at
    DateTimeField updated_at
  }
```
