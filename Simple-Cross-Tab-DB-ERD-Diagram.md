![Report TEmplate DB ERD Diagram](https://github.com/ReportEOrg/ReportBay/wiki/image/crosstab_report_template_ERD.png)

Table name: **crosstab_report_template**

This table will store the generalized crosstab type report template configuration. Joined with **report_template** main table using discriminator "**X**"

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| id | int(11) | PK, FK to **report_template** main table, one to one relationship, joined table on primary key |

***

Table name: **crosstab_template_details**

This table will store the crosstab type report template details configuration. 

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| crosstab_template_id | int(11) | FK to **crosstab_report_template** table |
| attribute_display_name | varchar(255) | |
| attribute_display_sequence | int(11) | |
| field_type | varchar(255) | |
| group_or_aggregate | varchar(255) | |
| model_attribute_name | varchar(255) | |
| sql_function | varchar(255) | |
| sql_type | varchar(255) | |