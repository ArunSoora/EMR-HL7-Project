# Power BI Visualization — EMR / HL7 Project

> Sample/synthetic HL7-style data only. No PHI, no real EMR messages, no patient identifiers. Field names are examples — rename them to match the parsed sample data in this repo (see `../data/` and the HL7 parsing notes in the main README). Parse and de-identify messages before Power BI; never load raw HL7 with PID identifiers into a report.

## Purpose

Monitor HL7 interface health — message volume by type (ADT, ORM, ORU, SIU), acknowledgment (ACK) success, errors/rejections, latency, and source/destination system load — so integration issues are spotted before they affect clinical workflows.

## Data model (sample data)

| Table | Grain | Example fields |
|---|---|---|
| `FactMessages` | one row per HL7 message | `message_id`, `message_datetime`, `message_type` (ADT/ORM/ORU/SIU), `trigger_event` (A01/A03/A08…), `sending_app`, `receiving_app`, `ack_code` (AA/AE/AR), `status`, `processing_seconds`, `error_code`, `facility` |
| `DimDate` | one row per date | `date`, `month`, `quarter`, `year` |
| `DimMessageType` | one row per type/event | `message_type`, `trigger_event`, `description` |

Steps: export parsed messages to CSV (from the Python/SQL in this repo) → Get Data → Text/CSV → Power Query (types, trim, uppercase codes, flag missing ACKs) → relate `message_datetime` date to `DimDate[date]` → mark `DimDate` as date table. Keep message-control IDs only if they are synthetic.

## Dashboard design

Canvas 16:9 (1280 × 720). Title bar, slicer rail (Date/time, Message type, Sending app, Receiving app, Facility, Status), KPI cards on top, volume/error visuals below. Green = AA/success, amber = AE, red = AR/error — always paired with labels, not color alone. Near-real-time refresh is out of scope for the sample; note the refresh timestamp on the page.

```text
+------------------------------------------------------------------+
| Title: HL7 Interface Monitoring        [Date] [Type] [Facility]  |
+----------+----------+----------+----------+----------+-----------+
| Messages | ACK      | Error /  | Avg      | Messages |  Slicers  |
| Processed| Success %| Reject % | Latency s| / Hour   |  Send/Recv|
+----------+----------+----------+----------+----------+  Status   |
| Message volume by hour/day (line/column)     | Volume by type    |
|                                              | ADT/ORM/ORU (bar) |
+----------------------------------------------+-------------------+
| Errors by sending app / error code (bar)     | ACK mix AA/AE/AR  |
|                                              | (stacked / donut) |
+----------------------------------------------+-------------------+
| Table: sending -> receiving, messages, error %, avg latency      |
+------------------------------------------------------------------+
```

Pages: **1) Interface overview** (above), **2) Errors & rejections** (error trend, top error codes, AE/AR by interface, aging of unacknowledged messages as aggregate counts), **3) ADT flow** (A01 admissions / A03 discharges / A08 updates by day and facility — aggregate counts only), **4) Interface detail** (drill-through per sending → receiving pair). Add tooltips defining AA/AE/AR and each KPI.

## KPI cards

| Card | Measure | Format | Conditional formatting |
|---|---|---|---|
| Messages Processed | `[Message Count]` | #,##0 | — |
| ACK Success Rate | `[ACK Success %]` | 0.0% | red if < 98% (example target) |
| Error / Reject Rate | `[Error Rate %]` | 0.0% | red if > 2% (example) |
| Avg Processing Latency | `[Avg Latency (s)]` | 0.00 s | amber/red vs example SLA |
| Peak Messages / Hour | `[Peak Hourly Volume]` | #,##0 | — |

Show the time window and last-refresh time under the cards; interface KPIs are meaningless without them.

## Charts

- **Line / column** — Message volume by hour (intraday) and by day (trend), split by message type.
- **Sorted bar** — Volume by message type + trigger event; errors by sending application; top error codes (Pareto with cumulative % line).
- **Stacked bar / donut** — ACK mix (AA/AE/AR) overall and by interface.
- **Matrix heatmap** — Error % by sending app (rows) × receiving app (columns).
- **Combo** — Daily volume (columns) + error rate % (line) to separate load from quality.
- **Table** — Interface summary (sending → receiving) with volume, error %, avg/p95 latency; conditional-format error %.

Accessibility: question-style titles, units on axes, labels with AA/AE/AR codes spelled out, fonts ≥ 10 pt.

## DAX measures (examples)

```dax
Message Count = COUNTROWS ( FactMessages )

Successful ACKs =
CALCULATE (
    [Message Count],
    FactMessages[ack_code] = "AA"
)

ACK Success % =
DIVIDE ( [Successful ACKs], [Message Count] )

Error Messages =
CALCULATE (
    [Message Count],
    FactMessages[ack_code] IN { "AE", "AR" }
)

Error Rate % =
DIVIDE ( [Error Messages], [Message Count] )

Avg Latency (s) =
AVERAGE ( FactMessages[processing_seconds] )

P95 Latency (s) =
PERCENTILEX.INC (
    FactMessages,
    FactMessages[processing_seconds],
    0.95
)

ADT Admissions (A01) =
CALCULATE (
    [Message Count],
    FactMessages[message_type] = "ADT",
    FactMessages[trigger_event] = "A01"
)

Volume vs Prior Day % =
VAR CurrentValue = [Message Count]
VAR PriorValue =
    CALCULATE (
        [Message Count],
        DATEADD ( DimDate[date], -1, DAY )
    )
RETURN
    DIVIDE ( CurrentValue - PriorValue, PriorValue )

Interface Health =
IF ( [Error Rate %] > 0.02, "Investigate", "Healthy" )
```

Use `DIVIDE` instead of `/`, keep measures in a `_Measures` table, set formats on measures. Thresholds are illustrative for sample data, not production SLAs.

## Screenshot (placeholder)

> **Screenshot placeholder:** add `powerbi/screenshots/interface-overview.png` here once the `.pbix` is built from the sample data in this repo.
>
> Suggested caption / alt text: "HL7 interface monitoring overview (synthetic sample messages): KPI cards for messages processed, ACK success rate, error/reject rate, average latency, and peak hourly volume; message volume by hour and by type (ADT, ORM, ORU); errors by sending application; ACK mix AA/AE/AR; and an interface summary table by sending-to-receiving pair. Slicers for date, message type, facility, sending/receiving application, and status."
>
> Screenshots must show synthetic messages only — no real patient names, MRNs, or message payloads.

## Build checklist

- [ ] Parse sample HL7 to CSV; strip identifiers before Power BI
- [ ] Clean codes in Power Query; build `DimDate` / `DimMessageType` and relationships
- [ ] Add measures to `_Measures`, set formats and health flags
- [ ] Build overview, errors, ADT flow, and interface drill-through pages
- [ ] Add slicers, AA/AE/AR tooltips, refresh timestamp, conditional formatting
- [ ] Export screenshot to `powerbi/screenshots/` and replace the placeholder
- [ ] Optionally save `powerbi/emr-hl7-dashboard.pbix` (sample data only)
