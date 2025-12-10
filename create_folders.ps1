# create_folders.ps1
# What this does: Create chapter folders with exercises/projects and README/notes files.
$folders = @(
    "01-regex-patterns",
    "02-file-operations",
    "03-organizing-files",
    "04-web-scraping",
    "05-pdf-word-docs",
    "06-data-formats",
    "07-databases",
    "08-complete-projects"
)

foreach ($d in $folders) {
    # Create directories (Force makes it idempotent)
    New-Item -ItemType Directory -Path "$d/exercises" -Force | Out-Null
    New-Item -ItemType Directory -Path "$d/projects"  -Force | Out-Null

    # Create README.md and notes.md (overwrites if already present)
    Set-Content -Path "$d/README.md" -Value "# $d"
    Set-Content -Path "$d/notes.md"  -Value ""
}
