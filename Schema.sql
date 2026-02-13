create policy "book_authors: select within household"
on public.book_authors
for select
to authenticated
using (
  exists (
    select 1
    from public.books b
    where b.id = book_authors.book_id
      and b.household_id = current_household_id()
  )
);

create policy "book_authors: insert within household"
on public.book_authors
for insert
to authenticated
with check (
  exists (
    select 1
    from public.books b
    where b.id = book_authors.book_id
      and b.household_id = current_household_id()
  )
);

create policy "book_authors: delete within household"
on public.book_authors
for delete
to authenticated
using (
  exists (
    select 1
    from public.books b
    where b.id = book_authors.book_id
      and b.household_id = current_household_id()
  )
);

-- ## Book series

create policy "book_series: select within household"
on public.book_series
for select
to authenticated
using (
  exists (
    select 1
    from public.books b
    where b.id = book_series.book_id
      and b.household_id = current_household_id()
  )
);

create policy "book_series: insert within household"
on public.book_series
for insert
to authenticated
with check (
  exists (
    select 1
    from public.books b
    where b.id = book_series.book_id
      and b.household_id = current_household_id()
  )
);

create policy "book_series: delete within household"
on public.book_series
for delete
to authenticated
using (
  exists (
    select 1
    from public.books b
    where b.id = book_series.book_id
      and b.household_id = current_household_id()
  )
);

-- ## Book Tags

create policy "book_tags: select within household"
on public.book_tags
for select
to authenticated
using (
  exists (
    select 1
    from public.books b
    where b.id = book_tags.book_id
      and b.household_id = current_household_id()
  )
);

create policy "book_tags: insert within household"
on public.book_tags
for insert
to authenticated
with check (
  exists (
    select 1
    from public.books b
    where b.id = book_tags.book_id
      and b.household_id = current_household_id()
  )
);

create policy "book_tags: delete within household"
on public.book_tags
for delete
to authenticated
using (
  exists (
    select 1
    from public.books b
    where b.id = book_tags.book_id
      and b.household_id = current_household_id()
  )
);