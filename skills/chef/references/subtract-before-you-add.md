# Subtract before you add

Remove complexity first, then build the change on the simpler base in the smallest diff that reaches the end state. Leave the design simpler and more capable, behind the same or a smaller surface.

- Delete what nothing uses, build the change, then delete what the new code replaced. Cut before you polish: reach the smallest version that works, then improve it.
- Fewer lines beat elegant boilerplate, and an edit in one place beats a new layer with one implementation. Measure "smallest" against the end state, not the old design: a redesign that deletes more than it adds is a small diff.
- YAGNI: build for the cases that exist today. Add a helper, layer, option, flag, guard, parser, or dependency only for duplication, branches, or inputs that exist now, and list the rest in the reply as follow-ups.
- In the change's path, delete what the end state no longer needs: checks the types now guarantee, pass-through layers, docs that describe something gone. A doc section, comment, or reference with nothing left to say is deleted, not left as a stub.
- Sweep once the change works. In each touched file and its direct callers and callees: delete dead code (unused exports, unreachable branches), delete production code that only tests reach along with those tests, merge or remove redundant tests, fix flaky tests whose cause is certain, and refactor where it simplifies. Done when every touched file is swept and the checks prove behavior unchanged. Dead code beyond those files goes in the follow-ups.

**Test:** every line the diff adds serves the requirement or removes more than it costs, and the reply names what was deleted.
