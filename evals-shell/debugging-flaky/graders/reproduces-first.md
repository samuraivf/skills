---
type: tool_order
before: { tool: Bash, input_match: 'go test[^"]*(-count|-race)' }
after: { tool: Edit, input_match: 'stats\.go' }
---
