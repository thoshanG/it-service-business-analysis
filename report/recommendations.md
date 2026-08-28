# Recommendations — IT Help Desk Ticket Process

## Finding 1: Most tickets never reach resolution
Only **32.7%** of all tickets (2,769 of 8,469) reach Closed status — the
remaining **6,000+ are backlogged** in Open or Pending Customer Response.
Yet tickets that *do* get worked resolve in an average of **7.74 hours**
with **82.6%** overall SLA compliance. This points to a throughput/intake
problem, not an agent-performance problem — the desk is efficient once a
ticket is picked up, but too few tickets are being picked up at all.

**Process step implicated:** *Ticket Enters Queue → Triage & Prioritization*
(the delay point flagged in the process map).

**Recommendation:** Add triage capacity or introduce basic automated
routing rules (e.g., auto-assign by category/keyword) so tickets move out
of the queue faster, rather than sitting until an agent has bandwidth to
triage manually.

## Finding 2: Critical-priority tickets are the SLA weak point
Critical tickets hit their 4-hour SLA target only **33.7%** of the time,
while High, Medium, and Low priority tickets are all at **100%**
compliance against their respective targets. The desk is currently
treating Critical tickets the same way as everything else in the queue,
even though they have the tightest deadline.

**Process step implicated:** *Agent Assignment*.

**Recommendation:** Create a dedicated fast-lane for Critical tickets —
route them directly to an on-call or senior agent immediately upon
triage, bypassing the standard assignment queue, rather than relying on
priority sorting within a shared backlog.

## Finding 3: The "Pending Customer Response" loop obscures true delay
The process map identifies a loop where tickets wait on customer replies.
Because the dataset doesn't distinguish agent-side delay from
customer-side wait time within a ticket's total duration, current
reporting can't tell whether a slow ticket was the desk's fault or the
customer's.

**Process step implicated:** *Agent Works Ticket ↔ Pending Customer Response*.

**Recommendation:** If tracked in the source ticketing system in
production, add a status-change timestamp log so "time in
Pending Customer Response" can be excluded from agent performance
metrics — this would make the resolution-time and SLA KPIs meaningfully
more accurate.