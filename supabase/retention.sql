-- Retention: the database deletes old data by itself, every day, so the privacy page
-- (privacy.html) is always true without anyone remembering to clean up.
--   1. quote requests (leads) 90 days after they were sent (long enough to still see an
--      employer's test request when they call about an interview);
--   2. the chatbot's visitor fingerprints (chat_usage) after 2 days. The chat function
--      already deletes them when it runs, but only when someone uses the chatbot;
--   3. the scheduler's own run log after 7 days (Supabase's Cron docs: it is never
--      cleaned up automatically, even after a job is removed).
--
-- Needs Supabase Cron (the pg_cron extension), enabled once in the dashboard:
-- Integrations -> Cron, or Database -> Extensions -> pg_cron.
-- Run this file once, in the Supabase SQL Editor of the Halvorsen project.
-- Times are UTC, off the top of the hour.

select cron.schedule(
  'delete-old-leads',
  '17 3 * * *',
  $$ delete from public.leads where created_at < now() - interval '90 days' $$
);

select cron.schedule(
  'delete-old-chat-usage',
  '27 3 * * *',
  $$ delete from public.chat_usage where created_at < now() - interval '2 days' $$
);

select cron.schedule(
  'delete-old-cron-log',
  '37 3 * * *',
  $$ delete from cron.job_run_details where end_time < now() - interval '7 days' $$
);

-- Check: this should list the three jobs, each with active = true.
select jobname, schedule, active from cron.job order by jobname;

-- To stop one later: select cron.unschedule('delete-old-leads');
