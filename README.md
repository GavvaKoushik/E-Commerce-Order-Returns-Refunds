# E-Commerce Order Returns & Refunds

## Salesforce CRM Project

**Client:** Vantage Retail Holdings  
**Student:** Gavva Kowsik Lakshmi Ram Niranjan  
**Roll Number:** A23126510201  
**Email:** gavvakowsiklakshmiramniranjan.23.cse@anits.edu.in

This Salesforce CRM project manages e-commerce return requests and refund processing from submission through inspection, approval, refund, and closure.

## Implemented capabilities

- Return Request and Return Item custom objects with validation and eligibility rules.
- Guided Return Request Screen Flow with required-order validation and friendly errors.
- High-value Refund Instruction approval process with approval and rejection actions.
- Warehouse security profile: inspection fields are editable while Unit Price is restricted.
- Queueable follow-up task creation and scheduled pickup/ageing automation.
- Return Summary Lightning Web Component on the Return Request record page.
- Return-policy Custom Metadata lookup with a configurable Standard Policy threshold.
- Apex tests covering positive, negative, bulk (200-record), and `System.runAs` access scenarios.

## Test status

- Apex tests: **12/12 passed**
- Org-wide Apex coverage: **85%**

## Repository structure

- `return-management/force-app/main/default/` — Salesforce DX metadata source.
- `return-management/test-results-final/` — latest test output and coverage artifacts.
- `E-Commerce Order Returns & Refunds – Problem Statement.docx` — project brief.

## Deploy and test

From the `return-management` directory:

```bash
sf project deploy start --target-org <alias>
sf apex run test --target-org <alias> --test-level RunLocalTests --code-coverage
```

## Planned evidence

Epic H reporting/dashboard evidence and Epic I solution-design, repository, and demo evidence will be added as the documentation phase is completed.
