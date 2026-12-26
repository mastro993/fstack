# Principles

The project's own instructions and the style of the code beside your change win over these.

## Every change

- Reach the design you would have built had the requirement been there from the start, in the smallest diff that gets there. Delete what the change makes unused. A type, helper, option, or layer stays only when it removes more than it adds.
- Write it the way the code beside it does. An improvement nobody asked for goes in the reply.
- Make each decision once, where the input arrives, and pass the result down as a plain value.
- Test through the public interface, with expected values from the requirement. Pass the clock, the network, and the mail transport in; don't patch them.
- Read a library's installed source or types before you first call it. A check that passes only on a rerun is a finding to report.
- Each commit passes the checks, except a fix's failing test. Credit only people in commits and PRs: no AI co-author trailer, no "Generated with …".

## By what the change touches

Before you design it, open the files whose line describes this change, in one batch. Often that is one, or none. They say what to check, not what to add: code that already holds needs nothing.

- [state-and-types](principles/state-and-types.md): it adds or changes a status, a type, or a stored field.
- [input-and-errors](principles/input-and-errors.md): it reads new outside input, or adds or changes an error path or a log line.
- [reruns-and-sharing](principles/reruns-and-sharing.md): it writes data or files that a crash, a retry, or a second worker can meet halfway.
- [replacing-code](principles/replacing-code.md): it replaces, renames, or removes something other code calls.
