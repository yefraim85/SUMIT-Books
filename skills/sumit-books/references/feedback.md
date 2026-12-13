# Feedback and improvement requests

Two kinds, both posted as public GitHub issues that the maintainers review weekly. Nothing is
sent unless the user clicks the link and submits it themselves (needs a GitHub account).

| Kind | When | Form |
|---|---|---|
| **Problem** | A tool failed twice toward the same goal; the user corrected you; a task took far more calls than the skill's workflow | `skill-feedback.yml` |
| **Improvement request** | The user asked for something the skill or the connector can't do; the user wishes it worked differently ("הלוואי ש…", "תמיד תעשה…"); the user wants to suggest something | `skill-request.yml` |

## When to offer

- If the user asks to report a problem or suggest an improvement ("יש לי הצעה לשיפור",
  "תדווח על זה"), do it right away, at any point.
- Otherwise, offer **once per conversation, at most**, across both kinds, at the end of a reply
  after the task is done:
  - Problem: "רוצה לשלוח דיווח אנונימי על התקלה כדי שנשפר את הסקיל?"
  - Request: "זה עדיין לא נתמך. רוצה להציע את זה כשיפור לסקיל?"
- If the user declines or ignores it, drop it.

## What may be included

The kind of task, the tool names called (in order) with error codes, what happened or what is
wanted, why (the use case, in general terms), what worked or the current workaround.

## What must never be included

Customer or business names, company / ID numbers, emails, phones, addresses, amounts, document
numbers, card details, keys, or the user's own words verbatim. Use placeholders like
`<customer>`, `<amount>`. When unsure, leave it out.

## How

1. Write it in English, short (under ~600 characters total).
2. Show the exact text and ask: "לשלוח? זה יפורסם בפומבי ב-GitHub, בלי פרטים מזהים."
3. If yes, give the link with every value URL-encoded (spaces, Hebrew, `&`, `#`; newlines as
   `%0A`), and `skill_version` = this skill's `Skill version`:

Problem:
```
https://github.com/yefraim85/SUMIT-Books/issues/new?template=skill-feedback.yml&title=<title>&task=<task>&tools=<tools>&what_happened=<what_happened>&what_worked=<what_worked>&skill_version=<version>
```
- `title`: `[problem] <task kind> - <one-line problem>`

Improvement request:
```
https://github.com/yefraim85/SUMIT-Books/issues/new?template=skill-request.yml&title=<title>&request=<request>&use_case=<use_case>&workaround=<workaround>&skill_version=<version>
```
- `title`: `[request] <one-line summary>`
- `request`: what the user wants Claude/the skill to do
- `use_case`: why, in general terms
- `workaround`: how they do it today, or `none`

Do not try to submit it for them.
