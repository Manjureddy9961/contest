# Elvyrae Beauty Contest

Pages: `index.html` (enter, my rank, leaderboard) and `admin.html` (hidden: press and hold the logo for 3 seconds).

## Setup (10 minutes)
1. Create a free project at supabase.com.
2. SQL Editor: paste and run `setup.sql`.
3. Authentication > Users > Add user: create your admin email + password.
4. Authentication > Sign In / Providers: turn OFF "Allow new users to sign up" (important, any logged-in user is an admin).
5. Project Settings > API: copy the Project URL and the anon public key into `config.js`.
6. Deploy: push this folder to GitHub and import it on Vercel (or drag the folder into Netlify).

## Using it
- Admin: hold the logo for 3 seconds on the home page, sign in, type a rank beside each photo, Save.
- Users: check their rank with the email address and phone number used for their entry. The leaderboard shows the top 50 (name and rank only).
- Rank 1 gets the crown. Ranks can go 1 upwards with no limit.

If the database was already set up before removing entry codes, run `migration-remove-entry-code.sql` in the Supabase SQL Editor.

## Before going live
- Add a privacy line telling entrants how long you keep photos, and delete entries on request (Delete button in admin).
- Check "Elvyrae" is free as a trademark and domain before you rely on it.
