# IT Help Desk Ticket Process — Business Analysis

## Business Problem
The internal IT help desk has a rising ticket backlog and increasing SLA
breaches, with no current visibility into where in the ticket lifecycle
delays occur. This project defines the requirements, maps the current
process, and builds a KPI dashboard to give leadership that visibility
before committing to a fix.

## Data
[Customer Support Ticket Dataset](https://www.kaggle.com/datasets/suraj520/customer-support-ticket-dataset)
(Kaggle) — ~8,500 support tickets with type, priority, status, channel,
and timestamp fields. See `docs/business_requirements_document.md` for
the two data-limitation assumptions made (no explicit ticket-created
timestamp, no assigned-team field) and a data-quality issue found and
corrected during analysis (First Response Time and Time to Resolution
don't reliably follow chronological order in this dataset — resolution
duration was calculated using absolute value to correct for this).

## Approach
1. **Business Requirements Document** (`docs/business_requirements_document.md`)
   — background, problem statement, scope, stakeholders, and documented
   assumptions.
2. **KPI Definitions** (`docs/kpi_definitions.md`) — formulas and target
   thresholds for all four KPIs.
3. **Current-State Process Map** (`process-map/current_state_ticket_flow.png`)
   — the ticket lifecycle from submission to close, with two delay points
   flagged.
4. **SQL** (`sql/kpi_queries.sql`) — KPI calculations by priority and
   ticket type.
5. **Power BI Dashboard** (`dashboard/service_desk_dashboard.pbix`) — KPI
   cards for SLA Compliance Rate, Avg Resolution Hours, Ticket Backlog,
   and Resolution Rate, broken down by priority.
6. **Recommendations** (`report/recommendations.md`) — three findings,
   each tied to a specific step in the process map.

## Key Findings
- Only 32.7% of tickets ever reach Closed status, despite tickets that
  are worked resolving quickly (7.74 hrs avg) and mostly within SLA
  (82.6%) — a throughput/triage problem, not an agent-performance one.
- Critical-priority tickets hit their SLA target only 33.7% of the time,
  versus 100% for every other priority level — the clearest single
  finding in the analysis.
- The "Pending Customer Response" loop in the process map currently
  can't be separated from agent-side delay in the data, limiting how
  precisely resolution time reflects agent performance.

See `report/recommendations.md` for the full write-up and process-step-
specific recommendations.

## Folder Structure