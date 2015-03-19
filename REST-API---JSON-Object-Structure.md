## 1. DataSources

An envelope for holding multiple Datasource JSON object(s)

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
    <td>List of DataSource JSON object</td>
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
    <td>DataSourceType JSON object</td>
    <td>Datasource type </td>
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
    <td>possible values: MsSQL, MySQL, Oracle</td>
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