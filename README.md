# Afterframe

A mobile-first personal entertainment catalogue for films, TV series and anime. A completely independent app and Supabase project.

- **Catalogue:** TMDB API: discovery, genre and mood filters, trailers, title details, episode metadata, release dates, recommendations, franchises, and JustWatch streaming availability for Kuwait.
- **Tracking:** guest mode stores records on this device. Signed-in users use a separate Supabase project with row-level security. Guest records may be imported intentionally; no Watchlog history is copied.
- **Hosting:** static GitHub Pages; no build step. Configure Settings → Pages → Deploy from branch → main / root. The .nojekyll file prevents Jekyll processing.
- **iPhone:** open in Safari, Share → Add to Home Screen.

Public client configuration includes only the new project's publishable Supabase key and the approved public read-only TMDB key. Never commit a Supabase service-role key, database credentials or secrets. Email confirmation remains enabled; users confirm their email and return to sign in. To customize the email-confirmation redirect, set the Supabase Auth Site URL/allowed redirect URLs to the deployed app.

This product uses the TMDB API but is not endorsed or certified by TMDB. JustWatch data via TMDB. Noncommercial personal use.
