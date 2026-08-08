# INPUT_HANDLING.md

# Input Handling

Treat all external input as untrusted.

Validation should occur as close as practical to the point of entry.

---

## Sources

User input

HTTP requests

API payloads

Configuration files

Environment variables

Uploaded files

Message queues

Database results from external systems

Third-party services

---

## Principles

Validate expected format.

Reject invalid data.

Normalize before processing.

Handle errors safely.

Document validation rules.

Avoid relying solely on client-side validation.
