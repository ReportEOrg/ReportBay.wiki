# DataSource DB ERD

![Data Source Configuration DB ERD Diagram](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportE/image/datasource_ERD.png)

**Note:** All field size subject to changes

Table Name: **database_type**

This table will keep a set of supported JDBC driver(s) for report's datasource

| Field | Type | Remarks |
| ------|------|---------|
| id    | int(11) | PK, using "DbType_Gen" generation key in **id_gen** table |
| name | varchar(45) | name of database driver type supported |
| family | varchar(45) | database famility, e.g. MySQL |
| url_pattern | varchar(45) | jdbc url pattern for populating the binding parameter |
| driver_name | varchar(45) | jdbc driver class name |


Table Name: **datasource**

This table will keep the datasource configuration setup for report data source

**TODO:** to add restriction by user group

| Field | Type | Remarks |
| ------|------|---------|
| id    | int(11) | PK, using "Datasource_Gen" generation key in **id_gen** table |
| name | varchar(45) | Short name of the data source |
| description | text | user friendly description for the data source |
| db_type | int(11) | FK to **database_type** table |
| host_name | varchar(45) | host name or ip address in the JDBC url |
| port | varchar(45) | port number in the JDBC url |
| username | varchar(45) | credential login id for JDBC connection |
| password | varchar(45) | encrypted password for JDBC connection credential |
| schema_name | varchar(45) | schema name in JDBC url |
| url | varchar(45) | the final url build from pattern or user manual override value |
