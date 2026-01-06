**English** | [简体中文](README.zh-CN.md)

# EnderLilies HelloWorld Mod

This project is a minimal blueprint mod example for `EnderLilies`, which can be used as a mod template.

The main assets include two items:

- Hook Asset (Entry Point): `/Game/_Zenith/UI/Achievement/WBP_AchievementNotificationScreen`
  - A `UserWidget` repurposed here as the Mod entry point. It was overwritten from scratch, containing the following logic: `Event Tick` → `AddHelloWorldToViewport` (a function responsible for adding the HelloWorld widget to the viewport).
- Display Widget: `/Game/Mod/WBP_HelloWorld`
  - A simple `UserWidget` containing a `Text` element displaying "HelloWorld", horizontally centered and aligned to the top.

## Requirements
- Windows 10 or higher
- VS2019/2022 + C++ toolset + Win10 SDK
- UE 4.26.2
- Git

## Usage Steps

### 1. Clone this project and adjust the `UE 4.26.2` path

Clone this project locally:
```powershell
git clone https://github.com/f14XuanLv/EnderLilies.SkinModTemplate.git
cd EnderLilies.SkinModTemplate
```

Modify the UE path in the script to match your UE 4.26.2 installation location:

Open [`Scripts/config.bat`](Scripts/config.bat#L3) and find this line:
```batch
set "UE4PATH=C:\Game\UE\UE_4.26"
```
Change the path to your actual UE 4.26.2 installation path, for example:
```batch
set "UEPATH=C:\Program Files\Epic Games\UE_4.26"
```

### 2. Package

Double-click [`package.bat`](Scripts/package.bat) to execute packaging,

or run in the terminal from the project directory:
```powershell
.\Scripts\package.bat
```

### 3. Install Mod to Game
Copy the output `HelloWorld_Mod folder` from the project directory to your game path at `Steam\steamapps\common\ENDER LILIES\EnderLilies\Content\Paks\`.

### 4. Run the Game
Launch the game and load a save file. When "Hello World" appears at the top center of the game window, the mod is working successfully.


