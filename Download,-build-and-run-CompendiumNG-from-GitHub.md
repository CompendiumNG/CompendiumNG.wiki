You can continuously follow the latest developments of CompendiumNG by installing it directly from GitHub. This includes timely access to new features and bug fixes. However, be warned if you do this you are  testing a non released version!

Before you can install CompendiumNG from GitHub you need to install the following software on your machine. To download and for instructions on them simply follow these links. If you are running Linux these may already be installed or generally should be available through your package manager:
* [maven](http://maven.apache.org/download.html) (preferable 3+)
* [git](http://git-scm.com/downloads)

# I. Getting and building the source
If you have the above packages installed you can download and build the code as follows. Please note that you have to preplace 'XXX' with the branch you want to test. For instance if you want to build and test the main branch replace 'XXX' with 'master. For a summary of the different branches and their build status see 'Current status of branches' below.
* get the code: `git clone -branch=XXX https://github.com/CompendiumNG/CompendiumNG.git`
* switch into the CompendiumNG directory that was just created
* build the code: `mvn package` (this will also get all dependencies for you)

### Current status of branches (continuously updated through Cloudbees)

Cloudbees: [![Build Status](https://compendium-ng.ci.cloudbees.com/job/compendium-ng/badge/icon)](https://compendium-ng.ci.cloudbees.com/job/compendium-ng/)

# II. Install and run the code
### Linux
* move to the CompendiumNG directory created by git (usually `~/CompendiumNG`)
* execute the installer `./Install-linux.sh`
* change to the Compendium directory: `~/Compendium`
* run `Compendium.sh`

# Staying up to date
To refresh your code with the latest version simply:
* Change to your CompendiumNG folder previously created by git (see I. above)
* Get the latest code changes: `git pull origin XXX` _(Currently XXX would be M1)_
* Build the code: `mvn package` (this will also get all dependencies for you)
* Now you are ready to install the and run the latest version (see II. above)

### Any comments, suggestions, feedback and experience with the current build versions are always welcome!
Simply email us through the Compendium [developer mailing list] (http://tech.groups.yahoo.com/group/compendium_dev/) or created an entry using the [[issue tracking system]].
