# Debts and balances

## Tools

- One customer: `accounting_documents_getdebt` with `CustomerID`, `DebitSource`, `CreditSource`.
- Everyone: `accounting_documents_getdebtreport` with `DebitSource`, `CreditSource` → unpaged
  list of `{CustomerID, Debt}` - **IDs only, no names**.

## Which sources

`DebitSource` = what creates a debt, `CreditSource` = what settles it (`enums.md`).
Default for "who owes me / כמה הוא חייב": **DebitSource 1 (TaxInvoice), CreditSource 4
(Receipt)**. Use 2/3/5/6 as DebitSource only if the business bills with proformas or payment
requests (חשבון עסקה / דרישת תשלום) - ask once if their answer would change.
`IncludeDraftDocuments` defaults to false; keep it.

## Sign

**Negative `Debt` = the customer owes the business.** Verified: one open ₪118 invoice returned
`Debt: -118`. Zero = settled. Positive presumably means the business owes the customer (credit
balance) - not yet verified, so describe it carefully ("יתרת זכות של ₪X ללקוח").
Present it in words: "דני דין חייב ₪118", never "-118".

## Names for the report

Resolve names only for the customers you will show (e.g. the top 10 by amount, or those the
user asked about) - one `accounting_customers_get` each. If the user wants everyone and there
are many, show the count and total first and offer the full list.
