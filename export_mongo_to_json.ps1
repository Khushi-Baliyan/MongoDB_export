# PowerShell script to export MongoDB collections to JSON

$Collections = @("user","user_profiles","posts","messages","comments","notifications","feed")
$OutputFolder = "$PWD"

foreach ($col in $Collections) {
    Write-Host "Exporting collection $col ..."
    mongoexport --db Social_media_app --collection $col --out "$OutputFolder\$col.json" --jsonArray
}

Write-Host "All collections exported successfully!"
