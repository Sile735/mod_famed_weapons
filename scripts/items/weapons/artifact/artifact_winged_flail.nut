// Artifact Winged Flail: the artifact version of the Winged Flail, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_winged_flail.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_winged_flail <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.Variant = this.Math.rand(1, 3);	// 1 gilded, 2 crimson, 3 blackened
		this.updateVariant();
		this.m.ID = "weapon.artifact_winged_flail";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactFlailNames", ::FamedWeapons.WingedFlail.FamedNames);
		this.m.Description = "A winged head of pale metal on a chain that makes no sound at all. Those who have fought against it say they heard wings, and then a bell.";
		this.m.Categories = "Flail, One-Handed";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.ItemProperty = this.Const.Items.Property.IgnoresShieldwall;
		this.m.IsDoubleGrippable = true;
		this.m.IsAgainstShields = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 13400;
		this.m.ShieldDamage = 0;
		// The plain Winged Flail's numbers, before the famed roll
		this.m.Condition = 60.0;
		this.m.ConditionMax = 60.0;
		this.m.StaminaModifier = -10;
		this.m.RegularDamage = 30;
		this.m.RegularDamageMax = 75;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.3;
		this.m.ChanceToHitHead = 10;
		if (::Hooks.hasMod("mod_reforged"))
			this.m.Reach = 4;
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

	// Called again after loading a save, so the look survives (named_weapon stores Variant)
	function updateVariant()
	{
		this.m.IconLarge = "artifact/weapons/melee/winged_flail_01_named_0" + this.m.Variant + ".png";
		this.m.Icon = "artifact/weapons/melee/winged_flail_01_named_0" + this.m.Variant + "_70x70.png";
		this.m.ArmamentIcon = "icon_named_winged_flail_0" + this.m.Variant;	// brushes/winged_flail.brush
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/flail_skill"));
		this.addSkill(this.new("scripts/skills/actives/lash_skill"));
	}
});
