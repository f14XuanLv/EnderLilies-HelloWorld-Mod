using UnrealBuildTool;
using System.Collections.Generic;

public class EnderLiliesEditorTarget : TargetRules
{
    public EnderLiliesEditorTarget(TargetInfo Target) : base(Target)
    {
        Type = TargetType.Editor;
        DefaultBuildSettings = BuildSettingsVersion.V2;
        ExtraModuleNames.Add("EnderLilies");
    }
}
