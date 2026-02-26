What do they want to hear?

What was the project?
Manual work in Netadmin, we need to send data to CMDB. We need to automate it.

If a new interface comes online through installing a Cable between an OLT and Splitter, then it should be synchronised and added in Netadmin.

How does this happen?
- On certain intervals, e.g. daily, we monitor if there has been any cable changes in CMDB. 
- If we detect that, we first add the OLT and connected Splitters to Netadmin. If they already exist, we skip
- Then we add all the links between the OLT, Line Cards and Splitters in Netadmin as well. If a link already exists, we skip.
- Synchronisation for each Splitter and its link is done independently.
- So, if for whatever reason one fails, the others will continue to operate.
- The operator would be able to manually trigger a Sync for a specific OLT through the Airflow interface

How the work can now be automated.
How