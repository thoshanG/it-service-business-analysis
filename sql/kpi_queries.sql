-- kpi_queries.sql

-- Reusable view: adds resolution duration (hours) and the assumed SLA
-- target per priority to every ticket
DROP VIEW IF EXISTS ticket_durations;

CREATE VIEW ticket_durations AS
SELECT
    *,
    (julianday("Time to Resolution") - julianday("First Response Time")) * 24 AS resolution_hours,
    CASE "Ticket Priority"
        WHEN 'Critical' THEN 4
        WHEN 'High' THEN 24
        WHEN 'Medium' THEN 48
        WHEN 'Low' THEN 72
    END AS sla_target_hours
FROM tickets_raw;

-- KPI 1: SLA Compliance Rate by Priority
SELECT
    "Ticket Priority",
    COUNT(*) AS closed_tickets,
    SUM(CASE WHEN resolution_hours <= sla_target_hours THEN 1 ELSE 0 END) AS within_sla,
    ROUND(100.0 * SUM(CASE WHEN resolution_hours <= sla_target_hours THEN 1 ELSE 0 END) / COUNT(*), 1) AS sla_compliance_pct
FROM ticket_durations
WHERE "Ticket Status" = 'Closed' AND resolution_hours IS NOT NULL
GROUP BY "Ticket Priority";

-- KPI 2: Average Resolution Time by Ticket Type
SELECT
    "Ticket Type",
    ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours,
    COUNT(*) AS closed_tickets
FROM ticket_durations
WHERE "Ticket Status" = 'Closed' AND resolution_hours IS NOT NULL
GROUP BY "Ticket Type"
ORDER BY avg_resolution_hours DESC;

-- KPI 3: Ticket Backlog (currently open/pending, not yet closed)
SELECT
    "Ticket Status",
    COUNT(*) AS ticket_count
FROM tickets_raw
WHERE "Ticket Status" != 'Closed'
GROUP BY "Ticket Status";

-- KPI 4: Ticket Resolution Rate by Ticket Type
SELECT
    "Ticket Type",
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN "Ticket Status" = 'Closed' THEN 1 ELSE 0 END) AS closed_tickets,
    ROUND(100.0 * SUM(CASE WHEN "Ticket Status" = 'Closed' THEN 1 ELSE 0 END) / COUNT(*), 1) AS resolution_rate_pct
FROM tickets_raw
GROUP BY "Ticket Type";

-- Bonus: SLA compliance by Type x Priority, worst first (for the dashboard)
SELECT
    "Ticket Type",
    "Ticket Priority",
    COUNT(*) AS closed_tickets,
    ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours,
    ROUND(100.0 * SUM(CASE WHEN resolution_hours <= sla_target_hours THEN 1 ELSE 0 END) / COUNT(*), 1) AS sla_compliance_pct
FROM ticket_durations
WHERE "Ticket Status" = 'Closed' AND resolution_hours IS NOT NULL
GROUP BY "Ticket Type", "Ticket Priority"
ORDER BY sla_compliance_pct ASC;