TODO: implements security on REST API

### 1. Retrieve All Data Sources

Method: GET

Syntax: **{http|https}://{host}:{port}/{reportE webapp context}/api/datasources**

Accept: application/json

e.g. 

&nbsp;&nbsp;GET http://reporte-staginguat.rhcloud.com/reporte/api/datasources

&nbsp;&nbsp;Accept: application/json


### 2. Create Data Source

Method: POST

Syntax: **{http|https}://{host}:{port}/{reportE webapp context}/api/datasources**

Content-type: application/json

Accept: application/json

### 3. Update Data Source

Method: PUT

Syntax: **{http|https}://{host}:{port}/{reportE webapp context}/api/datasources**

Content-type: application/json

Accept: application/json

### 4. Retrieve Data Source

Method: GET

Syntax: **{http|https}://{host}:{port}/{reportE webapp context}/api/datasources/{datasourceId}**

Accept: application/json

### 5. Delete Data Source

Method: DELETE

Syntax: **{http|https}://{host}:{port}/{reportE webapp context}/api/datasources/{datasourceId}**

Content-type: application/json

Accept: application/json