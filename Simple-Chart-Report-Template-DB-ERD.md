![Report TEmplate DB ERD Diagram](https://github.com/ReportEOrg/ReportBay/wiki/image/report_template_ERD.png)

**NOTE:** Field size subject to change

***

Table Name: **report_template**

This is the main table for report template

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| id    | int(11) | PK, using "ReportTemplate_Gen" generation key in **id_gen** table |
| name | varchar(255) | report template name |
| type | char | report template type "**S**"imple layout or "**C**"ustom (composite/complex) layout |
| report_display_name | varchar(255) | the display name of the generated report|
| template_type | char | field discriminator for different template type, used for deciding which child table to join.   i) "**A**"rea chart <br/> ii)"**B**"ar chart<br/>  iii)"**C**"olumn chart<br/>   iv)"**L**"ine chart  <br/>v) "**P**"ie chart|
| model_id | int(11) | FK to **model** table |

***

Table Name: **report_query**

This table will store the refined query base on report template configuration

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| id    | int(11) | PK, FK to **report_template** table, one to one relationship |
| query | text | the refined report query based on report template setting |
| datasource_id | int(11) | FK to **datasource** table, as report query is to be loosely coupled at application entity mapping, this field is used to relate the data source information for the query instead of going through **report_template** --> **model** --> **datasource** |

***

Table Name: **pie_chart_template**

This table will store the generalized pie chart type report template configuration. Joined with **report_template** main table using discriminator "**P**"

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| id | int(11) | PK, FK to **report_template** main table, one to one relationship, joined table on primary key |
|title | varchar(255) | chart title |
| legend_ind | tinyint(1) | indicator setting for display / hide pie chart legend |
| data_label_ind | tinyint(1) | indicator setting for display / hide data label |
| category_name | varchar(45) | category name ? in used ? |
| model_category_field | varchar(45) | attribute name in model that keep the category name value |
| model_data_field | varchar(45) | attribute name in model that keep the category data value |
| data_type_format | char | data value format type, <br/> "**P**"ercent <br/> "**V**"alue |

***

Table Name: **cartesian_chart_template**

This table will generalized cartesian type (Area, Bar, Column, Line) report template configuration. Joined with the **report_template** main table using discriminator "**A**", "**B**", "**C**" and "**L**".

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| id    | int(11) | PK, FK to **report_template** main table, one to one relationship, joined table on primary key |
| title | varchar(45) | chart title |
| legend_ind | tinyint(1) | indicator setting for display / hide chart legend |
| x_axis_ind | tinyint(1) | indicator setting for display / hide chart x-axis title |
| y_axis_ind | tinyint(1) | indicator setting for display / hide chart y-axis title |
| data_label_ind | tinyint(1) | indicator setting for display / hide data label |
| x_axis_title | varchar(45) | x-Axis title |
| y_axis_title | varchar(45) | y-Axis title |
| model_data_label_field | varchar(45) | attribute field in model that keep the data label (x-axis label value ) |
| model_data_value_field | varchar(45) | attribute field in model that keep the series data value |
| model_data_series_grp_field | varchar(45) | attribute field in model that keep the series group value / series identifier |

***

Table Name: **template_series**

This table store the cartesian chart report template's series configuration

|Field 	| Type 	| Remarks |
|-------|-------|---------|
| id    | int(11) | PK, using "ReportTemplateSeries_Gen" generation key in **id_gen** table |
| name  | varchar(45) | series display name |
| model_series_value | varchar(45) | the series group identifier value used to group result row based on model_data_series_grp_field column specified |
| cart_chart_tmt_id | id | FK to **cartesian_chart_template** table |