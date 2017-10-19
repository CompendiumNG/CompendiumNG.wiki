(This is not a standard feature of Compendium(NG) but can be added to it with some knowledge of MySQL and Bash.)

When working on several different topics using Compendium you might get to the point when it's hard to remember where you stopped last time. Of course it is possible to search for nodes changed during the last day. But you would not get them sorted by modification time. Or you might not know which date you used Compendium(NG) last time.  
This automatic map solves the problem. Its icon shows a list of the titles of nodes that were edited before the last start of Compendium:  

![Automap recently changed nodes](https://gist.github.com/mike223/2a7ffa9320c9fb5ad4b01ee123fe17b6/raw/217d46aaf27fb328d070d12f478d3bc4087e1d50/Bildschirmfoto%2520-%2520Zuletzt%2520ge%25C3%25A4nderte%2520Nodes%2520-%2520geschwaerzt%2520mit%2520Textbild.png)  
(Some node titles blurred)

The icon gives you a first overview of the nodes you were working on. If you open the automatic map you see the nodes themself. You can view the detail text, see icons or jump to other maps the nodes are in:  

![In automap of recently changed nodes](https://gist.github.com/mike223/2a7ffa9320c9fb5ad4b01ee123fe17b6/raw/47c59adc8fe13804317524489ab6ec98426f457e/Bildschirmfoto%2520-%2520Zuletzt%2520ge%25C3%25A4nderte%2520Nodes%2520-%2520geschwaerzt.png)

The automatic creation of the icon and the copying of the nodes is done by several shell scripts. Which scripts to start for an automatic node can be changed at the second page of its detail text:  

![Autonode details](https://gist.github.com/mike223/2a7ffa9320c9fb5ad4b01ee123fe17b6/raw/669c66c9f88f2e83eaf37ff23ca1829c085df295/Bildschirmfoto%2520-%2520Zuletzt%2520ge%25C3%25A4nderte%2520Nodes-Detailtext%2520geschw%25C3%25A4rzt.jpg)  

For the autonode above the following text ist there:  

`    #skriptstart`  
`    mysql-befehl.1.sh "select NodeID from Node where CurrentStatus = 0 order by ModificationDate desc limit 30;" |NodeIDs_in_Map_kopieren_7.sh |NodeID_zu_Label.sh |head -n30 |symbol_erstellen_1.sh`  
  
The string `#skriptstart` is used to find automatic nodes. The first shell command `mysql-befehl.1.sh` sends a query to the MySQL server and outputs the NodeIDs of the 30 most recently changed nodes. `NodeIDs_in_Map_kopieren_7.sh` copies this 30 nodes into the automatic map. `NodeID_zu_Label.sh` gets the node title for every node. The `head` command is of no use here but can be used to limit the number of node titles put into the icon with `symbol_erstellen_1.sh` .  
In order to  run the shell scripts that are listed in all the automatic nodes a master script is run before starting Compendium. 

(I did not release this scripts yet. If anybody is interested in and willing to help to put them on Github I'd be happy to do so. Tested with Compendium 2.0 Beta 1. Testers for CompendiumNG are welcome.)