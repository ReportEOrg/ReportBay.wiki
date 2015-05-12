TODO: implements security

### 1. Retrieve All Models

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b1-models"><strong>Models</strong></a> JSON type object </td>
</tr>
</table>

### 2. Create Model

<table>
<tr>
    <td><strong>Method</strong></td><td> POST</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td><a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object </td>
</tr>
</table>

### 3. Update Model

<table>
<tr>
    <td><strong>Method</strong></td><td> PUT </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/json </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td><a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object</td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object </td>
</tr>
</table>

### 4. Retrieve Model

<table>
<tr>
    <td><strong>Method</strong></td><td> GET</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/mdoels/{modelId} </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object </td>
</tr>
</table>

### 5. Delete Model

<table>
<tr>
    <td><strong>Method</strong></td><td> DELETE</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models/{modelId} </td>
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

### 6. Derive Model Attribute(s)

Derive the model's attribute based on select table ("Simple table") or provided query ("Join Query")

<table>
<tr>
    <td><strong>Method</strong></td><td> PUT </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models/derivemodelattributes</td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td>application/json</td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object </td>
</tr>
</table>

### 7. Generate Preview Result for Model

Generate the preview result based on model attribute(s). Default max. 20 result(s) returned (can be override with optional query param "maxRow")

<table>
<tr>
    <td><strong>Method</strong></td><td> POST </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models/preview</td>
</tr>
<tr>
    <td><strong>Optional Query Param</strong></td><td>maxRow</td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td>application/json</td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b2-model"><strong>Model</strong></a> JSON type object </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b5-model-result"><strong>ModelResult</strong></a> JSON type object </td>
</tr>
</table>

### 8. Retrieve Unique Value for Given Model's Field

Retrieve the unique value for model's given attribute field specified by query param "dataField"

<table>
<tr>
<td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/models/{modelId}/uniquedatafield</td>
</tr>
<tr>
    <td><strong>Query Param</strong></td><td>dataField</td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td>-</td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> - </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#b5-model-result"><strong>ModelResult</strong></a> JSON type object </td>
</tr>
</table>