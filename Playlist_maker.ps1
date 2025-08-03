   #Requires -Version 3.0  # Optional: Minimum PowerShell version

   $TargetDirectory = "C:\Music"  
   $PlaylistFileName = "MyMusicPlaylist.m3u"
   $Encoding = "utf8"

   $TargetDirectory = Read-Host "Enter the target directory (leave blank for default C:\Music)"
   if ([string]::IsNullOrEmpty($TargetDirectory)) {
       $TargetDirectory = "C:\Music"
   }

   if (!(Test-Path -Path $TargetDirectory -PathType Container)) {
       Write-Error "The directory '$TargetDirectory' does not exist."
       exit 1  
   }

   try {
       $playlistContent = Get-ChildItem -Path $TargetDirectory -Filter "*.mp3" -Recurse | ForEach-Object { $_.FullName }
       $playlistContent | Out-File -FilePath $PlaylistFileName -Encoding $Encoding
       Write-Host "Playlist '$PlaylistFileName' created successfully in the script's directory."
   } 
   catch {
       Write-Error "An error occurred while generating the playlist: $($_.Exception.Message)"
       exit 1 
   }
   
   exit 0 
