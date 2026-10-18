// Package buildadmission accounts ordinary native development resources. It grants
// no remote transport, credential, source-publication or tenant-isolation authority.
package buildadmission

import (
	"encoding/hex"
	"errors"
	"fmt"
	"math"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"
)

type Resources struct {
	CPU    int   `json:"cpu"`
	Memory int64 `json:"memory_bytes"`
	Disk   int64 `json:"scratch_bytes"`
}

func (r Resources) valid() bool { return r.CPU > 0 && r.Memory > 0 && r.Disk > 0 }
func (r Resources) add(b Resources) Resources {
	return Resources{r.CPU + b.CPU, r.Memory + b.Memory, r.Disk + b.Disk}
}
func (r Resources) fits(b Resources) bool {
	return r.CPU <= b.CPU && r.Memory <= b.Memory && r.Disk <= b.Disk
}
func (r Resources) share(b Resources) float64 {
	return math.Max(float64(r.CPU)/float64(b.CPU), math.Max(float64(r.Memory)/float64(b.Memory), float64(r.Disk)/float64(b.Disk)))
}

type Request struct {
	ID          string    `json:"id"`
	Seat        string    `json:"seat"`
	SOW         string    `json:"sow"`
	Resources   Resources `json:"resources"`
	PID         int       `json:"pid"`
	Birth       string    `json:"birth"`
	BirthUTC    bool      `json:"birth_utc,omitempty"`
	CommandHash string    `json:"command_sha256"`
}
type Claim struct {
	Request
	UID        int             `json:"uid"`
	Token      string          `json:"token,omitempty"`
	State      string          `json:"state"`
	Submitted  time.Time       `json:"submitted"`
	Admitted   *time.Time      `json:"admitted,omitempty"`
	Ended      *time.Time      `json:"ended,omitempty"`
	Group      int             `json:"process_group,omitempty"`
	Reason     string          `json:"reason"`
	Result     string          `json:"result,omitempty"`
	HoldReason string          `json:"hold_reason,omitempty"`
	Recovery   *RecoveryRecord `json:"recovery,omitempty"`
}
type Observation struct {
	At                time.Time  `json:"at"`
	Available         bool       `json:"available"`
	Reason            string     `json:"reason,omitempty"`
	Load              float64    `json:"load5"`
	FreeMemoryPercent int        `json:"free_memory_percent"`
	FreeDisk          int64      `json:"free_disk_bytes"`
	Legacy            *Resources `json:"legacy_resources,omitempty"`
	LegacyJob         string     `json:"legacy_job,omitempty"`
	LegacyUnknown     bool       `json:"legacy_unknown"`
}
type Config struct {
	Budget               Resources `json:"budget"`
	MinFreeDisk          int64     `json:"min_free_disk_bytes"`
	MinFreeMemoryPercent int       `json:"min_free_memory_percent"`
	MaxLoad              float64   `json:"max_load5"`
}
type Scheduler struct {
	Config      Config      `json:"config"`
	Claims      []*Claim    `json:"claims"`
	Observation Observation `json:"observation"`
}

func (s *Scheduler) Validate() error {
	if !s.Config.Budget.valid() || s.Config.Budget.CPU > 4096 || s.Config.Budget.Memory > 1<<60 || s.Config.Budget.Disk > 1<<60 || s.Config.MinFreeDisk < 0 || s.Config.MinFreeMemoryPercent < 1 || s.Config.MinFreeMemoryPercent > 100 || s.Config.MaxLoad <= 0 {
		return errors.New("capacity.invalid_config")
	}
	return nil
}
func (s *Scheduler) Find(id string) *Claim {
	for _, c := range s.Claims {
		if c.ID == id {
			return c
		}
	}
	return nil
}

var safeID = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9_.:/-]{0,127}$`)
var safeSeat = regexp.MustCompile(`^[a-z0-9][a-z0-9-]{0,79}$`)

func (s *Scheduler) Submit(r Request, uid int, token string, now time.Time) (*Claim, error) {
	if !safeID.MatchString(r.ID) || !safeSeat.MatchString(r.Seat) || strings.ContainsAny(r.SOW, "\r\n\x00") {
		return nil, errors.New("capacity.invalid_identity_text")
	}
	if _, err := hex.DecodeString(r.CommandHash); err != nil {
		return nil, errors.New("capacity.invalid_command_digest")
	}
	if len(r.ID) < 1 || len(r.ID) > 128 || len(r.Seat) < 1 || len(r.Seat) > 80 || len(r.SOW) < 1 || len(r.SOW) > 256 || r.PID <= 1 || r.Birth == "" || len(r.CommandHash) != 64 || !r.Resources.valid() || !r.Resources.fits(s.Config.Budget) {
		return nil, errors.New("capacity.invalid_request_or_exceeds_budget")
	}
	if c := s.Find(r.ID); c != nil {
		if c.Request != r || c.UID != uid {
			return nil, errors.New("capacity.idempotency_conflict")
		}
		return c, nil
	}
	pending := 0
	for _, existing := range s.Claims {
		if !terminal(existing) {
			pending++
		}
	}
	if pending >= maxPendingClaims {
		return nil, errors.New("capacity.queue_limit")
	}
	c := &Claim{Request: r, UID: uid, Token: token, State: "WAITING", Submitted: now, Reason: "awaiting_capacity_observation"}
	s.Claims = append(s.Claims, c)
	return c, nil
}
func active(c *Claim) bool {
	return c.State == "ADMITTED" || c.State == "RUNNING" || c.State == "UNKNOWN_START"
}
func (s *Scheduler) Schedule(o Observation, now time.Time) {
	s.Observation = o
	used := Resources{}
	seats := map[string]Resources{}
	if o.Legacy != nil {
		used = used.add(*o.Legacy)
	}
	waiting := []*Claim{}
	heads := map[string]*Claim{}
	for _, c := range s.Claims {
		if active(c) {
			used = used.add(c.Resources)
			seats[c.Seat] = seats[c.Seat].add(c.Resources)
		}
		if c.State == "WAITING" {
			waiting = append(waiting, c)
			if head := heads[c.Seat]; head == nil || c.Submitted.Before(head.Submitted) {
				heads[c.Seat] = c
			}
		}
	}
	// Choose the lowest currently allocated dominant share, then arrival age.
	// Re-sort after each grant: one seat cannot drain an idle pool ahead of another.
	for len(waiting) > 0 {
		sort.SliceStable(waiting, func(i, j int) bool {
			a, b := seats[waiting[i].Seat].share(s.Config.Budget), seats[waiting[j].Seat].share(s.Config.Budget)
			if a != b {
				return a < b
			}
			return waiting[i].Submitted.Before(waiting[j].Submitted)
		})
		c := waiting[0]
		waiting = waiting[1:]
		reason := ""
		total := used.add(c.Resources)
		switch {
		case !o.Available:
			reason = "host_observation_unavailable:" + o.Reason
		case o.LegacyUnknown:
			reason = "legacy_demand_unknown"
		case o.FreeMemoryPercent < s.Config.MinFreeMemoryPercent:
			reason = "memory_pressure"
		case o.Load > s.Config.MaxLoad:
			reason = "cpu_pressure"
		case total.CPU > s.Config.Budget.CPU:
			reason = "cpu_budget"
		case total.Memory > s.Config.Budget.Memory:
			reason = "memory_budget"
		case o.FreeDisk < s.Config.MinFreeDisk || total.Disk > o.FreeDisk-s.Config.MinFreeDisk:
			reason = "disk_floor_or_reservation"
		case total.Disk > s.Config.Budget.Disk:
			reason = "scratch_budget"
		}
		if reason != "" {
			c.Reason = reason
			if heads[c.Seat] == c && now.Sub(c.Submitted) >= 2*time.Minute && (reason == "cpu_budget" || reason == "memory_budget" || reason == "scratch_budget" || reason == "disk_floor_or_reservation") {
				for _, other := range waiting {
					other.Reason = "seat_fair_share_aged_request:" + c.Seat + "/" + c.ID
				}
				break
			}
			continue
		}
		c.State = "ADMITTED"
		c.Reason = "resources_available"
		t := now
		c.Admitted = &t
		used = total
		seats[c.Seat] = seats[c.Seat].add(c.Resources)
	}
}
func (s *Scheduler) Start(id, token string, uid, group int) error {
	c := s.Find(id)
	if c == nil || c.Token != token || c.UID != uid || group <= 1 {
		return errors.New("capacity.claim_identity_refused")
	}
	if c.State == "RUNNING" && c.Group == group {
		return nil
	}
	if c.State != "ADMITTED" {
		return fmt.Errorf("capacity.start_refused:%s", c.State)
	}
	c.Group = group
	c.State = "RUNNING"
	c.Reason = "running"
	return nil
}
func (s *Scheduler) End(id, token string, uid int, result string, groupAlive bool, now time.Time) error {
	c := s.Find(id)
	if c == nil || c.Token != token || c.UID != uid {
		return errors.New("capacity.claim_identity_refused")
	}
	if c.HoldReason != "" {
		c.State = "UNKNOWN_START"
		c.Reason = "owner_retained:" + c.HoldReason
		return errors.New("capacity.owner_retained_requires_native_reconciliation")
	}
	if c.State == "DONE" {
		return nil
	}
	if !active(c) {
		return errors.New("capacity.not_active")
	}
	uncertain := result != "start_failed" && result != "pre_exec_start_unknown"
	if strings.HasPrefix(result, "exit:") {
		code, err := strconv.Atoi(strings.TrimPrefix(result, "exit:"))
		uncertain = err != nil || code < 0 || code == 3 || code >= 128
	}
	if uncertain {
		c.HoldReason = "native_exit_unreconciled"
		c.State = "UNKNOWN_START"
		c.Reason = "owner_retained:" + c.HoldReason
		return errors.New("capacity.native_exit_requires_reconciliation")
	}
	if groupAlive {
		c.State = "UNKNOWN_START"
		c.Reason = "descendants_still_alive"
		return errors.New("capacity.descendants_still_alive")
	}
	c.State = "DONE"
	c.Reason = "normal_release"
	c.Result = result
	t := now
	c.Ended = &t
	return nil
}

func (s *Scheduler) Cancel(id, token string, uid int, now time.Time) error {
	c := s.Find(id)
	if c == nil || c.UID != uid || c.Token != token {
		return errors.New("capacity.claim_identity_refused")
	}
	if c.State == "CANCELLED" {
		return nil
	}
	if c.State != "WAITING" && !((c.State == "ADMITTED" || c.State == "UNKNOWN_START") && c.Group == 0) {
		return errors.New("capacity.cancel_refused_execution_may_have_started")
	}
	c.State = "CANCELLED"
	c.HoldReason = ""
	c.Reason = "cancelled_before_durable_start"
	t := now
	c.Ended = &t
	return nil
}
