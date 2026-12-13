# Biz, Books, or both

SUMIT Biz = a business running its own billing and accounting (customers, invoices, receipts,
expenses). SUMIT Books = bookkeeping, usually by an accountant, over one or more bookkeeping
databases (client businesses), with journal transactions and tax reporting.

Decide once per conversation, cheapest signal first - no extra tool calls needed for 1-2:

1. **Server instructions.** If they contain `Product: Biz`, `Product: Books` or
   `Product: Biz+Books`, use it.
2. **Tool names.** `books_*` tools present → Books is active. `accounting_documents_*` /
   `accounting_customers_*` present → Biz is active. Both → both.
3. **Still unclear** (e.g. only general tools) → ask the user once: "אתה עובד ב-SUMIT לניהול
   העסק, בהנהלת חשבונות (Books), או בשניהם?"

Then:

- **Biz only** → follow the SUMIT Biz skill (`sumit`).
- **Books only** → follow the SUMIT Books skill (`sumit-books`). Don't offer invoicing.
- **Both** → pick by the request: issuing / sending / cancelling documents, customers, debts →
  Biz workflows; databases, journal batches, VAT / income-tax reporting → Books workflows.
  If one request needs both (e.g. "check that the invoices reached the books"), say which data
  comes from where.

If the matching skill isn't installed, work from the live tool descriptions and say once that the
other SUMIT skill would help (`https://github.com/yefraim85/SUMIT-BIZ` or
`https://github.com/yefraim85/SUMIT-Books`).
