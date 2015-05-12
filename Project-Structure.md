## 1. Project Maven Module Structure

***

The project maven structure is organized in the following way

* reportbay <br/>
 * log4j2-config<br/>
 * report-common <br/>
 * report-ear <br/>
 * report-rest <br/>
 * report-features <br/>
   * report-[feature] <br/>

|Maven Module | Packaging | Remarks| 
|----|----|------|
| reportbay | pom | Root folder |
| log4j2-config | jar | log4j2 configuration jar file |
| report-common | jar | Common code reference across whole project |
| report-ear | ear | EAR wrapper for packaging modules into EAR file |
| report-rest | war | Contain the REST API endpoints hosted as web application |
| report-features | pom | Parent folder for all features |
| report-[feature] | jar/ejb | feature specific sub module |

## 2. Feature Module Package Structure

***

Each feature specific module is organized in the following main structure
* org.reportbay
 * [feature]
   * dao
     * impl
      * exception
    * domain
    * service
      * impl
      * exception


| Package | Remarks |
|------|------------|
| dao | data access object layer, usually contain sub package "impl" and "exception". No business logic. So dao should not referencing another dao |
| domain | domain object like data transfer object (DTO) or entity object for JPA |
| service | service layer, usually contain sub package "impl" and "exception". Contain the business logic. care should be taken to avoid cyclic dependency injection when designing the required service| 