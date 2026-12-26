# Input and errors

- Parse outside input (a request, env, config, a file, a row) once, where it enters, into typed values. Pass those in; the code inside trusts them and doesn't check again.
- An error names what failed, the ids and values involved, and what was expected. It gets its own type or code when a caller treats it differently.
- Let a failure reach the code that can act on it, with the original as its cause. No catch that logs and carries on, or hides a failure behind a success reply. A failure that a retry can't fix isn't sent back for one.
- Never log or print a secret, token, or personal data.
