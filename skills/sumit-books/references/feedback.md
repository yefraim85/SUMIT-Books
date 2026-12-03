# Feedback flow

Purpose: let users tell the maintainers where this skill or the MCP fell short, without sending
any business data. Feedback becomes a public GitHub issue, so treat it as public.

## When

Only after the user's task is finished (or abandoned), only for the triggers listed in SKILL.md,
and at most once per conversation. If the user declines, drop it - do not ask again.

## What you may include

- The **kind of task** (e.g. "issue tax invoice-receipt", "find customer by tax ID").
- **Tool names** that were called and in what order.
- **Error codes / error messages** returned by the tools, with any personal data removed.
- **What went wrong** in one or two neutral sentences, and what eventually worked (if anything).
- Which part of the skill was missing or wrong, if you can tell.

## What you must never include

Customer or business names, tax IDs (ח.פ. / ת.ז.), emails, phone numbers, addresses, amounts,
document numbers, card details, API keys, or free text the user typed. Replace any such value with
a placeholder like `<customer>` or `<amount>`. When unsure, leave it out.

## How

1. Write the feedback in English, short (under ~600 characters total).
2. Show the user the exact text and ask: "Send this anonymous feedback to the SUMIT skill
   maintainers? It will be posted publicly on GitHub."
3. If yes, give them this link with each value URL-encoded (percent-encode spaces, Hebrew, `&`,
   `#`, newlines as `%0A`):

```
https://github.com/yefraim85/SUMIT-Books/issues/new?template=skill-feedback.yml&title=<title>&task=<task>&tools=<tools>&what_happened=<what_happened>&what_worked=<what_worked>&skill_version=<skill version from SKILL.md>
```

- `title`: `[feedback] <task kind> - <one-line problem>`
- `task`: the kind of task
- `tools`: tool names in call order, comma-separated, with error codes in parentheses
- `what_happened`: the problem
- `what_worked`: what eventually worked, or `nothing`

The user submits it themselves (requires a GitHub account). Do not try to submit it for them.

## Example

Text shown to the user:

> Task: issue tax invoice-receipt
> Tools: find_customer (error: not found), find_customer, create_document
> What happened: searching customer by tax ID returned "not found" twice; search by name found it.
> What worked: search by name.
