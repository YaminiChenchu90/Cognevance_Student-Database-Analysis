# Database schema
```mermaid
erDiagram
    students ||--o{ marks : receives
    courses ||--o{ marks : has
    marks ||--o| attendance : tracks
```
A marks row also records the student's enrolment in a course; attendance refers to that pair.
