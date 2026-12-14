insert into storage.buckets (
    id,
    name,
    public,
    file_size_limit,
    allowed_mime_types
)
values (
    'revision-pdfs',
    'revision-pdfs',
    false,
    52428800,
    array['application/pdf']
)
on conflict (id) do update
set
    public = false,
    file_size_limit = 52428800,
    allowed_mime_types = array['application/pdf'];

drop policy if exists "Revision PDFs are readable by their owner" on storage.objects;
create policy "Revision PDFs are readable by their owner"
on storage.objects for select
to authenticated
using (
    bucket_id = 'revision-pdfs'
    and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Revision PDFs can be uploaded by their owner" on storage.objects;
create policy "Revision PDFs can be uploaded by their owner"
on storage.objects for insert
to authenticated
with check (
    bucket_id = 'revision-pdfs'
    and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Revision PDFs can be deleted by their owner" on storage.objects;
create policy "Revision PDFs can be deleted by their owner"
on storage.objects for delete
to authenticated
using (
    bucket_id = 'revision-pdfs'
    and (storage.foldername(name))[1] = auth.uid()::text
);
