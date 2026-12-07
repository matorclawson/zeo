use std::{
    collections::BTreeMap,
    fs::File,
    io::{self, Read},
    path::{Path, PathBuf},
    process::{Command, Stdio},
};

use sha2::{Digest, Sha256};

use crate::audit::Finding;

pub struct Mailbox {
    client: PathBuf,
    seat: String,
    owners: BTreeMap<String, String>,
}

impl Mailbox {
    pub fn new(client: PathBuf, seat: String, owner_map: &Path) -> io::Result<Self> {
        if !client.is_absolute() || !valid_name(&seat) {
            return Err(io::Error::new(
                io::ErrorKind::InvalidInput,
                "invalid mailbox client or seat",
            ));
        }
        const MAX_MAP: u64 = 64 * 1024;
        let mut bytes = Vec::new();
        File::open(owner_map)?
            .take(MAX_MAP + 1)
            .read_to_end(&mut bytes)?;
        if bytes.len() as u64 > MAX_MAP {
            return Err(io::Error::new(
                io::ErrorKind::InvalidData,
                "audit owner map exceeds size limit",
            ));
        }
        let owners: BTreeMap<String, String> = serde_json::from_slice(&bytes)?;
        if owners
            .iter()
            .any(|(tool, seat)| !valid_name(tool) || !valid_name(seat))
        {
            return Err(io::Error::new(
                io::ErrorKind::InvalidData,
                "invalid tool or seat in audit owner map",
            ));
        }
        Ok(Self {
            client,
            seat,
            owners,
        })
    }

    pub(super) fn deliver(
        &self,
        host: &str,
        user: &str,
        findings: &[Finding],
        day: u64,
    ) -> io::Result<()> {
        let mut failures = 0;
        for finding in findings.iter().filter(|finding| !finding.deleted) {
            if self.send(host, user, finding, day).is_err() {
                failures += 1;
            }
        }
        if failures != 0 {
            return Err(io::Error::other(format!(
                "audit report saved, mailbox failed for {failures} findings"
            )));
        }
        Ok(())
    }

    pub(super) fn send(
        &self,
        host: &str,
        user: &str,
        finding: &Finding,
        day: u64,
    ) -> io::Result<()> {
        let recipient = self
            .owners
            .get(&finding.tool)
            .map_or("architect", String::as_str);
        let key = delivery_key(host, user, finding, day);
        // Only include stable fields. OAI rejects an idempotency key reused with a changed body.
        let body = format!(
            "Hourly host audit on {host}, account {user}.\n{} {} {}",
            finding.rule, finding.code, finding.path
        );
        let status = Command::new(&self.client)
            .args([
                "--seat",
                &self.seat,
                "send",
                recipient,
                "zeo host audit finding",
                &body,
                &key,
            ])
            .stdin(Stdio::null())
            .stdout(Stdio::null())
            .stderr(Stdio::null())
            .status()?;
        if !status.success() {
            return Err(io::Error::other("audit mailbox rejected delivery"));
        }
        Ok(())
    }
}

fn valid_name(value: &str) -> bool {
    !value.is_empty()
        && value.len() <= 128
        && value
            .bytes()
            .all(|byte| byte.is_ascii_alphanumeric() || b"._-".contains(&byte))
}

fn delivery_key(host: &str, user: &str, finding: &Finding, day: u64) -> String {
    // The mailbox atomically deduplicates sends with the same UUID, including concurrent runs.
    let mut hash = Sha256::new();
    for part in [
        "zeo-host-audit-v1",
        host,
        user,
        finding.rule,
        finding.code,
        &finding.path,
    ] {
        hash.update(part.as_bytes());
        hash.update([0]);
    }
    hash.update(day.to_be_bytes());
    let mut key: [u8; 16] = hash.finalize()[..16].try_into().unwrap();
    key[6] = (key[6] & 0x0f) | 0x80;
    key[8] = (key[8] & 0x3f) | 0x80;
    let hex: String = key.iter().map(|byte| format!("{byte:02x}")).collect();
    format!(
        "{}-{}-{}-{}-{}",
        &hex[..8],
        &hex[8..12],
        &hex[12..16],
        &hex[16..20],
        &hex[20..]
    )
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::{fs, os::unix::fs::PermissionsExt};

    #[test]
    fn daily_keys_retry_through_the_client_and_route_by_owner() {
        let fixture = crate::audit::Fixture::new();
        let client = fixture.0.join("oai");
        fs::write(
            &client,
            r#"#!/bin/sh
set -eu
case "$1 $2 $3" in '--seat audit-seat send') ;; *) exit 2 ;; esac
base=${0%/*}
[ ! -e "$base/fail" ] || exit 3
record="$base/$7"
envelope=$(printf '%s\n%s\n%s' "$4" "$5" "$6")
if [ -f "$record" ]; then
    [ "$(cat "$record")" = "$envelope" ]
else
    printf '%s' "$envelope" > "$record"
fi
"#,
        )
        .unwrap();
        fs::set_permissions(&client, fs::Permissions::from_mode(0o700)).unwrap();
        let owners = fixture.0.join("owners.json");
        fs::write(&owners, r#"{"helper":"helper-maintainer"}"#).unwrap();
        let mailbox = Mailbox::new(client, "audit-seat".into(), &owners).unwrap();
        let mut finding = Finding {
            rule: "A1",
            code: "new_executable",
            path: "/private/tmp/helper".into(),
            tool: "helper".into(),
            since: 1,
            deleted: false,
        };
        let key = delivery_key("host", "user", &finding, 1);
        let fault = fixture.0.join("fail");
        fs::write(&fault, "").unwrap();
        assert!(mailbox.send("host", "user", &finding, 1).is_err());
        assert!(!fixture.0.join(&key).exists());
        fs::remove_file(fault).unwrap();
        mailbox.send("host", "user", &finding, 1).unwrap();
        finding.since = 9;
        mailbox.send("host", "user", &finding, 1).unwrap();
        assert!(fs::read_to_string(fixture.0.join(key))
            .unwrap()
            .starts_with("helper-maintainer\n"));

        mailbox.send("host", "user", &finding, 2).unwrap();
        assert!(fixture
            .0
            .join(delivery_key("host", "user", &finding, 2))
            .exists());
        finding.path = "/private/tmp/unknown".into();
        finding.tool.clear();
        mailbox.send("host", "user", &finding, 2).unwrap();
        let fallback = fixture.0.join(delivery_key("host", "user", &finding, 2));
        assert!(fs::read_to_string(fallback)
            .unwrap()
            .starts_with("architect\n"));
    }

    /// Live check against the real OpenAgentInbox client, run only when ZEO_TEST_LIVE_OAI names
    /// it and ZEO_TEST_LIVE_SEAT names the sending seat. Every finding is routed back to that same
    /// seat, so nothing reaches another seat or the Architect fallback. Two sends on one day must
    /// be accepted (the second as a retry); the next day must be accepted under a new key. The
    /// caller then counts the messages in the seat's inbox: two, not three.
    #[test]
    fn live_client_accepts_retries_and_next_day() {
        let (Some(client), Some(seat)) = (
            std::env::var_os("ZEO_TEST_LIVE_OAI"),
            std::env::var("ZEO_TEST_LIVE_SEAT").ok(),
        ) else {
            return;
        };
        let fixture = crate::audit::Fixture::new();
        let owners = fixture.0.join("owners.json");
        fs::write(&owners, format!(r#"{{"zeo-live-check":"{seat}"}}"#)).unwrap();
        let mailbox = Mailbox::new(client.into(), seat, &owners).unwrap();
        let path = std::env::var("ZEO_TEST_LIVE_PATH").unwrap_or_else(|_| "/zeo-live-check".into());
        let finding = Finding {
            rule: "A1",
            code: "new_executable",
            path,
            tool: "zeo-live-check".into(),
            since: 1,
            deleted: false,
        };
        let day = 30_000;
        mailbox
            .send("live-check", "fixture", &finding, day)
            .unwrap();
        mailbox
            .send("live-check", "fixture", &finding, day)
            .unwrap();
        mailbox
            .send("live-check", "fixture", &finding, day + 1)
            .unwrap();
    }
}
