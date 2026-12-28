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
- Reports clinical and operational KPIs in dashboards

## Results
- Documented HL7-to-EMR mappings supporting reliable data exchange
- Cleaner, structured datasets for reporting and quality analysis
- Reusable validation and reporting workflow across Excel, SQL, Power BI, and Python

## Data & privacy
No private, patient, or personally identifiable data is included in this repository. Only project descriptions and methods are shared.

## Quantified results (resume)
- HL7 message validation covered ADT, ORM, ORU, SIU, and MDM message types with segment checks (MSH, EVN, PID, PV1, OBR, OBX) and ACK/error categorization (AA/AE/AR).

## Sample data & SQL (try it yourself)
- [`data/hl7_message_validation.csv`](data/hl7_message_validation.csv) — **SAMPLE / SYNTHETIC data only** (every row labeled `SAMPLE_SYNTHETIC`). No PHI, patient identifiers, or real HL7 messages are included.
- [`sql/queries.sql`](sql/queries.sql) — example SQL queries for HL7 message validation analysis.

## Power BI visualization

Dashboard design, KPI cards, charts, DAX measure examples, and a screenshot placeholder (sample/synthetic data only): [powerbi/README.md](powerbi/README.md)

## Dashboard Preview (Sample Data)

![HL7 message validation dashboard - sample data](powerbi/screenshots/hl7-dashboard.svg)

*Power BI-style dashboard built from the sample data in `data/hl7_message_validation.csv` (20 sample messages): 75% valid, ADT the most common message type (9), and 3.6-second average processing time. Illustrative sample data only - no patient data.*
