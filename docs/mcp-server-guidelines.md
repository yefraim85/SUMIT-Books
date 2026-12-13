# SUMIT MCP – server-side development guidelines

Purpose: changes on the MCP server that make Claude (and any MCP client) cheaper and more
accurate with SUMIT. The skills in `skills/` work around gaps; the items here remove them at
the source, for every user, with no install or update.

Findings come from mapping the live connector (27 tools, test company) on 2026-12-13.
Priority: **P0** = causes wrong results, **P1** = costs many tokens or calls, **P2** = polish.

---

## 1. Label every enum (P0)

Today schemas expose bare numbers with no names:

| Enum | Values | Used by |
|---|---|---|
| `DocumentType` | 0–22 | documents_create / list / getdetails / getpdf / send, getnextdocumentnumber, setnextdocumentnumber |
| `DebtSettlementSource` | 1–6 | documents_getdebt, documents_getdebtreport (both **required**) |
| `CustomerSearchMode` | 0–6 | customers_create / update, addexpense (Supplier) |
| `IncomeItemSearchMode` / `ExpenseItemSearchMode` | 0–5 / 0–3 | documents_create, incomeitems_create, addexpense |
| `DocumentPaymentType` | 0–8 | documents_create, addexpense |
| `Language` | 0–3 | documents_create, send |
| `DocumentCurrency` | ~170 ISO-numeric codes | documents_create, incomeitems_create |
| `CompanyType` (response) | 0… | website_companies_getdetails |

A model cannot know that `Type: 0` is a tax invoice and `1` an invoice-receipt. It will guess,
and a wrong guess here issues the wrong legal document. `getdebt`/`getdebtreport` cannot be used
correctly at all without knowing what the 6 sources mean.

The verified name for every value (from the official swagger) is in
`skills/sumit-books/references/enums.md` - the skills carry it today as a workaround; once the schemas
are labelled, the skills can drop it.

Note `CustomerSearchMode`: **0 = Automatic, 1 = None**, and the default is None. A model that
assumes "0 = none, default" gets the opposite behaviour.

**Do one of these (in order of preference):**
1. Accept names: `"Type": "TaxInvoice"` (keep numbers accepted for backward compatibility).
2. Use JSON Schema `oneOf: [{ "const": 0, "title": "Tax invoice (חשבונית מס)" }, …]`.
3. At minimum, list `0=…, 1=…` in the field `description`.

Also return the name next to the number in responses (`"Type": 0, "TypeName": "TaxInvoice"`),
and return `CompanyType` as a name (exempt / licensed dealer / company / NPO) – the skill needs
it to pick a legal document type.

For `DocumentCurrency`, accept an ISO code string (`"ILS"`, `"USD"`) instead of a 170-value
numeric enum; it is shorter and unambiguous.

## 2. Make document creation safe to retry (P0)

`documents_create` says: *"Each call creates a document; ExternalReference does not prevent
duplicates."* After a timeout, a client cannot know whether the invoice was issued; retrying can
issue a second legal document.

- Add an **idempotency key** (e.g. `IdempotencyKey`, valid 24h): same key → same result, no new
  document. Same for `addexpense`, `cancel`, `send`, `customers_create`.
- Until then, the skill tells Claude to look up before retrying, which costs extra calls.

## 3. Add a customer filter to documents_list (P1)

`documents_list` has *"no customer filter"*. "Show me Dani's invoices" forces the client to page
through all documents in a date range and filter by `CustomerID` locally – many calls and many
tokens on a real company. Add `CustomerID` (and ideally `IsClosed` / open-only) filters.

## 4. Cut tool-definition size (P1)

Tool definitions load into context in every conversation, before the user asks anything.

- **Repeated auth boilerplate.** Every description ends with "Required scopes … Authenticate with
  API-key credentials or an OAuth bearer token … populated API-key credentials are rejected."
  Together with the `Credentials` note on each input schema that is ~400 characters × 27 tools
  (~11,000 characters) that are irrelevant over MCP OAuth. State it
  once in the server `instructions`, or drop it for the MCP surface.
- **Duplicated sub-schemas.** `documents_create` and `documents_addexpense` each carry full
  copies of 8 payment-detail schemas, the customer schema and the currency enum. Trim fields that
  MCP users don't need (e.g. `ClosingTextHTML`, `OpeningTextHTML`, per-currency price variants)
  or split rare options into a separate "advanced" tool.
- **Admin tools in the default surface.** `general_setnextdocumentnumber`,
  `general_updatesettings`, `general_verifybankaccount` are rarely needed in chat and are risky.
  Consider exposing them only with an explicit admin scope.

## 5. Cut response size (P1)

Sampled responses are mostly `null`: a customer record has 12 fields, typically 8–9 are `null`;
document details repeat the whole customer object and every empty `Details_*` payment variant.

- Omit `null` fields from MCP responses.
- In list responses, return only summary fields (ID, name, number, date, total, open/closed).
- Drop the outer `{"Data": {"Data": …}}` double wrapping (seen in `listquotas`).

### 5a. Debt report without names (P1)

`getdebtreport` returns only `{CustomerID, Debt}`. Showing "who owes me" needs one
`customers_get` per row - N extra calls. Return `CustomerName` (and ideally the oldest open
document date) in each row.

Also document the sign: in testing, an open ₪118 invoice returned `Debt: -118` (negative =
customer owes). State it in the tool description, or return `AmountOwed` as a positive number.

## 6. Prevent duplicate customers (P1)

The test company already has two identical "דני דין" customers with no distinguishing fields.
`customers_create` with the default `SearchMode` creates a new customer whenever no ID is given,
and `documents_create` can create customers implicitly.

- Default `customers_create` to matching (Automatic) when a company number or email is supplied.
- Return `PossibleDuplicates: [{ID, Name, CompanyNumber, Email}]` when a name matches existing
  customers.

## 7. Mark tool behaviour with MCP annotations (P1)

MCP tool annotations let clients decide when to ask the user for permission. They were not
visible in the tool definitions the connector delivered; set them if they aren't set yet:

| Annotation | Tools |
|---|---|
| `readOnlyHint: true` | all `*_list`, `*_get*`, `getvatrate`, `getexchangerate`, `getnextdocumentnumber`, `verifybankaccount`, `companies_*`, `creditguy_*` |
| `destructiveHint: true` | `documents_create`, `documents_cancel`, `documents_movetobooks`, `documents_send`, `documents_addexpense`, `general_setnextdocumentnumber`, `general_updatesettings` |
| `idempotentHint: false` | every create/send (until §2 is done) |

## 8. Explain missing capabilities (P2)

Tools appear or disappear by module and OAuth scope (for example, the payments list and the profit
report are not in the test connection). When a client asks for something the connection can't do,
it should be able to say *why*.

- In `instructions`, list the active modules and what is missing ("Payments: not active").
- Or return a clear error from a stub tool rather than the tool silently not existing.

## 9. Server `instructions` (P0, cheap)

Claude Code loads the server's `instructions` at session start and keeps the first **4,096
characters**. (Whether claude.ai connectors use them the same way is not verified yet.) Use it
for what must reach every user even without the skill:

```
SUMIT MCP. Product: <Biz | Books | Biz+Books>. Company: <name>, <legal type>.
Active modules: <…>. Missing: <…>.
Latest SUMIT skill versions: Biz <YYYY.MM.DD>, Books <YYYY.MM.DD>.
Update: https://github.com/yefraim85/SUMIT-BIZ (Biz), https://github.com/yefraim85/SUMIT-Books (Books)
Rules: Confirm with the user before creating, cancelling or sending a document, recording an
expense, or charging. Issued documents cannot be deleted - only cancelled with a credit
document. After a timeout on a write, look the record up before retrying. Always pass filters
and small page sizes.
```

Keep the static rules short; the dynamic lines (product, company, modules, version) are the
valuable part, because no skill can know them.

## 10. Telling Biz from Books (P0 for the skills)

See the section **"Product detection"** below – the skills choose their behaviour from it.

## Product detection: Biz, Books, or both

The two skills behave differently (business owner vs accountant), so the client must know which
products the connected company uses. Today nothing in the connection says it:
`website_companies_getdetails` has no product field, `listquotas` lists only some apps
(OutgoingEmails, Files, ActionsBilling - not Accounting or Books), and tool presence depends on
scopes as well as products.

The skills already look for these signals, in this order (`skills/*/references/product.md`):

1. **`instructions` line - recommended, zero calls.** Emit per connection:
   `Product: Biz` | `Product: Books` | `Product: Biz+Books`. The server knows the company's active
   applications and the granted scopes at initialize time.
2. **Tool exposure by product.** Expose `books_*` tools only when Books is active and a books
   scope is granted; expose `accounting_*` document/customer tools only when the accounting
   (Biz) application is active. Then tool names are a reliable fallback for clients that ignore
   `instructions`.
3. **Explicit field.** Add `ActiveProducts: ["Biz", "Books"]` (and the package, e.g.
   `SumitBizPackage`) to `website_companies_getdetails`, for clients that need to ask.

**Open questions for the server team** (they change how the Books skill works):

- What exactly marks a company as Biz vs Books on the server side (application flag, package,
  OAuth scope)?
- Does an accountant connect once and see **many** client databases (Books `ListDatabases`),
  or connect separately per client company? The skill currently assumes one company per
  connection plus, for Books, several databases inside it.

