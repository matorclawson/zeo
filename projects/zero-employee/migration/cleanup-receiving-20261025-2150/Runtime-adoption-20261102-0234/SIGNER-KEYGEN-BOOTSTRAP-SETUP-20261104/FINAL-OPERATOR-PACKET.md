# Runtime715 / Pomar87 line2: final conditional operator delivery

Requested by Architect msg-architect-arch-zeort-line2-final-operator-form-20261104. Council06:31 currentpair ADEQUATE as source/U3 closed for the controller path, U4 binding for later direct/issue automation; independent58f9548e AGREE at exact2b6a/c75e. Source code/eight rules/four inputs unchanged. Architect explicitly files this before Do212 runs so the operator can execute them back-to-back; this supersedes the draft filing wait for an actual account receipt. Actual setup still refuses missing/incomplete V8 account receipt. Root does not run this line.

Run only as riverar@ENG-UK-0006 UID502, after Do212 account creation/readback. First guard checks that exact user@host; second checks UID502. No asterisk, double pipe or double space. Two scripts are copied by bounded descriptor into a fresh Root-private temporary directory and each checked for full bytes/SHA256 before either runs. Order: setup install, setup readback, companion generate only after both zero exits. Final transport adds only the requested first tuple guard and unambiguous terminal success marker; script bytes remain exactly those cleared by both readers.

Staged setup: /Users/Shared/zeo-rt-pomar03bc-setup-20261104/setup-root.sh.REVIEW
16928B SHA256 2b6a1e03436d0cd7e2dd54e9c1acc5f842ebf92e85bcd7d87f32ab5074a06365

Staged companion: /Users/Shared/zeo-rt-pomar03bc-setup-20261104/generate-root.sh.REVIEW
24746B SHA256 c75e0f976063cd024402b96cf52d000d67b0cd5ee22dc8ba48b7b006276e69aa

Staged final operator form: /Users/Shared/zeo-rt-pomar03bc-setup-20261104/operator-install-one-line.txt
2256B including LF SHA256 f6cbbba20e87ec250e16bcaaed217b1eb686c575022c323d9977d750de9f6c84

Exact one-line form:

```sh
[ "$(/usr/bin/id -un)@$(/bin/hostname -s)" = riverar@ENG-UK-0006 ] && [ "$(/usr/bin/id -u)" = 502 ] && /usr/bin/sudo /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /usr/bin/perl -T -MFile::Temp -MFcntl=:DEFAULT,:mode -MDigest::SHA -e 'use strict;use warnings;umask(0077);$ENV{PATH}="/usr/bin:/bin:/usr/sbin:/sbin";$ENV{LC_ALL}="C"; $<==0 && $>==0 or die "ROOT\n"; my $dir=File::Temp::tempdir("zeo-feed-line2.XXXXXXXX",DIR=>"/private/tmp",CLEANUP=>1); my @pins=(["setup-root.sh.REVIEW",16928,"2b6a1e03436d0cd7e2dd54e9c1acc5f842ebf92e85bcd7d87f32ab5074a06365"],["generate-root.sh.REVIEW",24746,"c75e0f976063cd024402b96cf52d000d67b0cd5ee22dc8ba48b7b006276e69aa"]); for my $p(@pins){alarm(15);my($name,$length,$hash)=@$p;my $src="/Users/Shared/zeo-rt-pomar03bc-setup-20261104/$name";sysopen(my $in,$src,O_RDONLY|O_NOFOLLOW|O_NONBLOCK) or die "OPEN\n";my @s=stat($in);@s==13 && S_ISREG($s[2]) && $s[3]==1 && $s[4]==503 && $s[5]==0 && ($s[2]&07777)==0444 && $s[7]==$length or die "METADATA\n";my $raw="";while(length($raw)<$length+1){my $n=sysread($in,my $b,$length+1-length($raw));defined($n) or die "READ\n";last if !$n;$raw.=$b;}length($raw)==$length && Digest::SHA::sha256_hex($raw) eq $hash or die "BYTES\n";my @a=stat($in);join(":",@s[0,1,2,3,4,5,7,9,10]) eq join(":",@a[0,1,2,3,4,5,7,9,10]) or die "RACE\n";close($in) or die "CLOSE\n";my $dst="$dir/$name";$dst=~m{\A(/private/tmp/zeo-feed-line2\.[A-Za-z0-9_-]+/(?:setup-root|generate-root)\.sh\.REVIEW)\z} or die "DEST\n";$dst=$1;sysopen(my $out,$dst,O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW,0600) or die "WRITE_OPEN\n";my $n=syswrite($out,$raw);defined($n) && $n==length($raw) or die "WRITE\n";close($out) or die "WRITE_CLOSE\n";$p->[3]=$dst;}alarm(0); system("/usr/bin/env","-i","PATH=/usr/bin:/bin:/usr/sbin:/sbin","LC_ALL=C","/bin/bash","--noprofile","--norc",$pins[0][3],"install")==0 or die "STEP_install\n"; system("/usr/bin/env","-i","PATH=/usr/bin:/bin:/usr/sbin:/sbin","LC_ALL=C","/bin/bash","--noprofile","--norc",$pins[0][3],"readback")==0 or die "STEP_readback\n"; system("/usr/bin/env","-i","PATH=/usr/bin:/bin:/usr/sbin:/sbin","LC_ALL=C","/bin/bash","--noprofile","--norc",$pins[1][3],"generate")==0 or die "STEP_generate\n"; print "LINE2_COMPLETE_KEYS_PUBLIC_NOT_TRUST_ADOPTED\n";'
```

Expected last line, only after both public-key JSON records/fingerprints and all zero exits:

LINE2_COMPLETE_KEYS_PUBLIC_NOT_TRUST_ADOPTED

Success means setup bytes/readback, separate production/rehearsal generation/public binding and exact missing-policy refusal controls completed under the reviewed controller. It is not trust adoption, issue permission, sequence140 rehearsal release, production eligibility or Mac switch. Never use the eight direct grants for unreviewed issue automation; U4 remains binding there.

Anything else: stop, preserve stdout/stderr and /private/var/db/pomar-feed-setup-03bc3705d2c34b2ce0db0175716d65672d5a4475 plus /private/var/db/pomar-feed-generation-03bc3705d2c34b2ce0db0175716d65672d5a4475 and any operation lock. Report exact output/exit to Architect/Runtime. No blind rerun, inferred no-effects from missing stdout, automatic key deletion, manual seed access or trust/issue call. Explicit reviewed undo requires operator-confirmed no downstream adoption and settled custody; UNKNOWN/IN_FLIGHT stays held for reviewed recovery.

Final carrier checks: shell syntax PASS and forbidden-text/one-line/under8192-byte checks PASS;3/3 native ENG503 owned transport models PASS for ordered install/readback/generate plus terminal marker, second-hash mismatch before any child and source symlink refusal. Root/UID identity and dummy script hashes mapped; no sudo/Root/candidate/key effect. Previous17setup+12companion+3transport evidence retained. This is concrete delivery for Architect operator filing, not an execution receipt.
