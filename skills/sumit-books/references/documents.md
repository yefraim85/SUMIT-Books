# Documents

## Choose the type

Know the business type once per conversation: `website_companies_getdetails` →
`Company.CompanyType` (1 = VAT-exempt dealer, 2 = licensed dealer, 0 = company; see `enums.md`).
A VAT-exempt dealer issues receipts (2), not tax invoices (0/1). If paid now → 1 (or 2 for
exempt); paid later → 0, then a receipt (2) when paid. Ask if unclear.

## Issue a document - `accounting_documents_create`

1. **Customer**: resolve the `CustomerID` first (`customers.md`). Pass `Details.Customer.ID`.
   Do not pass only a name: with the default search mode (None) SUMIT creates a new customer.
2. **Items** (types 0, 1, 3, 12, 13…): each line needs `Item` - reuse an existing income item ID
   from `accounting_incomeitems_list` if one fits, otherwise `Item.Name` (that creates an item).
   `UnitPrice` + `Quantity` (default 1).
3. **VAT**: set `VATIncluded: true` when the user's price includes VAT. Leave `VATRate` empty
   (company default; `accounting_general_getvatrate` shows the current rate - 18% in Dec 2026).
   If the user gave one total and didn't say, ask once.
4. **Payments** (types 1, 2): one entry per payment, each with exactly one `Details_*` object,
   e.g. `{"Amount": 1180, "Details_BankTransfer": {}}`, `{"Amount": 500, "Details_Cash": {}}`.
   This only records a payment received - it does not charge anything.
5. **Email**: `Details.SendByEmail: {"EmailAddress": "...", "Original": true}` sends with the
   final document. Without an address it uses the customer's email.
6. **Confirm**, in one block:
   ```
   חשבונית מס קבלה ל-<customer>
   • <item> × <qty> - ₪<price> (<כולל/לא כולל> מע"מ)
   סה"כ: ₪<total> | תשלום: <method> | שליחה במייל: <email / לא>
   להפיק?
   ```
7. **Create once**. Reply with `DocumentNumber` and the download link from the response. Don't
   re-fetch to verify. `IsDraft: true` saves a draft; finalize later with
   `accounting_documents_movetobooks` (confirm first).

## Find documents - `accounting_documents_list`

Filters: `DateFrom`/`DateTo`, `DocumentNumberFrom`/`To`, `DocumentTypes: [0,1]`. **No customer
filter**: narrow by date or number, then match `CustomerID` yourself. Drafts excluded unless
`IncludeDrafts: true`. Summary fields include `DocumentValue`, `IsClosed` (false = open) and
links - often enough without `getdetails`.

Completeness: keep paging (`Paging.StartIndex += PageSize`, PageSize up to 1000) while
`HasNextPage` is true, keeping the same filters. If you stop early, say the total is partial.

Income for a period: list types `[0, 1, 2]` in the date range, sum `DocumentValue` per type -
don't double count: a receipt (2) that pays an invoice (0) is the same money. For "income"
count invoices 0 + 1; for "cash collected" count 1 + 2. State which you used.

## One document - `accounting_documents_getdetails`

`DocumentID`, or `DocumentType` + `DocumentNumber` (the printed number). Returns lines,
payments and links. `accounting_documents_getpdf` only if the user explicitly wants the file;
the `DocumentDownloadURL` link is usually enough.

## Cancel - `accounting_documents_cancel`

Needs `DocumentID` and a `Description` (reason). Creates the matching credit document and
returns its number and link. Not for drafts, quotes, proformas or payment requests. It does
**not** refund a card - say so if the original was paid by card. To "fix" an invoice: cancel +
issue a new correct one; explain both steps before doing them.

## Email - `accounting_documents_send`

`EntityID` (this tool's name for DocumentID) or Type+Number. Each call queues another email;
success doesn't confirm delivery. Confirm the recipient first.

## Expenses - `accounting_documents_addexpense`

`Supplier` (resolve like a customer: pass `ID`, or a `SearchMode` 4/6 with company number /
email - omitted means a new supplier), `Lines: [{Item: {Name}, Amount}]` with **VAT-inclusive**
amounts, `Date`, `ExpenseNumber` (supplier's invoice number). `Payments` records how it was
paid. Attach a file only if the user provided one (`ExpenseFile` Base64 + `ExpenseFilename`).
