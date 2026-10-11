package main

import (
	"context"
	"encoding/json"
	"fmt"
	"io"
	"math"
	"net"
	"net/http"
	"os"
	"os/exec"
	"regexp"
	"strconv"
	"strings"
	"time"
)

const gib = int64(1 << 30)

type observation struct {
	Observed    string    `json:"observed_utc"`
	Idle        []float64 `json:"cpu_idle_percent_samples"`
	Pressure    int64     `json:"memory_pressure_level"`
	Cores       int64     `json:"physical_cpu_count"`
	RAM         int64     `json:"physical_memory_bytes"`
	VMCount     int       `json:"visible_vm_executor_count"`
	ManagerLive int       `json:"permanent_manager_live"`
	Load        []float64 `json:"load_average_context_only"`
	Reasons     []string  `json:"refusal_reasons"`
	Verdict     string    `json:"verdict"`
}

func judge(o observation) []string {
	r := []string{}
	if len(o.Idle) < 3 {
		r = append(r, "insufficient CPU window")
	}
	for _, v := range o.Idle {
		if math.IsNaN(v) || math.IsInf(v, 0) || v < 40 || v > 100 {
			r = append(r, "CPU idle below40 or malformed")
			break
		}
	}
	if o.Pressure != 1 {
		r = append(r, "memory pressure not normal")
	}
	if o.Cores-4 < 2 || o.RAM-4*gib < 9*gib {
		r = append(r, "diagnostic2CPU/9GiB total budget does not fit host after reserve")
	}
	if o.VMCount != 0 || o.ManagerLive != 0 {
		r = append(r, "existing guest budget unknown: this bounded diagnostic requires idle VM host")
	}
	return r
}
func cmd(name string, args ...string) (string, error) {
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	b, e := exec.CommandContext(ctx, name, args...).Output()
	return string(b), e
}
func value(name string) (int64, error) {
	s, e := cmd("/usr/sbin/sysctl", "-n", name)
	if e != nil {
		return 0, e
	}
	return strconv.ParseInt(strings.TrimSpace(s), 10, 64)
}
func measure() (observation, error) {
	o := observation{Observed: time.Now().UTC().Format(time.RFC3339), ManagerLive: -1}
	s, e := cmd("/usr/bin/top", "-l", "4", "-s", "1", "-n", "0")
	if e != nil {
		return o, fmt.Errorf("CPU observation unavailable")
	}
	rx := regexp.MustCompile(`([0-9]+(?:\.[0-9]+)?)% idle`)
	m := rx.FindAllStringSubmatch(s, -1)
	if len(m) != 4 {
		return o, fmt.Errorf("expected four CPU samples")
	}
	for _, x := range m[1:] {
		v, e := strconv.ParseFloat(x[1], 64)
		if e != nil {
			return o, e
		}
		o.Idle = append(o.Idle, v)
	}
	o.Pressure, e = value("kern.memorystatus_vm_pressure_level")
	if e != nil {
		return o, fmt.Errorf("memory pressure unavailable")
	}
	o.Cores, e = value("hw.ncpu")
	if e != nil {
		return o, e
	}
	o.RAM, e = value("hw.memsize")
	if e != nil {
		return o, e
	}
	s, e = cmd("/bin/ps", "-axo", "comm=")
	if e != nil {
		return o, fmt.Errorf("VM inventory unavailable")
	}
	for _, x := range strings.Split(s, "\n") {
		v := strings.ToLower(x)
		if strings.Contains(v, "virtualization.virtualmachine") || strings.Contains(v, "qemu-system") || strings.Contains(v, "hyperkit") {
			o.VMCount++
		}
	}
	t := &http.Transport{DialContext: func(ctx context.Context, _, _ string) (net.Conn, error) {
		return (&net.Dialer{}).DialContext(ctx, "unix", "/private/var/pomar/run/ctl.sock")
	}}
	c := http.Client{Transport: t, Timeout: 5 * time.Second}
	resp, e := c.Get("http://unix/v1/capacity")
	if e != nil {
		return o, fmt.Errorf("read-only manager capacity unavailable")
	}
	defer resp.Body.Close()
	if resp.StatusCode != 200 {
		return o, fmt.Errorf("read-only capacity HTTP status%d", resp.StatusCode)
	}
	var cap struct {
		Live *int `json:"live"`
	}
	if e = json.NewDecoder(io.LimitReader(resp.Body, 64<<10)).Decode(&cap); e != nil || cap.Live == nil {
		return o, fmt.Errorf("capacity live count unavailable")
	}
	o.ManagerLive = *cap.Live
	s, e = cmd("/usr/sbin/sysctl", "-n", "vm.loadavg")
	if e != nil {
		return o, nil
	}
	for _, x := range strings.Fields(strings.Trim(s, " {}\n")) {
		v, e := strconv.ParseFloat(x, 64)
		if e != nil {
			o.Load = nil
			return o, nil
		}
		o.Load = append(o.Load, v)
	}
	return o, nil
}
func main() {
	if len(os.Args) != 1 || os.Getuid() != 503 {
		fmt.Fprintln(os.Stderr, "owned readonly ENG diagnostic, no arguments")
		os.Exit(2)
	}
	o, e := measure()
	if e != nil {
		o.Reasons = []string{e.Error()}
	} else {
		o.Reasons = judge(o)
	}
	o.Verdict = "REFUSE"
	if len(o.Reasons) == 0 {
		o.Verdict = "ADMIT_OWN_IDLE_HOST_DIAGNOSTIC_ONLY"
	}
	json.NewEncoder(os.Stdout).Encode(o)
	if o.Verdict == "REFUSE" {
		os.Exit(2)
	}
}
