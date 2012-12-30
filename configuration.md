# configuration of CompendiumNG during start

 - firstly home directory is found via getProperty("user.home")
  - when starting Compendium you can override it by passing -Duser.home=somedir to java
  - user data dir (where databases and all related files are stored) is created
  - user settings dir (where all application setting and resources are stored) is created
