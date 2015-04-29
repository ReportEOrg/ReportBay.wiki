## A1. DataSources

An envelope for holding multiple **Datasource** JSON object(s)

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>datasources</strong></td>
    <td>List of <strong>DataSource</strong> JSON object</td>
    <td></td>
</tr>
</table>

## A2. DataSource

Data source configuration details

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for datasource</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Datasource name</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>description</strong></td>
    <td>String</td>
    <td>Datasource Long Description</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>type</strong></td>
    <td><strong>DataBaseType</strong> JSON object</td>
    <td>DataBase type </td>
</tr>
<tr>
    <td>5</td>
    <td><strong>hostname</strong></td>
    <td>String</td>
    <td>Host name in JDBC url specification</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>port</strong></td>
    <td>String</td>
    <td>port in JDBC url specification</td>
</tr>
<tr>
    <td>7</td>
    <td><strong>username</strong></td>
    <td>String</td>
    <td>JDBC connection credential's username</td>
</tr>
<tr>
    <td>8</td>
    <td><strong>password</strong></td>
    <td>String</td>
    <td>JDBC connection credential's password (Need to be masked off)</td>
</tr>
<tr>
    <td>9</td>
    <td><strong>schema</strong></td>
    <td>String</td>
    <td>Schema name in JDBC url specification</td>
</tr>
</table>

## A3. DatabaseType

Database type and driver details

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for database type</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Database type name</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>family</strong></td>
    <td>String</td>
    <td>possible values: <strong>MsSQL, MySQL, Oracle</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>urlPattern</strong></td>
    <td>String</td>
    <td>Predefined url pattern for given JDBC driver </td>
</tr>
<tr>
    <td>5</td>
    <td><strong>driverName</strong></td>
    <td>String</td>
    <td>Pre defined JDBC Driver class name</td>
</tr>
</table>

## A4. Tables

An envelope for holding multiple **Table** JSON object(s)

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>tables</strong></td>
    <td>List of <strong>Table</strong> JSON object(s)</td>
    <td>the <strong>Table</strong> JSON object(s) returned is excluding attributes</td>
</tr>
</table>

## A5. Table

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Table name</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>fieldList</strong></td>
    <td>List of <strong>ColumnMetaData<strong> JSON object(s)</td>
    <td>RESERVED. Not in used</td>
</tr>
</table>

## B1. Models

An envelope for holding multiple **Model** JSON object(s)

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>models</strong></td>
    <td>List of <strong>Model</strong> JSON object(s)</td>
    <td></td>
</tr>
</table>

## B2. Model

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for model</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Model name</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>description</strong></td>
    <td>String</td>
    <td>Model's long description</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>datasource</strong></td>
    <td><strong>DataSource</strong> JSON object </td>
    <td>DataSource used by model</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>attributeBindings</strong></td>
    <td>List of <strong>AttributeBindings</strong> JSON object </td>
    <td></td>
</tr>
<tr>
    <td>6</td>
    <td><strong>query</strong></td>
    <td><strong>ModelQuery</strong> JSON object </td>
    <td></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>table</strong></td>
    <td>String</td>
    <td>table name. OPTIONAL. Only required for "Single Table" approach Model</td>
</tr>
<tr>
    <td>8</td>
    <td><strong>approach</strong></td>
    <td>String</td>
    <td>model approach. Valid values : <strong>SINGLE_TABLE, JOIN_QUERY</strong></td>
</tr>
</table>

## B3. AttributeBindings

Attribute bindings between model's logic attribute vs table actual field

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for attribute binding</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>referencedColumn</strong></td>
    <td>String</td>
    <td>Database's referenced column name</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>alias</strong></td>
    <td>String</td>
    <td>Alias name of the model's logical attribute</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>typeName</strong></td>
    <td>String </td>
    <td>Java SQL field type</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>order</strong></td>
    <td>Integer </td>
    <td>The display order of attributes</td>
</tr>
</table>

## B4. Model Query

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for model query</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>value</strong></td>
    <td>String</td>
    <td>The derived query String</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>joinQuery</strong></td>
    <td>String</td>
    <td>Join query string entered by user</td>
</tr>
</table>

## B5. Model Result

Envelope for holding model related result

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>matchRecordCount</strong></td>
    <td>Integer</td>
    <td>No. of matched record(s). For model preview result ONLY</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>columnNameList</strong></td>
    <td>List of String</td>
    <td>List of column name. For model preview result ONLY</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>columnValueList</strong></td>
    <td>List of String</td>
    <td>List of column value. For return unique value of given model attribute usage ONLY</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>resultRowList</strong></td>
    <td>List of Map</td>
    <td>List of Map, each Map represent 1 matched record row. Map's key is the column name, Map's value is the column value. For model preview result ONLY</td>
</tr>
</table>

## C1. ReportConnectors

Envelope for holding **ReportConnector** JSON object(s)

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>connectors</strong></td>
    <td>List of <strong>LiteReportConnector</strong> JSON object(s)</td>
    <td></td>
</tr>
</table>

## C2. LiteReportConnector

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for report connector</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Name of report connector</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>reportDisplayName</strong></td>
    <td>String</td>
    <td>Display name of report genereated from connector connector setting</td>
</tr>
</table>

## C3. ReportConnector

Flatten container to support various type of report connector(a.k.a. template)

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>type</strong></td>
    <td>String</td>
    <td>Type of report connector. Valid values: <strong>AREA,BAR,COLUMN,LINE,PIE,CROSSTAB</strong></td>
</tr>
<tr>
    <td>2</td>
    <td><strong>cartesianChartTemplate</strong></td>
    <td><strong>CartesianChartTemplate</strong> JSON object</td>
    <td>Valid ONLY for type <strong>AREA,BAR,COLUMN,LINE</strong> </td>
</tr>
<tr>
    <td>3</td>
    <td><strong>pieChartTemplate</strong></td>
    <td><strong>PieChartTemplate</strong> JSON object</td>
    <td>Valid ONLY for type <strong>PIE</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>crossTabTemplate</strong></td>
    <td><strong>CrossTabTemplate</strong> JSON object</td>
    <td>Valid ONLY for type <strong>CROSSTAB</strong></td>
</tr>
</table>

## C4. CartesianChartTemplate
<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for cartesian (Area, Bar, Column, Line) chart template</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>modelId</strong></td>
    <td>Integer</td>
    <td>referenced model's id</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>reportDisplayName</strong></td>
    <td>String</td>
    <td>Generated report name</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>reportQuery</strong></td>
    <td> Map </td>
    <td>always set to null, Not in used</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>templateName</strong></td>
    <td>String</td>
    <td>Report connector's name</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>reportTemplateType</strong></td>
    <td>String</td>
    <td>Report connector type. READ Only. Valid value: <strong>SIMPLE, CUSTOM</strong></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>title</strong></td>
    <td>String</td>
    <td>chart title.</td>
</tr>
<tr>
    <td>8</td>
    <td><strong>showLegend</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's legend. </td>
</tr>
<tr>
    <td>9</td>
    <td><strong>showDataLabel</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's data label.</td>
</tr>
<tr>
    <td>10</td>
    <td><strong>xAxisTitle</strong></td>
    <td>String</td>
    <td>X-Axis title.</td>
</tr>
<tr>
    <td>11</td>
    <td><strong>yAxisTitle</strong></td>
    <td>String</td>
    <td>Y-Axis title.</td>
</tr>
<tr>
    <td>12</td>
    <td><strong>showXAxis</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's X-Axis title.</td>
</tr>
<tr>
    <td>13</td>
    <td><strong>showYAxis</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's Y-Axis title.</td>
</tr>
<tr>
    <td>14</td>
    <td><strong>modelDataLabelField</strong></td>
    <td>String</td>
    <td>data label field with respect to model's attribute alias.</td>
</tr>
<tr>
    <td>15</td>
    <td><strong>modelDataValueField</strong></td>
    <td>String</td>
    <td>data value field with respect to model's attribute alias.</td>
</tr>
<tr>
    <td>16</td>
    <td><strong>modelSeriesGroupField</strong></td>
    <td>String</td>
    <td>data series group field with respect to model's attribute alias.</td>
</tr>
<tr>
    <td>17</td>
    <td><strong>templateSeries</strong></td>
    <td>List of <strong>TemplateSeries</strong> JSON object(s)</td>
    <td>data series list.</td>
</tr>
</table>

## C5. TemplateSeries

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for template series</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Template series display name</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>modelSeriesValue</strong></td>
    <td>String</td>
    <td>Alias name of model attribute correspond to template series display name</td>
</tr>
</table>

## C6. PieChartTemplate

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for cartesian (Area, Bar, Column, Line) chart template</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>modelId</strong></td>
    <td>Integer</td>
    <td>referenced model's id</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>reportDisplayName</strong></td>
    <td>String</td>
    <td>Generated report name</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>reportQuery</strong></td>
    <td> Map </td>
    <td>always set to null, Not in used</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>templateName</strong></td>
    <td>String</td>
    <td>Report connector's name</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>reportTemplateType</strong></td>
    <td>String</td>
    <td>Report connector type. READ Only. Valid value: <strong>SIMPLE, CUSTOM</strong></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>title</strong></td>
    <td>String</td>
    <td>chart title.</td>
</tr>
<tr>
    <td>8</td>
    <td><strong>showLegend</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's legend. </td>
</tr>
<tr>
    <td>9</td>
    <td><strong>categoryName</strong></td>
    <td>String</td>
    <td>category name. RESERVED. not in used.</td>
</tr>
<tr>
    <td>10</td>
    <td><strong>modelCategoryField</strong></td>
    <td>String</td>
    <td>category field with respect to model's attribute alias.</td>
</tr>
<tr>
    <td>11</td>
    <td><strong>modelDataField</strong></td>
    <td>String</td>
    <td>data field with respect to model's attribute alias.</td>
</tr>
<tr>
    <td>12</td>
    <td><strong>dataTypeFormat</strong></td>
    <td>String</td>
    <td>data format. Valid value : <strong>VALUE, PERCENT</strong>.</td>
</tr>
</table>

## C7. CrossTabTemplate

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for cartesian (Area, Bar, Column, Line) chart template</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>modelId</strong></td>
    <td>Integer</td>
    <td>referenced model's id</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>reportDisplayName</strong></td>
    <td>String</td>
    <td>Generated report name</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>reportQuery</strong></td>
    <td> Map </td>
    <td>always set to null, Not in used</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>templateName</strong></td>
    <td>String</td>
    <td>Report connector's name</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>reportTemplateType</strong></td>
    <td>String</td>
    <td>Report connector type. READ Only. Valid value: <strong>SIMPLE, CUSTOM</strong></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>crossTabDetail</strong></td>
    <td>List of <strong>CrossTabTemplateDetail</strong> JSON object(s)</td>
    <td>cross tab details</td>
</tr>
</table>

## C8. CrossTabTemplateDetail

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>attributeDisplayName</strong></td>
    <td>String</td>
    <td>attribute display name</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>attributeDisplaySequence</strong></td>
    <td>Integer</td>
    <td>attribute display sequence</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>fieldType</strong></td>
    <td>String</td>
    <td>Valid values : <strong>ROW, COLUMN</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>groupOrAggregate</strong></td>
    <td>String</td>
    <td>Valid values : <strong>GROUPING, AGGREGATE</strong></td>
</tr>
<tr>
    <td>5</td>
    <td><strong>modelAttributeName</strong></td>
    <td>String</td>
    <td>model attribute name</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>sqlFunction</strong></td>
    <td>String</td>
    <td>Valid values : <strong>GROUPBY, AVG, COUNT, FIRST, LAST, MAX, MIN, SUM</strong></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>sqltype</strong></td>
    <td>String</td>
    <td>Valid values : <strong>ARRAY, BIGINT, BINARY, BIT, BLOB, BOOLEAN, CHAR, CLOB, DATALINK, DATE, 
	DECIMAL, DISTINCT, DOUBLE, FLOAT, INTEGER, JAVA_OBJECT, LONGNVARCHAR, LONGVARBINARY, LONGVARCHAR, NCHAR, NCLOB, NULL, NUMERIC, NVARCHAR, OTHER, REAL, REF, ROWID, SMALLINT, SQLXML, STRUCT, TIME, TIMESTAMP,  TINYINT, VARBINARY, VARCHAR</strong></td>
</tr>
</table>

## D1. Report

Envelope for holding various report details

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>type</strong></td>
    <td>String</td>
    <td>Report type. Valid values : <strong>AREA, BAR, COLUMN, LINE, PIE </strong></td>
</tr>
<tr>
    <td>2</td>
    <td><strong>cartesianChartReport</strong></td>
    <td><strong>CartesianChartReport</strong> JSON object</td>
    <td>Only valid for type <strong>AREA, BAR, COLUMN, LINE</strong></td>
</tr>
<tr>
    <td>3</td>
    <td><strong>pieChartReport</strong></td>
    <td><strong>PieChartReport</strong> JSON object</td>
    <td>Only valid for type <strong>PIE</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>crossTabReport</strong></td>
    <td><strong>CrossTabReport</strong> JSON object</td>
    <td>Only valid for type <strong>CROSSTAB</strong></td>
</tr>
</table>

## D2. CartesianChartReport

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>reportName</strong></td>
    <td>String</td>
    <td>Name of report</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>reportType</strong></td>
    <td>String</td>
    <td>Report classification type. Valid value: <strong> SIMPLE</strong> for chart type report, <strong>CUSTOM</strong> for composite type report</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>title</strong></td>
    <td>String</td>
    <td>Report title</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>showLegend</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's legend</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>xAxisTitle</strong></td>
    <td>String</td>
    <td>Chart's X-Axis title</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>yAxisTitle</strong></td>
    <td>String</td>
    <td>Chart's Y-Axis title</td>
</tr>
<tr>
    <td>7</td>
    <td><strong>showXAxis</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide X-Axis title</td>
</tr>
<tr>
    <td>8</td>
    <td><strong>showYAxis</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide Y-Axis title</td>
</tr>
<tr>
    <td>9</td>
    <td><strong>showDataLabel</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide data label</td>
</tr>
<tr>
    <td>10</td>
    <td><strong>chartDataSeries</strong></td>
    <td>List of <strong>ChartSeries</strong> JSON object(s)</td>
    <td></td>
</tr>
</table>

## D3. ChartSeries

Cartesian chart's series

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>seriesName</strong></td>
    <td>String</td>
    <td>Name of chart series</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>seriesData</strong></td>
    <td>Map</td>
    <td>contain the result of the series, where map's key is the series data label and value is the series data value</td>
</tr>
</table>

## D4. PieChartReport

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>reportName</strong></td>
    <td>String</td>
    <td>Name of report</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>reportType</strong></td>
    <td>String</td>
    <td>Report classification type. Valid value: <strong> SIMPLE</strong> for chart type report, <strong>CUSTOM</strong> for composite type report</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>title</strong></td>
    <td>String</td>
    <td>Report title</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>showLegend</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's legend</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>showDataLabel</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide data label</td>
</tr>
<tr>
    <td>6</td>
    <td><strong>dataTypeFormat</strong></td>
    <td>String</td>
    <td>Data format type. Valid values: <strong>VALUE, PERCENT</strong></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>categoryData</strong></td>
    <td>List of Map</td>
    <td>Each map represent a category, where the map key is label and value is number</td>
</tr>
</table>

## D5. CrossTabReport

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>reportName</strong></td>
    <td>String</td>
    <td>Name of report</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>reportType</strong></td>
    <td>String</td>
    <td>Report classification type. Valid value: <strong> SIMPLE</strong> for chart type report, <strong>CUSTOM</strong> for composite type report</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>attributes</strong></td>
    <td>List of <strong>CrossTabAttribute</strong> JSON object(s)</td>
    <td></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>resultSet</strong></td>
    <td>List of Map</td>
    <td></td>
</tr>
</table>

## D6. CrossTabAttribute

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>attributeDisplaySequence</strong></td>
    <td>Integer</td>
    <td>attribute display sequence</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>fieldType</strong></td>
    <td>String</td>
    <td>Valid values : <strong>ROW, COLUMN</strong></td>
</tr>
<tr>
    <td>3</td>
    <td><strong>groupOrAggregate</strong></td>
    <td>String</td>
    <td>Valid values : <strong>GROUPING, AGGREGATE</strong></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>metaData</strong></td>
    <td><strong>MetaData</strong> JSON object</td>
    <td></td>
</tr>
</table>

## D7. MetaData

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>className</strong></td>
    <td>String</td>
    <td></td>
</tr>
<tr>
    <td>2</td>
    <td><strong>label</strong></td>
    <td>String</td>
    <td></td>
</tr>
<tr>
    <td>3</td>
    <td><strong>order</strong></td>
    <td>Integer</td>
    <td></td>
</tr>
<tr>
    <td>4</td>
    <td><strong>typeName</strong></td>
    <td>String</td>
    <td></td>
</tr>
</table>

## E1. ScheduleTasks

<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>scheduleTasks</strong></td>
    <td>List of <strong>ScheduleTask</strong> JSON object</td>
    <td></td>
</tr>
</table>

## E2. ScheduleTask
<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for schedule task</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Name of schedule task</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>reportConnectorId</strong></td>
    <td>Integer</td>
    <td>report connector id that will be processed by scheduler </td>
</tr>
<tr>
    <td>4</td>
    <td><strong>callbackUrl</strong></td>
    <td>String</td>
    <td>Optional call back url for schedule task</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>schedule</strong></td>
    <td><strong>Schedule</strong> JSON object type</td>
    <td> </td>
</tr>
</table>

## E3. Schedule
<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>year</strong></td>
    <td>String</td>
    <td>Valid value : 1970 to 2099 <br> Additional cron expression character supported.<br> *: wildcard <br> - : range (e.g. 2015-2016) <br> , : value separator (e.g. 2015, 2016) <br> / : increments </td>
</tr>
<tr>
    <td>2</td>
    <td><strong>month</strong></td>
    <td>String</td>
    <td>Valid value : 1 to 12 <br> Additional cron expression character supported.<br> *: wildcard <br> - : range (e.g. 1-12) <br> , : value separator (e.g. 1, 3, 5) <br> / : increments </td>
</tr>
<tr>
    <td>3</td>
    <td><strong>dayOfWeek</strong></td>
    <td>String</td>
    <td>Valid value: 1 to 7 <br> Additional cron expression character supported.<br> *: wildcard <br> - : range (e.g. 1-7) <br> , : value separator (e.g. 1, 3, 5) <br> / : increments <br> L : Last day of week  </td>
</tr>
<tr>
    <td>4</td>
    <td><strong>dayOfMonth</strong></td>
    <td>String</td>
    <td>Valid value: 1 to 31 <br> Additional cron expression character supported.<br> *: wildcard <br> - : range (e.g. 1-10) <br> , : value separator (e.g. 1, 3, 5) <br> / : increments <br> L : Last day of week <br> W : weekday </td>
</tr>
<tr>
    <td>5</td>
    <td><strong>hour</strong></td>
    <td>String</td>
    <td>Valid value: 0 to 23 <br> Additional cron expression character supported.<br> *: wildcard <br> - : range (e.g. 1-10) <br> , : value separator (e.g. 1, 3, 5) <br> / : increments </td>
</tr>
<tr>
    <td>6</td>
    <td><strong>minute</strong></td>
    <td>String</td>
    <td>Valid value: 0 to 59 <br> Additional cron expression character supported.<br> *: wildcard <br> - : range (e.g. 1-10) <br> , : value separator (e.g. 1, 3, 5) <br> / : increments </td>
</tr>
</table>

## F1. Publish
<table>
<tr>
    <th>#</th>
    <th>Attribute Name</th>
    <th>Attribute Type</th>
    <th>Remarks</th>
</tr>
<tr>
    <td>1</td>
    <td><strong>option</strong></td>
    <td>String</td>
    <td>publish option: e.g. "Drop Box" </td>
</tr>
<tr>
    <td>2</td>
    <td><strong>publishName</strong></td>
    <td>String</td>
    <td>publish file name (with file extension if applicable)</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>params</strong></td>
    <td>Properties</td>
    <td>Publish service required parameters in key value pair, please refer to individual publish service requirement on parameter(s) name</td>
</tr>

</table>