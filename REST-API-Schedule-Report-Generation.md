TODO: implements security

### 1. List Scheduled Report Generation Tasks

<table>
<tr>
    <td><strong>Method</strong></td><td> GET </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/schedules </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#e1-scheduletasks"><strong>ScheduleTasks</strong></a> JSON type object</td>
</tr>
</table>

### 2. Create Scheduled Report Generation Task

<table>
<tr>
    <td><strong>Method</strong></td><td> POST</td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/schedules </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/jsob </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#e2-scheduletask"><strong>ScheduleTask</strong></a> JSON type object </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#e2-scheduletask"><strong>ScheduleTask</strong></a> JSON type object</td>
</tr>
</table>

### 3. Update Scheduled Report Generation Task

<table>
<tr>
    <td><strong>Method</strong></td><td> PUT </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/schedules/{scheduleTaskId} </td>
</tr>
<tr>
    <td><strong>Content-type</strong></td><td> application/jsob </td>
</tr>
<tr>
    <td><strong>Request Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#e2-scheduletask"><strong>ScheduleTask</strong></a> JSON type object </td>
</tr>
<tr>
    <td><strong>Accept</strong></td><td>application/json </td>
</tr>
<tr>
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#e2-scheduletask"><strong>ScheduleTask</strong></a> JSON type object</td>
</tr>
</table>

### 4. Retrieve Scheduled Report Generation Task

<table>
<tr>
    <td><strong>Method</strong></td><td> PUT </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/schedules/{scheduleTaskId} </td>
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
    <td><strong>Response Body</strong></td><td> <a href="https://github.com/ReportEOrg/ReportBay/wiki/REST-API---JSON-Object-Structure#e2-scheduletask"><strong>ScheduleTask</strong></a> JSON type object</td>
</tr>
</table>

### 5. Delete Scheduled Report Generation Task

<table>
<tr>
    <td><strong>Method</strong></td><td> DELETE </td>
</tr>
<tr>
    <td><strong>Syntax</td><td> {http|https}://{host}:{port}/{ReportBay webapp context}/api/schedules/{scheduleTaskId} </td>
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