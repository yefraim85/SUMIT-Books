# SUMIT MCP enum values

Verified against the official SUMIT API schema (api.sumit.co.il swagger, v1) and live responses.
The MCP schemas show only numbers; use these names.

## DocumentType (`Details.Type`, `DocumentTypes`, `DocumentType`)

| # | Name | Hebrew |
|---|---|---|
| 0 | Invoice | חשבונית מס |
| 1 | InvoiceAndReceipt | חשבונית מס קבלה |
| 2 | Receipt | קבלה |
| 3 | ProformaInvoice | חשבון עסקה |
| 4 | DonationReceipt | קבלה על תרומה (nonprofits only) |
| 5 | CreditInvoice | חשבונית זיכוי |
| 6 | CreditInvoiceAndReceipt | חשבונית מס קבלה זיכוי |
| 7 | CreditReceipt | קבלה זיכוי |
| 8 | Order | הזמנה |
| 9 | DeliveryNote | תעודת משלוח |
| 10 | GoodsReturnNote | תעודת החזרה |
| 11 | PurchasingOrder | הזמנת רכש |
| 12 | PriceQuotation | הצעת מחיר |
| 13 | PaymentRequest | דרישת תשלום |
| 14 | CreditDonationReceipt | זיכוי קבלה על תרומה |
| 15 | ExpenseInvoiceReceipt | הוצאה: חשבונית מס קבלה |
| 16 | ExpenseInvoice | הוצאה: חשבונית מס |
| 17 | ExpenseReceipt | הוצאה: קבלה |
| 18 | ExpenseRequest | הוצאה: דרישה |
| 19 | CreditExpenseInvoiceReceipt | זיכוי הוצאה: חשבונית מס קבלה |
| 20 | CreditExpenseInvoice | זיכוי הוצאה: חשבונית מס |
| 21 | CreditExpenseReceipt | זיכוי הוצאה: קבלה |
| 22 | SupplierPayment | תשלום לספק |

## DebtSettlementSource (`DebitSource`, `CreditSource` - both required)

| # | Name |
|---|---|
| 1 | TaxInvoice |
| 2 | ProformaInvoice |
| 3 | PaymentRequest |
| 4 | Receipt |
| 5 | ProformaInvoicePaymentRequest |
| 6 | ProformaInvoicePaymentRequestTaxInvoice |

Default for "who owes me": DebitSource **1**, CreditSource **4**. See `debts.md`.

## Search modes

**CustomerSearchMode** (`Details.SearchMode`, `Supplier.SearchMode`) - note 0 is *Automatic*
and 1 is *None*; omitted = None = always create a new customer:
0 Automatic · 1 None · 2 ExternalIdentifier · 3 Name · 4 CompanyNumber · 5 Phone · 6 EmailAddress

**IncomeItemSearchMode**: 0 Automatic · 1 None · 2 ExternalIdentifier · 3 Name · 4 SKU · 5 Description

**ExpenseItemSearchMode**: 0 Automatic · 1 None · 2 ExternalIdentifier · 3 Name

## DocumentPaymentType (`Payments[].Type`)

0 Automatic (detected from the `Details_*` object - usually leave empty) · 1 General · 2 Cash ·
3 BankTransfer · 4 Cheque · 5 CreditCard · 6 Digital · 7 TaxWithholding · 8 Other

Each payment carries exactly one `Details_*` object (`Details_Cash: {}`, `Details_BankTransfer: {…}`).

## Language (`Details.Language`)

0 Hebrew · 1 English · 2 Arabic · 3 Spanish

## DocumentCurrency (`Details.Currency`)

0 ILS · 1 USD · 2 EUR · 3 CAD · 4 CHF · 5 GBP · 6 AUD · 8 JPY. Other currencies use their
ISO 4217 numeric code (e.g. 156 CNY, 784 AED, 985 PLN).

## CompanyType (`website_companies_getdetails` → `Company.CompanyType`)

0 CompanyWithVAT (חברה) · 1 VATExemptDealer (עוסק פטור) · 2 LicensedDealer (עוסק מורשה) ·
3 Fellowship (עמותה) · 4 Partnership · 5 CommunityInterestCompany (חל"צ) · 6 Cooperative ·
7 HouseCommittee · 8 ElectionGroup · 9 Party · 10 SelfEmployed · 11 PublicTrust

Careful: the Books API uses a *different* numbering for corporate type (1-12, CompanyWithVAT = 11).
