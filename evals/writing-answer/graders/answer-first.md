---
type: llm
---

PASS if the first sentence gives the recommendation (TIMESTAMPTZ), the answer is under 150 words,
and it ends without a summary sentence that repeats the recommendation.
FAIL if the answer opens with context or praise before the recommendation, exceeds 150 words, or
ends with a recap.
