// Artifact Great Khopesh: the artifact version of the Great Khopesh, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_rf_great_khopesh.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_rf_great_khopesh <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "weapon.artifact_rf_great_khopesh";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactSwordNames", ::Const.Strings.CleaverNames);
		this.m.Description = "The necrosavants did not forge this great hooked blade. They found it, and worshipped it. Blood never dries on its edge; it simply sinks in.";
		this.m.Value = 14600;
		this.m.BaseItemScript = "scripts/items/weapons/rf_great_khopesh";
		this.randomizeValues();
	}

	// The artifact roll and name of Camps and Artifacts (famed_weapons/artifacts.nut)
	function randomizeValues()
	{
		::FamedWeapons.Artifacts.roll(this);
	}

	function createRandomName()
	{
		return ::FamedWeapons.Artifacts.createName(this);
	}

	function updateVariant()
	{
		this.m.IconLarge = "artifact/weapons/melee/rf_great_khopesh_01_named_0" + this.m.Variant + ".png";
		this.m.Icon = "artifact/weapons/melee/rf_great_khopesh_01_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_rf_great_khopesh_01_0" + this.m.Variant;
	}

	// No onEquip: the plain Great Khopesh's skills come with BaseItemScript (Modular Vanilla, which Reforged requires)
});
