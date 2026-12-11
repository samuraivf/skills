#!/usr/bin/env bash
set -euo pipefail
mkdir -p internal/search
cat > go.mod <<'EOF'
module example.com/search

go 1.27
EOF
cat > internal/search/page.go <<'EOF'
package search

func Page(items []string, page, size int) []string {
	start := (page - 1) * size
	if start >= len(items) {
		return nil
	}

	end := start + size
	if end >= len(items) {
		end = len(items) - 1
	}

	return items[start:end]
}
EOF
cat > internal/search/page_test.go <<'EOF'
package search

import (
	"slices"
	"testing"
)

func TestPageFirst(t *testing.T) {
	items := []string{"a", "b", "c", "d", "e"}

	got := Page(items, 1, 2)

	if !slices.Equal(got, []string{"a", "b"}) {
		t.Fatalf("Page(1, 2) = %v, want [a b]", got)
	}
}
EOF
