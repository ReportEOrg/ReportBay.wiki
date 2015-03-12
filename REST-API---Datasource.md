TODO: implements security on REST API

### 1. Retrieve All Data Sources

<table>
<tr>
<td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
<td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/datasources </td>
</tr>
<tr>
<td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
<td><strong>Accept</strong></td><td>application/json </td>
</tr>
</table>
e.g. 

&nbsp;&nbsp;GET http://reporte-staginguat.rhcloud.com/reporte/api/datasources

&nbsp;&nbsp;Accept: application/json


### 2. Create Data Source

<table>
<tr>
<td><strong>Method</strong></td><td> POST</td>
</tr>
<tr>
<td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/datasources </td>
</tr>
<tr>
<td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
<td><strong>Accept</strong></td><td>application/json </td>
</tr>
</table>

### 3. Update Data Source

<table>
<tr>
<td><strong>Method</strong></td><td> PUT </td>
</tr>
<tr>
<td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/datasources </td>
</tr>
<tr>
<td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
<td><strong>Accept</strong></td><td>application/json </td>
</tr>
</table>

### 4. Retrieve Data Source

<table>
<tr>
<td><strong>Method</strong></td><td> GET</td>
</tr>
<tr>
<td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/datasources/{datasourceId} </td>
</tr>
<tr>
<td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
<td><strong>Accept</strong></td><td>application/json </td>
</tr>
</table>


### 5. Delete Data Source

<table>
<tr>
<td><strong>Method</strong></td><td> DELETE</td>
</tr>
<tr>
<td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/datasources/{datasourceId} </td>
</tr>
<tr>
<td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
<td><strong>Accept</strong></td><td>application/json </td>
</tr>
</table>

### 6. Get Name of Table(s) for a Given Data Source

<table>
<tr>
<td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
<td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/datasources/{datasourceId}/tables </td>
</tr>
<tr>
<td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
<td><strong>Accept</strong></td><td>application/json </td>
</tr>
</table>