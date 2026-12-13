-- Decision 225 replaces 178. A seed imports an entry once and never changes it afterwards
-- (`on conflict do nothing`), so 178, imported as active on 2026-11-25, is marked superseded
-- here. Without this the memory would put both before a session as active.
update public.decisions
set status = 'superseded', updated_at = now()
where origin = 'import' and origin_ref = '178' and status = 'active';

update public.decisions
set supersedes_id = (
  select id from public.decisions where origin = 'import' and origin_ref = '178'
)
where origin = 'import' and origin_ref = '225' and supersedes_id is null;
