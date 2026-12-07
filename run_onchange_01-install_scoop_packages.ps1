# Install scoop buckets and packages

$buckets = @(
  "extras"
)

$packages = @(
  "age",
  "atuin",
  "bat",
  "chafa",
  "curl",
  "curlie",
  "delta",
  "duf",
  "exiftool",
  "eza",
  "fastfetch",
  "fd",
  "fzf",
  "git-aliases",
  "jq",
  "lazygit",
  "less",
  "make",
  "mingw",
  "mise",
  "nano",
  "neovide",
  "neovim",
  "ripgrep",
  "starship",
  "tealdeer",
  "ugrep",
  "win32yank",
  "yazi",
  "yq",
  "zoxide"
)

foreach ($bucket in $buckets) {
  scoop bucket add $bucket
}

foreach ($package in $packages) {
  scoop install $package
}

# Build bat cache so it can pick up Catppuccin theme
bat cache --build

# Run 'ya pack' to install yazi plugins and themes
Remove-Item -Path "$env:APPDATA\yazi\config\flavors" -Recurse -Force
Remove-Item -Path "$env:APPDATA\yazi\config\plugins" -Recurse -Force
ya pkg install

# Set YAZI_FILE_ONE system env, so yazi file previews work
[System.Environment]::SetEnvironmentVariable('YAZI_FILE_ONE','C:\Program Files\Git\usr\bin\file.exe', 'User')
