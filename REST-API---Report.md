TODO: implements security

### 1. Generate Report for Given Report Connector Id

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reports/previewconnector/{reportConnectorId} </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 2. Generate Report for Given Report Connector Details

<table>
<tr>
    <td><strong>Method</strong></td><td> POST </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reports/preview </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#c2-reportconnector"><strong>ReportConnector</strong></a> JSON type object</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 3. Generate and Snap Shot Report for Given Report Connector Id
<table>
<tr>
    <td><strong>Method</strong></td><td> POST</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reports/snapshots/{reportConnectorId} </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 4. Retrieve Snap Shot Report for Given Report Id
<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reports/{reportId} </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>

### 5. Retrieve Reports 
Returned reports include both on demand report (from template) or snap shot reports
<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/reports </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#d1-report"><strong>Report</strong></a> JSON type object</td>
</tr>
</table>