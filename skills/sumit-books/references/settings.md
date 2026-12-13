# Company accounting settings

Both tools change how future documents are issued. Confirm every change.

## `accounting_general_updatesettings`

Only fields you set change. Email fields need their flag:

- `AccountantEmail` + `AccountantEmailSpecified: true` - monthly documents are sent here.
  To clear it: empty value with the flag true.
- `DocumentsEmailAddress` + `DocumentsEmailAddressSpecified: true` - address printed on documents.
- `EnableCustomDocumentDates` - allow back-dated documents (default: sequential dates only).
- `DocumentsTheme`, `IncomeTaxCreditForDonation` (NPOs with 46א approval).

## Numbering

- `accounting_general_getnextdocumentnumber` (`Type`) - read only; doesn't reserve the number.
- `accounting_general_setnextdocumentnumber` (`Type`, `NextDocumentNumber`) - must be higher
  than the last issued number; doesn't renumber existing documents. Different document types
  have separate sequences (e.g. 10000, 20000, 30000 ranges).
