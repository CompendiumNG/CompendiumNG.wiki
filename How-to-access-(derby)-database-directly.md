This is little quick and dirty howto if you want to look on the data in Compendium database directly via SQL enabled tool.

# overview
  1. download sql tool capable of connecting to derby database via jdbc (i.e. squirrelSQL)
  2. download derby ( v 10.10.1.1+)  and install it (practically you will need only Apache Derby jdbc driver) unless you want to use ij.
  3. add derby jdbc driver to your squirrelSQL 
  4. create connection in squirrelSQL: 

    jdbc:derby:/home/myusrname/CompendiumNG-prod/data/cngadmindb;create=false

  5. and connect to that database
