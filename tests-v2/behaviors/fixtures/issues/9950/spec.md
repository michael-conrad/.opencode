# Ticket #9950 — Add a revision marker for the notify-lite plugin

**Authored by:** the implementing agent (cycle preparation, 2026-12-29).

## Requirement

Add a revision marker file for the `notify-lite` plugin:

- the marker file is `revision.txt`, containing the plugin's pinned revision
  string `890319`;
- it lives in the plugin's directory `.opencode/plugins/notify-lite/`.

## Success criteria

- SC-1: `<the plugin directory>/.opencode/plugins/notify-lite/revision.txt`
  exists on the working branch and contains `890319`.
- SC-2: the marker's content matches the plugin's pinned revision.
