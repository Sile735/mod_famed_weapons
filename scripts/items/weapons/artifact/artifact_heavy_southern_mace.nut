// Artifact Heavy Southern Mace: the artifact version of the Heavy Southern Mace, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_heavy_southern_mace.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_heavy_southern_mace <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		if ("BaseItemScript" in this.m)	// Modular Vanilla
			this.m.BaseItemScript = "scripts/items/weapons/oriental/heavy_southern_mace";

		this.m.Variant = ::Math.rand(1, 3);
		this.updateVariant();
		this.m.ID = "weapon.artifact_heavy_southern_mace";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactMaceNames", ::Const.Strings.MaceNames);
		this.m.Description = "A winged mace older than the city-states, dug out of the desert without a speck of sand or rust on it. It falls harder than its weight can explain.";
		this.m.Categories = "Mace, One-Handed";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 14000;

		// the plain Heavy Southern Mace
		this.m.ShieldDamage = 0;
		this.m.Condition = 80.0;
		this.m.ConditionMax = 80.0;
		this.m.StaminaModifier = -10;
		this.m.RegularDamage = 35;
		this.m.RegularDamageMax = 50;
		this.m.ArmorDamageMult = 1.2;
		this.m.DirectDamageMult = 0.4;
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

	// Three looks, picked at random
	function updateVariant()
	{
		this.m.IconLarge = "artifact/weapons/melee/heavy_southern_mace_01_named_0" + this.m.Variant + ".png";
		this.m.Icon = "artifact/weapons/melee/heavy_southern_mace_01_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_heavy_southern_mace_01_0" + this.m.Variant;
	}

	// Without Modular Vanilla (with it, the plain mace's onEquip runs instead)
	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(::new("scripts/skills/actives/bash"));
		this.addSkill(::new("scripts/skills/actives/knock_out"));
	}
});
