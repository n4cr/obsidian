#BillyHire 


1. Make the UI look good and consistent with the main Django website (I use tailwind UI can provide account)
2. When visiting a LinkedIn Profile, if the candidate is evaluated before, load from backend otherwise, show “Evaluate Candidate”. Clicking the button makes a request to the API and renders the HTML result. 
3. Add a button to profile pages. Clicking the button will open the side panel and the flow is similar to item 1
4. Add a button to job pages, clicking the button will add the job to the jobs through api. POST /ext/jobs
	1. Should be able to add the jobs when visiting a job page as well. Job pages are 
	2. API endpoint should be created in ext_views.py. There’s an example view to do that in the views.py but an API endpoint should be added
1. Make it easy to package the extension and submit to store. 
2. Read the constants from some variables. To make it easy for development. e..g localhost:8000 for dev and `[billyhire.com](http://billyhire.com)`  for production
3. I want to have a feature called “Compare Candidate” doesn’t have a design no FE no BE yet. But the idea is that you can compare (Do you design features?)