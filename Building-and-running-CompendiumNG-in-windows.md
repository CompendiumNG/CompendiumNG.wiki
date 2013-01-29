_The following steps were tried on Windows 7 32 bit_

# 1. Get the required tools for building CompendiumNG and set environment variables
To build CompendiumNG you have to install Maven and JDK. Setting environment variables is necessary to make the toolchain work. Maven needs to know where the JDK is.




## Maven
1. Download [Maven (Binary zip)] (http://maven.apache.org/download.cgi)
2. Unpack the ZIP into a folder, such as `C:\temp\apache-maven-3.0.4`
3. Put `C:\temp\apache-maven-3.0.4\bin` in your PATH environment variable. See section "Remarks" for details
4. Open a command prompt and issue `mvn --version`: check that a message like _'mvn' is not recognized as an internal or external command, operable program or batch file_ does not appear

### Remarks
#### How to add a directory in the PATH environment variable:
1. Click start button and search for `Edit system environment variables`, then start it. Click on `Environment Variables...`
2. Select PATH from System Variables and add the desired directory, separated from the other by a `;`

A command line approach:
1. Open `cmd` as an administrator
2. Issue `SET PATH=%PATH%;directory`. `directory` is a placeholder for your dir. For example `set path=%path%;C:\temp\apache-maven-3.0.4\bin`

## Java Development Kit (JDK)
1. Go to http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html (Oracle Technology -> Network -> Java -> Java SE -> Downloads)
2. Download JDK for Windows x86
3. Run the downloaded installer. It may install also the JRE (Java Runtime Environment), which is required for running Java applications (JAR files)
4. Set environment variable `JAVA_HOME` to the base directory of the JDK which has been just installed. The directory could be `C:\Program Files\Java\jdk1.7.0_11` and the process is analog to setting PATH for Maven.

## git [optional]
Git is a DVCS tool. Read more about it here: [[http://git-scm.com/]]
To download git for windows (command line) download it from here: [[http://code.google.com/p/msysgit/downloads/list?q=full+installer+official+git]]
In case of linux you should be able to find it in your distribution repository (search for git-core)

# 2. Get the sources
1. If you have installed git you can download the content of the [[CompendiumNG GitHub repository  | https://github.com/CompendiumNG/CompendiumNG ]] - good set of tutorials can be found [[here | https://help.github.com/ ]]. The magic command to fetch the CompendiumNG repository is: 
    git clone git://github.com/CompendiumNG/CompendiumNG.git
alternatively you can for the repository directly on Github. If you don't want to install git or you want just to download source code  just continue reading ....
2. To download the sources as a ZIP from https://github.com/CompendiumNG/CompendiumNG/
3. Select the desired branch to build. To have an idea about which branch to build, look at the [[repository rules|https://github.com/CompendiumNG/CompendiumNG/wiki/Repository-Rules]]
3. Unpack the sources to a folder, like `C:\workspace\CompendiumNG`. Be sure that `pom.xml` exists in that folder

# 3. Run Maven
Note: master branch is not very live now, current development work is done in branch M1

1. Open a command prompt and move to the sources folder: `cd C:\workspace\CompendiumNG`. I ran it as an administrator.
2. Issue `mvn package`
3. Check that the message BUILD SUCCESS appears in the log of Maven (it will take few minutes)
4. You find the JAR of CompendiumNG in `C:\temp\CompendiumNG-master\target`. There are two JAR files: `CompendiumNG-2.0.1-SNAPSHOT-jar-with-dependencies.jar` and `CompendiumNG-2.0.1-SNAPSHOT.jar`.

# 4. Put it all together
The JAR file expects a number of other files to be relative to it. So you want to copy everything that is needed into a single directory to execute compendium from:
1. Create a directory from which you can run CompendiumNG (e.g. `md compendiumng` from a command line) 
2. Copy the contents of `C:\Program Files\Compendium` folder from an existing installation of Compendium in the folder `compendiumng` created at the previous step
3. Copy the `CompendiumNG-2.0.1-SNAPSHOT.jar` file that Maven has built in the previous steps, paste it in `compendiumng\system\lib` Rename it `compendium.jar`.

Now you can start CompendiumNG using the 'bat' file in folder `compendiumng`!
