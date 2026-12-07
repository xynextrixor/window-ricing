# Winfetch image configuration

This PowerShell config displays a custom image beside Winfetch's system information. It uses [Chafa](https://hpjansson.org/chafa/) to render the image as Sixel graphics.

## Install Chafa on Windows

The recommended option is Windows Package Manager (`winget`). Open PowerShell or Command Prompt and run:

```powershell
winget install --id hpjansson.Chafa --exact
```

Alternatively, if you use [Scoop](https://scoop.sh/), run:

```powershell
scoop install chafa
```

Open a new terminal window after installation, then check that Chafa is available:

```powershell
chafa --version
```

For other download options, see the [official Chafa download page](https://hpjansson.org/chafa/download/). Chafa's Windows binary requires Windows 10 or later. This config requests Sixel output, so use a terminal emulator that supports Sixel graphics.

## Use this config

Make sure Winfetch is installed and available as the `winfetch` command. In `winfetch.ps1`, change the default image path (`C:\icons\10.png`) to the image you want to display. Run the script from PowerShell to load the function and display Winfetch.

To run it automatically when PowerShell starts, dot-source this script from your PowerShell profile. The script's final `winfetch` line runs when the file is loaded.
