
-- TRAFFIC LIGHTS SCHEMA
-- Created by Jack Kgwale
-- LOOKUP: traffic_light_status

--intersection_classification

CREATE TABLE IF NOT EXISTS intersection_classification (
    class id SERIAL NOT NULL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL DEFAULT gen_random_uuid(),
    last_update TIMESTAMP DEFAULT now() NOT NULL,
    last_update_by TEXT NOT NULL,
    failure_rate INT,
    avg_repair_time INT,
    
);
COMMENT ON TABLE intersection_classification IS 'classifying the intersections.';

COMMENT ON COLUMN intersection_classification.class id IS 'Primary Key.';

COMMENT ON COLUMN intersection_classification.uuid IS 'Global Unique Identifier.';

COMMENT ON COLUMN intersection_classification.last_update IS 'Timestamp of last update.';

COMMENT ON COLUMN intersection_classification.last_update_by IS 'User who made the update.';

COMMENT ON COLUMN intersection_classification.failure_rate IS 'Typical failure rate.';

COMMENT ON COLUMN intersection_classification.avg_repair_time IS 'Typical repair time.';


--signal_health_index

CREATE TABLE IF NOT EXISTS signal_health_index_lookup (
    health_id SERIAL NOT NULL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL DEFAULT gen_random_uuid(),
    last_update TIMESTAMP DEFAULT now() NOT NULL,
    last_update_by TEXT NOT NULL,
    failure_frequency INT,
    avg_downtime INT
);
COMMENT ON TABLE signal_health_index_lookup IS 'Lookup for traffic signal health index.';

COMMENT ON COLUMN signal_health_index_lookup.health_id IS 'Primary Key.';

COMMENT ON COLUMN signal_health_index_lookup.uuid IS 'Global Unique Identifier.';

COMMENT ON COLUMN signal_health_index_lookup.last_update IS 'Timestamp of last update.';

COMMENT ON COLUMN signal_health_index_lookup.last_update_by IS 'User who made the update.';

COMMENT ON COLUMN signal_health_index_lookup.failure_frequency IS 'How Often is the traffic light off.';

COMMENT ON COLUMN signal_health_index_lookup.avg_downtime IS 'Average Downtime in minutes.';



--outage_report

CREATE TABLE IF NOT EXISTS outage_report (
    outage_id SERIAL NOT NULL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL DEFAULT gen_random_uuid(),
    last_update TIMESTAMP DEFAULT now() NOT NULL,
    last_update_by TEXT NOT NULL,
    outage_start TIMESTAMP NOT NULL,
    outage_end TIMESTAMP NOT NULL,
    cause TEXT
);
COMMENT ON TABLE outage_report IS 'Lookup table for  Historical outage records.';

COMMENT ON COLUMN outage_report.outage_id IS 'Primary Key.';

COMMENT ON COLUMN outage_report.uuid IS 'Global Unique Identifier.';

COMMENT ON COLUMN outage_report.last_update IS 'Timestamp of last update.';

COMMENT ON COLUMN outage_report.last_update_by IS 'User who made the update.';

COMMENT ON COLUMN outage_report.outage_start IS 'Outage start time.';

COMMENT ON COLUMN outage_report.outage_end IS 'Outage end time.';

COMMENT ON COLUMN outage_report.cause IS 'Cause of outage.';



--traffic_light_condition

CREATE TABLE IF NOT EXISTS traffic_light_condition (
    condition_id SERIAL NOT NULL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL DEFAULT gen_random_uuid(),
    last_update TIMESTAMP DEFAULT now() NOT NULL,
    last_update_by TEXT NOT NULL,
    condition_status TEXT,
    inspection_date DATE NOT NULL,
    inspected_by TEXT
);
COMMENT ON TABLE traffic_light_condition_lookup IS 'Lookup for traffic light conditions.';

COMMENT ON COLUMN traffic_light_condition_lookup.condition_id IS 'Primary Key.';

COMMENT ON COLUMN traffic_light_condition_lookup.uuid IS 'Global Unique Identifier.';

COMMENT ON COLUMN traffic_light_condition_lookup.last_update IS 'Timestamp of last update.';

COMMENT ON COLUMN traffic_light_condition_lookup.last_update_by IS 'User who made the update.';

COMMENT ON COLUMN traffic_light_condition_lookup.condition_status IS 'Unique condition status.';

COMMENT ON COLUMN traffic_light_condition_inspection_date IS 'The date that the last update was made (yyyy-mm-dd hh:mm:ss).';

COMMENT ON COLUMN traffic_light_condition_inspected_by IS 'The name of the user responsible for the latest inspection.';


--traffic_light

CREATE TABLE IF NOT EXISTS traffic_light (
    traffic_light_id SERIAL NOT NULL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL DEFAULT gen_random_uuid(),
    last_update TIMESTAMP DEFAULT now() NOT NULL,
    last_update_by TEXT NOT NULL,
    intersection_name TEXT,
    geom GEOMETRY(POINT, 4326),
    report_uuid UUID REFERENCES outage_report (uuid),
    condition_uuid UUID REFERENCES traffic_light_condition_lookup (uuid),
    classification_uuid UUID REFERENCES intersection_classification (uuid),
    index_uuid UUID REFERENCES signal_health_index (uuid)
);
COMMENT ON TABLE traffic_light IS 'Primary table for traffic light infrastructure.';

COMMENT ON COLUMN traffic_light.traffic_light_id IS 'Primary Key.';

COMMENT ON COLUMN traffic_light.uuid IS 'Global Unique Identifier.';

COMMENT ON COLUMN traffic_light.last_update IS 'Timestamp of last update.';

COMMENT ON COLUMN traffic_light.last_update_by IS 'User who made the update.';

COMMENT ON COLUMN traffic_light.intersection_name IS 'Intersection name.';

COMMENT ON COLUMN traffic_light.geom IS 'Traffic light location (EPSG: 4326).';

COMMENT ON COLUMN traffic_light.report_uuid IS 'FK to outage_report.';

COMMENT ON COLUMN traffic_light.condition_uuid IS 'FK to traffic_light_condition.';

COMMENT ON COLUMN traffic_light.classification_uuid IS 'FK to intersection_classification.';

COMMENT ON COLUMN traffic_light.index_uuid IS 'FK to signal_health_index.';




