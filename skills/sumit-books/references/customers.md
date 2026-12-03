# Customers

## Find before create (avoid duplicates)

Search in this order, stop at the first confident match:

1. Tax ID / ID number (ח.פ. / ת.ז. / עוסק מורשה) - exact, best key.
2. Email.
3. Name - may return several; if more than one plausible match, show up to 5 (name + city/email)
   and ask which one.

Use a small page size. If the search tool supports field selection, request only ID, name,
tax ID, email.

## Create

Only after search returned nothing, and after a one-line confirmation:
"לא מצאתי לקוח בשם <name>. ליצור לקוח חדש עם <tax id / email>?"

Minimum useful fields: name, tax ID (for business customers - needed on tax invoices), email
(if the document will be emailed). Don't ask for fields the task doesn't need.

## Updating

Change only the fields the user asked to change. Confirm changes to tax ID or name - they appear
on future legal documents.

## Remember

Once you have a customer ID, keep using it for the rest of the conversation.
