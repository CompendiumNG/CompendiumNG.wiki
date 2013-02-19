As a community driven project we are continuously looking for people with great spirit and vision to support us in our efforts!

# Prerequisites
To become involved you will need the following. Please note that you have to preplace 'XXX' with the branch you want to work on (e.g. M1 for development branch of the first milestone):
* install [Java Development Kit] () _(*1)_
* install [maven](http://maven.apache.org/download.html) _(*2)_
* install [git](http://git-scm.com/downloads) _(*3)_
* install [eclipse](http://www.eclipse.org/downloads) _(*4)_
* get the code through git: `git clone -b XXX https://github.com/CompendiumNG/CompendiumNG.git` 

**Notes:** 
_(*1) jdk in Windows:_ You may have to set the environment variable 'JAVA_HOME' as described [here] (https://confluence.atlassian.com/display/CONF26/Set+JAVA_HOME+variable+in+Windows); 
_(*2) maven:_ preferable version 3+; _Windows:_ You may want to set your environment variables 'MAVEN_HOME' as described [here] (https://blogs.oracle.com/rdara/entry/maven_setup_windows);
_(*3) git:_ If you are new to git and if you and want to get started working on the source code [this article](http://sirupsen.com/starting-with-git/) introduces the basics of git; _(*4) eclipse:_ java edition or SDK should be fine; eclipse is not needed for accessing and building the code but is highly recommended for development;
 

Also, you can find further instructions on how to build and install the code from GitHub here: [[Download, build and run CompendiumNG from GitHub]].

# Getting started:
You managed to pull the latest code version from GitHub and want to start working? There are a number of things to look for:
* First up, if you are interested in the development of Compendium please join the [developer mailing list] (http://tech.groups.yahoo.com/group/compendium_dev/) where we discuss current and future development of Compendium. Yes we know, joining Yahoo! groups can be a pain but for now it is the next best thing.
* Have a look at the [[repository rules]] in order to understand how we organize commits to the source code repositry.
* Become familiar with the [[CompendiumNG development future]] to learn about our plans for the near and mid term future of CompendiumNG.
* And of course become familiar with the way how we are using the [[issue tracking system]] and pick an open problem to get started.

# Pushing your changes back to GitHub:
You pulled the code from GitHub, fixed a bug and want to push your changes back? Do the following if you are a memeber of CompendiumNG development team. _(Please note 'XXX' refers to the branch you are working with)_:
* Register your local copy of the code (necessary only the first time after cloning): `git remote set-url origin git@github.com:CompendiumNG/CompendiumNG.git`
* Prepare a summary of your change: `git commit -a -m 'Provide a summary of what you did and why, if applicable refer to an issue #'`
* Contribute your changes back to the GitHub branch: `git push origin XXX`