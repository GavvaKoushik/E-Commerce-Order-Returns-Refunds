# E-Commerce Order Returns & Refunds

Salesforce CRM project for managing return requests, return items, inspections, approvals, refunds, and follow-up work for Vantage Retail Holdings.

## Implemented capabilities

- Return Request and Return Item custom objects with validation and eligibility rules.
- Guided Return Request Screen Flow with required-order validation and friendly error handling.
- High-value Refund Instruction approval process with approval and rejection actions.
- Warehouse security profile: inspection fields are editable, while Unit Price is restricted.
- Queueable follow-up task creation and scheduled pickup/ageing automation.
- Return Summary Lightning Web Component on the Return Request record page.
- Return-policy Custom Metadata lookup with a configurable Standard Policy threshold.
- Apex tests covering positive, negative, bulk (200-record), and `System.runAs` access scenarios.

## Test status

- Apex tests: **12/12 passed**
- Org-wide Apex coverage: **85%**

## Project structure

- `return-management/force-app/main/default/` — Salesforce DX metadata source.
- `return-management/test-results-final/` — latest local test output.
- `E-Commerce Order Returns & Refunds – Problem Statement.docx` — project brief.

## Deploy and test

From the `return-management` directory:

```bash
sf project deploy start --target-org <alias>
sf apex run test --target-org <alias> --test-level RunLocalTests --code-coverage
```

## Documentation evidence

Epic H reporting/dashboard evidence and Epic I solution-design, README, repository, and demo evidence are maintained separately from the implementation source.
