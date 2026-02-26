@login_required
def vacancy_create_view(request):
    if request.method == "POST":
        form = VacancyForm(request.POST)  # Form is not used in the template and is hardcoded html.
        if form.is_valid():
            vacancy = form.save(commit=False)
            vacancy.user = request.user
            vacancy.save()
            return redirect("vacancy_detail", pk=vacancy.pk)
    form = VacancyForm()
    return render(request, "vacancy/create.html", {"form": form})