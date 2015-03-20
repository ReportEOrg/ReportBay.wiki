## 1. DataSources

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

## 2. DataSource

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

## 3. DatabaseType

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

## 4. Tables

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

## 5. Table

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

## 6. Models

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

## 7. Model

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

## 8. AttributeBindings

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

## 9. Model Query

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

## 10. Model Result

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

## 11. ReportConnectors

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
    <td>List of <strong>ReportConnector</strong> JSON object(s)</td>
    <td></td>
</tr>
</table>

## 12. ReportConnector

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
    <td><strong>id</strong></td>
    <td>Integer</td>
    <td>Identity key for report connector</td>
</tr>
<tr>
    <td>2</td>
    <td><strong>name</strong></td>
    <td>String</td>
    <td>Report connector's name</td>
</tr>
<tr>
    <td>3</td>
    <td><strong>reportDisplayName</strong></td>
    <td>String</td>
    <td>Generated report name</td>
</tr>
<tr>
    <td>4</td>
    <td><strong>model</strong></td>
    <td><strong>Model</strong> JSON object</td>
    <td>Model used by report connector</td>
</tr>
<tr>
    <td>5</td>
    <td><strong>chartType</strong></td>
    <td>String</td>
    <td>only applicable for chart type report connector. Valid values: <strong>AREA, BAR, COLUMN, LINE, PIE</strong></td>
</tr>
<tr>
    <td>6</td>
    <td><strong>chartTitle</strong></td>
    <td>String</td>
    <td>Chart title. Only applicable for chart type report connector. </strong></td>
</tr>
<tr>
    <td>7</td>
    <td><strong>showLegend</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's legend. Only applicable for chart type report connector. </strong></td>
</tr>
<tr>
    <td>8</td>
    <td><strong>showDataLabel</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's data label. Only applicable for chart type report connector. </strong></td>
</tr>
<tr>
    <td>9</td>
    <td><strong>xAxisTitle</strong></td>
    <td>String</td>
    <td>X-Axis title. Only applicable for cartesian chart type report connector. </strong></td>
</tr>
<tr>
    <td>10</td>
    <td><strong>yAxisTitle</strong></td>
    <td>String</td>
    <td>Y-Axis title. Only applicable for cartesian chart type report connector. </strong></td>
</tr>
<tr>
    <td>11</td>
    <td><strong>showXAxis</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's X-Axis title. Only applicable for cartesian chart type report connector. </strong></td>
</tr>
<tr>
    <td>12</td>
    <td><strong>showYAxis</strong></td>
    <td>boolean</td>
    <td>Flag to show/hide chart's Y-Axis title. Only applicable for cartesian chart type report connector. </strong></td>
</tr>
<tr>
    <td>13</td>
    <td><strong>modelDataLabelField</strong></td>
    <td>String</td>
    <td>Cartesian chart data label field with respect to model's attribute alias. Only applicable for cartesian chart type report connector. </td>
</tr>
<tr>
    <td>14</td>
    <td><strong>modelDataValueField</strong></td>
    <td>String</td>
    <td>Cartesian chart data value field with respect to model's attribute alias. Only applicable for cartesian chart type report connector. </td>
</tr>
<tr>
    <td>15</td>
    <td><strong>modelSeriesGroupField</strong></td>
    <td>String</td>
    <td>Cartesian chart data series group field with respect to model's attribute alias. Only applicable for cartesian chart type report connector.</td>
</tr>
<tr>
    <td>16</td>
    <td><strong>templateSeries</strong></td>
    <td>List of <strong>TemplateSeries</strong> JSON object(s)</td>
    <td>Cartesian chart data series list. Only applicable for cartesian chart type report connector.</td>
</tr>
<tr>
    <td>17</td>
    <td><strong>categoryName</strong></td>
    <td>String</td>
    <td>Pie chart category name. RESERVED. not in used. Only applicable for pie chart type report connector. </td>
</tr>
<tr>
    <td>18</td>
    <td><strong>modelCategoryField</strong></td>
    <td>String</td>
    <td>Pie chart category field with respect to model's attribute alias. Only applicable for pie chart type report connector.</td>
</tr>
<tr>
    <td>19</td>
    <td><strong>modelDataField</strong></td>
    <td>String</td>
    <td>Pie chart data field with respect to model's attribute alias. Only applicable for pie chart type report connector.</td>
</tr>
<tr>
    <td>20</td>
    <td><strong>dataTypeFormat</strong></td>
    <td>String</td>
    <td>Pie chart data format. Valid value : <strong>VALUE, PERCENT</strong>. Only applicable for pie chart type report connector. </strong></td>
</tr>
</table>

## 13. TemplateSeries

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

## 14. Report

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
</table>

## 15. CartesianChartReport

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

## 16. ChartSeries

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

## 17. PieChartReport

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

