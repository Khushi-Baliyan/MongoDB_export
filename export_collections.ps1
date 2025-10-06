# Set collections to export
$collections = @(
    "users",
    "user_profiles",
    "posts",
    "messages",
    "notifications",
    "feed",
    "follows"
)

# Output folder
$OutputFolder = ".\Exported_JSON"
if (!(Test-Path $OutputFolder)) {
    New-Item -ItemType Directory -Path $OutputFolder
}

# Path to mongoexport.exe
$MongoExportPath = "C:\Program Files\MongoDB\Tools\100\bin\mongoexport.exe"

# Loop through each collection and export
foreach ($col in $collections) {
    Write-Output "Exporting collection $col ..."
    & "$MongoExportPath" --db Social_media_app --collection $col --out "$OutputFolder\$col.json" --jsonArray
}

Write-Output "All collections exported successfully!"
