## notes valid for version 2.1.3 and later:
  1. installer now doesn't copy/write anything into users home directory except for point 2 
  2. installer writes default configuration files into the installation path. The default configuration is is copied into user home directory during CompendiumNG start if user still doesn't have own configuration.
  3. if you don't override configuration directory then CompendiumNG searches for it in install path and if can't find it there it searches for one in you home directory. This support portable way of running CompendiumNG
  4. when application image is being loaded then CompendiumNG check if it has legacy location (System/Image...) and remaps it so except for warning in log you will not notice it and images should be loaded correctly. 

## notes
* This applies to CompendiumNG installer which is available from version 2.1.0 (M1) appx. from Feb-18-2013.

## installation procedure
* before installation:
 * step 1 make sure you backed-up your data and configuration
 * step 2 double-check step 1
 
if you have previous installation of Compendium you should know that CompendiumNG team made 
an effort to eliminate risk that CompendiumNG messes up your existing data. Note that there is different directory structure layout (see below) in CompendiumNG. However we are just people and something could be forgotten so really make your backup even if you think you don't have to. 

If you have previous installation of released version of CompendiumNG (2.1.0 is the first one)
you should make also backup of you configurations (~/.compendiumng) directory before starting installation.
Note that there is no GUI configuration tool anywhere in CompendiumNG application so you have to edit any *.properties file with help of any current text editor if you need to merge in your configuration modifications. 

The installer is built with help of [[Izpack | http://www.izpack.org ]]. Installation 
can be run with graphical GUI or on the console. 

run installer 
* either as: java -jar CompendiumNG-installer.jar (GUI mode)
* or as java -jar CompendiumNG-installer.jar -console (in text mode)
console installation seems to be broken in the Izpack project so you better use GUI

and of course, any decent Operating system should allow to run it via double-click
prerequisite here is correctly installed java.

## after install

### directory layout
CompendiumNG is trying to stick with principle that user data, application, and configuration should be strictly separated. CompendiumNG installs into three main locations. You can change any of these locations as you wish but bear in mind that once you change it, data in location which is not configured becomes invisible to the CompendiumNG applications. By default CompendiumNG uses following locations:

* configuration directory: linux: ~/compendiumng_config, windows: %USER_HOME%/compendiumng_config
 * ~~can't be changed unless you modify the source code~~ can be changed with -Ddir.data=... and in fact should be set in startup script unless you want the data to be place directly in installation path (which is probably the case only for portable installation).
 * there is main configuration file main.properties which defines many aspects of the CompendiumNG application. From this file you can read other locations or change them. 
 * other user configuration files will go here
* user data directory - see note above abour user data directory
 * ~~default on Linux (~/CompendiumNG-data), Windows (%USER_HOME%/CompendiumNG-data) this is where all map/database data are stored ~~
 * each database have its' own directory
 * linked files are stored in directory that is shared among all databases
* backup directory (default: user data directory -> data/backup)) but it is strongly encouraged  to put it on another physical drive
* export directory (default: user data directory -> data/export)) but it is strongly encouraged  to put it on another physical drive
 * this is used whenever you use the export functions
* ~~application~~ installation directory (Linux default: ~/CompendiumNG, Win default: %USER_HOME%/CompendiumNG)
 * Don't store any data to this directory since with next update it will be overwritten.
 * if there is some configuration file in the application directory then it is a bug with exception 
of *.default which are default configuration that should be kept there.
 * It is assumed that ~~application~~ installation location might be system area and that user running CompendiumNG is not able to write to the location. So feel free to report any occurrence when CompendiumNG modifies,stores or deletes some file in the ~~application~~ installation directory (with exception of the installer)

## first run
during first run any directory that is configured/needed will be checked for existence and created
so you don't have to worry if they don't exist before you start the application first time. From version 2.1.3 this is even valid for user configuration directory including its' content (configuration files)

There is also log file so if you have problems to run installation which you are not able to resolve at your own head over to the [Issue tracking system] or ask in the [CompendiumNG discussion mail-list/phorum]

