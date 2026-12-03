# When tools fail

## General rule

Stop after **2** failed attempts at the same step. Explain to the user, in one or two sentences,
what failed and what you need from them. Do not loop through parameter variations.

## Common causes

| Symptom | Likely cause | Do |
|---|---|---|
| Auth / permission error | Connector not authorized, expired, or the user's SUMIT role lacks permission | Tell the user to re-authorize the SUMIT connector or check their permissions in SUMIT |
| "Customer not found" right after you saw it | Wrong ID field (e.g. tax ID passed as customer ID) | Use the internal customer ID from the search result |
| Validation error on document | Missing tax ID for business customer, missing line price, wrong document type for the business type | Fix the specific field; ask the user if the value is unknown |
| Card declined | Issuer decline | Report it; never auto-retry |
| Timeout on create / charge | Unknown whether it succeeded | **Check first** (search recent documents / charges for that customer) before retrying, to avoid duplicates |
| Huge response | Missing filters | Repeat once with filters and a small page size |

These are also good moments to offer feedback (see `feedback.md`).

<!-- Maintainers: add confirmed SUMIT error codes and fixes here as feedback arrives. -->
