This page collects changes made to CompendiumNG as part of the ~~2.1.2~~ 2.1.3 development. In other words everything listed here differs between CompendiumNG 2.1.1 and CompendiumNG ~~2.1.2~~ 2.1.3.

note: there was a bug with version 2.1.1 that it identified itself as version 2.1.2. In order to avoid confusion version 2.1.2 was skipped and never released. Next version after 2.1.1 is 2.1.3. If someone refers to version 2.1.2 then he/she probably means version 2.1.1 that was mistakenly marked as v 2.1.2.

# Improvements 
## From a user perspective
<a more verbose summary, that can be used for the relaease note should be added here>

**The changes in detail:** 
* **Panning and zooming standardized** - CNG now allows panning and zooming according to the standart used by other canvas based software. That is: mousewheel: scrolles vertically; SHIFT + mousewheel: scrolles horizontally; CTRL + mousewheel: zoom. This should enable full roller mouse support. 
* **Icon set back to default** - CNG is now again by default using the colorized icon set well known from version 2.0 beta.
* **Improved Search** - It is now possible to search using '*' as a wildcard in searches. Therefore it is now possible to search for content including the percent (%) character.
* ** CompendiumNG** now automatically creates configuration if user who is running it doesn't have one in his/her home directory or if it is not found in the installation path under compendiumng_config directory
* **image cache** was implemented for nodes icons, stencils and user interface images. This should speed up work with big maps. 


## From a development / technical perspective
* **building with gradle** - from ~~2.1.2~~ 2.1.3 build will be done with gradle (http://www.gradle.org)

# Bug fixes

* **Help System** - The help was updated, all references to movie maps were removed.
* **Arrange Function** - The arrange function for nodes now works correctly.
* **Web Outline Export** - Web outline export is now working again as desired.

**There is also [[a list of all changes done in 2.1.3 in our issue system | https://github.com/CompendiumNG/CompendiumNG/issues?milestone=8&page=1&state=closed ]].**

# Discontinued features
* **java** - Java v 6 is not supported anymore. In order to run CompendiumNG v 2.1.3 and later you must install java 7.  

