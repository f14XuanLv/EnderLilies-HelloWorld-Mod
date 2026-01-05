**简体中文** | [English](README.md)

# EnderLilies HelloWorld Mod

该项目是针对 `EnderLilies` 的最小增改式蓝图Mod的案例，可作为Mod模板使用。

主要资产包含两项：

- Hook 资源（入口点）：`/Game/_Zenith/UI/Achievement/WBP_AchievementNotificationScreen`
  - 一个 `UserWidget`，但在这里作为 Mod 加载入口，被从 0 开始覆写，内容为：Event Tick → Create Widget(WBP_HelloWorld, PC0) → Add to Viewport（添加到视口）。
- 显示控件：`/Game/Mod/WBP_HelloWorld`
  - 一个简单的 `UserWidget`，包含一个显示 "Hello World" 的 `Text` 文本，水平居中，顶部对齐。

## 环境要求
- Windows 10 或更高版本
- VS2019/2022 + C++ 工具集 + Win10 SDK
- UE 4.26.2
- Git

## 使用步骤

### 1. 克隆本项目并调整 `UE 4.26.2` 路径

克隆本项目到本地：
```powershell
git clone https://github.com/f14XuanLv/EnderLilies.SkinModTemplate.git
cd EnderLilies.SkinModTemplate
```

修改脚本中的 UE 路径以匹配你的 UE 4.26.2 安装位置：

打开 [`Scripts/config.bat`](Scripts/config.bat#L3)，找到这一行：
```batch
set "UE4PATH=C:\Game\UE\UE_4.26"
```
将路径改为你的 UE 4.26.2 实际安装路径，例如：
```batch
set "UEPATH=C:\Program Files\Epic Games\UE_4.26"
```

### 2. 打包

双击 [`package.bat`](Scripts/package.bat) 执行打包，

或者项目目录下，终端执行：
```powershell
.\Scripts\package.bat
```

### 3. 安装Mod到游戏
把项目目录下输出的 `HelloWorld_Mod 文件夹` 复制到你的 `Steam\steamapps\common\ENDER LILIES\EnderLilies\Content\Paks\` 游戏路径下。

### 4. 运行游戏
打开游戏进入某个存档后，游戏窗口内顶部中央显示 `Hello World`，即表示成功。
