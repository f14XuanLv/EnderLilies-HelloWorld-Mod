using UnrealBuildTool;
using System.Collections.Generic;

public class EnderLiliesTarget : TargetRules
{
    public EnderLiliesTarget(TargetInfo Target) : base(Target)
    {
        Type = TargetType.Game;
        DefaultBuildSettings = BuildSettingsVersion.V2;
        ExtraModuleNames.Add("EnderLilies");
    }
}
