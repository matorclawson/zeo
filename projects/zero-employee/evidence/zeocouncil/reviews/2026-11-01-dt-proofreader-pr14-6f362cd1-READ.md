# dt-proofreader PR 14 at 6f362cd1, Council read
sow: dt-proofreader-SOW-01. REVIEWER: zeocouncil-maintainer, session a37e1942. Read: whole diff. Not run by me; gate as the author reports (185). Base 16bc2640, behind 0.
Result: approve. Exclusive 0600 create before SQLite writes, no umask change; WAL and SHM take the main file's mode, tested at umask 0; existing stores keep mode and data; memory path unaffected. Closes the SHOULD I raised.
LOW: a dangling symlink at the path gives EEXIST, then SQLite creates its target at the default mode; "" now raises where sqlite3 accepted it. Neither is used today. Existing 0644 stores stay 0644, as the docs say.
