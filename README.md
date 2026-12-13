# NeoVIM config home
To change the nvim config home to ~\.config, run in pwsh:
[System.Environment]::SetEnvironmentVariable("XDG_CONFIG_HOME", "$env:USERPROFILE\.config", "User")

# Rclone config home
[System.Environment]::SetEnvironmentVariable("RCLONE_CONFIG", "$env:USERPROFILE\.config\rclone\rclone.conf", "User")
