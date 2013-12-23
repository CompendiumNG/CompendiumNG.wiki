_The following steps were tried on Windows 7 32 bit_

# 0. Gradle Wrapper
## From version 2.1.4 in order to build CNG issue just this one command 
1. bash gradlew (on Linux,Mac)
or
2. gradlew.bat (on Windows)

# 1. Get the required tools
To build CompendiumNG you have to install ~~Maven~~ Gradle and JDK (version 7 is recommended). Setting environment variables is necessary to make the tool-chain work. ~~Maven~~ Gradle needs to know where the JDK is.
<del>
## Maven
1. Download [Maven (Binary zip)] (http://maven.apache.org/download.cgi)
2. Unpack the ZIP into a folder, such as `C:\temp\apache-maven-3.0.4`
3. Put `C:\temp\apache-maven-3.0.4\bin` in your PATH environment variable. See section "Remark" for details
4. Open a command prompt and issue `mvn --version`: check that a message like _'mvn' is not recognized as an internal or external command, operable program or batch file_ does not appear
</del>

## Gradle
1. Download current stable version of [Gradle (Binary zip)] (http://www.gradle.org/downloads)
2. Unpack the ZIP into a folder, such as `C:\app\gradle
3. Put `C:\app\gradle\bin` in your PATH environment variable. See section "Remark" for details
4. Open a command prompt and issue `gradle -version`: check that a message like _'gradle' is not recognized as an internal or external command, operable program or batch file_ does not appear. 

#### Remark - How to add a directory in the PATH environment variable:
1. Click start button and search for `Edit system environment variables`, then start it. Click on `Environment Variables...`
2. Select PATH from System Variables and add the desired directory, separated from the other by a `;`

A command line approach:
1. Open `cmd` as an administrator
2. Issue `SET PATH=%PATH%;directory`. `directory` is a place-holder for your dir. For example `set path=%path%;C:\app\gradle\bin`

## Java Development Kit (JDK)
1. Go to http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html (Oracle Technology -> Network -> Java -> Java SE -> Downloads)
2. Download JDK for Windows x86
3. Run the downloaded installer. It may install also the JRE (Java Runtime Environment), which is required for running Java applications (JAR files)
4. Set environment variable `JAVA_HOME` to the base directory of the JDK which has been just installed. The directory could be `C:\Program Files\Java\jdk1.7.0_11` and the process is analogy to setting PATH for Gradle.

## git [optional]
Git is a DVCS tool. Read more about it here: [[http://git-scm.com/]]
To download git for windows (command line) download it from here: [[http://code.google.com/p/msysgit/downloads/list?q=full+installer+official+git]]

# 2. Get the sources
1. If you have installed git you can download the content of the [[CompendiumNG GitHub repository  | https://github.com/CompendiumNG/CompendiumNG ]] - good set of tutorials can be found [[here | https://help.github.com/ ]]. The magic command to fetch the CompendiumNG repository is: 
    git clone -b XXX git://github.com/CompendiumNG/CompendiumNG.git
Please note that you have to replace 'XXX' with the branch you want to test. For instance if you want to build and test the the branch 2.1.1 branch replace 'XXX' with '2.1.1'. Alternatively you can for the repository directly on Github. If you don't want to install git or you want just to download source code  just continue reading ...
2. To download the sources as a ZIP from https://github.com/CompendiumNG/CompendiumNG/
3. Select the desired branch to build. To have an idea about which branch to build, look at the [[repository rules|https://github.com/CompendiumNG/CompendiumNG/wiki/Repository-Rules]]
3. Unpack the sources to a folder, like `C:\workspace\CompendiumNG-parent`. If you see pom.xml use maven, if you see build.gradle use gradle. 

## 3. Run Gradle
1. Open a command prompt and move to the sources folder e.g. `cd C:\workspace\CompendiumNG-parent`. 
2. Issue `gradle`
3. Check that the message BUILD SUCCESS appears in the log of Gradle (it will take few minutes)
4. You find the JAR of CompendiumNG installer in `C:\workspace\CompendiumNG-parent\build`. Simply look for the file that ends in _-installer.jar_. Double click should start the installer, otherwise right click and select 'Open With Java Runtime'. For more detailed instructions on how to install the application using the installer look at our page for the CompendiumNG installer

## 4. Run Maven
1. Open a command prompt and move to the sources folder e.g. `cd C:\workspace\CompendiumNG-parent`. 
2. Issue `mvn clean package`
3. Check that the message BUILD SUCCESS appears in the log of Maven (it will take few minutes)
4. You find the JAR of CompendiumNG installer in `C:\temp\CompendiumNG-parent\target`. Simply look for the file that ends in _-installer.jar_. Double click should start the installer, otherwise right click and select 'Open With Java Runtime'. For more detailed instructions on how to install the application using the installer look at our page for the CompendiumNG installer
