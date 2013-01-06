# this is to define behavior of CompendiumNG while using Drag and Drop actions

## following rules should be considered
<table>

   <tr><td>linux</td><td>Ctrl + Shift</td><td>ACTION_LINK</td></tr>
   <tr><td>linux</td><td>Ctrl</td><td>ACTION_COPY</td></tr>
   <tr><td>linux</td><td>Shift</td><td>ACTION_MOVE</td></tr>
   <tr><td>linux</td><td>none</td><td>???</td></tr>
   <tr><td>windows</td><td>Ctrl + Shift</td><td>ACTION_LINK</td></tr>
   <tr><td>windows</td><td>Ctrl</td><td>ACTION_COPY</td></tr>
   <tr><td>windows</td><td>Shift</td><td>ACTION_MOVE</td></tr>
   <tr><td>windows</td><td>none</td><td>???</td></tr>
</table>

## specifics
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
 <td>file will be not be copied to db storage only link will lead to the original file, sized icon (thumbnail) will be recomputed on detected change of original file. If file become missing last thumbnail (cached) will be marked in red but still displayed</td>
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