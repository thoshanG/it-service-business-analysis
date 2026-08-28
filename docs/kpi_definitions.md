# KPI Definitions — IT Help Desk Ticket Process

All four KPIs are calculated from Closed tickets unless noted otherwise.
"Resolution Duration" = Time to Resolution − First Response Time (see
Assumption 1 in the BRD for why First Response Time is used as the
ticket's effective start point).

## 1. SLA Compliance Rate
**Definition:** The percentage of closed tickets resolved within the
target resolution window for their priority level.

**Assumed SLA targets** (industry-typical, stated as an assumption since
the dataset itself doesn't define them):
| Priority | Target Resolution Time |
|----------|------------------------|
| Critical | 4 hours                |
| High     | 24 hours               |
| Medium   | 48 hours               |
| Low      | 72 hours               |

**Formula:** `(Tickets resolved within target) / (Total closed tickets) × 100`

## 2. Average Resolution Time
**Definition:** The average time (in hours) between a ticket's first
response and its resolution, across all closed tickets.

**Formula:** `AVG(Time to Resolution − First Response Time)`, in hours

## 3. Ticket Backlog
**Definition:** The number of tickets currently not in a Closed state
(i.e., Status = Open or Pending Customer Response) — the size of the
queue still waiting to be worked.

**Formula:** `COUNT(tickets WHERE Status != 'Closed')`

## 4. Ticket Resolution Rate (First-Contact Resolution proxy)
**Definition:** A true First-Contact Resolution Rate would require
tracking multiple customer contacts per ticket, which this dataset does
not capture — noted as a limitation in the BRD. As a substitute, this KPI
tracks the **overall share of tickets that reach Closed status**, as an
indicator of how effectively the desk is resolving what comes in.

**Formula:** `(Tickets with Status = 'Closed') / (Total tickets) × 100`

## Reporting Cuts
All four KPIs are broken down by **Ticket Type** and **Ticket Priority**
in the dashboard, since team-level data isn't available (see BRD
Assumption 2).