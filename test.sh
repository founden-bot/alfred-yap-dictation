#!/bin/zsh
# Tests Workflow/yap-history against a made-up Yap history (never the real one on this Mac):
# search all, search by several words, quotes and LIKE characters, no match, last, text, and Yap missing.
set -euo pipefail
here=${0:A:h}
home=$(mktemp -d); empty=$(mktemp -d)
trap 'rm -rf "$home" "$empty"' EXIT
mkdir -p "$home/Library/Application Support/Yap/dictation-history"
now=$(( $(date +%s) * 1000 ))
/usr/bin/sqlite3 "$home/Library/Application Support/Yap/dictation-history/history.sqlite" >/dev/null <<SQL
PRAGMA journal_mode=wal;
CREATE TABLE dictations (id TEXT PRIMARY KEY, text TEXT NOT NULL, created_at INTEGER NOT NULL, status TEXT NOT NULL, word_count INTEGER NOT NULL DEFAULT 0, recording_ms INTEGER, processing_ms INTEGER, raw_text TEXT, audio TEXT);
INSERT INTO dictations VALUES ('a', 'Hello world, it''s 100% done_now', $now - 3600000, 'inserted', 5, null, null, null, null);
INSERT INTO dictations VALUES ('b', 'Second line
with "quotes" café', $now, 'focus-changed', 6, null, null, null, null);
INSERT INTO dictations VALUES ('c', '   ', $now + 5, 'inserted', 0, null, null, null, null);
INSERT INTO dictations VALUES ('d', 'Old one', 1700000000000, 'kept', 2, null, null, null, null);
INSERT INTO dictations VALUES ('e', '50 percent done now', $now - 7200000, 'inserted', 4, null, null, null, null);
SQL
run() { HOME=$1 "$here/Workflow/yap-history" "${@:2}" }
check() { python3 -c "import json,sys; items=json.loads(sys.argv[1])['items']; titles=[i['title'] for i in items]; expected=json.loads(sys.argv[2]); assert titles==expected, (titles, expected)" "$1" "$2" && print "ok  $3" }

check "$(run $home search '')" '["Second line with \"quotes\" café", "Hello world, it'"'"'s 100% done_now", "50 percent done now", "Old one"]' "all dictations with text, newest first"
check "$(run $home search '100% DONE_now')" '["Hello world, it'"'"'s 100% done_now"]' "every word must match; % and _ are literal; case-insensitive"
check "$(run $home search "it's")" '["Hello world, it'"'"'s 100% done_now"]' "a quote in the search"
check "$(run $home search 'zzz')" '["No dictation holds those words"]' "no match"
check "$(run $home last)" '["Second line with \"quotes\" café"]' "last"
[[ "$(run $home text)" == $'Second line\nwith "quotes" café' ]] && print "ok  text keeps the dictation as it is"
check "$(run $empty search '')" '["Yap is not on this Mac yet"]' "no Yap: search"
check "$(run $empty last)" '["Yap has no dictations on this Mac yet"]' "no Yap: last"
[[ -z "$(run $empty text)" ]] && print "ok  no Yap: text is empty"
python3 -c "import json,sys; i=json.loads(sys.argv[1])['items'][0]; assert i['variables']=={'get_yap':'1'} and i['arg'].startswith('https://yapapp.cc/mac?')" "$(run $empty search '')" && print "ok  the Get Yap item carries get_yap for the Conditional"
print "PASS"
