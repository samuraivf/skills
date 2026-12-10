#!/usr/bin/env bash
set -euo pipefail
mkdir -p internal/stats
cat > go.mod <<'EOF'
module example.com/metrics

go 1.27
EOF
cat > internal/stats/stats.go <<'EOF'
package stats

import "sync"

type Event struct {
	Key   string
	Count int
}

func Totals(events []Event) map[string]int {
	totals := make(map[string]int)
	sums := make(chan Event)

	var wg sync.WaitGroup
	for _, e := range events {
		wg.Add(1)
		go func() {
			defer wg.Done()
			sums <- e
		}()
	}

	go func() {
		for e := range sums {
			totals[e.Key] += e.Count
		}
	}()

	wg.Wait()
	close(sums)

	return totals
}
EOF
cat > internal/stats/stats_test.go <<'EOF'
package stats

import "testing"

func TestTotals(t *testing.T) {
	var events []Event
	for range 200 {
		events = append(events, Event{Key: "a", Count: 1}, Event{Key: "b", Count: 2})
	}

	got := Totals(events)

	if got["a"] != 200 || got["b"] != 400 {
		t.Fatalf("Totals() = %v, want a=200 b=400", got)
	}
}
EOF
