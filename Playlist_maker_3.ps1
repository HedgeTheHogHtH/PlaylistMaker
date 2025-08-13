#Requires -Version 3.0  # Optional: Minimum PowerShell version

$TargetDirectory = "C:\Music"  
$Encoding = "utf8"  # Encoding for the M3U file

$TargetDirectory = Read-Host "Enter the target directory (leave blank for default C:\Music)"
if ([string]::IsNullOrEmpty($TargetDirectory)) {
	$TargetDirectory = "C:\Music"
}

if (!(Test-Path -Path $TargetDirectory -PathType Container)) {
	Write-Error "The directory '$TargetDirectory' does not exist."
	exit 1  
}

$DirectoryName = Split-Path -Path $TargetDirectory -Leaf
$PlaylistFileName = Join-Path -Path $TargetDirectory -ChildPath "$DirectoryName.m3u" 

try {
	$basePath = $TargetDirectory
	$playlistContent = Get-ChildItem -Path $TargetDirectory -Filter "*.mp3" -Recurse | ForEach-Object {
		$relativePath = $_.FullName.Substring($basePath.Length + 1) 
        	$relativePath = $relativePath.Replace("\", "/") 
        	$relativePath
	}
	$playlistContent | Out-File -FilePath $PlaylistFileName -Encoding $Encoding
	Write-Host "Playlist '$PlaylistFileName' created successfully in '$TargetDirectory'."
}
catch {
	Write-Error "An error occurred while generating the playlist: $($_.Exception.Message)"
	exit 1 
}

exit 0 