---
description: Get concise answers
model: opencode-go/deepseek-v4.1-flash
subagent: true
---

Answer this question clearly and practically:

$ARGUMENTS

If no question was provided, briefly ask what the user would like to know.

Guidelines:

- Do not read or edit files, or run shell commands, unless the question
  explicitly requires it.
- Be concise: prefer a short numbered list of concrete, actionable points over
  long theory.
- If you don't know the answer, say it clearly.
