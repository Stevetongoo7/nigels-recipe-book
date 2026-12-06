# Nigels Recipe Book — family app

This is an installable web app (PWA) for Android and iPhone. It connects to the Supabase project configured in `config.js`.

## Family accounts

The app is configured for the three family accounts already added to Supabase Auth and the `Nigels Family Recipe Book` family group:

- `steve.tong@lvuk.co.uk`
- `joy@ukhighlife.co.uk`
- `fernchibi@gmail.com`

Each person signs in with their own email address and password. The app checks membership in `family_members` before opening the shared recipe collection. New public sign-ups are intentionally disabled in this family build; an administrator must create additional accounts and add them to the family group before they can sign in.

## Supabase connection

`config.js` contains the project URL and browser-safe publishable key. Never put a Supabase secret/service-role key or database password in this file or in GitHub. Row Level Security must remain enabled.

## Deploy updates to GitHub Pages

Upload the contents of the `nigels_recipe_book` folder to the root of the existing `nigels-recipe-book` repository and commit the changes. GitHub Pages will publish the update. The service worker cache has been versioned so installed browsers fetch the new app files.

## Install on phones

- Android: open the published HTTPS website in Chrome, then choose **Install app** or **Add to Home screen**.
- iPhone: open the published HTTPS website in Safari, tap **Share**, then **Add to Home Screen**.

## Recipe features

- Email/password sign-in for the three family accounts
- Shared family recipe collection
- Search and filters for category, protein, cuisine and meal type
- Add and edit recipe details, ingredients, instructions, dish photo URLs and TikTok links
- Import TikTok saved-video links from a TikTok JSON export

Recipes synchronise through Supabase when the device is online. TikTok exports provide saved video links, not recipe ingredients or cooking instructions; those details must be added after import.
