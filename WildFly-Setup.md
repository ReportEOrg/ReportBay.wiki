As WildFly server does not come with MySQL driver pre-installed, this page describe the steps on manually configure the MySQL driver and datasource required.

### Step 1: Download the mysql-driver 
The driver can be downloaded from http://repo1.maven.org/maven2/mysql/mysql-connector-java/5.1.22/

### Step 2: Configure MySQL Driver as WildFly's Module
Under **{wildfly installation home}/modules/system/layers/base**

Create directory structure mysql/mysql-connector-java/main

Under **{wildfly installation home}/modules/system/layers/base/mysql/mysql-connector-java/main**

1. Place the downloaded MySQL driver 
1. Create a new **module.xml** file with the following content

`<?xml version="1.0" encoding="UTF-8"?>`<br>
`<module xmlns="urn:jboss:module:1.1" name="mysql.mysql-connector-java">`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<resources>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<resource-root path="mysql-connector-java-5.1.22.jar"/>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`</resources>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<dependencies>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<module name="javax.api"/>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<module name="javax.transaction.api"/>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<module name="javax.servlet.api" optional="true"/>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`</dependencies>`<br>
`</module>`

### Step 3: Update the Driver and Datasource Configuration
Under **{wildfly installation home}/standalone/configuration/**

Edit the **standalone.xml** to add the following.

1. Locate `<subsystem xmlns="urn:jboss:domain:datasources:2.0">`

1. Add the following DataSource element <br>
`<datasource jta="true" jndi-name="java:jboss/datasources/MySQLDS" pool-name="reportEDS" enabled="true" use-ccm="true">`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<connection-url>jdbc:mysql://localhost/reportbay?autoReconnectForPools=true</connection-url>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<driver-class>com.mysql.jdbc.Driver</driver-class>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<driver>mysql</driver>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<security>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<user-name>dbCredentialId</user-name>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<password>dbCredentialPassword</password>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`</security>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<validation>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<validate-on-match>false</validate-on-match>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<background-validation>false</background-validation>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`</validation>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<timeout>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<set-tx-query-timeout>false</set-tx-query-timeout>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<blocking-timeout-millis>0</blocking-timeout-millis>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<idle-timeout-minutes>0</idle-timeout-minutes>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<query-timeout>0</query-timeout>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<use-try-lock>0</use-try-lock>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<allocation-retry>0</allocation-retry>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<allocation-retry-wait-millis>0</allocation-retry-wait-millis>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`</timeout>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`<statement>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;`<share-prepared-statements>false</share-prepared-statements>`<br>
&nbsp;&nbsp;&nbsp;&nbsp;`</statement>`<br>
`</datasource>`<br>

1. Add the following driver element inside the `<drivers>` elements <br>
`<driver name="mysql" module="mysql.mysql-connector-java"/>`
