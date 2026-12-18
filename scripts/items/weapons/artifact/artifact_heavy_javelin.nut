// Artifact Heavy Javelins: the artifact version of the Bundle of Heavy Javelins, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_heavy_javelin.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_heavy_javelin <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function isAmountShown()
	{
		return true;
	}

	function getAmountString()
	{
		return this.m.Ammo + "/" + this.m.AmmoMax;
	}

	function create()
	{
		this.named_weapon.create();
		if ("BaseItemScript" in this.m)	// Modular Vanilla
			this.m.BaseItemScript = "scripts/items/weapons/barbarians/heavy_javelin";

		this.m.ID = "weapon.artifact_heavy_javelin";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactThrownNames", ::Const.Strings.JavelinNames);
		this.m.Description = "Heavy javelins tipped with black iron that fell from the sky. The northern tribes say each has already been thrown once, by something far larger than a man.";
		this.m.Categories = "Throwing Weapon, One-Handed";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.RangedWeapon | ::Const.Items.ItemType.Ammo | ::Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.IsDroppedAsLoot = true;
		this.m.Value = 12200;
		this.m.Ammo = 5;
		this.m.AmmoMax = 5;

		// the plain Bundle of Heavy Javelins
		this.m.RangeMin = 1;
		this.m.RangeMax = 4;
		this.m.RangeIdeal = 4;
		this.m.StaminaModifier = -8;
		this.m.RegularDamage = 35;
		this.m.RegularDamageMax = 50;
		this.m.ArmorDamageMult = 0.8;
		this.m.DirectDamageMult = 0.45;
		this.m.ShieldDamage = 0;
		this.m.AdditionalAccuracy = -5;
		if ("Reach" in this.m)	// Reforged: no reach on throwing weapons
			this.m.Reach = 0;

		this.m.Variant = ::Math.rand(1, 3);
		this.updateVariant();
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

	// Looks: 1 raven-fletched, 2 bone-tipped, 3 chieftain's. An empty bundle shows the plain javelin bag, like the game's
	// own famed javelins.
	function updateVariant()
	{
		this.m.ArmamentIcon = "icon_named_javelins_heavy_0" + this.m.Variant;
		if (this.m.Ammo > 0)
		{
			this.m.IconLarge = "artifact/weapons/ranged/javelins_heavy_01_named_0" + this.m.Variant + ".png";
			this.m.Icon = "artifact/weapons/ranged/javelins_heavy_01_named_0" + this.m.Variant + "_70x70.png";
			this.m.ShowArmamentIcon = true;
		}
		else
		{
			this.m.IconLarge = "weapons/ranged/javelins_01_bag.png";
			this.m.Icon = "weapons/ranged/javelins_01_bag_70x70.png";
			this.m.ShowArmamentIcon = false;
		}
	}

	// Without Modular Vanilla (with it, the plain bundle's onEquip runs instead and adds its throw)
	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(::new("scripts/skills/actives/throw_javelin"));
	}

	function setAmmo( _a )
	{
		this.weapon.setAmmo(_a);
		this.updateVariant();
		this.updateAppearance();
	}
});
