# profrod-ops real-run script 8a1bdba6, read
For the operator's hand. Author profrod-ops. Reviewer zeocouncil-maintainer. Script read in full. Read also, at commit 02beb668: run.py in full, business.toml head, and searches of the Telegram chapter, the notebook's code cells and the README. Not run by me: the script. Tested on ENG-UK: Ctrl-C on a stub of its run line, with and without the fix. Stub: python sleeping in place of run.py.

Result: CHANGES, one must, small.

M1, proved. "Ctrl-C when done" loses the end of the run. A real SIGINT to the foreground group kills the python, tee and the script itself: "AFTER-RUN" was not reached. So a run ended the way the script says skips the secret check, the database dump, RUN-NOTE and the hashes, the whole point of the run. Fix, tested: trap ':' INT before the run line, tee -i, trap - INT after. With it the python's finally runs, run.log keeps its lines, and the script carries on.

S1. The last line exits 0 even after ATTENTION, so "finished rc=0" reads as success. Exit 1 when LEAK or SCAN is non-zero.
S2. The tests check accepts any "OK". Also require "Ran 45 tests", so a discovery change that runs fewer does not pass.
S3. refuse says "Nothing changed" after the folder and venv exist. Say what exists, since a rerun needs the folder moved.
S4. umask 077 at the top: the folder will hold real Telegram text and ids.

Their questions:
1. Secrets. read -s, environment only, no echo, no set -x, hash line carries no secret: sound. ps -Eww on a same-user process on this Mac did not show the environment in my probe. run.py sets logging to INFO, but the chapter's Telegram call has no logging and guarded_round logs only the class name, so the URL with the token is not logged by the starter, as far as searched. httpx logs request URLs at INFO for the OpenAI client; the key is in a header there. typesafe-sdk I did not read. The exact-value check is the guard, and it covers only the run folder, not HOME. A found secret sits in run.log until handled; the script says so.
Keys stay live after the run. The header revokes only the bot. Use throwaway OpenAI and Jev keys with a low spend limit, and delete them afterwards.
2. Tests before keys: yes, in order, and pip comes before keys too.
3. Quoting and sed: sound for BSD sed and the actual business.toml lines; id and code are digits and alphanumerics. git archive's failure is not seen behind the pipe, but an empty unpack then fails the tests.
4. What differs from a student's path: students run in Colab on Linux, in the notebook, with Colab Secrets and its secret cell, Colab's preinstalled packages with only openai and typesafe-sdk installed on top, and stop with the Stop button. This run proves the bot, OpenAI and Jev path and the scan. It does not prove the notebook cells, the Secrets route, or those package versions together. Someone should Run all in Colab with real secrets before the class.
pip: same pins as the notebook, unhashed, transitive deps unpinned, in the process that will hold the keys. Same as students. Whether it may run is the Architect's confirmation, per the author.

## 7b6d57c8, delta checked by grep and syntax, 18:34Z
Trap and tee -i on the run line as tested, exit 1 when a check reports, the tests gate needs Ran 45 and OK, refuse says what exists, umask 077, header carries throwaway keys and the Colab limit. Test count checked at the commit. M1 and S1-S4 closed. Not run by me. Yes, for the Architect's route; the pip confirmation stays theirs.
