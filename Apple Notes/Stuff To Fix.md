1. Fix the issue with Cron deploy in deploy.yml
2. Populate the website with great posters. Add a mechanism to add posters on a daily basis. There’s an incomplete populate_poseters management command
3. Add stripe pricing. We will have a daily and monthly subscription, next to that we’ll have a day pass. Will create the pricing in Stripe
	1. Preferably We want the subscription quota to be managed only in one spot (stripe). Can we also track the usage remotely using stripe?
1. Add delete button for user in the poster page
2. Fix errors from Ahrefs site audit report https://app.ahrefs.com/site-audit/7260918/issues?current=15-11-2024T152443P0100
3. Fix issue with recraft prompt length