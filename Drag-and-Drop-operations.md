This page defines behavior of CompendiumNG while using Drag and Drop (DnD) actions.

# DnD within Compendium

## Using DnD (click and drag) of nodes and links
When using DnD of content within CompendiumNG the following rules should be considered:

<table>
<tr><td>OS</td> 
<td></td><td>No modifier (default)</td> <td>Action</td>
<td></td><td>Modifier 1</td> <td>Action</td> 
<td></td><td>Modifier 2</td> <td>Action</td>
<td></td><td>Modifier 3*</td> <td>Action</td>
</tr>
<tr><td>Linux</td> 
<td></td><td>none</td> <td>move node; (manipulate link); if between maps create transclusion; if dragged and released over map node move into that map</td>
<td></td><td>Ctrl</td> <td>make shortcut</td> 
<td></td><td>Shift</td> <td>clone node</td>
<td></td><td>???</td> <td>???</td>
</tr>
<tr><td>Windows</td> 
<td></td><td>none</td> <td>move node; (manipulate link); if between maps create transclusion; if dragged and released over map node move into that map</td>
<td></td><td>Ctrl</td> <td>make shortcut</td> 
<td></td><td>Shift</td> <td>clone node</td>
<td></td><td>???</td> <td>???</td>
</tr>
<tr><td>Mac</td> 
<td></td><td>none</td> <td>move node; (manipulate link); if between maps create transclusion; if dragged and released over map node move into that map</td>
<td></td><td>Apple Key</td> <td>make shortcut</td> 
<td></td><td>Ctrl</td> <td>clone node</td>
<td></td><td>???</td> <td>???</td>
</tr>
</table>

**Notes:**

* Do we really need a third modifier (e.g. shift+ctrl; alt). If possible I believe less is more.
* This table should possibly be split into two tables. One for DnD when dragging nodes; another for DnD when dragging links.

# DnD of content from outside Compendium into Compendium

## Using DnD (click and drag) 
When using DND of content from outside CompendiumNG the following rules should be considered:

<table>
<tr><td>OS</td> 
<td></td><td>No modifier (default)</td> <td>Action</td>
<td></td><td>Modifier 1</td> <td>Action</td> 
<td></td><td>Modifier 2</td> <td>Action</td>
<td></td><td>Modifier 3*</td> <td>Action</td>
</tr>
<tr><td>Linux</td> 
<td></td><td>none</td> <td>copy (add to Compendium DB)</td>
<td></td><td>Ctrl</td> <td>make shortcut (link to content)</td> 
<td></td><td>Shift</td> <td>make shortcut (link to content)</td>
<td></td><td>???</td> <td>???</td>
</tr>
<tr><td>Windows</td> 
<td></td><td>none</td> <td>copy (add to Compendium DB)</td>
<td></td><td>Ctrl</td> <td>make shortcut (link to content)</td> 
<td></td><td>Shift</td> <td>make shortcut (link to content)</td>
<td></td><td>???</td> <td>???</td>
</tr>
<tr><td>Mac</td> 
<td></td><td>none</td> <td>copy (add to Compendium DB)</td>
<td></td><td>Apple Key</td> <td>make shortcut (link to content)</td> 
<td></td><td>Ctrl</td> <td>make shortcut (link to content)</td>
<td></td><td>???</td> <td>???</td>
</tr>
</table>

**Notes:**

* Do we really need a third modifier (e.g. shift+ctrl; alt). If possible I believe less is more.
* As we really have only two actons here (copy or link) I guess modifier 1 and 2 should both do the same thing.

## Handling of specific content types 
<table>
<tr>
 <td>OS</td>
 <td>type</td>
 <td>source/app</td>
 <td>modifier</td>
 <td>target</td>
 <td>action</td>
 <td>other</td>
</tr>

<tr>
 <td>linux / windows / mac</td>
 <td>JPEG</td>
 <td>desktop</td>
 <td>none</td>
 <td>empty place on map</td>
 <td>create a new node with sized icon, label=short file name, properties link to the original file</td>
 <td>File will be not be copied to db storage only link will lead to the original file, sized icon (thumbnail) will be recomputed on detected change of original file. If file become missing last thumbnail (cached) will be marked in red but still displayed.</td>
</tr>

<tr>
 <td>linux / windows</td>
 <td>JPEG</td>
 <td>desktop</td>
 <td>Ctrl</td>
 <td>empty place on map</td>
 <td>create a new node with sized icon, label=short file name, properties link to the original file</td>
 <td>file will be copied to compendium db. Original file will be never referred again only as a result of "update from original" action request which will be enabled for all dropped external content</td>
</tr>

<tr>
 <td>mac</td>
 <td>JPEG</td>
 <td>desktop</td>
 <td>_What would be the key on Macs?_</td>
 <td>empty place on map</td>
 <td>create a new node with sized icon, label=short file name, properties link to the original file</td>
 <td>file will be copied to compendium db. Original file will be never referred again only  as a result of "update from original" action request which will be enabled for all dropped external content.</td>
</tr>

<tr>
 <td>any OS</td>
 <td>Browser text</td>
 <td>desktop</td><td>none</td>
 <td>empty place on map</td>
 <td>create a new reference type node (with icon indicating WWW page type content; maybe even thumbnail of webpage?), label=the first 20 characters of what was pasted, if longer than 20 first 17 characters followed by '...'</td>
 <td>The complete copy and paste content will be stored in node contents field, if possible URL should be extracted and copied into the 'Ref' field.</td>
</tr>

</table>