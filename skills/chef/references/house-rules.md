# House rules

The project's own instructions and the style of the code beside your change win over these.

- Build what you would have built had the requirement been there from the start. When a new internal API replaces an old one, move every caller, keep what the old one did for them, and delete it, with no alias or shim.
- Ask before breaking what another repo or program relies on, unpromised behavior included: result order, which error comes back, a log line.
- Carry over data already stored in the old shape, or say what will fail.
- Delete what the change makes unused. Add an option, layer, or dependency only for a use that exists now.
- One status field over booleans that must agree.
- Concurrent workers each get their own file or record, merged on read.
- A job, import, or migration reaches the same end state however often it runs.
- Errors say what failed and with which input, and reach the code that can act on them.
- Tests go through the public interface, with expected values from the requirement. Fake only the clock, the network, and the mail transport.
- Moves and behavior changes go in separate commits. Each commit passes the checks, except a fix's failing test.
- A number carries its run count, its spread, and what limits it.
- Credit only people in commits and PRs: no AI co-author trailer, no "Generated with …".
