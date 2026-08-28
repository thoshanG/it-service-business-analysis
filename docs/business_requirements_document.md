# Business Requirements Document — IT Help Desk Ticket Process

## Background
The internal IT help desk has seen a rising ticket backlog and increasing
SLA breaches. Leadership does not currently have visibility into where in
the ticket lifecycle delays occur, which makes it impossible to decide
where to invest (staffing, process changes, tooling) before understanding
the problem.

## Problem Statement
There is no current reporting on how long tickets take to resolve, which
ticket types or priorities are most at risk of breaching service targets,
or how large the open backlog is at any given time. This BRD defines the
KPIs, data, and reporting needed to give leadership that visibility.

## Stakeholders
- **IT Service Desk Manager** — primary requester, owns day-to-day queue
- **Director of IT Operations** — sponsor, uses findings for staffing/process decisions
- **Help Desk Agents** — process participants, source of the underlying ticket data

## In Scope
- Analysis of historical ticket data: status, priority, type, timestamps
- Definition and calculation of four core KPIs (see `kpi_definitions.md`)
- A current-state process map of how a ticket moves from submission to resolution
- A Power BI dashboard tracking the KPIs, filterable by ticket type and priority
- Recommendations tied to specific points in the process

## Out of Scope
- Building or changing the actual ticketing system
- Real-time/live data integration (this analysis uses a historical snapshot)
- Team-level breakdowns (the available dataset does not capture assigned team —
  noted as a limitation, see Assumptions)

## Data Source & Assumptions
Dataset: Customer Support Ticket Dataset (Kaggle). Two limitations in this
dataset required assumptions, documented here for transparency:

1. **No explicit ticket-created timestamp.** The dataset has no field for
   when a ticket was opened. We use **First Response Time** as the closest
   available proxy for a ticket entering the queue, since it's the
   earliest ticket-specific timestamp on record.
2. **No assigned-team field.** KPIs are broken down by **Ticket Type** and
   **Priority** instead of by team. A production version of this dashboard
   would add team-level tracking if that field existed in the source system.
3. **First Response Time and Time to Resolution are only populated for
   Closed tickets** — this is expected, since a ticket can't have a known
   resolution time until it's resolved. Open/Pending tickets are counted
   in the backlog KPI instead.

## Success Criteria
Leadership can open the dashboard and, within a minute, identify: the
current SLA compliance rate, which priority/type combination is most at
risk of breaching, the size of the current backlog, and the overall
resolution rate — enough to decide where to focus a process fix.