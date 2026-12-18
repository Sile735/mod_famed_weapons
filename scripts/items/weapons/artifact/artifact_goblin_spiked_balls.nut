// Artifact Spiked Bolas: the artifact version of the Bundle of Spiked Bolas, found only with the Camps and Artifacts mod
// (famed_weapons/artifacts.nut). Same numbers to start from, skills and looks as the famed version (named_goblin_spiked_balls.nut), but
// with Camps and Artifacts' stronger roll and names, and blue stars in the icon's famed glow.
this.artifact_goblin_spiked_balls <- this.inherit("scripts/items/weapons/named/named_weapon", {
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
			this.m.BaseItemScript = "scripts/items/weapons/greenskins/goblin_spiked_balls";

		this.m.ID = "weapon.artifact_goblin_spiked_balls";
		this.m.NameList = ::FamedWeapons.Artifacts.getNames("ArtifactThrownNames", ::FamedWeapons.BolasNames);
		this.m.Description = "Stone weights on cords that no knife will cut. Once let go, they seem to choose their own way to the target, and they are always in a hurry.";
		this.m.Categories = "Throwing Weapon, One-Handed";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.RangedWeapon | ::Const.Items.ItemType.Ammo | ::Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.IsDroppedAsLoot = true;
		this.m.Value = 11400;
		this.m.Ammo = 6;
		this.m.AmmoMax = 6;

		// the plain Bundle of Spiked Bolas
		this.m.RangeMin = 2;
		this.m.RangeMax = 4;
		this.m.RangeIdeal = 4;
		this.m.StaminaModifier = -3;
		this.m.RegularDamage = 20;
		this.m.RegularDamageMax = 35;
		this.m.ArmorDamageMult = 0.7;
		this.m.DirectDamageMult = 0.4;
		this.m.ShieldDamage = 0;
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

	// Looks: 1 iron balls (art from More Weapon Skins), 2 caged stones, 3 nailed. An empty bundle keeps its look, as the
	// plain bolas do in the base game; with Reforged it shows Reforged's empty bolas picture, as the plain ones do there.
	function updateVariant()
	{
		this.m.ArmamentIcon = "icon_named_goblin_weapon_07_0" + this.m.Variant;
		if (this.m.Ammo > 0 || !::Hooks.hasMod("mod_reforged"))
		{
			this.m.IconLarge = "artifact/weapons/ranged/goblin_weapon_07_named_0" + this.m.Variant + ".png";
			this.m.Icon = "artifact/weapons/ranged/goblin_weapon_07_named_0" + this.m.Variant + "_70x70.png";
		}
		else
		{
			this.m.IconLarge = "weapons/ranged/rf_goblin_weapon_07_empty.png";
			this.m.Icon = "weapons/ranged/rf_goblin_weapon_07_empty_70x70.png";
		}
		this.m.ShowArmamentIcon = this.m.Ammo > 0;
	}

	// Without Modular Vanilla (with it, the plain bundle's onEquip runs instead and adds its throw)
	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(::new("scripts/skills/actives/throw_balls"));
	}

	function setAmmo( _a )
	{
		this.weapon.setAmmo(_a);
		this.updateVariant();
		this.updateAppearance();
	}
});
