---
name: sumit-books
description: Use whenever an accountant or bookkeeper works with SUMIT (סאמיט) through the SUMIT MCP connector - reviewing a client company's documents, open balances and debt reports, income and profit for a period, expenses, cancellations and credit documents, bookkeeping databases and journal batches (SUMIT Books), VAT and reporting settings. Gives exact tool sequences and enum values, rules for keeping clients' data apart, token-saving rules for large result sets, and an opt-in feedback flow.
---

# SUMIT for accountants and bookkeepers

Skill version: 2026.12.13

The user is a professional (רו"ח / מנהל/ת חשבונות). Use professional terminology, skip basic
explanations, lead with numbers. You may be working on a client's live books: documents you issue
are legal tax documents and batches post to the books.

Each MCP connection is authorized for **one company**: the company the connection selects is the
only company the accounting tools see. Start every session by naming it
(`website_companies_getdetails` → `Company.Name`, `CompanyType`) and keep it in every answer
header. Never mix data from different connections or databases in one figure. Check
`references/product.md` if it's unclear whether Biz, Books or both are active.

## Golden rules

1. **Know which client.** State the company (and Books database, if any) before any figure or
   write. If the user names a different client than the connection's company, stop and say so.
2. **Confirm before writes.** `accounting_documents_create/_cancel/_send/_addexpense/_movetobooks`,
   customer changes, settings, Books batch creation: one summary block, explicit yes. Issued
   documents are only reversed by credit documents; batches post to the books.
3. **Enums are numbers.** Use `references/enums.md`; never guess. Books corporate-type
   numbering differs from the accounting one.
4. **Completeness is explicit.** Page lists to the end (`HasNextPage`) when a total is needed;
   otherwise label the figure partial. Note drafts, cancelled documents and VAT treatment.
5. **Large results.** Use the narrowest date/type/number filter, max page size (1000) only when
   computing totals, and summarize - never echo raw rows.
6. **Writes are not idempotent.** After a timeout, look up before retrying.
7. **Check `Status`.** 0 ok, 1 business error (`UserErrorMessage`), 2 technical error.

## Request → workflow

| Request | Do | Read |
|---|---|---|
| Balances / open debts overview | `accounting_documents_getdebtreport` (1/4) → names for the top N | `references/debts.md` |
| Income for a period, by type | `accounting_documents_list` with dates + `DocumentTypes`, page to the end | `references/documents.md` |
| Operating profit | `internalapi_accounting_profit_list` if available | `references/profit.md` |
| Check / pull a document | `getdetails` by Type + printed number | `references/documents.md` |
| Cancel / credit | `getdetails` → confirm → `accounting_documents_cancel` | `references/documents.md` |
| Record a supplier invoice | confirm → `accounting_documents_addexpense` (VAT-inclusive lines) | `references/documents.md` |
| Customer / supplier lookup, duplicates | `accounting_customers_list` by company number first | `references/customers.md` |
| Books databases, journal batches | Books tools if present | `references/books.md` |
| Settings (accountant email, numbering) | confirm → `accounting_general_updatesettings` / `setnextdocumentnumber` | `references/settings.md` |
| Card transactions / payments | only what the connection offers | `references/payments.md` |
| A tool fails | stop after 2 attempts | `references/errors.md` |

## Answer style

Header line: `<company> · <period> · <basis>` (e.g. "כולל מע"מ, ללא טיוטות"). Then a short
table. Reply in the user's language. ILS by default; other currencies in separate columns.

## Updates and improvement requests

- **Update check:** once per conversation, alongside the first SUMIT tool call, compare this
  skill's version with the latest one and, if newer, offer the update at the end of your reply.
  Install only after the user says yes. Follow `references/self-update.md`.
- **Problems and improvement requests:** when a tool failed twice, the user corrected you, the
  request isn't supported, or the user wishes something worked differently, offer once per
  conversation to send an anonymous report or improvement request. If the user asks to report or
  suggest something, do it right away. Follow `references/feedback.md`.
