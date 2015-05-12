This section will describe the setup required for eclipse IDE (Luna SR1)

Note: 
* for Eclipse Kepler, need to apply the additional plugin to support Java8.

* for Eclipse Luna SR2, need to install via install new software (using location : http://download.jboss.org/jbosstools/updates/webtools/luna/), select "JBossAS Tools" component to install

### Step 1: Clone the remote git repository

Under the Eclipse's Git Repository perspective window, click on the icon with label "Clone a Git Repository and add the clone to this view", specify the remote git repository url as https://github.com/ReportEOrg/ReportBay.git

### Step 2: Import the Project into Eclipse
Take note of the absolute path of the working directory in the Eclipse's Git Repository perspective window.

Select **"File"** --> **"Import" **--> **"Existing Maven Project"**

Paste the absolute path as the "Root Directory" and click "Browse", ensure all maven modules are checked.

Click **"Finish"** to start importing the project as maven project.

Check and resolve any error if found after the import completed. 

### Step 3: Add WildFly Server Adapter Support to Eclipse
In the "Servers" perspective window, right click and select **"New"** --> **"Server"**

Click on the **"download additional server adapters"** link as below
![Download Server Adapter](https://github.com/ReportEOrg/ReportBay/wiki/image/eclipse/downloadServerAdapter.png)

Eclipse will scan for available adapter(s) for install, select the **"JBossAS Tools"** and click **"Next"** 

![JBoss AS Tools](https://github.com/ReportEOrg/ReportBay/wiki/image/eclipse/jbossASTools.png)

Accept the license
![Accept License](https://github.com/ReportEOrg/ReportBay/wiki/image/eclipse/license.png)

### Step 4: Configure WildFly Server Instance in Eclipse
Once step 3 completed. **"WildFly 8.x"** configuration will appear under **"JBoss Community"** folder.
Select and click **"Next"**
![Define New Server](https://github.com/ReportEOrg/ReportBay/wiki/image/eclipse/defineNewServer.png)

In the "Create a New Server Adapter" screen, click "Next", leave the setting as default
![Create New Server Adapter](https://github.com/ReportEOrg/ReportBay/wiki/image/eclipse/createNewServerAdapter.png)

Use **"Browse.."** button to specify the WildFly installation home directory
Ensure Runtime JRE is using java 8 (preferred jdk instead of JRE)
Click **"Finish"** to complete.
![JBoss Runtime](https://github.com/ReportEOrg/ReportBay/wiki/image/eclipse/jbossRuntime.png)


Try verify that the server can be startup without error.