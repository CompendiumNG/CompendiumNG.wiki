# How to rebuild Help files after some modifications (for Linux)

CompendiumNG is using JavaHelp for its' built-in help files. JavaHelp is based on pure Html with addition of few other files ( i.e. table of contents). Recompilation of help is not built into the ~~maven~~ build process so if you do some modifications you have to rebuild the help manually before committing the changes to the git repository. 

## when modifying currently existing html files
1. make your modifications of html files
2. rebuild index for full-text search with jhindexer
   `cd ./workspace/CompendiumNG-parent/application/src/main/resources/Help
    jhindexer HelpTopics`
3. now the directory JavaHelpSearch contains newly created or updated index files.
4. test/verify that your changes works (build and install CNG and then test your modifications)

note: Alternatively you can do changes of the html files and rebuild of index directly in directory where is CNG installed. This will speedup your workflow since you can avoid rebuilds and reinstalls as stated in step 4 above. But at the end when you are happy with your work you should copy your changed html files into the workspace and rebuild indexes before commit.

For testing you can also use jhsearch (see below)


## when adding a new topic/html pages or removing them
TBD

## tools
### jhindexer
### jhsearch - allow to test index from command line
1. from within ...../Help run `jhsearch JavaHelpSearch` and then after prompt type a text you wan't to lookup
