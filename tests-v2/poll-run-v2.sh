#!/bin/bash
# Part-aware supervisor poll for V2-schema homes (session_part rows).
# Emits: latest tool call, recent tool calls (oldest→newest), latest agent text.
DB="${1:?usage: poll-run-v2.sh <opencode.db>}"
python3 - "$DB" <<'PY'
import sqlite3, json, sys
con = sqlite3.connect(sys.argv[1])
rows = list(con.execute(
    "select message_id, session_id, ordinal, type, call_id, time_updated, data "
    "from session_part order by time_updated desc limit 400"))
rows.reverse()
tools = [r for r in rows if r[3] == 'tool']
texts = [r for r in rows if r[3] == 'text']
reasoning_total = 0
for r in rows:
    if r[3] == 'reasoning':
        d = json.loads(r[6]) if isinstance(r[6], str) else r[6]
        reasoning_total += len(d.get('text', ''))
def tool_state(r):
    d = json.loads(r[6]) if isinstance(r[6], str) else r[6]
    st = d.get('state', {}).get('status')
    return f"{d.get('name','')}[{st}]"
print(f"POLL-V2 ts={rows[-1][5] // 1000} tools={len(tools)} reasoning_chars={reasoning_total}")
print("latest_tool_call:", tool_state(tools[-1]) if tools else "none-yet")
print("recent_tool_calls:", " → ".join(tool_state(r) for r in tools[-8:]) or "-")
print("latest_agent_text:", (texts[-1][6].split('---')[0][:600] if texts else "-"))
PY
