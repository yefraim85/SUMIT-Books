# Customers

## Find - `accounting_customers_list`

Search in this order and stop at the first confident match:

1. `CompanyNumber` (ח.פ. / ע.מ.) - exact.
2. `EmailAddress` or `PhoneNumber` - exact.
3. `Name` - partial ("דני" finds "דני דין"). Filters combine with AND, so don't add a guessed
   email to a name search.

**Duplicates exist.** Several customers can share a name with no other distinguishing fields.
If several match, show up to 5 with whatever distinguishes them (company number, email, city,
ID) and ask which. If nothing distinguishes them, check which one has the relevant document or
debt, or ask the user.

`accounting_customers_get` (by `CustomerID`) only when you need more than the list returns.
`accounting_customers_getdetailsurl` gives a link to the customer's page in SUMIT.

## Create - `accounting_customers_create`

Only after the search found nothing, and after a one-line confirmation. Send `Details.Name`
plus what you have: `CompanyNumber` (needed on tax invoices for businesses), `EmailAddress`
(needed to email documents), `Phone`. `NoVAT: true` only for a VAT-exempt customer.

To create-or-reuse safely, set `Details.SearchMode` explicitly: **4** (CompanyNumber) or **6**
(EmailAddress) with that field filled. Default/omitted is **1 = None** → always a new customer.

## Update - `accounting_customers_update`

Requires `Details.SearchMode` (not 1). Usually `Details.ID` + the changed fields. Confirm
changes to name or company number - they appear on future legal documents.

## Notes - `accounting_customers_createremark`

`CustomerID`, `Content`, `Username` (author name to display - ask or use the user's name).
Each call adds another remark.
