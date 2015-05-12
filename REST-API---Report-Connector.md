TODO: implements SecurityTODO: implements security

### 1. Retrieve All Report Connectors

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reportconnectors </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> - </td> 
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c1-reportconnectors"><strong>ReportConnectors</strong></a> JSON type object</td>
</tr>
</table>

### 2. Create Report Connector

<table>
<tr>
    <td><strong>Method</strong></td><td> POST</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reportconnectors </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c3-reportconnector"><strong>ReportConnector</strong></a> JSON type object </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c3-reportconnector"><strong>ReportConnector</strong></a> JSON type object</td>
</tr>
</table>

### 3. Update Report Connector

<table>
<tr>
    <td><strong>Method</strong></td><td> PUT </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reportconnectors </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c3-reportconnector"><strong>ReportConnector</strong></a> JSON type object</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c3-reportconnector"><strong>ReportConnector</strong></a> JSON type object</td>
</tr>
</table>

### 4. Retrieve Report Connector

<table>
<tr>
    <td><strong>Method</strong></td><td> GET</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reportconnectors/{reportConnectorId} </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c3-reportconnector"><strong>ReportConnector</strong></a> JSON type object </td>
</tr>
</table>

### 5. Delete Report Connector

<table>
<tr>
    <td><strong>Method</strong></td><td> DELETE</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reportconnectors/{reportConnectorId} </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> - </td>
</tr>
</table>