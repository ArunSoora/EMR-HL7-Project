-- EMR / HL7 Project: SQL queries
-- Table: hl7_message_validation (load data/hl7_message_validation.csv to try these).
-- SAMPLE DATA ONLY: synthetic message metadata labeled SAMPLE_SYNTHETIC; no PHI, no real HL7 payloads.
-- Focus: EMR-HL7 interface validation (ADT, ORM, ORU, SIU, MDM), ACK codes AA/AE/AR.

-- 1) Validation pass rate and acknowledgement mix
SELECT COUNT(*) AS hl7_messages,
       SUM(CASE WHEN hl7_validation_status='Valid' THEN 1 ELSE 0 END) AS valid_messages,
       ROUND(100.0*AVG(CASE WHEN hl7_validation_status='Valid' THEN 1 ELSE 0 END),2) AS valid_rate_pct,
       ROUND(AVG(message_processing_seconds),3) AS avg_processing_seconds
FROM hl7_message_validation;

-- 2) Volume and invalid messages by HL7 message type / trigger event
SELECT hl7_message_type, hl7_trigger_event, COUNT(*) AS hl7_messages,
       SUM(CASE WHEN hl7_validation_status='Invalid' THEN 1 ELSE 0 END) AS invalid_messages
FROM hl7_message_validation GROUP BY hl7_message_type, hl7_trigger_event ORDER BY hl7_messages DESC;

-- 3) Validation error-category Pareto for interface fixes
SELECT validation_error_category, COUNT(*) AS errors FROM hl7_message_validation
WHERE hl7_validation_status='Invalid' GROUP BY validation_error_category ORDER BY errors DESC;

-- 4) HL7 ACK codes by sending -> receiving system
SELECT hl7_sending_system, hl7_receiving_system, hl7_ack_code, COUNT(*) AS hl7_messages
FROM hl7_message_validation GROUP BY hl7_sending_system, hl7_receiving_system, hl7_ack_code
ORDER BY hl7_sending_system, hl7_receiving_system, hl7_messages DESC;

-- 5) Duplicate synthetic HL7 message-ID check
SELECT synthetic_hl7_message_id, COUNT(*) AS n FROM hl7_message_validation
GROUP BY synthetic_hl7_message_id HAVING COUNT(*) > 1;

-- 6) Daily HL7 interface volume and invalid-message trend
SELECT hl7_message_date, COUNT(*) AS hl7_messages,
       SUM(CASE WHEN hl7_validation_status='Invalid' THEN 1 ELSE 0 END) AS invalid_messages
FROM hl7_message_validation GROUP BY hl7_message_date ORDER BY hl7_message_date;
