# Nigel's Recipe Book — setup

This is a cross-platform installable web app (PWA). It runs on Android and iPhone and uses one Supabase account/database so changes appear on both phones.

## Important: cloud connection is required first

The app package is ready, but it cannot synchronise until you connect it to a Supabase project. Supabase provides email/password sign-in and a private database. Your recipes are restricted to your own account by database security policies.

### 1. Create the free cloud project
1. Open https://supabase.com/ and create an account.
2. Create a new project. Save the database password somewhere safe; it is not the recipe-app login password.
3. In the project, open **SQL Editor**, create a new query, paste all of `supabase-setup.sql`, and run it.
4. Open **Project Settings → API** (or API Keys). Copy the Project URL and the anon/public key. Do not copy or use the `service_role` / secret key.

### 2. Connect the app
1. Open `config.js`.
2. Replace `YOUR_SUPABASE_PROJECT_URL` with the Project URL.
3. Replace `YOUR_SUPABASE_ANON_PUBLIC_KEY` with the anon/public key.
4. Save the file.

### 3. Publish the app over HTTPS
The app needs an HTTPS website address to install as a PWA. A simple option is GitHub Pages:
1. Create a private or public GitHub repository and upload the files in this folder.
2. Enable **Settings → Pages** and publish the main branch.
3. Open the resulting HTTPS website address on each phone.

You can also use another static HTTPS host. Do not upload passwords or a Supabase service-role key.

### 4. Sign in on both phones
1. Open the website on the first phone.
2. Choose **Create a new account**, enter your email and choose a password of at least 8 characters.
3. Confirm the email if prompted, then sign in.
4. On Android, use Chrome's menu → **Add to Home screen** or **Install app**.
5. On iPhone, use Safari's Share button → **Add to Home Screen**.
6. Open the same website on the other phone and sign in with the same account.

## Import your TikTok export
1. Sign in.
2. Tap **Import TikTok export**.
3. Select your `user_data_tiktok.json` export file.
4. The app imports saved-video links from `Likes and Favorites → Favorite Videos → FavoriteVideoList`. It avoids importing duplicate links for the same account.

### What the TikTok export contains
The supplied export has 2,866 saved video entries with a saved date and TikTok share URL. It does not include recipe titles, ingredients, instructions, or dish thumbnails in those entries. Imported entries are therefore labelled as unsorted placeholders. Open the TikTok video, identify the recipe, and edit the entry to add its name, tags, photo URL, ingredients and instructions.

## Current first version
- Email/password sign-in
- Private account-scoped recipe records
- Shared collection across signed-in devices
- Search across names, tags and recipe text
- Filters for category, protein, cuisine and meal type
- Add/edit recipe details and image/TikTok links
- Import TikTok saved-video links
- Installable PWA shell

## Notes
- Recipe data synchronises when connected to the internet. Offline editing and automatic photo extraction are not included in this first version.
- Dish photos can be added using a publicly accessible image URL. A future version can add in-app photo uploads and a more guided TikTok review/import workflow.
- The app is a starting version. It has not been published or connected to your cloud account yet.
