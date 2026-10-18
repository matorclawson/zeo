package main

import (
	"math"
	"testing"
)

func TestCapacityBoundary(t *testing.T) {
	base := observation{Idle: []float64{70, 72, 80}, Pressure: 1, Cores: 16, RAM: 48 * gib, VMCount: 0, ManagerLive: 0, Load: []float64{100, 100, 100}}
	if r := judge(base); len(r) != 0 {
		t.Fatal("logged high load must not gate an otherwise valid idle host", r)
	}
	cases := []observation{base, base, base, base, base, base}
	cases[0].Pressure = 2
	cases[1].Idle = []float64{39, 70, 70}
	cases[2].VMCount = 1
	cases[3].ManagerLive = 1
	cases[4].RAM = 12 * gib
	cases[5].Idle = nil
	for i, c := range cases {
		if len(judge(c)) == 0 {
			t.Fatalf("refusalcase%d admitted", i)
		}
	}
	base.Idle = []float64{math.NaN(), 70, 70}
	if len(judge(base)) == 0 {
		t.Fatal("NaN must be refused")
	}
}
