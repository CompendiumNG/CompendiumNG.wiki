#!/bin/bash 
#version 2.1.2013
#This script is helping in updating and maintaining the CompendiumNG.wiki

function pause() {
   read -p "$*"
}

echo "This script will first pull the latest version of the wiki and then push your local changes. You should always run it befor and after you work on the wiki."
echo "1. getting updates from the wiki"
echo "if you want to proceed press enter otherwise Ctrl-C ";
pause 'Press [Enter] key to continue...';
git pull git@github.com:CompendiumNG/CompendiumNG.wiki.git
echo "pull completed"
echo " "
echo "*******************************"
echo "You can now work on the wiki"
echo "-Add new pages using:"
echo "git add XXX   'xxx' referring to the file you added"
echo " "
echo "-Prepare your changes for commiting to GitHub using:"
echo "git commit -a -m 'description of what you did'"
echo "*******************************"
echo " "
echo "2. pushing local changes back to GitHub"
echo "if you want to proceed press enter otherwise Ctrl-C ";
pause 'Press [Enter] key to continue...';
git push
echo "push completed"
