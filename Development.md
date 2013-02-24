As a community driven project we are continuously looking for people with great spirit and vision to support us in our efforts!

# I. Get the code
To become involved you will need the following. Please note that you have to preplace 'XXX' with the branch you want to work on (e.g. 2.1.1 for development branch of the first milestone):
* install [Java Development Kit] (http://www.oracle.com/technetwork/java/javase/downloads/index.html) _(*1)_
* install [maven](http://maven.apache.org/download.html) _(*2)_
* install [git](http://git-scm.com/downloads) _(*3)_
* get the code through git: `git clone -b XXX https://github.com/CompendiumNG/CompendiumNG.git` 

**Notes:**
_Linux:_ You should be able to find maven and git in your distributions code repository (the should install the Java development kit automatically as dependency).
_(*1) jdk in Windows:_ You may have to set the environment variable 'JAVA_HOME' as described [here] (https://confluence.atlassian.com/display/CONF26/Set+JAVA_HOME+variable+in+Windows); 
_(*2) maven:_ Preferable version 3+; _Windows:_ You may want to set your environment variables 'MAVEN_HOME' as described [here] (https://blogs.oracle.com/rdara/entry/maven_setup_windows);
_(*3) git:_ If you are new to git and if you and want to get started working on the source code [this article](http://sirupsen.com/starting-with-git/) introduces the basics of git.
 
Also, you can find further instructions on how to build and install the code from GitHub here: [[Download, build and run CompendiumNG from GitHub]].

# II. Start working with the code
In order to work on the CompendiumNG code you may want to use an IDE (integrated development environment) which supports you with syntax highlithing, importing libraries, etc. There are different options for this and we have set up CompendiumNG through 'maven' in a way that does not require you to use a specific IDE. Some of your options are

### Eclipse/STS (Sprint Tool Suit)
[Eclipse/STS] (http://www.springsource.org/downloads/sts-ggts) has the advantage that it comes with 'm2e' and 'git' included, so one you can get everything you need in one download (Thank you to Ron for this hint).

### Eclipse
For your convenience we provide instructions on how to use the Eclipse IDE:
* install [eclipse](http://www.eclipse.org/downloads) _(*1)_
* install [m2e] (http://eclipse.org/m2e/download/) _(*2)_
* You are ready to open the code in eclypse _(*3)_

**Notes:** 
_(*1) eclipse:_ Java edition or SDK should be fine; eclipse is not needed for accessing and building the code but is highly recommended for development; 
_(*2) m2e:_ To install open Eclipse go to 'Help>Install New Software...'. In the field work with enter `http://download.eclipse.org/technology/m2e/releases`. Click 'Add...' and then 'OK'. After a short wait an entry will appear in the list labeled 'Maven Integration for Eclipse', select this entry and click 'Next', 'Next', accept the license and click 'Finish'. M2e will now be downloaded and installed into your eclipse. _(*3):_ Open Eclipes and go to 'File>Import...' select 'maven' 'Existing Maven Projects' then click 'Next'. On the next screen click 'Browse...' and select the directory to which you downloaded the code to and cklick 'ok', 'Next', 'Finish'.

# III. Become involved:
You managed to pull the latest code version from GitHub and want to start working? There are a number of things to look for:
* First up, if you are interested in the development of Compendium please join the [developer mailing list] (http://tech.groups.yahoo.com/group/compendium_dev/) where we discuss current and future development of Compendium. Yes we know, joining Yahoo! groups can be a pain but for now it is the next best thing.
* Have a look at the [[repository rules]] in order to understand how we organize commits to the source code repositry.
* Become familiar with the [[CompendiumNG development future]] to learn about our plans for the near and mid term future of CompendiumNG.
* And of course become familiar with the way how we are using the [[issue tracking system]] and pick an open problem to get started.

# IV. Pushing your changes back to GitHub:
You pulled the code from GitHub, fixed a bug and want to push your changes back? Do the following if you are a memeber of CompendiumNG development team. _(Please note 'XXX' refers to the branch you are working with)_:
* Register your local copy of the code (necessary only the first time after cloning): `git remote set-url origin git@github.com:CompendiumNG/CompendiumNG.git`
* Prepare a summary of your change: `git commit -a -m 'Provide a summary of what you did and why, if applicable refer to an issue #'`
* Contribute your changes back to the GitHub branch: `git push origin XXX`