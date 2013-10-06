# configuration of CompendiumNG during start

## CompendiumNG v 2.1.3 and later
 CompendiumNG behaviour during start has changed considerably in 2.1.3. The reason behind this is that CNG is trying to be more robust during startup. That means that it searches for configuration directory and if the directory doesn't exit it creates it (including configuration files). When CNG searches for the configuration directory it tries 3 location (in order of appearance):
  1. directory specified via parameter -Dcompendiumng.config.dir=somedirectory (withing startup script)
  2. sub-directory compendiumng_config of directory  where CNG is installed  
  3. sub-directory compendiumng_config in users' home directory

If valid configuration is found the CNG uses that configuration
If no valid configuration is found in one of these directories then CNG creates one for you in your home directory in compendiumng_config
When configuration is located then it is loaded

User data directory (directory where all user database related date are stored) can be set by passing -Ddir.data=my_data_directory. If such parameter is not passed then data directory is created in you installation path. When you run non-portable way then it should be always set explicitly in the startup script. This behaviour is here to support portable installations. i.e. flash disk, drive in the cloud etc.
CNG creates "data" subdirectory in your data directory.

## CompendiumNG v 2.1.2 and earlier
 1. firstly home directory is found via getProperty("user.home")
  - when starting Compendium you can override it by passing -Duser.home=somedir to java
 2. user data dir (where databases and all related files are stored) is created  (userhome/compendium_data)
 3. user settings dir (where all application setting and resources are stored) is created (user_home/.comendiumng)
 4.  logging configuration configured from within jar file (resources/log4j.properties)
 5. general compendiumng configuration is loaded from user_setting_directory/compendiumng.properties




