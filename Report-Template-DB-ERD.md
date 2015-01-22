![Report TEmplate DB ERD Diagram](https://github.com/ReportEOrg/ReportE/wiki/image/report_template_ERD.png)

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
 