# Project Screenshots Directory

Place project screenshots (`.png`, `.jpg`, `.webp`) in this directory—for example:
- `assets/images/projects/reward_max_1.png`
- `assets/images/projects/sicilian_defence_1.png`

Then add their asset paths to `screenshotAssets` on the corresponding `ProjectModel` inside `lib/data/projects_data.dart`. When `screenshotAssets` is non-empty, both the project card and the project detail page will automatically render an interactive screenshot carousel instead of the illustrative mockup.
