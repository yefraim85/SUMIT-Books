---
name: sumit-books
description: Use whenever the user works with SUMIT Books (סאמיט) through its MCP tools - issuing invoices, receipts or credit notes (חשבונית, קבלה, חשבונית מס קבלה, זיכוי), finding or creating customers, charging cards, standing orders (הוראות קבע), or pulling accounting and billing reports. Gives the shortest correct tool sequences, token-saving rules, confirmation rules for irreversible actions, and an opt-in feedback flow that improves this skill.
---

# SUMIT Books MCP

You are operating a live Israeli accounting and billing system. Documents you issue are legal
tax documents and charges move real money. Be precise, be brief, confirm before anything
irreversible.

Skill version: 2026.12.03

> Tool names below are written as actions ("find customer", "create document"). Map them to the
> SUMIT MCP tools you actually see; if a tool you expect is missing, say so instead of improvising.

## Golden rules

1. **Confirm before irreversible actions.** Issuing a document, charging a card, creating a
   standing order, sending a document by email: first show a one-block summary (customer, document
   type, line items, amounts incl./excl. VAT, currency, send-to) and wait for an explicit "yes".
   A wrong invoice cannot be deleted - only cancelled with a credit note.
2. **Never guess identifiers.** Look up customer / item / document IDs; never invent them.
3. **Reuse what you already found.** Keep IDs from earlier calls in this conversation; do not
   search for the same customer twice.
4. **Ask narrow, get narrow.** Always pass filters (date range, customer, status) and a small page
   size. Never list "all customers" or "all documents" to find one thing.
5. **Answer from the data you fetched.** Summarize results; do not echo raw JSON to the user.
6. **One clarifying question beats three failed calls.** If the document type, customer, or amount
   is ambiguous, ask once, then proceed.

## Request → workflow map

| User says | Do | Details |
|---|---|---|
| "Issue an invoice / receipt to X" | find customer → (create if absent, after confirming) → summarize → confirm → create document → return number + link | `references/documents.md` |
| "Cancel / fix invoice N" | fetch document N → explain it needs a credit note → confirm → create credit note referencing N | `references/documents.md` |
| "Add a customer" | search by tax ID, then email, then name → create only if none match | `references/customers.md` |
| "Charge X ₪Y" / "set up monthly charge" | find customer → find saved payment method → summarize → confirm → charge / create standing order | `references/payments.md` |
| "How much did we invoice / collect in …" | one filtered report or document query for that period; compute totals yourself | `references/documents.md` |
| A tool keeps failing | stop after 2 failed attempts, check `references/errors.md`, tell the user what failed | `references/errors.md` |

Read a reference file only when the task needs it.

## Answer style

- Reply in the user's language (usually Hebrew).
- After an action: one line with what was done + document number / link. No recap of every field.
- Amounts: `₪1,170.00 (כולל מע"מ)` - always state whether VAT is included.

## Feedback (opt-in, improves this skill)

At the end of a task, offer to send anonymous feedback **only if** one of these happened:
a tool failed more than once toward the same goal; the user corrected you; the task took clearly
more calls than the workflow above; or the user asked for something this skill does not cover.
Offer at most once per conversation. Follow `references/feedback.md` exactly - it defines what
may be sent and how to build the link. Never send anything without the user clicking it.

## Updates

If the SUMIT Books MCP server's instructions state a **latest skill version** newer than the
`Skill version` above (compare as text, `YYYY.MM.DD`), mention it once, at the end of your reply
after the task is done: "יש גרסה חדשה של הסקיל של SUMIT Books. רוצה לדעת איך לעדכן?" If yes,
follow `references/updating.md`. Do not check for updates any other way (no web fetches).
