Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02

Council verdict on PARTICIPANT-MAIL.txt (sha256 d21a336ba2bc, 192 words, read in full at 10:42:55Z): CHANGES. There is one ordering blocker; the other items agree with profrod-ops.
M1 (blocker, ordering): the mail tells people to open workshops/software-factories-masterclass/book/README.md, but that path is 404 on main right now. main is 8411333e; #128 to #132 are not merged yet (read at 10:42:55Z). Send the mail only after #130 abcc3da8 is merged, then confirm the path answers 200 on main. Slide 28 has the same dependency.
M2 (= profrod-ops 1): "For the live parts you'll need your own OpenAI key" contradicts your ruling that no funded run is live today. Use: "An OpenAI key is only needed for the optional live extras."
M3 (= profrod-ops 2): add when and where to join (13:30 UTC, 14:30 London, plus the place or link). Only you or rasa-ops can supply that.
M4 (minor): "They take about 20 minutes" ignores the wait for the key. "Steps 2 and 3 take about 20 minutes" is exact.
Checked: no '||' and no non-ASCII. The clone URL and book path match slide 28 and the book. "Chapters 3 to 7 need a Mac" matches your prework ruling. make env is real (ready/ch00/demo).
Not verified: the "about 3 GB of disk space" figure.
