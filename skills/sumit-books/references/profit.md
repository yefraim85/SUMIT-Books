# Operating profit

Only if the connection has `internalapi_accounting_profit_list`.

- Call it with the requested reference-date range and reporting period. Match `BudgetRecords` to
  `BudgetItems` by item ID. Report income, expenses and the difference using SUMIT's categories.
- The report keeps VAT inside the amounts and excludes drafts and cancelled documents - say so.
- If `IsTruncated` is true, narrow the date range where practical, or label the figures as
  incomplete.
- State the date range, grouping and currency. Keep currencies separate unless the user asks for a
  conversion and approves its basis (`accounting_general_getexchangerate` gives the rate for a date).

Without the tool, an approximate income figure can come from `accounting_documents_list`
(`documents.md`), but there's no expenses equivalent - say that profit isn't available.
