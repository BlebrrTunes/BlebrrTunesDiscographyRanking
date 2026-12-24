# BlebrrTunes - Discography Ranking

Static GitHub Pages frontend with Supabase authentication and per-user saved rankings.

## Current status
This is the initial frontend scaffold. It includes the 55 tracks, a top-20 picker, ordering controls, and save/load calls. It does **not** yet implement admin tools or the secure results-release flow. Do not distribute it as a finished production site until those are added and tested.

## Supabase setup
1. Create a Supabase project.
2. In Authentication settings, disable email confirmation for this private invite-only project (or use a verified email flow instead).
3. Create four users in Supabase Auth. For the username login bridge in this frontend, use these email aliases:
   - arian@blebrrtunes.invalid
   - dylan@blebrrtunes.invalid
   - noah@blebrrtunes.invalid
   - cam@blebrrtunes.invalid
   Set each account's password privately. Do not reuse passwords that were posted in chat.
4. In the SQL Editor, run `schema.sql`.
5. In Project Settings → API, copy the Project URL and anon/public key into the two constants near the top of `index.html`. The anon key is intended for browser use; never put a service-role key in this file.
6. Enable GitHub Pages for the `main` branch, root folder.

## Security notes
Row Level Security currently allows each signed-in user to read and edit only their own ranking. The public browser app does not contain admin credentials. Admin ranking views, reset-all, and release-code verification must be implemented as authenticated Supabase Edge Functions using server-side secrets and an admin authorization check before the site is considered complete.

## Publish
After GitHub Pages is enabled, the expected URL is:
https://blebrrtunes.github.io/BlebrrTunesDiscographyRanking/
