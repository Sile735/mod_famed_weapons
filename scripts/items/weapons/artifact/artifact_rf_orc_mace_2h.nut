// Artifact Skull Crusher: the artifact version of the Skull Crusher, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_rf_orc_mace_2h.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_rf_orc_mace_2h <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		if ("BaseItemScript" in this.m)	// Modular Vanilla (always there with Reforged)
			this.m.BaseItemScript = "scripts/items/weapons/greenskins/rf_orc_mace_2h";

		this.m.Variant = ::Math.rand(1, 3);
		this.updateVariant();
		this.m.ID = "weapon.artifact_rf_orc_mace_2h";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactOrcNames", ::Const.Strings.TwoHandedMaceNames);
		this.m.Description = "The trunk of a tree that turned to stone long ago, bound in iron bands nobody remembers fitting. The ground shakes a little when it is set down. Too heavy for the average human to wield.";
		this.m.Categories = "Mace, Two-Handed";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		if ("WeaponType" in this.m)
			this.m.WeaponType = ::Const.Items.WeaponType.Mace;
		this.m.IsAgainstShields = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 13400;

		// the plain Skull Crusher
		this.m.ShieldDamage = 36;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -45;
		this.m.RegularDamage = 85;
		this.m.RegularDamageMax = 115;
		this.m.ArmorDamageMult = 1.35;
		this.m.DirectDamageMult = 0.5;
		this.m.FatigueOnSkillUse = 5;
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
		this.m.IconLarge = "artifact/weapons/melee/rf_orc_mace_2h_named_0" + this.m.Variant + ".png";
		this.m.Icon = "artifact/weapons/melee/rf_orc_mace_2h_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_rf_orc_mace_2h_0" + this.m.Variant;
	}

	// Without Modular Vanilla (with it, the plain Skull Crusher's onEquip runs instead)
	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(::new("scripts/skills/actives/cudgel_skill"));
		this.addSkill(::new("scripts/skills/actives/strike_down_skill"));
		local skill = ::new("scripts/skills/actives/split_shield");
		skill.setFatigueCost(skill.getFatigueCostRaw() + 5);
		this.addSkill(skill);
	}
});
