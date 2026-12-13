# Payments

What exists depends on the connection's modules and scopes. Check the tools you actually have.

## Recording a payment received (always available with Accounting)

A payment is recorded on a document: `accounting_documents_create` type 1 (invoice-receipt) or
2 (receipt) with `Payments` - see `documents.md`. This records money already received; it
charges nothing.

## Card transactions (CreditGuy module)

- `creditguy_gateway_gettransaction` - one transaction by `ID` or `UniqueIdentifier` (exactly
  one). Card numbers come back masked; never ask the user for full card details.
- `creditguy_billing_getstatus` - a billing batch by `BillingIdentifier`. `Finished: true` only
  means nothing is pending; check the failed counts before saying "everything was charged".

## Payments lists (if the connection has them)

`billing_payments_get` (one payment ID) and `billing_payments_list` (date range; page by
advancing the top-level `StartIndex` by 1000). Check each payment's processing result before
treating it as collected. For "who still owes", use `debts.md`, not payment lists.

## Charging a card / standing orders

There is no tool for charging or creating standing orders in this connector. Tell the user to do
it in SUMIT, or to send the customer a payment link: the `DocumentPaymentURL` returned for an
invoice, proforma or payment request lets the customer pay on SUMIT's hosted page. Never collect
card details in chat.
