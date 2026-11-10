# Linear Algebra ChunkLab

Interactive, experience-first linear algebra course with offline browser lessons.

## Open the course on Windows, with GitHub updates

This uses the same launcher pattern as Astrophysics ChunkLab: a desktop shortcut opens a Windows batch file, which first tries a safe GitHub update and then opens the **local** course.

**One-time setup**

1. Open GitHub Desktop, signed into the GitHub account with access to this private repository.
2. Choose **File → Clone repository → GitHub.com**, select `thigginbotham1/chunklab-linear-algebra`, and choose a stable local folder (for example `C:\ChunkLab\linear-algebra`). Do not use the Unity project directory.
3. In File Explorer, open the cloned repository folder.
4. Right-click `Launch_Linear_ChunkLab.bat`, select **Show more options → Send to → Desktop (create shortcut)** (the exact Windows menu may vary).
5. Rename the shortcut **Linear ChunkLab**. Double-click it whenever you want to study.

The original shortcut continues to work after repository updates because it points to the same local batch file.

**Every time you launch:** `Update_Linear_ChunkLab.ps1` tries `git pull --ff-only` on the clean `main` branch (up to 12 seconds), then the batch file opens the local `index.html`. If offline, authentication fails, the repository contains local edits, or a merge cannot fast-forward, the local lesson launcher still opens. If changes aren't appearing, in GitHub Desktop select **Fetch origin**, then **Pull origin**. Update status: `%LOCALAPPDATA%\LinearChunkLab\last-update.txt`.

**Important:** Downloading a GitHub ZIP is not equivalent to cloning the repository. ZIPs do **not** contain the `.git` history needed for automatic updates; the launcher still works offline, but its update step will be skipped.

**Progress:** The lesson files themselves are stored in GitHub, but future personal progress records are **not** uploaded there. Existing lesson-local browser data should remain in the same browser profile and at stable file paths. The unified persistent progress/competence system is still planned, not yet implemented. Avoid clearing browser site data. Updates to the code cannot guarantee preservation of progress if lesson storage keys or paths are changed—future revisions must respect them.

## Repository structure

- `index.html` — course home / offline launcher page
- `lessons/V01/` through `lessons/V11/` — accepted interactive HTML lessons; `lessons/V12/` — unapproved interactive draft
- `reviews/Review01/` — cumulative review
- `docs/DEVELOPMENT.md` — instructional and approval rules
- `Launch_Linear_ChunkLab.bat` — Windows entry point
- `Update_Linear_ChunkLab.ps1` — best-effort GitHub update

Develop new lessons for review as drafts; accept only after learner approval. Matrices are a sixth perspective from V09 onward. The homepage now organizes the course into seven proposed conceptual learning groups; see `docs/COURSE_OUTLINE.md` for the complete provisional outline.
