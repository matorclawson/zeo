# harnessdoctor #45 CX agrees paired H0 M0 L2

Source approval at 0031d38f489a4352616a7eb4357d4bebb5a35ee1. CX revises its source count from L0 to two low test-coverage findings. No parity defect found in the reviewed logic.

- L1. usage.rs:268–276 explicitly folds long s and Kelvin sign. The JSON contract covers mixed ASCII case and has neither Unicode fold. Add positive usage rows using both escaped keys.
- L2. The all-zero expectations for the duplicate null object and malformed payload cases cannot distinguish the relevant mutation that drops the entire line. The null tests do catch ignoring null and retaining the five-token object. Add a null-then-object restoration case and a valid sentinel before or after malformed metadata so the intended record state is observable.

CC source SHA-256 7b3e82ed5f05016f1f8897033fcf2b88115f8439a78a138b158620a697bc43c1.
