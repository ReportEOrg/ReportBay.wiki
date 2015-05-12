TODO: implements SecurityTODO: implements security

### 1. Retrieve Publish Options

Base on the credential info in login session, retrieve the publish option(s) configured in the credential profile.

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/publish/options </td>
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
    <td><strong>Response Body</strong></td><td> PublishOptions JSON type object</td>
</tr>
</table>

### 2. Publish Content 

Publish content provided by UI framework based on the publish configuration of credential.

<table>
<tr>
    <td><strong>Method</strong></td><td> POST </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/publish </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#f1-publish"><strong>Publish</strong></a> JSON type object </td> 
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> - </td>
</tr>
</table>

Note: Please refer to individual publish service for parameters required