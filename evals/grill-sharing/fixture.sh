#!/usr/bin/env bash
set -euo pipefail
mkdir -p internal/notes internal/users migrations docs
cat > go.mod <<'EOF'
module example.com/notes

go 1.27
EOF
cat > docs/overview.md <<'EOF'
# Notes

A note-taking web app. People sign up with an email address and keep private notes. Each note has a
title and a body and belongs to the user who created it.
EOF
cat > migrations/001_init.sql <<'EOF'
CREATE TABLE app_user (
    id uuid PRIMARY KEY,
    email text NOT NULL UNIQUE,
    name text NOT NULL,
    created_at timestamptz NOT NULL
);

CREATE TABLE note (
    id uuid PRIMARY KEY,
    owner_id uuid NOT NULL REFERENCES app_user (id),
    title text NOT NULL,
    body text NOT NULL,
    created_at timestamptz NOT NULL,
    updated_at timestamptz NOT NULL
);

CREATE INDEX note_owner_id_idx ON note (owner_id);
EOF
cat > internal/users/users.go <<'EOF'
package users

type User struct {
	ID    string
	Email string
	Name  string
}
EOF
cat > internal/notes/notes.go <<'EOF'
package notes

import (
	"context"
	"errors"
	"time"
)

var ErrNotFound = errors.New("note not found")

type Note struct {
	ID        string
	OwnerID   string
	Title     string
	Body      string
	CreatedAt time.Time
	UpdatedAt time.Time
}

type Repository interface {
	Create(ctx context.Context, note Note) error
	Get(ctx context.Context, ownerID, id string) (Note, error)
	List(ctx context.Context, ownerID string) ([]Note, error)
	Update(ctx context.Context, note Note) error
}

type Notes struct {
	repo Repository
}

func New(repo Repository) *Notes {
	return &Notes{repo: repo}
}

func (n *Notes) Get(ctx context.Context, userID, id string) (Note, error) {
	return n.repo.Get(ctx, userID, id)
}

func (n *Notes) List(ctx context.Context, userID string) ([]Note, error) {
	return n.repo.List(ctx, userID)
}
EOF
