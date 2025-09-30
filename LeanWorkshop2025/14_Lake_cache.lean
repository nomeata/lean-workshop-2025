/-
# Lake local artifact cache (no demo)

With env var `LAKE_ARTIFACT_CACHE=true`, lake caches and
shares build artifacts (`.olean` and `.ilean` files) locally
between projects. Big win if you have multiple projects
that depend on (the same version of) mathlib.

Upcoming feature: `lake cache` command to upload and download
these artifacts to/from a remote server, bringing mathlib’s
`lake exe cache` to everyone!

-/
