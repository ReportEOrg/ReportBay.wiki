The DB table's primary key id generation is via JPA's TableGenerator for the following reasons

* Not all database support standard primary key generation mechanism.

* DB base generator provides persistence of last known primary key used and simplify JPA entity key generation across multiple instance of Application sharing same db.

***

Table Name: **id_gen**

This table will keep a set of key (generator name) and value (last known primary key value) pair

| Field    | Type        | Remarks                      | 
| ---------|-------------|------------------------------|
| GEN_NAME | varchar(80) | PK, generator name           |
| GEN_VAL  | int(11)     | last known primary key value |

**Note** : the initial value is set to an offset value (E.g. 100), this reserved the 0 ~ 99 range for manual insert data (for test or other purpose)

Below are list of tables and their generator name

| Feature          | Table             | Generator Name           |
|------------------|-------------------|--------------------------|
| DataSource       | database_type     | DbType_Gen               |
| DataSource       | datasource        | Datasource_Gen           |
| Model            | model             | Model_Gen                |
| Model            | attribute_mapping | AttrMapping_Gen          |
| Report Connector | report_template   | ReportTemplate_Gen       |
| Report Connector | template_series   | ReportTemplateSeries_Gen |
| Report Generation| report_snap_shot  | ReportSnapShot_Gen       |

Below are list of script by features in sequence

1. [id generation](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportBay/db_scripts/00_id_gen.sql)

2. [datasource](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportBay/db_scripts/01_datasource.sql)

3. [model](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportBay/db_scripts/02_model.sql)

4. [report connector](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportBay/db_scripts/03_report_connector.sql)

5. [report snapshot](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportBay/db_scripts/04_report_snapshot.sql)