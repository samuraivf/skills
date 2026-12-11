#!/usr/bin/env bash
set -euo pipefail
mkdir -p internal/customer internal/shipping internal/order
cat > go.mod <<'EOF'
module example.com/shop

go 1.27
EOF
cat > internal/customer/customer.go <<'EOF'
package customer

type Tier string

const (
	TierStandard Tier = "standard"
	TierGold     Tier = "gold"
)

type Customer struct {
	ID   int64
	Name string
	Tier Tier
}
EOF
cat > internal/customer/store.go <<'EOF'
package customer

import "errors"

var ErrNotFound = errors.New("customer not found")

type Store struct {
	byID map[int64]Customer
}

func NewStore() *Store {
	return &Store{byID: map[int64]Customer{
		7:  {ID: 7, Name: "Globex", Tier: TierGold},
		42: {ID: 42, Name: "Acme", Tier: TierStandard},
		99: {ID: 99, Name: "Initech", Tier: TierStandard},
	}}
}

func (s *Store) Get(id int64) (Customer, error) {
	c, ok := s.byID[id]
	if !ok {
		return Customer{}, ErrNotFound
	}

	return c, nil
}
EOF
cat > internal/order/order.go <<'EOF'
package order

type Order struct {
	CustomerID    int64
	SubtotalCents int64
}
EOF
cat > internal/shipping/shipping.go <<'EOF'
package shipping

import (
	"example.com/shop/internal/customer"
	"example.com/shop/internal/order"
)

const (
	standardCents      = 799
	freeOverCents      = 10000
	goldFreeOverCents  = 5000
)

func CostCents(c customer.Customer, o order.Order) int64 {
	if c.Tier == customer.TierGold && o.SubtotalCents >= goldFreeOverCents {
		return 0
	}

	if o.SubtotalCents >= freeOverCents {
		return 0
	}

	return standardCents
}
EOF
