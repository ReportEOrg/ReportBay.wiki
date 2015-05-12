![Model ERD Diagram](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportBay/image/model_ERD.png)

**Note:** Field size subject to change

**TODO:** add restriction by user group

***

Table Name: **model**

This is the main table that store the model configuration

| Field | Type | Remarks |
|-------|------|---------|
| id    | int(11) | PK, using "Model_Gen" generation key in **id_gen** table |
| name | varchar(45) | short model name |
| description | text | user friendly description on model |
| table_name | varchar(45) | db table name in data source, applicable only for simple model |
| datasource_id | int(11) | FK to **datasource** table |
| type | varchar(1) | discriminator field for "**S**"imple model and "**C**"omplex model (Joined query)|

***

Table Name: **model_query**

This table will keep the final query for model

| Field | Type | Remarks |
|-------|------|---------|
| id | int(11) | PK, FK, one to one relationship to **model** table |
| value | text | the actual full query string |
| join_query | text | the joined query string provided by user |

***

Table Name: **attribute_mapping**

This table will keep the model attribute to actual table field mapping

| Field | Type | Remarks |
|-------|------|---------|
| id | int(11) | PK, using "AttrMapping_Gen" generation key in **id_gen** table |
| alias | varchar(45) | user friendly model attribute alias name |
| referenced_column | varchar(45) | mapped table field name |
| type_name | varchar(45) | the field type in form of java.sql.Types |
| order | int(11) | the UI display order for the model attribute |
| model_id | int(11) | FK to **model** table |