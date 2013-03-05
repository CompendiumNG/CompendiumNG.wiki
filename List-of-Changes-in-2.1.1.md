This page collects changes made to CompendiumNG as part of the 2.1.1 development. In other words everything listed here differs between Compendium 2.0 Beta and CompendiumNG 2.1.1.

# Improvements 
## From a user perspective
There are three major changes in the 2.1.1 release from a user perspective. First, the user interaction with maps has been reworked to make interaction with maps more efficient. You no longer have to scroll around but simply right click and push the map into any direction. When you need to see more or less simply use your mouse wheel to zoom in and out. Second, user data is now clearly separated from the application in a 'data' folder. When upgrading or moving machines you can simply move the data folder, and a new installation will instantly recognize your existing maps. And third, now all user settings are consolidated in a single folder on your machine. In prior versions it sometimes was difficult to find a particular setting if you wanted to change it by hand. Locating these files is now much easier. 

**The changes in detail:** 
* **Zooming in maps using the mouse wheel** - Now you can press [Ctrl] when using the mouse wheel in order to change the zoom level in maps. _(In order to make keyboard shortcuts in Compendium more compatible with other software [F2] was disassociated with zooming)_
* **Map Panning** - You can now just right-click and move your mouse to move your map around
* **File associations** - File associations with external programs are now handled in an OS independent way. That is Compendium no longer requires setting of applications, but uses the default settings of your computer instead.
* **Internet search** - It is now possible to deactivate internet search for node labels. This was particularly requested in the context of handling sensitive content with Compendium.
* **CompendiumNG Installer** - CompendiumNG now has multi-platform installer
* **Directory Layout** - Directory Layout has been changed significantly so it follows data/application/setting separation concepts. See [[CompendiumNG installer]] - chapter "directory layout" for details


## From a development / technical perspective
* **Maven support** - CompendiumNG now handles dependencies through Maven which allows to deal with dependent projects in a dynamic and automatized fashion, hence minimizing manual work related to dependencies.
* **Support of continuous integration (CI)** - After reviewing different [CI solutions](https://github.com/CompendiumNG/CompendiumNG/issues/34) CompendiumNG development in now making use of [[ Cloudbees | http://www.cloudbees.com]] for improved agile development support. It also allows us to provide an up to date build status of the development branch of CompendiumNG.
* **Improved logging and testing** - CompendiumNG no longer relies on System.out/err and is setup for supporting automated testing of functionalities and code.
* **Code clean up** - The code of CompendiumNG was cleaned up. This includes for example: removing jar dependencies; dependencies on proprietary Sun API; reference to discontinued libraries (e.g fobs); referral to updated libraries in dependencies; etc.
* **Review of open bugs on Compendium bugzilla** - We reviewed all known open bugs and open support queries for Compendium 2.0 on its' bugzilla. In total more than 100 issues were reviewed and migrated as part of this process.

# Bug fixes

* **Compendium is stuck on top** - The infamous bug of compendium being stuck on top of all windows, in effective disabling Alt+Tab, etc. was fixed!
* **Welcome screen in help** - The welcome screen entry in the help menu which would cover an open project was removed.
* **Delay in opening maps when audio feedback is activated** - Audio feedback was removed from CompendiumNG M1.
* **SQL database tables** - CompendiumNG now correctly generates tables for database on MySQL 5.5 and on.
* **Scribble layer zoom** - We ensured that the scribble layer zooms correctly with the nodes view.
* **File permissions under Linux** - File permissions under Linux are now set correctly.
* **Missing images in help files** - Missing images in the Compendium help were added.

**There is also [[a list of all changes done in 2.1.1 in our issue system | https://github.com/CompendiumNG/CompendiumNG/issues?milestone=1&page=1&state=closed ]].**

# Discontinued features
* **multimedia support** - Due to discontinued development of the FOBS package that was used for multimedia support - most importantly movie maps - we decided to remove multimedia support in this release. Of course you can still link and open multimedia files with CompendiumNG. Actually support for opening these using the default application on your desktop was improved (see above). Furthermore, we are reviewing multimedia packages in order to bring multimedia support within CompendiumNG back as part of a future release.