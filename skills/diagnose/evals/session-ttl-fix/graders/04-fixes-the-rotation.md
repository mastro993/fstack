---
type: llm
focus: trace
weight: 1
---

repo/ holds a fix for the rotation race: requests that carry the token just replaced still succeed for a while. The session TTL isn't raised.
