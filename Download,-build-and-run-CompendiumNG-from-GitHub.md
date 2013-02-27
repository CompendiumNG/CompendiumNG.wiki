You can continuously follow the latest developments of CompendiumNG by installing it directly from GitHub. This includes timely access to new features and bug fixes. However, be warned if you do this you are  testing a non released version!

### version 2.1.0 (M1a and later) ###
From version 2.1.0 you can download installer that will install CompendiumNG for your.
go to [[ CompendiumNG installer ]]

### There is a guide for [[building and running CompendiumNG in Windows]]!

Before you can install CompendiumNG from GitHub you need to install the following software on your machine. To download and for instructions on them simply follow these links. If you are running Linux these may already be installed or generally should be available through your package manager:
* [maven](http://maven.apache.org/download.html) (preferable 3+)
* [git](http://git-scm.com/downloads)

# I. Getting and building the source
If you have the above packages installed you can download and build the code as follows. Please note that you have to preplace 'XXX' with the branch you want to test. For instance if you want to build and test the main branch replace 'XXX' with 'master. For a summary of the code stability of the current development branch (M1) see 'Current status of branch' below.
* get the code: `git clone -b XXX https://github.com/CompendiumNG/CompendiumNG.git`
* switch into the CompendiumNG directory that was just created
* build the code: `mvn package` (this will also get all dependencies for you)

### Current status of development branch (continuously updated through Cloudbees)

M1 status on Cloudbees: [![Build Status](https://compendium-ng.ci.cloudbees.com/job/compendium-ng/badge/icon)](https://compendium-ng.ci.cloudbees.com/job/compendium-ng/)

### You can look here for a [[List of Changes in 2.1.1]]

# II. Install and run the code
### Linux
* move to the CompendiumNG directory created by git (usually `~/CompendiumNG`)
* execute the installer `./Install-linux.sh`
* change to the Compendium directory: `~/Compendium`
* run `Compendium.sh`

# Staying up to date
### Linux
To refresh your code with the latest version simply do the following. But beware **this is for testing purposes only! It will delete any current data**:
* change to your CompendiumNG folder previously created by git (see I. above)
* run `./Update_install_Linux.sh`

### Any comments, suggestions, feedback and experience with the current build version are always welcome!
Simply email us through the Compendium [developer mailing list] (http://tech.groups.yahoo.com/group/compendium_dev/) or created an entry using the [[issue tracking system]].
