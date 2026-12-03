# Payments, charges and standing orders

Everything here moves real money. Always summarize and get an explicit "yes" first.

## One-time charge

1. Customer ID (see `customers.md`).
2. Payment method: use a **saved** payment method/token for that customer. Never ask the user to
   paste full card numbers into the chat; if no saved method exists, tell the user to use a
   SUMIT payment page/link (if a tool creates one, offer it).
3. Confirm: customer, amount, currency, VAT included or not, installments (תשלומים), and whether
   a document (usually tax invoice-receipt) should be issued with the charge.
4. Charge in one call. Report: success/failure, amount, and document number if one was issued.

On failure: report the decline reason in plain words. Do **not** retry the charge automatically -
a retry can double-charge. Ask the user.

## Standing order (הוראת קבע / recurring charge)

Confirm: customer, amount, frequency, start date, number of charges (or open-ended), payment
method, and the document type issued on each charge. Then create once.

To stop or change one: find it by customer, show it, confirm, then cancel/update.

## Payment links

If the customer should pay themselves, prefer generating a payment link over charging directly.
