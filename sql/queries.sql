-- EMR / HL7 Project: SQL queries
-- Table: hl7_message_log (load data/sample_synthetic_data.csv to try these).
-- SAMPLE DATA ONLY: synthetic message metadata labeled SAMPLE_SYNTHETIC; no PHI, no real HL7 payloads.
-- Focus: EMR-HL7 interface validation (ADT, ORM, ORU, SIU, MDM), ACK codes AA/AE/AR.

-- 1) Validation pass rate and acknowledgement mix
SELECT COUNT(*) AS messages,
       SUM(CASE WHEN validation_status='Pass' THEN 1 ELSE 0 END) AS passed,
       ROUND(100.0*AVG(CASE WHEN validation_status='Pass' THEN 1 ELSE 0 END),2) AS pass_rate_pct,
       ROUND(AVG(processing_seconds),3) AS avg_processing_seconds
FROM hl7_message_log;

-- 2) Volume and failures by message type / trigger event
SELECT message_type, trigger_event, COUNT(*) AS messages,
       SUM(CASE WHEN validation_status='Fail' THEN 1 ELSE 0 END) AS failures
FROM hl7_message_log GROUP BY message_type, trigger_event ORDER BY messages DESC;

-- 3) Error-category Pareto for interface fixes
SELECT error_category, COUNT(*) AS errors FROM hl7_message_log
WHERE validation_status='Fail' GROUP BY error_category ORDER BY errors DESC;

-- 4) ACK codes by sending -> receiving system
SELECT sending_system, receiving_system, ack_code, COUNT(*) AS messages
FROM hl7_message_log GROUP BY sending_system, receiving_system, ack_code
ORDER BY sending_system, receiving_system, messages DESC;

-- 5) Duplicate message-control-ID check
SELECT synthetic_message_id, COUNT(*) AS n FROM hl7_message_log
GROUP BY synthetic_message_id HAVING COUNT(*) > 1;

-- 6) Daily interface volume and failure trend
SELECT message_date, COUNT(*) AS messages,
       SUM(CASE WHEN validation_status='Fail' THEN 1 ELSE 0 END) AS failures
FROM hl7_message_log GROUP BY message_date ORDER BY message_date;
