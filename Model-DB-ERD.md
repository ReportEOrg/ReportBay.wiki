![Model ERD Diagram](https://raw.githubusercontent.com/wiki/ReportEOrg/ReportE/image/model_ERD.png)

**Note:** Field size subject to change

**TODO:** add restriction by user group

Table Name: **model**

This table will store the model configuration

| Field | Type | Remarks |
|-------|------|---------|
| id    | int(11) | PK, using "Model_Gen" generation key in **id_gen** table |
| name | varchar(45) | short model name |
| description | text | user friendly description on model |
| table_name | varchar(45) | db table name in data source, applicable only for simple model |
| datasource_id | int(11) | FK to **datasource** table |
| type | varchar(1) | discriminator field for "**S**"imple model and "**C**"omplex model (Joined query)|