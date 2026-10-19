// Package lane is the council's PR review lane under RULING-467 amendment 3 r15: it turns signed verdicts on one PR
// head into a disposition and, for an approval, an approval receipt in the merge register and a council/approve
// status posted as the approver App (plan review-lane-service-v1 §2).
//
// Every check here is one the merger also makes, or one only the council can make. The merger re-checks everything
// before it merges, so a gap here is caught there; the lane refuses early so that a bad approval is never posted.
package lane

import (
	"context"
	"crypto/ed25519"
	"encoding/base64"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"time"

	"github.com/rodriveracom/zeocouncil/internal/ghapi"
	"github.com/rodriveracom/zeocouncil/internal/journal"
	"github.com/rodriveracom/zeocouncil/internal/register"
	"github.com/rodriveracom/zeocouncil/internal/verdict"
)

// Context is the status the merger accepts, and only from the approver App's bot user (r15 §2 item 2).
const Context = "council/approve"

// SingleVoiceInterim marks a receipt for a sensitive PR that the delegate approved alone, before attested adviser
// sessions exist (the Architect's ruling on finding 3 of the review of PR 3).
const SingleVoiceInterim = "single-voice-interim"

// Phases of r15: during the interim the Architect's verdicts approve as the council's delegate; once the lane is
// recorded live (r15 §5 item 5), they are refused.
const (
	PhaseInterim = "interim"
	PhaseLive    = "live"
)

// clockSkew is how far in the future a verdict's issued_at may be.
const clockSkew = 5 * time.Minute

// Config is the lane's policy. It comes from a file no seat can write.
type Config struct {
	Phase            string
	AttestedAdvisers bool                // Phase 2: a sensitive PR needs two distinct voices, the delegate one of them
	ForkOwner        string              // the fork every head must live on: matorclawson
	Seats            map[string][]string // golden repo -> seat prefixes allowed for it (actors.yaml)
	RepoIDs          map[string]int64    // golden repo -> its pinned GitHub id; precheck reads GitHub only for these
	ArchitectSeat    string              // the Architect's branch prefix
	ArchitectLogins  []string            // GitHub logins that attribute a commit to the Architect
	ApproverUserID   int64               // the approver App's bot user, the only creator whose status counts
	Trusted          []verdict.Key
	Sensitive        []string      // security-relevant or reserved path patterns (matchPath)
	ProvenanceExempt []string      // repository patterns reviewed on content, hashes and CI only, with no fork rule
	MaxVerdictAge    time.Duration // a verdict older than this is refused
}

// Refusal is a check that failed. Code is stable, for the journal and for tests.
type Refusal struct {
	Code   string `json:"code"`
	Detail string `json:"detail"`
}

func (r *Refusal) Error() string { return "refused " + r.Code + ": " + r.Detail }

func refuse(code, format string, a ...any) *Refusal {
	return &Refusal{Code: code, Detail: fmt.Sprintf(format, a...)}
}

// Dispositions.
const (
	Approved = "approved"
	Held     = "held"
)

// Result is what one pass decided and did.
type Result struct {
	Disposition    string   `json:"disposition"`
	Receipt        string   `json:"receipt,omitempty"`
	Note           string   `json:"note,omitempty"`
	RegisterWrote  bool     `json:"register_wrote"`
	StatusPosted   bool     `json:"status_posted"`
	Voices         []string `json:"voices"` // the identities that approved
	RequiredVoices int      `json:"required_voices"`
}

// Lane holds the lane's dependencies.
type Lane struct {
	J        *journal.Journal
	Register register.Register
	Reader   ghapi.Reader
	Statuses ghapi.Statuses
	Cfg      Config
	Now      func() time.Time
	// Logf, when set, receives what the lane notes without failing: a register row whose repository GitHub now names
	// differently (a rename).
	Logf func(format string, args ...any)

	renamedMu sync.Mutex
	renamed   []string // what the last sweep found under a name GitHub no longer uses: "old#pr -> new"
}

// Renamed lists the ready rows the last sweep found under a repository name GitHub no longer uses, as
// "old#pr -> new". Before a later lane change drops a repository's old name, this must be empty for it: a row under a
// name the config no longer serves is never swept (the Architect's independent review of #24, P3).
func (l *Lane) Renamed() []string {
	l.renamedMu.Lock()
	defer l.renamedMu.Unlock()
	return append([]string(nil), l.renamed...)
}

// receiptRepoID is the repository id an approval receipt (apr1-<repo id>-<pr>-<head>) names.
func receiptRepoID(receipt string) (int64, bool) {
	parts := strings.SplitN(receipt, "-", 4)
	if len(parts) != 4 || parts[0] != "apr1" {
		return 0, false
	}
	id, err := strconv.ParseInt(parts[1], 10, 64)
	return id, err == nil && id > 0
}

// ConsultationID names the review consultation for one head.
func ConsultationID(repo string, pr int, head string) string {
	return fmt.Sprintf("review:%s#%d@%s", repo, pr, head)
}

// PacketData is what the packet_frozen step records.
type PacketData struct {
	PacketDigest string `json:"packet_digest"`
}

// Summoned is one adviser the advisers_summoned step records.
type Summoned struct {
	Identity string `json:"identity"`
	Session  string `json:"session"`
}

// SummonedData is what the advisers_summoned step records.
type SummonedData struct {
	Advisers []Summoned `json:"advisers"`
}

// Decide takes the verdicts on one head and acts on them. It approves only when every check holds; any verdict
// other than an approval, from any voice, holds the PR and records why.
func (l *Lane) Decide(ctx context.Context, envs []verdict.Envelope) (Result, error) {
	unlock, err := l.lock()
	if err != nil {
		return Result{}, err
	}
	defer unlock()
	if err := l.checkConfig(); err != nil {
		return Result{}, err
	}
	vs, err := l.verify(envs)
	if err != nil {
		return Result{}, err
	}
	v0 := vs[0].v
	cid := ConsultationID(v0.Repo, v0.PR, v0.Head)

	res, err := l.decide(ctx, vs, cid)
	var ref *Refusal
	if errors.As(err, &ref) {
		l.journalRefusal(v0, cid, ref)
	}
	return res, err
}

type signed struct {
	v      verdict.Verdict
	key    verdict.Key
	digest string
}

func (l *Lane) now() time.Time {
	if l.Now != nil {
		return l.Now()
	}
	return time.Now()
}

func (l *Lane) checkConfig() error {
	switch {
	case l.Cfg.Phase != PhaseInterim && l.Cfg.Phase != PhaseLive:
		return refuse("config", "phase %q", l.Cfg.Phase)
	case len(l.Cfg.Sensitive) == 0:
		return refuse("config", "no sensitive paths configured; the lane can't tell which PRs need two voices")
	case l.Cfg.MaxVerdictAge <= 0:
		return refuse("config", "no maximum verdict age configured")
	case l.Cfg.ApproverUserID <= 0 || l.Cfg.ForkOwner == "" || l.Cfg.ArchitectSeat == "":
		return refuse("config", "approver user id, fork owner and the Architect's seat are required")
	}
	return ValidateTrusted(l.Cfg.Trusted)
}

// ValidateTrusted refuses a trusted-key list in which a key isn't canonical or one private key appears twice: the same
// public key under two ids or identities would let one signer speak as two voices (re-review of PR 3). Keys are
// compared as decoded bytes under strict base64, since one key can be written several ways in lenient base64
// (non-canonical trailing bits, embedded newlines).
func ValidateTrusted(trusted []verdict.Key) error {
	ids, pubs := map[string]bool{}, map[string]bool{}
	for _, k := range trusted {
		pub, err := base64.StdEncoding.Strict().DecodeString(k.Public)
		if err != nil || len(pub) != ed25519.PublicKeySize || len(k.Public) != 44 {
			return refuse("config", "trusted key %q is not a canonical 44-character ed25519 public key", k.ID)
		}
		if ids[k.ID] || pubs[string(pub)] {
			return refuse("config", "trusted key %q repeats an id or a public key", k.ID)
		}
		ids[k.ID], pubs[string(pub)] = true, true
	}
	return nil
}

func (l *Lane) verify(envs []verdict.Envelope) ([]signed, error) {
	if len(envs) == 0 {
		return nil, refuse("no_verdict", "no verdicts")
	}
	var out []signed
	now := l.now()
	for _, env := range envs {
		v, k, err := verdict.Verify(env, l.Cfg.Trusted)
		if err != nil {
			return nil, &Refusal{Code: "signature", Detail: err.Error()}
		}
		issued, _ := time.Parse(time.RFC3339, v.IssuedAt) // Verify has validated it
		if issued.After(now.Add(clockSkew)) {
			return nil, refuse("future_verdict", "%s issued at %s, in the future", k.ID, v.IssuedAt)
		}
		if now.Sub(issued) > l.Cfg.MaxVerdictAge {
			return nil, refuse("stale_verdict", "%s issued at %s, older than %s", k.ID, v.IssuedAt, l.Cfg.MaxVerdictAge)
		}
		out = append(out, signed{v: v, key: k, digest: env.Digest()})
	}
	a := out[0].v
	for _, s := range out[1:] {
		b := s.v
		if a.Repo != b.Repo || a.RepoID != b.RepoID || a.PR != b.PR || a.Head != b.Head || a.BaseRef != b.BaseRef {
			return nil, refuse("mixed_verdicts", "verdicts name different PRs, heads or bases")
		}
	}
	return out, nil
}

func (l *Lane) decide(ctx context.Context, vs []signed, cid string) (Result, error) {
	v0 := vs[0].v
	delegate := false
	for _, s := range vs {
		if s.v.Reviewer.Role == verdict.RoleDelegate {
			if l.Cfg.Phase != PhaseInterim {
				return Result{}, refuse("delegate_after_live", "the lane is live; the delegate's verdicts are refused")
			}
			delegate = true
		}
	}

	evs, err := l.J.Events(cid)
	if err != nil {
		return Result{}, err
	}
	for _, e := range evs {
		if e.Kind == journal.KindApproval && e.Action == journal.Withdrawn {
			// A journaled withdrawal is completed before anything else, so an interrupted one (a failed status
			// post or register write) finishes on the next pass (zeo-rt's review, C5).
			w, err := l.completeWithdrawal(ctx, e)
			if err != nil {
				return Result{}, err
			}
			for _, s := range vs {
				if s.v.Verdict == verdict.RequestChanges {
					return Result{Disposition: Held, RegisterWrote: w.wrote, StatusPosted: w.posted}, nil
				}
			}
			return Result{}, refuse("withdrawn", "the approval of %s was withdrawn; a withdrawn head is terminal",
				v0.Head)
		}
	}
	if posted, ok := lastPosted(evs); ok {
		// A signed request for changes on an approved head is a veto, whatever state its consultation is in: it
		// withdraws the approval (zeo-rt's review of PR 3, C1).
		for _, s := range vs {
			if s.v.Verdict == verdict.RequestChanges {
				// The veto names its repository by id, and that id scopes the failure status's token. The approval it
				// withdraws carries the true id in its receipt, so a veto naming another id is refused before
				// anything is written: otherwise the register would say withdrawn while the live council/approve
				// stayed success (the Architect's independent review of #26, P1).
				if id, ok := receiptRepoID(posted.Receipt); !ok || id != v0.RepoID {
					return Result{}, refuse("repo_id", "the veto names repository id %d; the approval it withdraws is %s",
						v0.RepoID, posted.Receipt)
				}
				reason := "changes requested by " + s.v.Reviewer.Identity + " after approval"
				w, err := l.withdraw(ctx, v0.Repo, v0.RepoID, v0.PR, v0.Head, reason)
				if err != nil {
					return Result{}, err
				}
				// The answer says what the withdrawal wrote and posted: it read as "nothing written" before, though
				// the register's withdrawn line and the failure status had both landed (zeocore#121, 2026-10-13).
				return Result{Disposition: Held, Receipt: posted.Receipt, RegisterWrote: w.wrote,
					StatusPosted: w.posted}, nil
			}
		}
		// The very verdicts that approved this head, replayed, return the committed receipt with no further effect,
		// even after the consultation is disposed or closed (C2).
		if sameDigests(posted.Verdicts, digests(vs)) {
			// Still only for the head as it stands now: a replay for a head that has moved is refused like any other.
			pr, err := l.readPR(ctx, v0.Repo, v0.RepoID, v0.PR)
			if err != nil {
				return Result{}, err
			}
			if _, err := l.checkPR(pr, v0); err != nil {
				return Result{}, err
			}
			return Result{Disposition: Approved, Receipt: posted.Receipt, Note: posted.Note, Voices: posted.Voices,
				RequiredVoices: posted.Required}, nil
		}
	}
	state, err := l.J.State(cid)
	if err != nil {
		return Result{}, err
	}
	inConsultation := state != ""
	if inConsultation && state != journal.AdviceReturned && state != journal.Challenged {
		return Result{}, refuse("consultation_state", "consultation %s is %s, not awaiting a disposition", cid, state)
	}
	if !inConsultation && !delegate {
		return Result{}, refuse("no_consultation", "an adviser's verdict needs its consultation, %s", cid)
	}
	if err := checkAgainstConsultation(vs, evs); err != nil {
		return Result{}, err
	}
	// The lane's scope is checked before the first GitHub read: a repository the config lists no seats for costs no
	// API call, and is refused as unlisted_repo even where the App isn't installed (the Architect's review of PR 14).
	if r := l.ruleScope(v0.Repo); r != nil {
		return Result{}, r
	}

	pr, err := l.readPR(ctx, v0.Repo, v0.RepoID, v0.PR)
	if err != nil {
		return Result{}, err
	}
	seat, err := l.checkPR(pr, v0)
	if err != nil {
		return Result{}, err
	}
	sensitive, err := l.sensitive(ctx, pr)
	if err != nil {
		return Result{}, err
	}
	provenance, err := l.provenance(ctx, pr, seat)
	if err != nil {
		return Result{}, err
	}

	required := 1
	if sensitive {
		required = 2
	}
	res := Result{RequiredVoices: required}

	// Any verdict but an approval holds the PR, whoever else approves: a split never merges.
	for _, s := range vs {
		if s.v.Verdict != verdict.Approve {
			res.Disposition = Held
			return res, l.dispose(cid, inConsultation, map[string]any{"disposition": Held,
				"reason": s.v.Verdict + " from " + s.v.Reviewer.Identity, "verdicts": digests(vs)})
		}
	}
	// A voice is an identity. Each key is bound to one identity (verdict.Key), so a key can't speak for another, and
	// two keys for one identity (a rotation) are still one voice.
	voices := map[string]bool{}
	delegateVoice := false
	for _, s := range vs {
		voices[s.key.Identity] = true
		delegateVoice = delegateVoice || s.key.Role == verdict.RoleDelegate
	}
	for k := range voices {
		res.Voices = append(res.Voices, k)
	}
	sort.Strings(res.Voices)
	switch {
	case len(voices) >= required:
	case required == 2 && len(voices) == 1 && delegateVoice && !l.Cfg.AttestedAdvisers:
		// Until attested adviser sessions exist, the delegate alone may approve a sensitive PR, marked as such.
		res.Note = SingleVoiceInterim
	default:
		res.Disposition = Held
		return res, l.dispose(cid, inConsultation, map[string]any{"disposition": Held,
			"reason":   fmt.Sprintf("%d distinct voices, %d required", len(voices), required),
			"verdicts": digests(vs)})
	}

	receipt := register.ReceiptID(pr.RepoID, pr.Number, pr.Head)
	res.Disposition, res.Receipt = Approved, receipt
	data, _ := json.Marshal(map[string]any{"receipt_id": receipt, "verdicts": digests(vs), "voices": res.Voices,
		"note": res.Note, "required": required, "sensitive": sensitive, "provenance": provenance})
	if _, _, err := l.J.Append(journal.Event{Kind: journal.KindApproval, Action: journal.Intent,
		Consultation: cid, Repo: pr.Repo, PR: pr.Number, Head: pr.Head, Actor: "zeocouncil", Data: data,
		SourceKey: "intent:" + receipt}); err != nil {
		return res, err
	}

	ready := register.Event{Repo: pr.Repo, RepoID: pr.RepoID, PR: pr.Number, Head: pr.Head, HeadRef: pr.HeadRef,
		BaseRef: pr.BaseRef, BaseSHA: pr.BaseSHA, Author: seat, After: After(pr.Body), Approver: approvedBy(vs)}
	if res.Note != "" {
		ready.Note = res.Note
	}
	a, err := l.Register.Approve(ready)
	if errors.Is(err, register.ErrTerminal) {
		return res, refuse("withdrawn", "%v", err)
	}
	if err != nil {
		return res, err
	}
	res.RegisterWrote = a.Wrote

	// Re-read the PR just before posting. One that closed, turned draft, moved or was retargeted since the first read
	// gets no success status, and the receipt just written is withdrawn (the Architect's review of PR 6, L3).
	again, err := l.readPR(ctx, pr.Repo, pr.RepoID, pr.Number)
	if err != nil {
		return res, err
	}
	if _, err := l.checkPR(again, v0); err != nil {
		reason := "changed before posting"
		var ref *Refusal
		if errors.As(err, &ref) {
			reason += ": " + ref.Code
		}
		if _, werr := l.withdraw(ctx, pr.Repo, pr.RepoID, pr.Number, pr.Head, reason); werr != nil {
			return Result{}, errors.Join(err, werr)
		}
		return Result{}, err
	}

	cur, found, err := l.Statuses.Latest(ctx, pr.Repo, pr.RepoID, pr.Head, Context)
	if err != nil {
		return res, err
	}
	if !found || cur.State != "success" || cur.Description != receipt || cur.CreatorID != l.Cfg.ApproverUserID {
		if err := l.Statuses.Post(ctx, pr.Repo, pr.RepoID, pr.Head,
			ghapi.Status{State: "success", Context: Context, Description: receipt}); err != nil {
			return res, fmt.Errorf("posting %s (the receipt is written; a retry posts it): %w", Context, err)
		}
		res.StatusPosted = true
	}
	if _, _, err := l.J.Append(journal.Event{Kind: journal.KindApproval, Action: journal.Posted,
		Consultation: cid, Repo: pr.Repo, PR: pr.Number, Head: pr.Head, Actor: "zeocouncil", Data: data,
		SourceKey: "posted:" + receipt}); err != nil {
		return res, err
	}
	return res, l.dispose(cid, inConsultation, map[string]any{"disposition": Approved, "receipt_id": receipt,
		"note": res.Note, "verdicts": digests(vs)})
}

// checkAgainstConsultation holds every elder's verdict to its consultation: the frozen packet's digest, and an
// identity and session the consultation summoned.
func checkAgainstConsultation(vs []signed, evs []journal.Event) error {
	var packet PacketData
	var summoned SummonedData
	for _, e := range evs {
		if e.Kind != journal.KindConsultation {
			continue
		}
		switch e.Action {
		case journal.PacketFrozen:
			json.Unmarshal(e.Data, &packet)
		case journal.AdvisersSummoned:
			var s SummonedData
			json.Unmarshal(e.Data, &s)
			summoned.Advisers = append(summoned.Advisers, s.Advisers...)
		}
	}
	for _, s := range vs {
		r := s.v.Reviewer
		if r.Role != verdict.RoleElder {
			continue
		}
		if packet.PacketDigest == "" || r.PacketDigest != packet.PacketDigest {
			return refuse("packet_digest", "%s reviewed packet %q; the consultation froze %q", r.Identity,
				r.PacketDigest, packet.PacketDigest)
		}
		ok := false
		for _, a := range summoned.Advisers {
			ok = ok || a.Identity == r.Identity && a.Session == r.Session
		}
		if !ok {
			return refuse("not_summoned", "%s in session %s wasn't summoned to this consultation", r.Identity,
				r.Session)
		}
	}
	return nil
}

// readPR reads the live PR. A repository the approver App isn't installed on is a refusal, no_installation, not a
// failure: the submitter learns which repository needs the App instead of getting a server error.
func (l *Lane) readPR(ctx context.Context, repo string, repoID int64, number int) (ghapi.PR, error) {
	pr, err := l.Reader.PR(ctx, repo, repoID, number)
	if errors.Is(err, ghapi.ErrNoInstallation) {
		return ghapi.PR{}, refuse("no_installation", "mator-approver isn't installed on %s; the operator installs it", repo)
	}
	return pr, err
}

// checkPR re-reads the live PR against the verdict and returns the author's seat.
func (l *Lane) checkPR(pr ghapi.PR, v verdict.Verdict) (string, error) {
	switch {
	case pr.Repo != v.Repo || pr.Number != v.PR:
		// The PR read back must be the one the verdict signed, whatever the reader returns (zeo-rt's review, C3).
		return "", refuse("pr_mismatch", "read %s#%d, the verdict signs %s#%d", pr.Repo, pr.Number, v.Repo, v.PR)
	case pr.State != "open":
		return "", refuse("not_open", "%s#%d is %s", pr.Repo, pr.Number, pr.State)
	case pr.Draft:
		return "", refuse("draft", "%s#%d is a draft", pr.Repo, pr.Number)
	case pr.Head != v.Head:
		return "", refuse("head_moved", "live head %s, verdict covers %s", pr.Head, v.Head)
	case pr.BaseRef != v.BaseRef:
		return "", refuse("base_ref", "live base %s, verdict covers %s", pr.BaseRef, v.BaseRef)
	case pr.RepoID != v.RepoID:
		return "", refuse("repo_id", "live repo id %d, verdict names %d", pr.RepoID, v.RepoID)
	}
	// The live base matches the verdict's, and it must be main: a verdict signed for a PR into another branch is refused.
	if r := ruleBase(pr.BaseRef); r != nil {
		return "", r
	}
	// A provenance-exempt repository (DuckTyper's, whose setup is its own under R-9) is reviewed on content, hashes
	// and CI only: its head may live in the repository itself.
	if r := l.ruleFork(pr.Repo, pr.HeadRepo); r != nil {
		return "", r
	}
	seat, r := l.ruleSeat(pr.Repo, pr.HeadRef)
	if r != nil {
		return "", r
	}
	// The title and the body's sow: line are the PR rules zeo pr lint checks too (ZEOCOUNCIL-SOW-003, the Architect's
	// ruling a): intake enforces them through the same functions, after the head's rules.
	if r := ruleTitle(pr.Title); r != nil {
		return "", r
	}
	if r := ruleBodySow(pr.Body); r != nil {
		return "", r
	}
	return seat, nil
}

// sensitive reads the changed files at exactly the verified head, renames included, and fails closed on a partial
// read.
func (l *Lane) sensitive(ctx context.Context, pr ghapi.PR) (bool, error) {
	fl, err := l.Reader.Files(ctx, pr.Repo, pr.RepoID, pr.Number, pr.Head)
	if err != nil {
		return false, err
	}
	if fl.Head != pr.Head {
		return false, refuse("files_head", "files were read at %s, the verified head is %s", fl.Head, pr.Head)
	}
	if !fl.Complete {
		return false, refuse("files_incomplete", "the changed-file list is partial; sensitivity can't be judged")
	}
	for _, f := range fl.Files {
		if l.matches(pr.Repo, f.Path) || f.PreviousPath != "" && l.matches(pr.Repo, f.PreviousPath) {
			return true, nil
		}
	}
	return false, nil
}

// matches reports whether a file in a repository is sensitive. A pattern "owner/name:pattern" applies only to that
// repository, so the lane's and the merger's own enforcement code can be protected without catching every
// repository's internal/.
func (l *Lane) matches(repo, file string) bool {
	for _, p := range l.Cfg.Sensitive {
		if scope, pat, ok := strings.Cut(p, ":"); ok {
			if strings.EqualFold(scope, repo) && matchPath(pat, file) {
				return true
			}
			continue
		}
		if matchPath(p, file) {
			return true
		}
	}
	return false
}

// Provenance is what the lane could and couldn't see about who wrote the PR's commits.
type Provenance struct {
	BranchSeat   string   `json:"branch_seat"`
	CommitLogins []string `json:"commit_logins"`
	Unseen       string   `json:"unseen,omitempty"`
}

// provenance refuses, during the interim, a PR any of whose commits GitHub attributes to the Architect (r15 §2 item
// 8), and records what it can't see: commits pushed with the shared credential carry no seat attribution.
func (l *Lane) provenance(ctx context.Context, pr ghapi.PR, seat string) (Provenance, error) {
	cl, err := l.Reader.Commits(ctx, pr.Repo, pr.RepoID, pr.Number, pr.Head)
	if err != nil {
		return Provenance{}, err
	}
	if cl.Head != pr.Head || !cl.Complete {
		return Provenance{}, refuse("commits_unread", "the commit list wasn't read completely at %s", pr.Head)
	}
	p := Provenance{BranchSeat: seat, CommitLogins: []string{}}
	seen := map[string]bool{}
	for _, c := range cl.Commits {
		for _, login := range []string{c.AuthorLogin, c.CommitterLogin} {
			if login == "" {
				p.Unseen = "a commit carries no GitHub attribution"
				continue
			}
			for _, a := range l.Cfg.ArchitectLogins {
				if strings.EqualFold(login, a) && l.Cfg.Phase == PhaseInterim {
					return p, refuse("architect_own", "commit %s is attributed to %s, the Architect", c.SHA, login)
				}
			}
			if !seen[login] {
				seen[login] = true
				p.CommitLogins = append(p.CommitLogins, login)
			}
		}
	}
	sort.Strings(p.CommitLogins)
	if p.Unseen == "" && len(p.CommitLogins) == 1 && strings.EqualFold(p.CommitLogins[0], l.Cfg.ForkOwner) {
		p.Unseen = "every commit is attributed to the shared credential " + l.Cfg.ForkOwner +
			", so which seat wrote it rests on the branch prefix alone"
	}
	return p, nil
}

// Withdraw takes back an approval of one head: a failing council/approve on it and a withdrawn line in the register.
// The head is terminal from then on.
func (l *Lane) Withdraw(ctx context.Context, repo string, repoID int64, pr int, head, reason string) error {
	unlock, err := l.lock()
	if err != nil {
		return err
	}
	defer unlock()
	_, err = l.withdraw(ctx, repo, repoID, pr, head, reason)
	return err
}

// withdrawal is what completing a withdrawal did this time: whether it wrote the register's withdrawn line and whether
// it posted the failing council/approve. Both are false when an earlier pass had already done them.
type withdrawal struct {
	wrote, posted bool
}

// withdraw does Withdraw's work under a lock its caller already holds. The intent is journaled first, once per head,
// and is durable: if an effect fails, the next Decide, Withdraw or Reconcile completes it (zeo-rt's review, C5).
func (l *Lane) withdraw(ctx context.Context, repo string, repoID int64, pr int, head, reason string) (withdrawal, error) {
	// The repository id rides in the journal data, so completing the withdrawal can scope its status token by it.
	data, _ := json.Marshal(map[string]any{"reason": reason, "repo_id": repoID})
	seq, _, err := l.J.Append(journal.Event{Kind: journal.KindApproval, Action: journal.Withdrawn,
		Consultation: ConsultationID(repo, pr, head), Repo: repo, PR: pr, Head: head, Actor: "zeocouncil",
		Data: data, SourceKey: "withdrawn:" + ConsultationID(repo, pr, head)})
	if err != nil {
		return withdrawal{}, err
	}
	evs, err := l.J.Events(ConsultationID(repo, pr, head))
	if err != nil {
		return withdrawal{}, err
	}
	for _, e := range evs {
		if e.Seq == seq {
			return l.completeWithdrawal(ctx, e)
		}
	}
	return withdrawal{}, fmt.Errorf("withdrawal %d not found in the journal", seq)
}

// completeWithdrawal makes a journaled withdrawal's effects hold, idempotently: the register's last word on the head
// is withdrawn, and the latest council/approve on it is a failure posted by the approver App. The register comes
// first: it is local, and it is what the merger reads (the Architect's review of PR 3, LOW 2).
func (l *Lane) completeWithdrawal(ctx context.Context, e journal.Event) (withdrawal, error) {
	var d struct {
		Reason       string `json:"reason"`
		RegisterOnly bool   `json:"register_only"`
		RepoID       int64  `json:"repo_id"`
	}
	json.Unmarshal(e.Data, &d)
	var w withdrawal
	// The repository id keys the register line and scopes the status token (the Architect's independent reviews of
	// #24, P1 and P2, and of #26, P1). The head's ready line comes first: it was written from a live, checked PR. The id
	// the withdrawal journaled serves only a head that was never ready. Without either, the register still keys the
	// line by name, and the failure status can't be posted.
	repoID, known, err := l.Register.ReadyRepoID(e.Repo, e.PR, e.Head)
	if err != nil {
		return w, err
	}
	if !known && d.RepoID > 0 {
		repoID, known = d.RepoID, true
	}
	wrote, err := l.Register.Withdraw(e.Repo, repoID, e.PR, e.Head, d.Reason)
	if err != nil {
		return w, fmt.Errorf("withdrawal of %s is journaled; writing the register failed, a retry completes it: %w",
			e.Head, err)
	}
	w.wrote = wrote
	// A sweep's withdrawal (issue #20) only corrects the register: its PR is closed, or the approver App can't reach
	// the repository, so a failure status would mark nothing anyone merges, or could not be posted at all.
	if d.RegisterOnly {
		return w, nil
	}
	if !known {
		return w, fmt.Errorf("withdrawal of %s is journaled and in the register; no ready line names its repository id, so "+
			"its failure status can't be posted", e.Head)
	}
	cur, found, err := l.Statuses.Latest(ctx, e.Repo, repoID, e.Head, Context)
	if err != nil {
		return w, err
	}
	if !found || cur.State != "failure" || cur.CreatorID != l.Cfg.ApproverUserID {
		desc := "withdrawn: " + d.Reason
		if len(desc) > 140 {
			desc = desc[:140]
		}
		if err := l.Statuses.Post(ctx, e.Repo, repoID, e.Head,
			ghapi.Status{State: "failure", Context: Context, Description: desc}); err != nil {
			return w, fmt.Errorf("withdrawal of %s is journaled; posting its failure status failed, a retry completes it: %w",
				e.Head, err)
		}
		w.posted = true
	}
	return w, nil
}

// Reconcile completes every journaled withdrawal and merge whose effects may not have landed, then sweeps the
// register (sweep). The service runs it at start and periodically, so an effect interrupted by a crash completes after
// a restart. One failure doesn't stop the rest: every error is returned, joined (the Architect's review of PR 3,
// LOW 3). The replay runs under the lane's lock; the sweep reads GitHub outside it, so a Decide never waits behind a
// sweep's reads (the Architect's review of #21, LOW 5).
func (l *Lane) Reconcile(ctx context.Context) error {
	errs, err := l.replay(ctx)
	if err != nil {
		return err
	}
	errs = append(errs, l.sweep(ctx)...)
	return errors.Join(errs...)
}

// replay completes every journaled withdrawal and merge, under the lane's lock.
func (l *Lane) replay(ctx context.Context) ([]error, error) {
	unlock, err := l.lock()
	if err != nil {
		return nil, err
	}
	defer unlock()
	evs, err := l.J.Events("")
	if err != nil {
		return nil, err
	}
	var errs []error
	for _, e := range evs {
		if e.Kind != journal.KindApproval {
			continue
		}
		switch e.Action {
		case journal.Withdrawn:
			_, err = l.completeWithdrawal(ctx, e)
		case journal.Merged:
			err = l.completeMerged(e)
		default:
			continue
		}
		if err != nil {
			errs = append(errs, err)
		}
	}
	return errs, nil
}

// sweep gives every PR whose register line still says ready, while GitHub says otherwise, the register's true last
// word (issue #20). Without it a merged or closed PR stays ready for ever, and anything that reads the register's
// ready rows (the merger, the rules paste's ready gate) counts it.
//   - a merged PR: merged, with GitHub's own merge commit and head;
//   - a PR closed without merging: withdrawn, register only;
//   - an open PR: untouched;
//   - any read that fails, including an installation lookup that fails or says the App isn't installed: untouched,
//     and returned, so it is visible and retried. A transient failure must never end an open PR's approval;
//   - a repository the lane doesn't serve: untouched and not read. Rules v9 reports such rows as diagnostic and
//     never acts on them (the Architect's ruling on #21, MEDIUM 4);
//   - a renamed repository: the row is matched to GitHub's answer by repository id and PR number, never by name, so
//     a rename is noted (Logf) and the row is swept as usual. The row keeps the name it was written under. While a
//     rename settles, the config lists both names, so rows written under the old one stay served (the Architect's
//     ruling of 2026-10-15: make the lane rename-proof before any repository is renamed).
//
// GitHub is read outside the lane's lock. Each effect is then journaled under the lock, only if the row is still the
// PR's last word, and completed from the journal like a withdrawal. Nothing is inferred: a merge is recorded only from
// GitHub's merged flag and a full merge commit and head.
func (l *Lane) sweep(ctx context.Context) []error {
	// What this pass finds replaces the last pass's list, even when the pass fails early: a stale list must never
	// outlive the pass that would have corrected it (the Architect's independent review of #26, P3).
	var renamed []string
	defer func() {
		l.renamedMu.Lock()
		l.renamed = renamed
		l.renamedMu.Unlock()
	}()
	unlock, err := l.lock()
	if err != nil {
		return []error{fmt.Errorf("sweep: %w", err)}
	}
	last, err := l.Register.Last() // the rows to read, as of one moment under the lock
	unlock()
	if err != nil {
		return []error{fmt.Errorf("sweep: the register is unreadable, nothing swept: %w", err)}
	}
	var rows []register.Event
	for _, e := range last {
		if e.Event == "ready" {
			rows = append(rows, e)
		}
	}
	sort.Slice(rows, func(i, j int) bool {
		if rows[i].Repo != rows[j].Repo {
			return rows[i].Repo < rows[j].Repo
		}
		return rows[i].PR < rows[j].PR
	})
	var errs []error
	for _, row := range rows {
		if _, served := l.Cfg.Seats[row.Repo]; !served {
			continue
		}
		if err := l.sweepRow(ctx, row, &renamed); err != nil {
			errs = append(errs, fmt.Errorf("sweep %s#%d: %w", row.Repo, row.PR, err))
		}
	}
	return errs
}

func (l *Lane) sweepRow(ctx context.Context, row register.Event, renamed *[]string) error {
	p, err := l.Reader.PR(ctx, row.Repo, row.RepoID, row.PR)
	if err != nil {
		return err
	}
	// The repository's id is its identity; its name can change (a rename). A row and an answer with different ids, or
	// about another PR, change nothing and are reported.
	if p.RepoID != row.RepoID || p.Number != row.PR {
		return fmt.Errorf("asked for %s#%d (repository id %d), GitHub answered %s#%d (repository id %d)",
			row.Repo, row.PR, row.RepoID, p.Repo, p.Number, p.RepoID)
	}
	if p.Repo != row.Repo {
		*renamed = append(*renamed, fmt.Sprintf("%s#%d -> %s", row.Repo, row.PR, p.Repo))
	}
	if p.Repo != row.Repo && l.Logf != nil {
		l.Logf("sweep %s#%d: GitHub now names repository %d %s; the register row keeps its name", row.Repo, row.PR,
			row.RepoID, p.Repo)
	}
	var effect func() error
	switch {
	case p.State == "open":
		return nil
	case p.State != "closed":
		return fmt.Errorf("unknown PR state %q", p.State)
	case p.Merged:
		// The register's own check, before anything is journaled: a sha it would refuse must never become a journal
		// event that fails every replay (the Architect's review of #21, LOW 7).
		if !register.FullSHA(p.MergeCommit) || !register.FullSHA(p.Head) {
			return fmt.Errorf("merged, but GitHub gave no full merge commit and head (%q, %q)", p.MergeCommit, p.Head)
		}
		effect = func() error { return l.recordMerged(ctx, row, p) }
	default:
		effect = func() error { return l.sweepWithdraw(ctx, row, "closed-unmerged") }
	}
	unlock, err := l.lock()
	if err != nil {
		return err
	}
	defer unlock()
	// GitHub was read without the lock: act only if the row read is still the PR's last word. If a Decide or Withdraw
	// moved it meanwhile, nothing is written, and the next sweep reads afresh.
	cur, ok, err := l.Register.LastFor(row.Repo, row.RepoID, row.PR)
	if err != nil {
		return err
	}
	if !ok || cur.Event != "ready" || cur.Head != row.Head {
		return nil
	}
	return effect()
}

// sweepWithdraw journals a register-only withdrawal of the ready head, then completes it. Its key is its own: a later
// explicit Withdraw of the same head is a new event that posts its failure status (the Architect's review of #21,
// HIGH 2).
func (l *Lane) sweepWithdraw(ctx context.Context, row register.Event, reason string) error {
	data, _ := json.Marshal(map[string]any{"reason": reason, "register_only": true, "repo_id": row.RepoID})
	cid := ConsultationID(row.Repo, row.PR, row.Head)
	seq, _, err := l.J.Append(journal.Event{Kind: journal.KindApproval, Action: journal.Withdrawn, Consultation: cid,
		Repo: row.Repo, PR: row.PR, Head: row.Head, Actor: "zeocouncil", Data: data, SourceKey: "sweep-withdrawn:" + cid})
	if err != nil {
		return err
	}
	return l.complete(ctx, cid, seq)
}

// recordMerged journals GitHub's answer that the PR merged, then completes it.
func (l *Lane) recordMerged(ctx context.Context, row register.Event, p ghapi.PR) error {
	data, _ := json.Marshal(map[string]any{"merge_commit": p.MergeCommit, "merged_head": p.Head,
		"merged_head_was_ready": p.Head == row.Head, "repo_id": row.RepoID})
	cid := ConsultationID(row.Repo, row.PR, row.Head)
	seq, _, err := l.J.Append(journal.Event{Kind: journal.KindApproval, Action: journal.Merged, Consultation: cid,
		Repo: row.Repo, PR: row.PR, Head: row.Head, Actor: "zeocouncil", Data: data,
		SourceKey: fmt.Sprintf("merged:%s#%d", row.Repo, row.PR)})
	if err != nil {
		return err
	}
	return l.complete(ctx, cid, seq)
}

// complete finds journal event seq of consultation cid and makes its effect hold.
func (l *Lane) complete(ctx context.Context, cid string, seq int64) error {
	evs, err := l.J.Events(cid)
	if err != nil {
		return err
	}
	for _, e := range evs {
		if e.Seq != seq {
			continue
		}
		if e.Action == journal.Merged {
			return l.completeMerged(e)
		}
		_, err := l.completeWithdrawal(ctx, e)
		return err
	}
	return fmt.Errorf("journal event %d not found", seq)
}

// completeMerged makes a journaled merge hold in the register, idempotently.
func (l *Lane) completeMerged(e journal.Event) error {
	var d struct {
		MergeCommit string `json:"merge_commit"`
		MergedHead  string `json:"merged_head"`
		WasReady    bool   `json:"merged_head_was_ready"`
		RepoID      int64  `json:"repo_id"` // 0 for a merge journaled before the id was: the register resolves the name
	}
	if err := json.Unmarshal(e.Data, &d); err != nil {
		return fmt.Errorf("merge of %s#%d is journaled but unreadable: %w", e.Repo, e.PR, err)
	}
	if _, err := l.Register.Merged(e.Repo, d.RepoID, e.PR, d.MergeCommit, d.MergedHead, d.WasReady); err != nil {
		return fmt.Errorf("merge of %s#%d is journaled; writing the register failed, a retry completes it: %w",
			e.Repo, e.PR, err)
	}
	return nil
}

// postedApproval is what the lane recorded when it posted an approval.
type postedApproval struct {
	Receipt  string   `json:"receipt_id"`
	Verdicts []string `json:"verdicts"`
	Voices   []string `json:"voices"`
	Note     string   `json:"note"`
	Required int      `json:"required"`
}

// lastPosted returns the approval the lane last posted for a consultation's head, if any.
func lastPosted(evs []journal.Event) (postedApproval, bool) {
	var p postedApproval
	found := false
	for _, e := range evs {
		if e.Kind == journal.KindApproval && e.Action == journal.Posted {
			var q postedApproval
			if json.Unmarshal(e.Data, &q) == nil && q.Receipt != "" {
				p, found = q, true
			}
		}
	}
	return p, found
}

// sameDigests reports whether two lists hold the same verdict digests, in any order.
func sameDigests(a, b []string) bool {
	if len(a) != len(b) {
		return false
	}
	x, y := append([]string(nil), a...), append([]string(nil), b...)
	sort.Strings(x)
	sort.Strings(y)
	for i := range x {
		if x[i] != y[i] {
			return false
		}
	}
	return true
}

func (l *Lane) dispose(cid string, inConsultation bool, data map[string]any) error {
	if !inConsultation {
		return nil
	}
	b, _ := json.Marshal(data)
	_, err := l.J.Advance(journal.Event{Action: journal.Disposed, Consultation: cid, Actor: "zeocouncil", Data: b})
	return err
}

func (l *Lane) journalRefusal(v verdict.Verdict, cid string, r *Refusal) {
	data, _ := json.Marshal(map[string]string{"code": r.Code, "detail": r.Detail})
	// A refusal that can't be journaled is still returned to the caller; the journal error isn't the news.
	_, _, _ = l.J.Append(journal.Event{Kind: journal.KindApproval, Action: journal.Refused, Consultation: cid,
		Repo: v.Repo, PR: v.PR, Head: v.Head, Actor: "zeocouncil", Data: data})
}

func approvedBy(vs []signed) string {
	var ids []string
	seen := map[string]bool{}
	for _, s := range vs {
		if seen[s.v.Reviewer.Identity] {
			continue
		}
		seen[s.v.Reviewer.Identity] = true
		if s.v.Reviewer.Role == verdict.RoleDelegate {
			ids = append(ids, "delegate:"+s.v.Reviewer.Identity)
			continue
		}
		ids = append(ids, s.v.Reviewer.Identity)
	}
	sort.Strings(ids)
	if len(ids) == 1 && strings.HasPrefix(ids[0], "delegate:") {
		return "council-delegate:" + strings.TrimPrefix(ids[0], "delegate:")
	}
	return "council:" + strings.Join(ids, "+")
}

func digests(vs []signed) []string {
	var out []string
	for _, s := range vs {
		out = append(out, s.digest)
	}
	return out
}

var afterLine = regexp.MustCompile(`(?mi)^After:\s*(.+)$`)
var afterRef = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+#[0-9]+$`)

// After reads the PR body's "After: owner/repo#n, ..." line (plan §3). Entries that aren't a PR reference are
// dropped, so a malformed line can't make the register unreadable.
func After(body string) []string {
	out := []string{}
	for _, m := range afterLine.FindAllStringSubmatch(body, -1) {
		for _, f := range strings.FieldsFunc(m[1], func(r rune) bool { return r == ',' || r == ' ' || r == '\t' }) {
			f = strings.TrimSuffix(strings.TrimSpace(f), ".")
			if afterRef.MatchString(f) {
				out = append(out, f)
			}
		}
	}
	return out
}

// lock serializes every Decide and Withdraw, across processes, on a lock file beside the journal: a withdrawal can't
// interleave with an approval of the same head and leave success posted on a withdrawn head (re-review of PR 3).
func (l *Lane) lock() (func(), error) {
	f, err := os.OpenFile(filepath.Join(filepath.Dir(l.J.Path), "lane.lock"), os.O_RDWR|os.O_CREATE, 0o600)
	if err != nil {
		return nil, err
	}
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX); err != nil {
		f.Close()
		return nil, err
	}
	return func() {
		syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
		f.Close()
	}, nil
}
