# Reruns and sharing

- The end state is the same however often it runs and wherever the last run stopped, between two writes included. Work from what is stored: a unique key, an upsert, or a progress record saved with the data.
- Appending is fine when the next run can spot and repair a half-written end. A file you rewrite whole goes to a temporary path and is renamed over the old one, keeping its permissions.
- Workers that share a file each get their own file or record instead, merged on read. A lock or a queue is only for a target that must be one.
- Data that already breaks the new rule is repaired, or the reply says what will fail.
- A test stops the run partway, or runs it twice, and checks the end state.
