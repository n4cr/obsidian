#bestcandidate 

Things to do:

1. Fixing the flows
	1. Start interview should have a similar form (or the same form) as Interview Settings page but in the dashboard base
	2. Clicking on an Interview in the interview list -> Take user to Interview Details page
	3. Once an interview is finished, the interview feedback should be generated and user to be emailed that the feedback is ready
	4. The Job Position is now mixed up with many views and condition checking makes the code more difficult to follow. Please make sure each flow only serves one purpose. The focus is going to be candidate so remove any of those condition and only build for the candidate. You can keep the model and views but the same views/templates/models should not be rendered upon conditions like `if job_position is not None`
	5. Basically, for now the JobPosition should be detached from all the flows
	6. Also, remove JobPosition from CV. CV is an independent entity belonging to a candidate. These kind of conditions add big tech debt and make the code difficult to maintain

- &nbsp;

[[CleanShot 2024-09-07 at 09.20.20@2x.png]]

	7. Once all the flows work correctly we will focus on