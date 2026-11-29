-- Every governance row asks whether a later filing amends it. Without this index each answer read the whole table.
CREATE INDEX IF NOT EXISTS ge_amends ON governance_events(json_extract(record, '$.fields.amends_doc_id'));
