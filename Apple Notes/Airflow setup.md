The setup:

1. Have each project build their dags in their own repositories under a folder/module named dags
2. Have a .airflowignore file in the root of the repo to ignore any other folder/package to avoid extra scanning.
3. Configure a CI/CD pipeline to trigger whenever a change is made in a dags folder of each repo.
4. The CI/CD pipeline will trigger a downstream pipeline that maintains all the repos with dags.
5. The new pipeline clones all the projects in a main DAGS folder and packages them
6. The new folder is delivered to the airflow instance as the updated DAGS folder.
7. Each of the projects should be in the python path

Benefits:
- Each project maintains their own dags list
- Each project can reuse their own modules
- On

Cons
- Small change in any dag affects all the others
- Unforeseen challenges