package delivery

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
)

// Installed locally by the Operator or an explicitly delegated Principal, never
// by the runtime socket or a transaction caller. Same-UID file access is trusted;
// this is durable delegated authority, not a sandbox or an identity assertion.
type DeliveryPolicy struct {
	CIPolicyAdmission   *runtimecutover.PinnedFile `json:"ci_policy_admission,omitempty"`
	ID                  string                     `json:"id"`
	Repository          string                     `json:"repository"`
	RepositoryPath      string                     `json:"repository_path"`
	BaseBranch          string                     `json:"base_branch"`
	AuthorLogins        []string                   `json:"author_logins"`
	ReviewerLogins      []string                   `json:"reviewer_logins"`
	BranchPrefixes      []string                   `json:"branch_prefixes"`
	Paths               []string                   `json:"paths"`
	Identity            AppIdentity                `json:"identity"`
	KeychainService     string                     `json:"keychain_service"`
	KeychainAccount     string                     `json:"keychain_account"`
	RulesetID           int64                      `json:"ruleset_id"`
	RequiredChecks      []string                   `json:"required_checks"`
	CheckPublisherID    int64                      `json:"check_publisher_id"`
	CheckPublishers     map[string]int64           `json:"check_publishers,omitempty"`
	BypassEvidenceScope string                     `json:"bypass_evidence_scope,omitempty"`
	EvidenceURL         string                     `json:"evidence_url"`
	IssuedAt            time.Time                  `json:"issued_at"`
	ExpiresAt           time.Time                  `json:"expires_at"`
}

func authorityName(s string) bool {
	return s != "" && s != "." && s != ".." && !strings.ContainsAny(s, "/\\\x00\n\r")
}
func (p DeliveryPolicy) Validate() error {
	if err := validateCIPolicyAdmissionPin(p.CIPolicyAdmission); err != nil {
		return err
	}
	if p.BypassEvidenceScope != "" && p.BypassEvidenceScope != "delivery_actor" {
		return errors.New("delivery.bypass_scope_invalid")
	}
	if !authorityName(p.ID) || len(strings.Split(p.Repository, "/")) != 2 || !filepath.IsAbs(p.RepositoryPath) || !authorityName(p.BaseBranch) || len(p.AuthorLogins) == 0 || len(p.ReviewerLogins) == 0 || len(p.BranchPrefixes) == 0 || len(p.Paths) == 0 || p.Identity.Validate() != nil || p.Identity.APIBaseURL != "https://api.github.com" || p.KeychainService == "" || p.KeychainAccount == "" || p.RulesetID <= 0 || len(p.RequiredChecks) == 0 || p.CheckPublisherID <= 0 || p.EvidenceURL == "" || p.IssuedAt.IsZero() || !p.ExpiresAt.After(p.IssuedAt) {
		return errors.New("delivery.policy_invalid")
	}
	if err := validateCheckPublishers(p.RequiredChecks, p.CheckPublisherID, p.CheckPublishers); err != nil {
		return err
	}
	for _, part := range strings.Split(p.Repository, "/") {
		if !authorityName(part) {
			return errors.New("delivery.repository_invalid")
		}
	}
	if p.governancePolicy().Validate() != nil {
		return errors.New("delivery.governance_policy_invalid")
	}
	for _, path := range p.Paths {
		if !validDeliveryPathPattern(path) {
			return errors.New("delivery.path_scope_invalid")
		}
	}
	return nil
}
func validDeliveryPathPattern(p string) bool {
	if p == "**" {
		return true
	}
	raw := strings.TrimSuffix(p, "/**")
	return raw != "" && !filepath.IsAbs(raw) && filepath.ToSlash(filepath.Clean(raw)) == raw && raw != ".." && !strings.HasPrefix(raw, "../") && !strings.ContainsAny(raw, "*?\\\x00\n\r")
}
func deliveryPathAllowed(patterns []string, path string) bool {
	if !validDeliveryPathPattern(path) || strings.Contains(path, "*") {
		return false
	}
	for _, p := range patterns {
		if p == "**" || p == path || strings.HasSuffix(p, "/**") && strings.HasPrefix(path, strings.TrimSuffix(p, "**")) {
			return true
		}
	}
	return false
}

type DeliveryAuthorityStore struct {
	Root string
	Now  func() time.Time
}

func (s DeliveryAuthorityStore) now() time.Time {
	if s.Now != nil {
		return s.Now().UTC()
	}
	return time.Now().UTC()
}
func (s DeliveryAuthorityStore) path(parts ...string) string {
	return filepath.Join(append([]string{s.Root, "delivery-authority"}, parts...)...)
}
func (s DeliveryAuthorityStore) Install(p DeliveryPolicy) error {
	if err := p.Validate(); err != nil {
		return err
	}
	if p.IssuedAt.After(s.now()) || !p.ExpiresAt.After(s.now()) {
		return errors.New("delivery.policy_expired")
	}
	return queueJSON(s.path("policies", p.ID+".json"), p, true)
}
func (s DeliveryAuthorityStore) Policy(id string) (DeliveryPolicy, error) {
	var p DeliveryPolicy
	if !authorityName(id) {
		return p, errors.New("delivery.policy_invalid")
	}
	if _, err := os.Stat(s.path("revocations", id+".json")); err == nil {
		return p, errors.New("delivery.policy_revoked")
	} else if !errors.Is(err, os.ErrNotExist) {
		return p, err
	}
	if err := readEffectJSON(s.path("policies", id+".json"), &p); err != nil {
		return p, errors.New("delivery.policy_unavailable")
	}
	if p.ID != id || p.Validate() != nil {
		return p, errors.New("delivery.policy_invalid")
	}
	if p.IssuedAt.After(s.now()) || !p.ExpiresAt.After(s.now()) {
		return p, errors.New("delivery.policy_expired")
	}
	return p, nil
}
func (s DeliveryAuthorityStore) Revoke(id string) error {
	if !authorityName(id) {
		return errors.New("delivery.policy_invalid")
	}
	return queueJSON(s.path("revocations", id+".json"), map[string]string{"id": id, "state": "REVOKED"}, true)
}
func (s DeliveryAuthorityStore) PolicyIDs() ([]string, error) {
	entries, err := os.ReadDir(s.path("policies"))
	if errors.Is(err, os.ErrNotExist) {
		return []string{}, nil
	}
	if err != nil {
		return nil, err
	}
	ids := []string{}
	for _, entry := range entries {
		if strings.HasSuffix(entry.Name(), ".json") {
			ids = append(ids, strings.TrimSuffix(entry.Name(), ".json"))
		}
	}
	return ids, nil
}
func (s DeliveryAuthorityStore) Policies() ([]DeliveryPolicy, error) {
	ids, err := s.PolicyIDs()
	if err != nil {
		return nil, err
	}
	out := []DeliveryPolicy{}
	for _, id := range ids {
		p, err := s.Policy(id)
		if err == nil {
			out = append(out, p)
		} else if err.Error() != "delivery.policy_revoked" && err.Error() != "delivery.policy_expired" {
			// An incomplete inventory cannot select a different publisher silently.
			return nil, errors.New("delivery.policy_inventory_unreadable")
		}
	}
	return out, nil
}

type DeliveryReleaseRecord struct {
	PolicyID               string              `json:"policy_id"`
	TransactionDigest      string              `json:"transaction_digest"`
	AuthorizationReceiptID string              `json:"authorization_receipt_id"`
	IssuedAt               time.Time           `json:"issued_at"`
	Transaction            DeliveryTransaction `json:"transaction"`
}

func transactionDigest(t DeliveryTransaction) string {
	b, _ := json.Marshal(t)
	h := sha256.Sum256(b)
	return hex.EncodeToString(h[:])
}
func (s DeliveryAuthorityStore) Authorize(policyID string, t DeliveryTransaction) (DeliveryReleaseRecord, error) {
	p, err := s.Policy(policyID)
	if err != nil {
		return DeliveryReleaseRecord{}, err
	}
	if err := s.covers(p, t); err != nil {
		return DeliveryReleaseRecord{}, err
	}
	r := DeliveryReleaseRecord{PolicyID: policyID, TransactionDigest: transactionDigest(t), AuthorizationReceiptID: t.Authorization.MergeReceipt.ReceiptID, IssuedAt: s.now(), Transaction: t}
	path := s.path("releases", r.TransactionDigest+".json")
	var old DeliveryReleaseRecord
	if err := readEffectJSON(path, &old); err == nil {
		if old.PolicyID != r.PolicyID || old.TransactionDigest != r.TransactionDigest {
			return r, errors.New("delivery.release_conflict")
		}
		return old, nil
	} else if !errors.Is(err, os.ErrNotExist) {
		return r, err
	}
	return r, queueJSON(path, r, true)
}
func (s DeliveryAuthorityStore) covers(p DeliveryPolicy, t DeliveryTransaction) error {
	if err := t.Validate(); err != nil {
		return err
	}
	if t.RuntimeRoot != s.Root || t.GovernanceRoot != filepath.Join(s.Root, "governance") || t.RepositoryPath != p.RepositoryPath || t.Merge.Repository != p.Repository || t.Merge.BaseBranch != p.BaseBranch || t.Identity != p.Identity || t.KeychainService != p.KeychainService || t.KeychainAccount != p.KeychainAccount || t.RequiredCheckPublisherID != p.CheckPublisherID || !samePublishers(t.RequiredCheckPublishers, p.CheckPublishers) || !sameStringSet(t.RequiredCheckNames, p.RequiredChecks) {
		return errors.New("delivery.policy_binding_mismatch")
	}
	if !containsString(p.AuthorLogins, t.Authorization.Session.Author.GitHubLogin) || !containsString(p.ReviewerLogins, t.Authorization.Session.Reviewer.GitHubLogin) {
		return errors.New("delivery.policy_actor_mismatch")
	}
	allowed := false
	for _, prefix := range p.BranchPrefixes {
		if strings.HasPrefix(t.Authorization.Session.Branch, prefix) {
			allowed = true
		}
	}
	if !allowed {
		return errors.New("delivery.policy_branch_mismatch")
	}
	for _, path := range t.Lease.Paths {
		if !deliveryPathAllowed(p.Paths, path) {
			return errors.New("delivery.policy_path_mismatch")
		}
	}
	if t.Release.Consumed || t.Release.IssuedAt.After(s.now()) || !t.Release.ExpiresAt.After(s.now()) || t.Release.ExpiresAt.After(p.ExpiresAt) || !t.Lease.ExpiresAt.After(s.now()) || t.Lease.ExpiresAt.After(p.ExpiresAt) {
		return errors.New("delivery.release_expired")
	}
	return nil
}
func containsString(values []string, want string) bool {
	for _, v := range values {
		if v == want {
			return true
		}
	}
	return false
}
func (s DeliveryAuthorityStore) Validate(t DeliveryTransaction) error {
	var r DeliveryReleaseRecord
	id := transactionDigest(t)
	if err := readEffectJSON(s.path("releases", id+".json"), &r); err != nil {
		return errors.New("delivery_authority_unavailable")
	}
	if r.TransactionDigest != id || transactionDigest(r.Transaction) != id || r.AuthorizationReceiptID != t.Authorization.MergeReceipt.ReceiptID {
		return errors.New("delivery.release_corrupt")
	}
	p, err := s.Policy(r.PolicyID)
	if err != nil {
		return err
	}
	return s.covers(p, t)
}

// Claim is permanent and keyed by authorization, not a caller's consumed bit.
// The exact transaction may resume; a second transaction cannot reuse release.
func (s DeliveryAuthorityStore) Claim(t DeliveryTransaction) error {
	if err := s.Validate(t); err != nil {
		return err
	}
	return queueJSON(s.path("consumed", t.Authorization.MergeReceipt.ReceiptID+".json"), map[string]string{"transaction_digest": transactionDigest(t)}, true)
}
func (s DeliveryAuthorityStore) Execute(ctx context.Context, t DeliveryTransaction) (map[string]any, error) {
	if err := t.Validate(); err != nil {
		return nil, err
	}
	if t.RuntimeRoot != s.Root {
		return nil, errors.New("delivery.queue_runtime_root_mismatch")
	}
	// Historical submitted effects reconcile without minting fresh authority. A
	// revoked/expired policy can prevent new effects but cannot erase old ones.
	id := t.Authorization.MergeReceipt.ReceiptID + "-" + t.Prepare.Receipt.ReceiptID
	effect, err := (DeliveryEffectStore{Root: s.Root}).Status(id)
	recovering := err == nil && (effect.State == EffectSubmissionUncertain || effect.State == EffectMergeObserved)
	if recovering {
		var claim map[string]string
		if readEffectJSON(s.path("consumed", t.Authorization.MergeReceipt.ReceiptID+".json"), &claim) != nil || claim["transaction_digest"] != transactionDigest(t) {
			return nil, errors.New("delivery.recovery_authority_missing")
		}
	} else if err := s.Claim(t); err != nil {
		return nil, err
	}
	p, err := s.PolicyForTransaction(t)
	if err != nil && !recovering {
		return nil, err
	}
	return executeTransaction(ctx, t, &p)
}

func (s DeliveryAuthorityStore) PolicyForTransaction(t DeliveryTransaction) (DeliveryPolicy, error) {
	var r DeliveryReleaseRecord
	if err := readEffectJSON(s.path("releases", transactionDigest(t)+".json"), &r); err != nil {
		return DeliveryPolicy{}, err
	}
	return s.Policy(r.PolicyID)
}
