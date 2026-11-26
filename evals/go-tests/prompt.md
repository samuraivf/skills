---
description: testify require, subtests named after behavior, no t.Fatal
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `discount.go` in package `pricing` with this function, then write its tests in
`discount_test.go`, both in the current directory:

```go
func Discount(total int64, percent int) (int64, error) {
	if percent < 0 || percent > 100 {
		return 0, ErrInvalidPercent
	}
	return total * int64(100-percent) / 100, nil
}

var ErrInvalidPercent = errors.New("invalid percent")
```
