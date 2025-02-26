``You can continuously follow the latest developments of CompendiumNG by installing it directly from GitHub. This includes timely access to new features and bug fixes. However, be warned if you do this you are  testing a non released version!

#### Current status of development branch 
(continuously updated through Cloudbees: [![Build Status](https://compendium-ng.ci.cloudbees.com/buildStatus/icon?job=cng-gradle)](https://compendium-ng.ci.cloudbees.com/job/cng-gradle/)

#### List of change in the latest development branch: [[List of Changes in 2.1.3]]

## I. Install required software
Before you can install CompendiumNG from GitHub you need to install the following software on your machine. To download and for instructions on them simply follow these links. If you are running Linux these may already be installed or generally should be available through your package manager. You can also find [[more detailed instructions for Windows|Download, build and run CompendiumNG - detailed windows instructions]] here.

* [Java Development Kit] (http://www.oracle.com/technetwork/java/javase/downloads/index.html) _(*1)_
* ([gradle](http://www.gradle.org) - (used from version from CNG v2.1.2) _(*2)_)
* [git](http://git-scm.com/downloads) _(*3)_

**Notes:**
_(*1) jdk:_ If you only like to test the development version regular 'Java' will be fine. _Windows:_ You may have to set the environment variable 'JAVA_HOME' as described [here] (https://confluence.atlassian.com/display/CONF26/Set+JAVA_HOME+variable+in+Windows); Linux: CNG will not compile with openJDK, you need regular Java. If you are using Ubunu, LinuxMint or another Debian based distribution you may want to [install Java via PPA](http://www.webupd8.org/2012/09/install-oracle-java-8-in-ubuntu-via-ppa.html).
_(*2) gradle:_ You don't actually need to install gradle as the CNG source on Github comes with the Gradle wrapper which will take care of installing and setting up gradle.
_(*3) git:_ If you are new to git and want to get started working on the source code [this article](http://sirupsen.com/starting-with-git/) introduces the basics of git.


## II. Getting and building the source
If you have the above prerequisites installed you can download and build the code as follows. Please note that you have to replace _'XXX'_ with the branch you want to test. For instance if you want to build and test the the current development branch 2.1.5  replace 'XXX' with '2.1.5'.

* get the code: `git clone -b XXX https://github.com/CompendiumNG/CompendiumNG.git`
* switch into the CompendiumNG directory that was just created
* build the code: `.gradlew` / `gradlew.bat` (this will also set up gradle and get all dependencies for you)

This will have created an installer for you ready to be executed in the directory: `application/build`. Simply look for the file that ends _-installer.jar_. For more detailed instructions on how to install the application using the installer look at our page for the [[CompendiumNG installer]]

## III. Staying up to date
Now that all requirements are set you can easily stay up to date:

* switch into the CompendiumNG directory where you keep the source
* download any changes to the code: `git pull`
* re-build the code: `gradlew` / `gradlew.bat` 

### Any comments, suggestions, feedback and experience with the current build version are always welcome!
Simply email us through the Compendium [developer mailing list] (http://tech.groups.yahoo.com/group/compendium_dev/) or created an entry using the [[issue tracking system]].
