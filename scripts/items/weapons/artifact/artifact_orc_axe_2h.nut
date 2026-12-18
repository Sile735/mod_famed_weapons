// Artifact Man Splitter: the artifact version of the Man Splitter, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_orc_axe_2h.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_orc_axe_2h <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		if ("BaseItemScript" in this.m)	// Modular Vanilla
			this.m.BaseItemScript = "scripts/items/weapons/greenskins/orc_axe_2h";

		this.m.Variant = ::Math.rand(1, 3);
		this.updateVariant();
		this.m.ID = "weapon.artifact_orc_axe_2h";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactOrcNames", ::Const.Strings.AxeNames);
		this.m.Description = "A slab of strange dark iron on a haft as thick as a man's arm. Even the orcs seem afraid of it, and they handed it down rather than fight over it. Too heavy for the average human to swing.";
		this.m.Categories = "Axe, Two-Handed";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.IsAgainstShields = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 14600;

		// the plain Man Splitter
		this.m.ShieldDamage = 42;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -34;
		this.m.RegularDamage = 90;
		this.m.RegularDamageMax = 120;
		this.m.ArmorDamageMult = 1.6;
		this.m.DirectDamageMult = 0.4;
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
		this.m.IconLarge = "artifact/weapons/melee/orc_axe_two_handed_named_0" + this.m.Variant + ".png";
		this.m.Icon = "artifact/weapons/melee/orc_axe_two_handed_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_orc_weapon_01_0" + this.m.Variant;
	}

	// Without Modular Vanilla (with it, the plain Man Splitter's onEquip runs instead)
	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(::new("scripts/skills/actives/split_man"));
		this.addSkill(::new("scripts/skills/actives/round_swing"));
		local skill = ::new("scripts/skills/actives/split_shield");
		skill.setApplyAxeMastery(true);
		skill.setFatigueCost(skill.getFatigueCostRaw() + 5);
		this.addSkill(skill);
	}
});
