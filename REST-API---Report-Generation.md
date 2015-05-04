TODO: implements security

### 1. Generate Report for Given Report Connector Id

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/reportgen/{reportConnectorId} </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportE/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 2. Generate Report for Given Report Connector Details

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/reportgen/generateReportPreview </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportE/wiki/REST-API---JSON-Object-Structure#c2-reportconnector"><strong>ReportConnector</strong></a> JSON type object</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportE/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 3. Generate and Snap Shot Report for Given Report Connector Id
<table>
<tr>
    <td><strong>Method</strong></td><td> POST</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/reportgen/snapshot/{reportConnectorId} </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td>-</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportE/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 3. Retrieve Snap Shot Report for Given Report Id
<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{reportE webapp context}/api/reportgen/snapshot/{reportId} </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td>-</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportE/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>