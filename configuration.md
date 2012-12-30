# configuration of CompendiumNG during start



 1. firstly home directory is found via getProperty("user.home")
  - when starting Compendium you can override it by passing -Duser.home=somedir to java
 2. user data dir (where databases and all related files are stored) is created  (userhome/compendium_data)
 3. user settings dir (where all application setting and resources are stored) is created (user_home/.comendiumng)
 4.  logging configuration configured from within jar file (resources/log4j.properties)
 5. general compendiumng configuration is loaded from user_setting_directory/compendiumng.properties


