# Superseded

This copy of confirm_golive.sh (sha256 631682e2a179d279ba66b60ab7f43372cef4c0daf20434533db3c8feb9ac568d) is superseded by
../confirm-golive-20261012-v2/, whose confirm_golive.sh (sha256 3001162e4c99d96b6bdef3fc78b9d89da4cb0a9ac700361cd12717304398cf5c)
sets pipefail, refuses to switch the code unless all three migrations are present, and parses with jq instead of
python3. Without pipefail, a failed migration push here would not stop the code switch. Do not run this copy. Its file
is kept as filed.
