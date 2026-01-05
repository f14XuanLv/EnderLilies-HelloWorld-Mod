import unreal

asset_tools = unreal.AssetToolsHelpers.get_asset_tools()
asset_lib = unreal.EditorAssetLibrary

# All assets under /Game/Mod will be labeled
dest_path = "/Game/Mod"
label_name = "HelloWorldChunkLabel"
label_path = f"{dest_path}/{label_name}"

# Create or load the PrimaryAssetLabel
label = asset_lib.load_asset(label_path) if asset_lib.does_asset_exist(label_path) else None
if not label:
    label = asset_tools.create_asset(label_name, dest_path, unreal.PrimaryAssetLabel, None)

# Chunk assignment + recursive labeling of /Game/Mod
rules = unreal.PrimaryAssetRules()
rules.set_editor_property("chunk_id", 1)
label.set_editor_property("rules", rules)
label.set_editor_property("label_assets_in_my_directory", True)

# Explicitly pull in the hook widget that lives outside /Game/Mod
explicit_assets = []
hook_package_path = "/Game/_Zenith/UI/Achievement/WBP_AchievementNotificationScreen"
if asset_lib.does_asset_exist(hook_package_path):
    hook_object_path = f"{hook_package_path}.WBP_AchievementNotificationScreen"
    explicit_assets.append(unreal.SoftObjectPath(hook_object_path))
else:
    unreal.log_warning(f"Hook asset not found: {hook_package_path}")

explicit_array = unreal.Array(unreal.SoftObjectPath)
explicit_array.extend(explicit_assets)
label.set_editor_property("explicit_assets", explicit_array)

asset_lib.save_loaded_asset(label)
unreal.log(f"PrimaryAssetLabel prepared at: {label.get_path_name()} with chunk_id=1")
