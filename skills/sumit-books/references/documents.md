# Documents (invoices, receipts, credit notes)

## Choosing the document type

Ask if unclear. Defaults by situation:

| Situation | Document |
|---|---|
| Licensed dealer (עוסק מורשה) / company, paid at the same time | Tax invoice-receipt (חשבונית מס קבלה) |
| Licensed dealer / company, payment later | Tax invoice (חשבונית מס), then a receipt (קבלה) when paid |
| Payment received against an existing tax invoice | Receipt (קבלה) linked to that invoice |
| Exempt dealer (עוסק פטור) | Receipt (קבלה) - an exempt dealer cannot issue a tax invoice |
| Quote / payment request before the deal | Proforma / transaction invoice (חשבון עסקה / הצעת מחיר) - not a tax document |
| Fix or cancel an issued tax invoice | Credit note (חשבונית זיכוי) referencing the original |

If you do not know whether the business is exempt or licensed, check the business settings tool
(if available) once and remember it for the conversation, or ask.

## Issue a document - minimal sequence

1. **Customer**: reuse a known ID, otherwise follow `customers.md` (search, don't create blindly).
2. **Lines**: description, quantity, unit price. State explicitly whether prices **include VAT**.
   If the user gave one total ("1,000 ש"ח"), ask once whether it includes VAT unless context makes
   it obvious.
3. **Summary + confirmation** (one block):
   ```
   חשבונית מס קבלה ל-<customer>
   • <description> × <qty> - ₪<price>
   סה"כ: ₪<total> (כולל מע"מ ₪<vat>)
   תשלום: <method>   שליחה במייל: <email | לא>
   להפיק?
   ```
4. **Create** in one call. Then reply with the document number and link only.

Do not create a draft and then re-fetch it "to verify" - the create response is enough.

## Cancel / correct

Issued tax documents are immutable. To cancel: fetch the original (by number), confirm with the
user, issue a credit note for the full or partial amount referencing the original. To "change" an
invoice: credit note for the original + new correct invoice - explain this before doing it.

## Reports and lookups

- "How much did we invoice in March": query documents with date-from/date-to and type filters;
  sum on your side. Prefer a summary/report tool if one exists - it returns far less data.
- Find a specific document: by number first, then by customer + date range. Never page through
  everything.
- Present totals as a short table; don't list every document unless asked.

## VAT

Use the VAT rate the system applies; do not hardcode a rate. If you must compute, read the rate
from the system or a document response, and state it.
