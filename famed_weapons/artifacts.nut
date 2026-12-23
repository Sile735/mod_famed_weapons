// Artifact versions of this mod's weapons, for the Camps and Artifacts mod. Included by the preload file.
// Camps and Artifacts hides artifacts (stronger than famed items) in locations, picked from one list of every artifact
// (::Const.Items.Artifacts). With that mod installed, the artifact versions of this mod's weapons
// (scripts/items/weapons/artifact/artifact_*.nut) join that list once each, like its own weapons. Without it nothing
// hands them out; one already in a savegame still loads and works.
// The weapons build on named_weapon, not on this mod's famed versions: Modular Vanilla's onEquip (BaseItemScript) calls
// itself forever on an item whose parent has a BaseItemScript too.

::FamedWeapons.Artifacts <- {
	Scripts = [
		"weapons/artifact/artifact_ancient_sword",
		"weapons/artifact/artifact_goblin_crossbow",
		"weapons/artifact/artifact_goblin_spiked_balls",
		"weapons/artifact/artifact_heavy_javelin",
		"weapons/artifact/artifact_heavy_southern_mace",
		"weapons/artifact/artifact_heavy_throwing_axe",
		"weapons/artifact/artifact_orc_axe_2h",
		"weapons/artifact/artifact_orc_flail_2h",
		"weapons/artifact/artifact_rhomphaia",
		"weapons/artifact/artifact_winged_flail"
	],
	// The plain versions of these two come from Reforged
	ScriptsReforged = [
		"weapons/artifact/artifact_rf_great_khopesh",
		"weapons/artifact/artifact_rf_orc_mace_2h"
	],

	// Names from Camps and Artifacts (e.g. "ArtifactSwordNames"), or _otherwise when it is not installed
	getNames = function( _key, _otherwise )
	{
		return _key in ::Const.Strings ? ::Const.Strings[_key] : _otherwise;
	},

	// Camps and Artifacts' own naming: a name no other artifact of this campaign has, while there are any left
	createName = function( _item )
	{
		if (::Hooks.hasMod(::FamedWeapons.CampsAndArtifactsID))
			return ::CampsAndArtifacts.createRandomName.call(_item);
		return _item.named_weapon.createRandomName();
	},

	// Called when the weapon is made, once it has the plain weapon's numbers. Marks it as an artifact and gives it
	// Camps and Artifacts' own roll (three improvements, each bigger than a famed one; thrown weapons always get more
	// ammo), so it changes along with that mod.
	roll = function( _item )
	{
		if (!::Hooks.hasMod(::FamedWeapons.CampsAndArtifactsID))
		{
			_item.named_weapon.randomizeValues();
			return;
		}
		_item.m.ItemType = _item.m.ItemType | ::Const.Items.ItemType.Artifact;
		::new("scripts/items/weapons/artifact/artifact_weapon").randomizeValues.call(_item);
	},

	// The icons in gfx/ui/items/artifact/ glow blue, those in artifact_purple/ glow purple. Purple is shown, unless the
	// Artifact Icons mod is installed: then its setting picks the look, and the same icon is taken from that look's folder.
	getIcon = function( _icon )
	{
		local own = "artifact/";
		if (_icon == null || _icon.find(own) != 0)
			return _icon;
		if (!("ArtifactIcons" in ::getroottable()) || !("getFolder" in ::ArtifactIcons))
			return "artifact_purple/" + _icon.slice(own.len());
		return ::ArtifactIcons.getFolder() + _icon.slice(own.len());
	}
};

::FamedWeapons.HooksMod.queue([">mod_msu", ">mod_reforged", ">" + ::FamedWeapons.CampsAndArtifactsID], function() {
	if (!::Hooks.hasMod(::FamedWeapons.CampsAndArtifactsID))
		return;
	::Const.Items.Artifacts.extend(::FamedWeapons.Artifacts.Scripts);
	if (::Hooks.hasMod("mod_reforged"))
		::Const.Items.Artifacts.extend(::FamedWeapons.Artifacts.ScriptsReforged);

	local scripts = clone ::FamedWeapons.Artifacts.Scripts;
	if (::Hooks.hasMod("mod_reforged"))
		scripts.extend(::FamedWeapons.Artifacts.ScriptsReforged);
	foreach (script in scripts)
	{
		::FamedWeapons.HooksMod.hook("scripts/items/" + script, function(q) {
			q.getIcon = @(__original) function()
			{
				return ::FamedWeapons.Artifacts.getIcon(__original());
			}

			q.getIconLarge = @(__original) function()
			{
				return ::FamedWeapons.Artifacts.getIcon(__original());
			}
		});
	}
});
