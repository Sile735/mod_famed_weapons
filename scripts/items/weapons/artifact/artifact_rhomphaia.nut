// Artifact Rhomphaia: the artifact version of the Rhomphaia, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_rhomphaia.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_rhomphaia <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		if ("BaseItemScript" in this.m)	// Modular Vanilla
			this.m.BaseItemScript = "scripts/items/weapons/ancient/rhomphaia";

		this.m.Variant = ::Math.rand(1, 3);
		this.updateVariant();
		this.m.ID = "weapon.artifact_rhomphaia";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactSwordNames", ::Const.Strings.SwordNames);
		this.m.Description = "A long, curved blade that the old empire's own records call ancient. Faint lines like drifting stars run through the steel, and they are not always in the same place.";
		this.m.Categories = "Sword, Two-Handed";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = false;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 14200;

		// the plain Rhomphaia
		this.m.ShieldDamage = 0;
		this.m.Condition = 42.0;
		this.m.ConditionMax = 42.0;
		this.m.StaminaModifier = -10;
		this.m.RegularDamage = 45;
		this.m.RegularDamageMax = 65;
		this.m.ArmorDamageMult = 1.05;
		this.m.DirectDamageMult = 0.2;
		this.m.ChanceToHitHead = 5;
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
		this.m.IconLarge = "artifact/weapons/melee/romphaia_01_named_0" + this.m.Variant + ".png";
		this.m.Icon = "artifact/weapons/melee/romphaia_01_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_rhomphaia_01_0" + this.m.Variant;
	}

	// Without Modular Vanilla (with it, the plain Rhomphaia's onEquip runs instead)
	function onEquip()
	{
		this.named_weapon.onEquip();
		local slash = ::new("scripts/skills/actives/slash");
		slash.m.FatigueCost = 13;
		this.addSkill(slash);
		this.addSkill(::new("scripts/skills/actives/split"));
		this.addSkill(::new("scripts/skills/actives/swing"));
	}
});
