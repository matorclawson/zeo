# Pomar development controller caller

The caller uses Pomar PR51's public `pomar.controller/v1` contract, pinned to
Codex app-server 0.160.0. It runs from `PomarDriver.Poll` for the existing durable
message lifecycle command. It inspects the owner-private broker socket and binds
each request to the retained environment, session, workspace, scope, incarnation,
task operation and input digest, native thread and native turn. Historical and
other-operation requests never become new organizational actions.

The configured capabilities use closed JSON strings as their `data`:

| Capability | Data |
| --- | --- |
| `inbox` | `{}` |
| `ack` | `{"post_id":"the-command-post"}` |
| `answer` | `{"post_id":"the-command-post","operation_id":"stable-answer-id","body":"answer text"}` |

Only the current command's post may be acknowledged or answered. Recipient,
organization, independent message/lifecycle generations and the authenticated
gateway route come from retained owner configuration. Extra fields, duplicate
keys, other posts, unsupported capabilities and changed effect payloads refuse.
The tool's answer is application data and does not grant execution authority.

Protected startup may install `Coordinator.PomarControllerGateway`, implementing
`lifecycle.PomarMessageGateway`. There is deliberately no socket method or actor
parameter that installs this transport. `Execute` must call the existing fixed,
authenticated message gateway and enforce its independent generation fences.
`Inspect` must establish the original post/answer effect and exact result; lack
of evidence returns `established=false`, never permission to execute again.
The transport must return bounded text and distinguish a definitive gateway
refusal from a transport error. It must not issue a session, borrow a recipient's
token from the runtime store or bypass the protected gateway peer boundary.

The implementation has no default authenticated transport. The protected host
packet and actual admitted development records remain prerequisites for a live
owner-installed route. The source fixture supplies its own explicit transport
and exercises the real operator gateway and relay stores; it does not prove
restricted SSH enrollment or Linux VM delivery.

`Coordinator.PomarGatewayWithTransport` supplies the concrete adapter around an
explicit owner-installed authenticated gateway call. It builds only the existing
inbox/ack/answer requests; the transport supplies its separately retained session
credential. Its read-only inspector uses the existing named local relay journal:
the original post, generation, answer operation, body digest and reply post must
agree. It never sends another gateway write to recover a lost answer response.
A missing result, refusal or lost inbox snapshot remains unresolved. No new
gateway verb, recipient token derivation or credential-store read is introduced.

`lifecycle/pomar-controller/effects` retains an immutable organizational effect
intent, pre-execution dispatch marker and established result. Its identity uses
organization, endpoint, lifecycle generation, independent message generation,
seat, post, capability and answer operation ID. A second native call for the
same effect receives the retained result; a changed body conflicts. A dispatch
marker without a result can invoke only `Inspect`, even after reopening.

`lifecycle/pomar-controller/requests` separately retains the original native
request, prepared reply, pre-POST dispatch marker and immutable broker
observations. Once a reply POST may have started, subsequent polls only inspect.
A pending snapshot does not prove that an earlier POST cannot still commit.
Written, dispatching and uncertain native replies never acknowledge a message
or authorize repeating a gateway effect. Another independent request can still
progress while one effect or native reply is unresolved.

This is source implementation under the Operator-authorized recovery takeover.
It is not runtime admission, provider activation, workspace revocation, release
acceptance, signing, installation or deployment. A live demonstration still
requires Pomar's supported tool-enabled Linux thread, the protected route and
the actual canonical development records. Preserve the completed zeocore thread.

## Explicit development startup

`daemon run --pomar-development-socket /absolute/pomar.sock
--pomar-controller-config /absolute/private/controller.json
--pomar-controller-config-sha256 <reviewed-sha256>` now installs the transport in
the actual runtime composition. The existing operator socket configuration must
select a distinct gateway user and `--gateway-message-only`. These options are
run-only: they do not install/start a service or enroll a recipient.

The private, independently pinned `zeo.pomar-controller-startup/v1` document has
these closed fields:

- `schema`, `pomar_socket`, and `association` (the existing
  `PomarDevelopmentBinding` endpoint plus exact retained binding);
- `capabilities`, a nonempty subset of `inbox`, `ack`, `answer`;
- `gateway`: `ssh` and `known_hosts` file references (`path`, `sha256`), explicit
  `identity_file`, `user`, `port`, and `credential` file reference.

The configured socket must equal the supplied Pomar socket; the SSH username's
actual local UID must match the message-only operator socket's gateway UID.
Paths must be absolute, canonical, owned/safely permissioned and without SSH
path expansion characters. The private key is checked by metadata only; SSH
uses only that explicit file in place. A separate owner-provided private
`zeo.pomar-message-credential/v1` document contains `schema`, `organization`,
`seat`, `generation`, `token`, bound to the selected independent message
generation. It is never derived from runtime session secrets. Do not put these
private documents, their contents or private-key bytes in source, prompts or
public receipts.

Startup refuses incomplete/ambiguous documents, mismatched pins, unsafe
references, another socket/user, unsupported capabilities and already recorded
conflicting endpoint/binding/message-generation data before recovery dispatch.
Missing canonical enrollment is not silently created: configuration pins a
permitted route but grants no live authority. The existing canonical binding,
lease, active endpoint, controller custody and independent message-generation
checks still govern every provider/gateway action. A disconnected matching
association can reconnect through the existing registration mechanism; retired
or conflicting associations cannot acquire authority from the configuration.

The transport invokes the pinned SSH binary against the fixed loopback host
`127.0.0.1`, using the configured gateway port/user and pinned known-hosts file.
It uses no shell, agent, ambient SSH configuration, keychain, forwarding or
interactive/password authentication. Only the existing parsed inbox/ack/answer
command is sent; its credential JSON and body travel on stdin. Response sizes
and time are bounded, and executable/known-host/credential references are
rechecked at use. A code-only remote exit-3 refusal is a recorded refusal;
transport loss, malformed/oversized output and other exits stay uncertain.
Existing durable dispatch markers and original-effect inspection prevent a
second gateway write after a lost response. No session-start/end or Operator
action is enabled by this transport.

Preparing this configuration is separate from Rod adopting exact protected
host bytes and actual supported enrollment. The new source tests use synthetic
private references and a controlled SSH execution boundary with the real
fixture gateway/relay; they do not prove SSH enrollment or Linux activation.
