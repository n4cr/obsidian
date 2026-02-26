#BillyHire 

Requirements:

Product:
- [ ] In candidate profile page it is possible to click Assess Candidate
- [ ] ~~Extension can load a job from LinkedIn and add to Jobs~~ For now we leave this.
- [ ] Load the existing assessment if a candidate already loaded
- [ ] Package extension 
- [ ] Add payment stripe
	- [ ] New account 
	- [ ] Add button in the sidebar
	- [ ] Add quota 
- [ ] Define pricing and product in stripe
	- [ ] 49 per mo?

 A candidate is assessed against the job post and the output is directly shown in the sidebar
	- [ ] Content of the assessment 
	- [x] Very IMPORTANT
- [x] ✅ In the side panel the user can choose the job post
- [x] ✅User signup and sign in


Marketing
- Create landing page with waitlist 
	- [ ] Make the waitlist working
	- [ ] Create a demo video for landing page
	- [x] Landing page ready



Distribution
- [ ] Use an automated Job Search API to search jobs for a certain niche
- [ ] Find a certain Job - (maual)
- [ ] Find the LinkedIn account of the hiring team. 
- [ ] Screenshot an example assessment
- [ ] Analyse the profile of the Hiring team
- [ ] Assess their profile 
- [ ] Write a 



Requirements:
- Only for LinkedIn
- Allows assessing candidates
- Next Step -> Comparing candidates
- Two Assessments Free 
- Pricing $50 per month for X number of candidates (TBD)
- Must be quick
- No signup till tried out.

User Flows:

- [ ] Install extension
- [ ] Open a tab on install -> Screenshot of where a button is added in any Job Post -> Add to BillyHire
- [ ] Sidebar Empty State -> Same as above. If visiting a Job Post page -> Add Job <Job Title> to BillyHire
- [ ] Job Post Detail in Sidebar: Drop Down with the selected job post showing the candidates for that post
	- [ ] Empty State -> Screenshot of the profile page button to assess the candidate
	- [ ] Name of the candidate if 



If you are in a job page

- Check if the job is added otherwise show a “Add Job”
	- When clicked on Add Job, create the job in the backend activeJob = job id
- If if the job is added
	- Set  activeJob = job id
- Set the visitingJob to the one that is in the open tab
- Set the activeJob to the one sourcing for. It can be changed through drop down with a button view jobs
- The activeJob is always loaded in the side panel. If you change the job the activeJob is updated.
	- The active job loads an html by reading from a url and replaces the content


## Side Panel Active Job Page

Show the list of candidates in this page sorted by score: