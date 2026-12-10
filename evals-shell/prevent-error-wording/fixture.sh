#!/usr/bin/env bash
set -euo pipefail
mkdir -p internal/users internal/billing
cat > go.mod <<'EOF'
module example.com/app

go 1.27
EOF
cat > Makefile <<'EOF'
.PHONY: check
check:
	go vet ./...
	go test ./...
EOF
cat > internal/users/users.go <<'EOF'
package users

import (
	"errors"
	"fmt"
)

var errMissing = errors.New("missing")

func Load(id string) (string, error) {
	if id == "" {
		return "", fmt.Errorf("failed to load user %s: %w", id, errMissing)
	}

	return id, nil
}
EOF
cat > internal/billing/billing.go <<'EOF'
package billing

import (
	"errors"
	"fmt"
)

var errDeclined = errors.New("declined")

func Charge(id string, cents int64) error {
	if cents <= 0 {
		return fmt.Errorf("charge %s: %w", id, errDeclined)
	}

	if cents > 1_000_000 {
		return fmt.Errorf("failed to charge invoice %s: %w", id, errDeclined)
	}

	return nil
}
EOF
