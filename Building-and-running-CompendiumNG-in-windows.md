_The following steps were tried on Windows 7 32 bit_

# 1. Get the required tools for building CompendiumNG and set environment variables
To build CompendiumNG you have to install Maven and JDK. Setting environment variables is necessary to make the toolchain work. Maven needs to know where the JDK is.

## Maven
1. Download [Maven (Binary zip)] (http://maven.apache.org/download.cgi)
2. Unpack the ZIP into a folder, such as `C:\temp\apache-maven-3.0.4`
3. Put `C:\temp\apache-maven-3.0.4\bin` in your PATH environment variable. See section "Remarks" for details
4. Open a command prompt and issue `mvn --version`: check that a message like _'mvn' is not recognized as an internal or external command, operable program or batch file_ does not appear

### Remarks
#### How to add a directory in the PATH environment variable
1. Open `cmd` as an administrator
2. Issue `SET PATH=%PATH%;directory`. `directory` is a placeholder for your dir. For example `set path=%path%;C:\temp\apache-maven-3.0.4\bin`

## Java Development Kit (JDK)
1. Go to http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html (Oracle Technology -> Network -> Java -> Java SE -> Downloads)
2. Download JDK for Windows x86
3. Run the downloaded installer. It may install also the JRE (Java Runtime Environment), which is required for running Java applications (JAR files)
4. Set environment variable `JAVA_HOME` to the base directory of the JDK which has been just installed. The directory could be `C:\Program Files\Java\jdk1.7.0_11` and the process is analog to setting PATH for Maven.

# 2. Get the sources
1. Download the sources as a ZIP from https://github.com/CompendiumNG/CompendiumNG/
2. Unpack the sources to a folder, like `C:\temp\CompendiumNG-master`. Be sure that `pom.xml` exists in that folder

# 3. Run Maven
1. Open a command prompt and move to the sources folder: `cd C:\temp\CompendiumNG-master`. I ran it as an administrator.
2. Issue `mvn package`
3. Check that the message BUILD SUCCESS appears in the log of Maven
4. You find the JAR of CompendiumNG in `C:\temp\CompendiumNG-master\target`

# 4. Put it all together
_Although these instructions allow you to obtain a JAR, it couldn't be possible for the author to run it_ **Note:** You are almost there. The jar file expects a number of other files to be relative to it. So you want to copy everything that is needed into a single directory to execute compendium from:
* create a directory from which you can rund CompendiumNG from e.g. `md compendiumng`
* copy the 'jar' file that you have created there make sure it is labeled `compendium.jar`
* copy also the following files there: 'Compendium.bat'; 'Compendium.dtd'; the complete 'System' directory
Now you should be able to start CompendiumNG using the 'bat' file in the directory that you just created
