# SUMIT Books (bookkeeping databases)

The SUMIT API has Books operations; whether the MCP connection exposes them depends on the
server and the OAuth scopes (`booksbasic`, `booksreadonly`, `booksfileexpenses`, `booksmatching`,
`booksreporting`). Use the tools you actually see - names usually start with `books_`. If none
are present, say Books isn't available in this connection.

## Operations (per the SUMIT API)

- **List databases** - bookkeeping databases with `DatabaseID`, `Name`, `CorporateNumber`,
  `CorporateType`. Page size max **100**. A database is one client's books.
- **Get database** - one `DatabaseID`: identity, bookkeeping configuration, linked
  company/customer, tax and reporting settings.
- **Create batch** - a batch of journal transactions in one `DatabaseID`. Each transaction needs
  `ReferenceDate`, `AmountILS` and at least one debit or credit account code. Returns `BatchURL`.
  Requires the `full` scope. This posts to the client's books: confirm with a table of every
  transaction (date, accounts, amount) and the total before sending, and send once.

## Reading settings

Report-interval enums from `get database`:

- EntrySystem: 1 SingleEntry (חד-צידית) · 2 DoubleEntry (כפולה)
- VATReportInterval: 1 Exempt · 2 Monthly · 3 Bimonthly · 4 HalfYear · 5 Yearly
- IncomeTaxReportInterval: 1 Monthly · 2 Bimonthly · 3 Exempt · 4 HalfYear · 5 Yearly ·
  6 MonthlyFixedAmount
- SocialSecurityReportInterval: 1 Exempt · 2 Monthly
- TaxWithholdingReportInterval: 1 Exempt · 2 Monthly · 3 Bimonthly · 4 HalfYear · 5 Yearly
- CorporateType (Books numbering!): 1 VATExemptDealer · 2 LicensedDealer · 3 Fellowship ·
  4 Partnership · 5 CommunityInterestCompany · 6 Cooperative · 7 HouseCommittee ·
  8 ElectionGroup · 9 Party · 10 SelfEmployed · 11 CompanyWithVAT · 12 PublicTrust

## Working across clients

Always name the database (and `DatabaseID`) in answers. Never add figures from two databases
together unless the user asks for a consolidated view, and then show each client's line.
