# Errors

Every response has `Status`: **0** success, **1** business error (show `UserErrorMessage` in
plain words - e.g. `"Document not found"`), **2** technical error. A call can "succeed" at the
tool level and still return `Status: 1` - always check it.

Stop after 2 failed attempts at the same step and tell the user what failed.

| Symptom | Likely cause | Do |
|---|---|---|
| Auth / scope error | Connector not authorized, or the connection lacks the scope (`accounting`, `customers`, `expenses`…) | Ask the user to reconnect the SUMIT connector or check permissions |
| A tool is missing | Module not active or scope not granted for this company | Say what's missing; don't improvise with other tools |
| "Document not found" | Printed number passed as `DocumentID`, or wrong `DocumentType` with the number | Use `DocumentType` + `DocumentNumber`, or the internal ID from a list |
| Customer not found | Company number passed as `CustomerID` | Use the internal `ID` from `accounting_customers_list` |
| Validation error on create | Missing item, wrong type for the business (exempt dealer + tax invoice), payment with two `Details_*` | Fix that field; ask if the value is unknown |
| Quota error on create | Document / email quota used up | `website_companies_listquotas` shows usage; tell the user |
| Timeout on a write | Unknown if it happened | **Look up first** (`accounting_documents_list` for today / the customer) - never blind-retry |
| Huge or slow response | Missing filters | Repeat once with filters and a small page size |

These are also the moments to offer feedback (`feedback.md`).
