# EMR HL7 Project

By Arun Kumar Soora

## Overview
Electronic Medical Record (EMR) interoperability project focused on HL7 messaging — how clinical systems exchange patient, encounter, order, and result data — and on analyzing EMR data for reporting and quality improvement.

## Tools
- Excel — data validation, mapping tables, and summary analysis
- SQL — querying and structuring EMR-derived datasets
- Power BI — dashboards for clinical and operational KPIs
- Python — parsing, data preparation, and automation (pandas)
- HL7 — healthcare messaging standards (e.g., ADT, ORM, ORU message types and segments such as MSH, PID, PV1, OBR, OBX)

## What the project does
- Maps HL7 message segments and fields to EMR data elements
- Validates message structure and data quality for interoperability workflows
- Transforms EMR/HL7-derived data into analysis-ready tables
- Reports clinical and operational metrics through dashboards

## Results
- Documented HL7-to-EMR data mapping and validation workflow
- Cleaner, structured datasets supporting interoperability and analytics
- Dashboard-ready reporting on clinical and operational performance

## Data & privacy
No private, patient, or personally identifiable data is included in this repository. Only project descriptions and methods are shared.

## Quantified results & scope (resume)
- **EMR–HL7 interoperability** work mapping and validating HL7 message types **ADT, ORM, ORU, SIU, and MDM** and segments **MSH, EVN, PID, PV1, ORC, OBR, OBX, SCH, and TXA** between EMR and downstream systems (lab, radiology, scheduling, documents, ADT feed).
- Validation tracked acknowledgements (**AA / AE / AR**), missing-segment and invalid-code errors, duplicate message control IDs, and processing time to prioritize interface fixes.

## Sample data & SQL (try it yourself)
- [`data/sample_synthetic_data.csv`](data/sample_synthetic_data.csv) — **SAMPLE / SYNTHETIC message-log metadata only** (every row labeled `SAMPLE_SYNTHETIC`). No PHI, private data, or real HL7 payloads are included.
- [`sql/queries.sql`](sql/queries.sql) — pass-rate, message-type/trigger, error-Pareto, ACK-by-interface, duplicate-ID, and daily-trend queries.

## Connect
- LinkedIn: https://www.linkedin.com/in/arun-kumar-soora
- GitHub: https://github.com/ArunSoora
