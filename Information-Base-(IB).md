## Intro ##
Information Base is a set of documents, data, references, tags, history and caches that are handled by CompendiumNG application under Information Base ID.
IB besides of mentioned data contains also meta-data about user or IB itself (i.e. unique Id, name, ...)

From a user perspective an IB is all material that is tied together by an project in Compendium.

## notes ##
storage for maps/data will be reworked: ( storage API will be defined and implemented)
currently my idea for future repository is following:
a) for map graph database should be used
b) for node content content repository should be used

graph database should give us speed and more natural mapping of maps into storage, content repository should give us full-text search, structured search (xpath/sql), locking, versioning and much more.
Regarding content repository I have something like JCR/cmis/sling on my mind.

I am referring this new storage as IB(API) - Information Base API. 
I see users data (collection of maps, documents, images, links, attributes, movies, notes) as "InformationBase" (similar to Database) hence IB. IBAPI should define programming interface for all operation with the IB storage and all its' content.

for details search (java JCR (apache jackrabbit), CMIS (apache Sling), for graph database (Neo4j, blueprints)

