1. When an address moves to a new Access Area, does it mean the access area is now serving the traffic coming from the connected OLT?
2. Are access areas shared across ISPs?

How is access area stored in Nautobot -> Tags

When a network change happens, e.g. OLT connects to another DR pair. Does it affect all the ISPs?


Use cases:

***1a) One or more OLTs move to a new DR pair on a different LC PoP***
How is the report initiated? 

From a Nautobot Job? Combine the data with Netadmin? 

A Nautobot job which triggers airflow to fetch all the search codes in that RVLAN as the affected connections

- No change in databases

***1c) Split an access-area into two or more access-area’s because of capacity management***
*Same as above*



***2) Capacity management for the number of active connections in an Access Area***

*Breakdown of the connection data in Netadmin, groupby OLTs, ODF, Access Area, Region, Service Provider etc.*


***3a) Inform SP about the available Access Areas and the corresponding LWAP sites***