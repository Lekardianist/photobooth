# FlashFable

FlashFable arranges three photos in a PNG frame, uploads the finished strip to Supabase Storage, and saves its metadata in the `photostrips` table.

## Supabase setup

1. Create a Supabase project, open the **SQL Editor**, and run the contents of `supabase-schema.sql`.
2. Set `url` and `anonKey` in `supabase-config.js` to your project URL and publishable/anon key from the project's API settings. Never use a `service_role` key in browser code.
3. Serve the page from localhost so the browser can request camera access. From PowerShell in this folder, run:

   ```powershell
   python -m http.server 8000
   ```

   Open `http://localhost:8000` and allow camera access.

The `photostrips` bucket is private. The app can add metadata and files, but it cannot read the bucket contents or list saved photos.

## Custom frames

Upload a PNG frame with transparent photo openings. Drag the three photo areas to move them, or drag the handle in each lower-right corner to resize them. Frames must be no larger than 10 MB or 4096 × 4096 pixels. A selected frame is kept for the current browser session; upload it again after reloading the page.

## Access notes

The schema allows anonymous inserts so the public photobooth can save photos without sign-in. The bucket accepts PNG uploads up to 25 MB, and row-level security (RLS) restricts file paths and allowed operations. For large-scale public use, add authentication or a rate-limited server endpoint before exposing the app to the internet.
