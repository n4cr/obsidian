Challenges in the PSA:

- Logic fragmentation
	- Nautobot
	- Airflow
	- Independent service to communicate with OLTs
- Difficult to maintain. Changes should happen across the stack: Airflow/Nautobot/

Proposal
- Maintain OLT-Manager
- Use airflow as orchestrator.
- Direct access to OLTs

Benefits
- No logic fragmentation
- All OLT operations in the same place
	- Altiplano
	- CLI
- Receives web hook
- API endpoints exposed to Airflow
- Easier to maintain
- Easier to document
- Lower risk of disruption