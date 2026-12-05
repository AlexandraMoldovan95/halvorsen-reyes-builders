# Vendor (self-hosted libraries)

| File | Library | Source | Licence |
|---|---|---|---|
| `gsap.min.js` | GSAP 3.12.5 | `https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js` | GSAP Standard License ([gsap.com/standard-license](https://gsap.com/standard-license)) |
| `ScrollTrigger.min.js` | GSAP ScrollTrigger 3.12.5 | `https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js` | same |
| `supabase.js` | supabase-js 2.116.0 (UMD build, admin page) | `https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.116.0/dist/umd/supabase.js` | MIT ([github.com/supabase/supabase-js](https://github.com/supabase/supabase-js)) |

Each file is byte for byte the one the CDN serves: its hash matches the `integrity` attribute in
`index.html` / `admin.html`. They are kept here so a visitor's browser loads them from this site and
doesn't contact other ones. To update: download the new version, replace the file and regenerate the
hash. Copied into `deploy/vendor/` too.
