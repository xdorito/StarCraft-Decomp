// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Data extends hl.Class {
  var root: other;
  var icon: cdb.IndexId;
  var constant: cdb.IndexId;
  var text: cdb.IndexId;
  var faction: cdb.IndexId;
  var roaming: cdb.IndexId;
  var shipModel: cdb.IndexId;
  var spaceObject: cdb.IndexId;
  var instance: cdb.IndexGuid;
  var planetGen: cdb.IndexId;
  var miningBureau: cdb.Index;
  var sector: cdb.IndexGuid;
  var system: cdb.IndexId;
  var planet: cdb.IndexId;
  var resGen: cdb.IndexId;
  var resGroup: cdb.IndexGuid;
  var resource: cdb.IndexGuid;
  var item: cdb.IndexGuid;
  var itemType: cdb.IndexId;
  var itemTag: cdb.IndexId;
  var attribute: cdb.IndexId;
  var statCategory: cdb.IndexId;
  var craftValues: cdb.IndexId;
  var craft: cdb.IndexGuid;
  var contract: cdb.IndexGuid;
  var skill: cdb.IndexId;
  var affinity: cdb.IndexId;
  var permit: cdb.IndexGuid;
  var mission: cdb.IndexGuid;
  var shake: cdb.IndexId;
  var sound: cdb.IndexId;
  var custo: cdb.IndexGuid;
  var loot: cdb.IndexId;
  var input: cdb.IndexId;
  var farm: cdb.IndexGuid;
  var credits: cdb.IndexId;
  var randomProp: cdb.IndexId;

  dynamic function applyLang(reference: <none>, onMissing: Function): haxe.ds.StringMap {
    var c = new cdb.Lang@10317($Data.root);
    if (onMissing != null) {
      c.onMissing = onMissing;
    }
    // apply@2430
    return c.apply(xml, reference);
  }

  dynamic function load(allowReload: other) {
    allowReload = if (allowReload == null) {
      false;
    } else {
      allowReload;
    };
    // parse@2474
    $Data.root = parse(content, false);
    if (allowReload) {
    }
    if ($Data.icon != null) {
      $Data.icon.name($Data.root);
    } else {
      $Data.icon = new cdb.IndexId@154($Data.root, "icon");
    }
    if (allowReload) {
    }
    if ($Data.constant != null) {
      $Data.constant.name($Data.root);
    } else {
      $Data.constant = new cdb.IndexId@154($Data.root, "constant");
    }
    if (allowReload) {
    }
    if ($Data.text != null) {
      $Data.text.name($Data.root);
    } else {
      $Data.text = new cdb.IndexId@154($Data.root, "text");
    }
    if (allowReload) {
    }
    if ($Data.faction != null) {
      $Data.faction.name($Data.root);
    } else {
      $Data.faction = new cdb.IndexId@154($Data.root, "faction");
    }
    if (allowReload) {
    }
    if ($Data.roaming != null) {
      $Data.roaming.name($Data.root);
    } else {
      $Data.roaming = new cdb.IndexId@154($Data.root, "roaming");
    }
    if (allowReload) {
    }
    if ($Data.shipModel != null) {
      $Data.shipModel.name($Data.root);
    } else {
      $Data.shipModel = new cdb.IndexId@154($Data.root, "shipModel");
    }
    if (allowReload) {
    }
    if ($Data.spaceObject != null) {
      $Data.spaceObject.name($Data.root);
    } else {
      $Data.spaceObject = new cdb.IndexId@154($Data.root, "spaceObject");
    }
    if (allowReload) {
    }
    if ($Data.instance != null) {
      // reload@591
      $Data.instance.reload($Data.root);
    } else {
      $Data.instance = new cdb.IndexGuid@155($Data.root, "instance");
    }
    if (allowReload) {
    }
    if ($Data.planetGen != null) {
      $Data.planetGen.name($Data.root);
    } else {
      $Data.planetGen = new cdb.IndexId@154($Data.root, "planetGen");
    }
    $Data.miningBureau = new cdb.Index@153($Data.root, "miningBureau");
    if (allowReload) {
    }
    if ($Data.sector != null) {
      // reload@591
      $Data.sector.reload($Data.root);
    } else {
      $Data.sector = new cdb.IndexGuid@155($Data.root, "sector");
    }
    if (allowReload) {
    }
    if ($Data.system != null) {
      $Data.system.name($Data.root);
    } else {
      $Data.system = new cdb.IndexId@154($Data.root, "system");
    }
    if (allowReload) {
    }
    if ($Data.planet != null) {
      $Data.planet.name($Data.root);
    } else {
      $Data.planet = new cdb.IndexId@154($Data.root, "planet");
    }
    if (allowReload) {
    }
    if ($Data.resGen != null) {
      $Data.resGen.name($Data.root);
    } else {
      $Data.resGen = new cdb.IndexId@154($Data.root, "resGen");
    }
    if (allowReload) {
    }
    if ($Data.resGroup != null) {
      // reload@591
      $Data.resGroup.reload($Data.root);
    } else {
      $Data.resGroup = new cdb.IndexGuid@155($Data.root, "resGroup");
    }
    if (allowReload) {
    }
    if ($Data.resource != null) {
      // reload@591
      $Data.resource.reload($Data.root);
    } else {
      $Data.resource = new cdb.IndexGuid@155($Data.root, "resource");
    }
    if (allowReload) {
    }
    if ($Data.item != null) {
      // reload@591
      $Data.item.reload($Data.root);
    } else {
      $Data.item = new cdb.IndexGuid@155($Data.root, "item");
    }
    if (allowReload) {
    }
    if ($Data.itemType != null) {
      $Data.itemType.name($Data.root);
    } else {
      $Data.itemType = new cdb.IndexId@154($Data.root, "itemType");
    }
    if (allowReload) {
    }
    if ($Data.itemTag != null) {
      $Data.itemTag.name($Data.root);
    } else {
      $Data.itemTag = new cdb.IndexId@154($Data.root, "itemTag");
    }
    if (allowReload) {
    }
    if ($Data.attribute != null) {
      $Data.attribute.name($Data.root);
    } else {
      $Data.attribute = new cdb.IndexId@154($Data.root, "attribute");
    }
    if (allowReload) {
    }
    if ($Data.statCategory != null) {
      $Data.statCategory.name($Data.root);
    } else {
      $Data.statCategory = new cdb.IndexId@154($Data.root, "statCategory");
    }
    if (allowReload) {
    }
    if ($Data.craftValues != null) {
      $Data.craftValues.name($Data.root);
    } else {
      $Data.craftValues = new cdb.IndexId@154($Data.root, "craftValues");
    }
    if (allowReload) {
    }
    if ($Data.craft != null) {
      // reload@591
      $Data.craft.reload($Data.root);
    } else {
      $Data.craft = new cdb.IndexGuid@155($Data.root, "craft");
    }
    if (allowReload) {
    }
    if ($Data.contract != null) {
      // reload@591
      $Data.contract.reload($Data.root);
    } else {
      $Data.contract = new cdb.IndexGuid@155($Data.root, "contract");
    }
    if (allowReload) {
    }
    if ($Data.skill != null) {
      $Data.skill.name($Data.root);
    } else {
      $Data.skill = new cdb.IndexId@154($Data.root, "skill");
    }
    if (allowReload) {
    }
    if ($Data.affinity != null) {
      $Data.affinity.name($Data.root);
    } else {
      $Data.affinity = new cdb.IndexId@154($Data.root, "affinity");
    }
    if (allowReload) {
    }
    if ($Data.permit != null) {
      // reload@591
      $Data.permit.reload($Data.root);
    } else {
      $Data.permit = new cdb.IndexGuid@155($Data.root, "permit");
    }
    if (allowReload) {
    }
    if ($Data.mission != null) {
      // reload@591
      $Data.mission.reload($Data.root);
    } else {
      $Data.mission = new cdb.IndexGuid@155($Data.root, "mission");
    }
    if (allowReload) {
    }
    if ($Data.shake != null) {
      $Data.shake.name($Data.root);
    } else {
      $Data.shake = new cdb.IndexId@154($Data.root, "shake");
    }
    if (allowReload) {
    }
    if ($Data.sound != null) {
      $Data.sound.name($Data.root);
    } else {
      $Data.sound = new cdb.IndexId@154($Data.root, "sound");
    }
    if (allowReload) {
    }
    if ($Data.custo != null) {
      // reload@591
      $Data.custo.reload($Data.root);
    } else {
      $Data.custo = new cdb.IndexGuid@155($Data.root, "custo");
    }
    if (allowReload) {
    }
    if ($Data.loot != null) {
      $Data.loot.name($Data.root);
    } else {
      $Data.loot = new cdb.IndexId@154($Data.root, "loot");
    }
    if (allowReload) {
    }
    if ($Data.input != null) {
      $Data.input.name($Data.root);
    } else {
      $Data.input = new cdb.IndexId@154($Data.root, "input");
    }
    if (allowReload) {
    }
    if ($Data.farm != null) {
      // reload@591
      $Data.farm.reload($Data.root);
    } else {
      $Data.farm = new cdb.IndexGuid@155($Data.root, "farm");
    }
    if (allowReload) {
    }
    if ($Data.credits != null) {
      $Data.credits.name($Data.root);
    } else {
      $Data.credits = new cdb.IndexId@154($Data.root, "credits");
    }
    if (allowReload) {
    }
    if ($Data.randomProp != null) {
      $Data.randomProp.name($Data.root);
    } else {
      $Data.randomProp = new cdb.IndexId@154($Data.root, "randomProp");
    }
  }
}

class _Data.$SpaceObject_region_patrolType_Impl_ extends hl.Class {
  var Orbital: Int;
  var Waypoint: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$SpaceObject_region_patrolType_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpaceObject_region_patrolType_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$SpaceObject_region_patrolType_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpaceObject_region_patrolType_Impl_.NAMES.array[this];
  }
}

class _Data.$Instance_type_Impl_ extends hl.Class {
  var Hub: Int;
  var Gameplay: Int;
  var Solo: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Instance_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_type_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Instance_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_type_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Instance_props_flags_Impl_ extends hl.Class {
  var IsDock: Int;
  var BigShip: Int;
  var IsShipYard: Int;
  var IsIntro: Int;
  var ResetOnRespawn: Int;
  var ExcludeMiningBureau: Int;
  var HasCorpoStorage: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Instance_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Instance_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Instance_props_soundTheme_Impl_ extends hl.Class {
  var StationDock: Int;
  var Laboratory: Int;
  var Station_Transition: Int;
  var Shipyard: Int;
  var DockTerminus: Int;
  var DockJustice: Int;
  var DockThreshold: Int;
  var DockHorizon: Int;
  var DockCairn: Int;
  var MarketplaceTerminus: Int;
  var MarketplaceHorizon: Int;
  var MiningBureau: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Instance_props_soundTheme_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_soundTheme_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Instance_props_soundTheme_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_soundTheme_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$PlanetGen_group_Impl_ extends hl.Class {
  var Params: Int;
  var Height: Int;
  var GlobalMask: Int;
  var Material: Int;
  var Props: Int;
  var POI: Int;
  var Liquid: Int;
  var PostProcess: Int;
  var Grass: Int;
  var Star: Int;
  var Clouds: Int;
  var Particles: Int;
  var BlendingShader: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$PlanetGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_group_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$PlanetGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_group_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Element_props_flags_Impl_ extends hl.Class {
  var Hidden: Int;
  var ActionShip: Int;
  var IsAbstract: Int;
  var IdOverride: Int;
  var MustFaceToInteract: Int;
  var IsShop: Int;
  var KeepWhenAbandoned: Int;
  var MustStandToInteract: Int;
  var IsClientOnly: Int;
  var Transparent: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Element_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Element_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$Element_props_holdType_Impl_ extends hl.Class {
  var ToolGun: Int;
  var ToolHold: Int;
  var CarryHands: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Element_props_holdType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_props_holdType_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Element_props_holdType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_props_holdType_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Element_dialog_props_flags_Impl_ extends hl.Class {
  var NoLeave: Int;
  var AdminOnly: Int;
  var ForceLeave: Int;
  var IsIntercom: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Element_dialog_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Element_dialog_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Element_dialog_choices_props_specialAction_Impl_ extends hl.Class {
  var StartMission: Int;
  var CompleteMission: Int;
  var EventMission: Int;
  var RepairShip: Int;
  var RefillFTL: Int;
  var PayTowing: Int;
  var RestoreShipDebt: Int;
  var CostGain: Int;
  var UpgradeStorage: Int;
  var FillFTLBottles: Int;
  var SetShipReturnSpot: Int;
  var LocateInstance: Int;
  var LocateAbandonedBase: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$PlanetGen_props_flags_Impl_ extends hl.Class {
  var SlopeVerticalAlign: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$PlanetGen_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$PlanetGen_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$PlanetGen_files_kind_Impl_ extends hl.Class {
  var Default: Int;
  var Gradient: Int;
  var Flat: Int;
  var Eroded: Int;
  var Slope: Int;
  var Grass: Int;
  var LiquidProps: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$PlanetGen_files_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_files_kind_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$PlanetGen_files_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_files_kind_Impl_.NAMES.array[this];
  }
}

class _Data.$Sector_content_props_flags_Impl_ extends hl.Class {
  var ForceInDark: Int;
  var InSectorCenter: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Sector_content_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Sector_content_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Sector_content_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Sector_content_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$System_props_flags_Impl_ extends hl.Class {
  var PreventBaseBuilding: Int;
  var NoDepositGen: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$System_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$System_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$System_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$System_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$ResGen_group_Impl_ extends hl.Class {
  var Exploration: Int;
  var Wreck: Int;
  var Regular: Int;
  var Water: Int;
  var Sector: Int;
  var Attributes: Int;
  var Planet: Int;
  var AsteroidField: Int;
  var Put_this_back_into_Wreck_when_it_s_working: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$ResGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_group_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$ResGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_group_Impl_.NAMES.array[this];
  }
}

class _Data.$ResGen_resources_props_flags_Impl_ extends hl.Class {
  var DensityIsFlatCount: Int;
  var OnEveryPOI: Int;
  var OnlyOnPOI: Int;
  var NotOnPOI: Int;
  var HasPersonality: Int;
  var NotOnAsteroid: Int;
  var OnlyOnAsteroid: Int;
  var AllowedUnderwater: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$ResGen_resources_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_resources_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$ResGen_resources_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_resources_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$Resource_type_Impl_ extends hl.Class {
  var Default: Int;
  var Gravite: Int;
  var Node: Int;
  var Deposit: Int;
  var Shell: Int;
  var Geyser: Int;
  var Pool: Int;
  var ShipWreck: Int;
  var ShipWreckPart: Int;
  var Biological: Int;
  var BiologicalRoot: Int;
  var Deco: Int;
  var Decal: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Resource_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_type_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Resource_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_type_Impl_.NAMES.array[this];
  }
}

class _Data.$Resource_items_kind_Impl_ extends hl.Class {
  var Primary: Int;
  var Secondary: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Resource_items_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_items_kind_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Resource_items_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_items_kind_Impl_.NAMES.array[this];
  }
}

class _Data.$Resource_visuals_collectSfx_Impl_ extends hl.Class {
  var Default: Int;
  var Mineral: Int;
  var Vegetal: Int;
  var Shipwreck: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Resource_visuals_collectSfx_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_visuals_collectSfx_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Resource_visuals_collectSfx_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_visuals_collectSfx_Impl_.NAMES.array[this];
  }
}

class _Data.$Resource_props_flags_Impl_ extends hl.Class {
  var HideAtProximity: Int;
  var DiscoveredByDefault: Int;
  var ShowAtDistance: Int;
  var NoDiscoveryPoint: Int;
  var UseProximityRadar: Int;
  var NoEncyclopedia: Int;
  var FirstPerson: Int;
  var FirstPersonCore: Int;
  var RemoveOnCollect: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Resource_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Resource_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Planet_props_flags_Impl_ extends hl.Class {
  var DiscoveredByDefault: Int;
  var ForcePOIsInLight: Int;
  var ForcePOIsInDark: Int;
  var IsAsteroid: Int;
  var AdditionalResources: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Planet_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Planet_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Planet_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Planet_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Item_props_flags_Impl_ extends hl.Class {
  var DiscoveredByDefault: Int;
  var IsMoneyItem: Int;
  var NoEncyclopedia: Int;
  var Consumable: Int;
  var MultiEquip: Int;
  var Unknowable: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Item_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Item_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Item_props_uxType_Impl_ extends hl.Class {
  var Radar: Int;
  var Scanner: Int;
  var MiningTool: Int;
  var Laser: Int;
  var MissileLauncher: Int;
  var Booster: Int;
  var Thruster: Int;
  var FluidCollector: Int;
  var Radiator: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Item_props_uxType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_uxType_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Item_props_uxType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_uxType_Impl_.NAMES.array[this];
  }
}

class _Data.$Item_props_building_flags_Impl_ extends hl.Class {
  var HasRegularUpdate: Int;
  var PreventDismantle: Int;
  var DronePathTarget: Int;
  var RequiresEnergy: Int;
  var NoFoundation: Int;
  var CanKeepDeploy: Int;
  var Connector: Int;
  var ConnectFromElement: Int;
  var DismantleFoundation: Int;
  var GiveTechXP: Int;
  var AllowBuildOn: Int;
  var PlaceAtAim: Int;
  var CorpoAccess: Int;
  var OpenCloseAnim: Int;
  var CorpoBuilding: Int;
  var UniqueInCorpo: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Item_props_building_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_building_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Item_props_building_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_building_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$ItemTag_group_Impl_ extends hl.Class {
  var BuildingClass: Int;
  var BuildingTag: Int;
  var CraftCategory: Int;
  var Ship: Int;
  var Skills: Int;
  var MaterialType: Int;
  var Farm: Int;
  var Mission: Int;
  var Permits: Int;
  var EquipCategory: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$ItemTag_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemTag_group_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$ItemTag_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemTag_group_Impl_.NAMES.array[this];
  }
}

class _Data.$ItemTag_props_flags_Impl_ extends hl.Class {
  var InstallOnce: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$ItemTag_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemTag_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$ItemTag_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemTag_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$ItemType_props_flags_Impl_ extends hl.Class {
  var IsInventoryCategory: Int;
  var IsInventory_SubCategory: Int;
  var DisplayInCategoryTree: Int;
  var IsShipEditorCategory: Int;
  var IsShipStructuralPart: Int;
  var CanBeStudied: Int;
  var ShowInputInCraft: Int;
  var NoEncyclopedia: Int;
  var IsColorCategory: Int;
  var DisablePriceWeightProps: Int;
  var UniqueItem: Int;
  var ShowBelowDrone: Int;
  var NoFormulaPriceRounding: Int;
  var CanSellMarketplace: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$ItemType_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemType_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$ItemType_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemType_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Attribute_group_Impl_ extends hl.Class {
  var Attribute: Int;
  var Ship: Int;
  var Corpo: Int;
  var CorpoRights: Int;
  var Tools: Int;
  var Shield: Int;
  var Skills: Int;
  var Combat: Int;
  var Unlock: Int;
  var Building: Int;
  var Farm: Int;
  var Player: Int;
  var PlayerLevels: Int;
  var Skill_Requirements: Int;
  var Level_Reduction: Int;
  var UnitStats: Int;
  var Planet: Int;
  var Asteroid: Int;
  var System: Int;
  var Link: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Attribute_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_group_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Attribute_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_group_Impl_.NAMES.array[this];
  }
}

class _Data.$StatCategory_props_context_Impl_ extends hl.Class {
  var ShipView: Int;
  var ShipEditor: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$StatCategory_props_context_Impl_.NAMES.length <= this) {
    }
    return _Data.$StatCategory_props_context_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$StatCategory_props_context_Impl_.NAMES.length <= this) {
    }
    return _Data.$StatCategory_props_context_Impl_.NAMES.array[this];
  }
}

class _Data.$Attribute_props_flags_Impl_ extends hl.Class {
  var Hidden: Int;
  var DisplayInt: Int;
  var DisplayBonus: Int;
  var DisplayNegative: Int;
  var DisplayMultiplicative: Int;
  var DisplayFlag: Int;
  var DisplayAverage: Int;
  var DisplayMoreIsBad: Int;
  var NoValueDisplay: Int;
  var HideWhenZero: Int;
  var AggregateByMax: Int;
  var AggregateByPriority: Int;
  var IsPercent: Int;
  var IsPowerContributor: Int;
  var DisplayBase100: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Attribute_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Attribute_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$Craft_unlockType_Impl_ extends hl.Class {
  var Permit: Int;
  var Unique_Blueprint: Int;
  var Random_Blueprint: Int;
  var Cannot_Unlock: Int;
  var Study: Int;
  var Dismantle: Int;
  var Custo: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Craft_unlockType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Craft_unlockType_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Craft_unlockType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Craft_unlockType_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Contract_props_flags_Impl_ extends hl.Class {
  var Tutorial: Int;
  var Competitive: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Contract_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Contract_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Contract_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Contract_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Affinity_values_state_Impl_ extends hl.Class {
  var LongRangeFront: Int;
  var LongRangeFlank: Int;
  var LongRangeBack: Int;
  var ShortRangeFront: Int;
  var ShortRangeFlank: Int;
  var ShortRangeBack: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Affinity_values_state_Impl_.NAMES.length <= this) {
    }
    return _Data.$Affinity_values_state_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Affinity_values_state_Impl_.NAMES.length <= this) {
    }
    return _Data.$Affinity_values_state_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Skill_props_flags_Impl_ extends hl.Class {
  var ShipService: Int;
  var Stackable: Int;
  var Hidden: Int;
  var Admin: Int;
  var HoldToActivate: Int;
  var Toggle: Int;
  var AutoExecute: Int;
  var AutoClose: Int;
  var DontEquipTool: Int;
  var CombatStance: Int;
  var HideCompatibleItem: Int;
  var NoOverweight: Int;
  var NoCancelWhenNoPower: Int;
  var CanCancelWhileInProgress: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Skill_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Skill_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$Skill_props_context_Impl_ extends hl.Class {
  var ShipExploration: Int;
  var ShipCombat: Int;
  var PersonaPlanet: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Skill_props_context_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_context_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Skill_props_context_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_context_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Skill_props_allowedLocations_Impl_ extends hl.Class {
  var PlanetWalk: Int;
  var Hub: Int;
  var GameplayInstance: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Skill_props_allowedLocations_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_allowedLocations_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Skill_props_allowedLocations_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_allowedLocations_Impl_.NAMES.array[this];
  }
}

class _Data.$Skill_props_positioningTransitions_currentState_Impl_ extends hl.Class {
  var LongRange: Int;
  var Flank: Int;
  var TailgatingFront: Int;
  var TailgatingBack: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Skill_props_positioningTransitions_currentState_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_positioningTransitions_currentState_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Skill_props_positioningTransitions_currentState_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_positioningTransitions_currentState_Impl_.NAMES.array[this];
  }
}

class _Data.$Skill_props_positioningTransitions_values_nextState_Impl_ extends hl.Class {
  var LongRange: Int;
  var Flank: Int;
  var TailgatingFront: Int;
  var TailgatingBack: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.array[this];
  }
}

class _Data.$Permit_group_Impl_ extends hl.Class {
  var None: Int;
  var Permit: Int;
  var AutoUnlock: Int;
  var Science: Int;
  var Experience: Int;
  var CorpoLicense: Int;
  var CorpoPermit: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Permit_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Permit_group_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Permit_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Permit_group_Impl_.NAMES.array[this];
  }
}

class _Data.$Mission_props_flags_Impl_ extends hl.Class {
  var ManualPin: Int;
  var Tuto: Int;
  var SkipNotifyEnd: Int;
  var IsMainQuest: Int;
  var IsSideQuest: Int;
  var DoNotListAsCompleted: Int;
  var CanBeFailedWithReqs: Int;
  var DisableOffline: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Mission_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Mission_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Mission_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Mission_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$SpecialProps_kind_Impl_ extends hl.Class {
  var Door: Int;
  var DockingPoint: Int;
  var EnterBuilding: Int;
  var Hangar: Int;
  var Seat: Int;
  var Navmesh: Int;
  var FoundationFloor: Int;
  var Resource: Int;
  var ControlMenu: Int;
  var Level: Int;
  var LevelTarget: Int;
  var Anchor: Int;
  var Docking: Int;
  var ConnectorSlot: Int;
  var FoundationTop: Int;
  var FoundationBottom: Int;
  var DroneEntry: Int;
  var SpaceObject: Int;
  var WallHole: Int;
  var Ladder: Int;
  var Elevator: Int;
  var Roaming: Int;
  var PlacementCollider: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$SpecialProps_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_kind_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$SpecialProps_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_kind_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Shake_mode_Impl_ extends hl.Class {
  var Spatial: Int;
  var Radial: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Shake_mode_Impl_.NAMES.length <= this) {
    }
    return _Data.$Shake_mode_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Shake_mode_Impl_.NAMES.length <= this) {
    }
    return _Data.$Shake_mode_Impl_.NAMES.array[this];
  }
}

class _Data.$Shake_easing_Impl_ extends hl.Class {
  var Linear: Int;
  var InSin: Int;
  var OutSin: Int;
  var InverseLinear: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Shake_easing_Impl_.NAMES.length <= this) {
    }
    return _Data.$Shake_easing_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Shake_easing_Impl_.NAMES.length <= this) {
    }
    return _Data.$Shake_easing_Impl_.NAMES.array[this];
  }
}

class _Data.$Sound_group_Impl_ extends hl.Class {
  var None: Int;
  var Global: Int;
  var UI: Int;
  var Ship: Int;
  var Player: Int;
  var Buildings: Int;
  var Elements: Int;
  var Cine: Int;
  var Music: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Sound_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Sound_group_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Sound_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Sound_group_Impl_.NAMES.array[this];
  }
}

class _Data.$Custo_group_Impl_ extends hl.Class {
  var SkinNpc: Int;
  var DecalPack: Int;
  var Buildings: Int;
  var Material: Int;
  var ShipDecorative: Int;
  var ShipTrail: Int;
  var SoftShop: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Custo_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_group_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Custo_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_group_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Custo_props_trailData_shaderName_Impl_ extends hl.Class {
  var Trail_Gradient: Int;
  var ReactorPlasma_Gradient: Int;
  var SpaceDust_Gradient: Int;
  var Flames_Color: Int;
  var Flare_Gradient: Int;
  var Flare_Gradient_Center: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$Loot_primaryItemTypes_Impl_ extends hl.Class {
  var Tool: Int;
  var Module: Int;
  var Patch: Int;
  var Blueprint: Int;
  var ShipDecorative: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Loot_primaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_primaryItemTypes_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Loot_primaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_primaryItemTypes_Impl_.NAMES.array[this];
  }
}

class _Data.$Loot_secondaryItemTypes_Impl_ extends hl.Class {
  var Gathering: Int;
  var Material: Int;
  var Manufactured: Int;
  var LuxuryArticle: Int;
  var Scrap: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Loot_secondaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_secondaryItemTypes_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Loot_secondaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_secondaryItemTypes_Impl_.NAMES.array[this];
  }
}

class _Data.$Input_category_Impl_ extends hl.Class {
  var General: Int;
  var Persona: Int;
  var Ship: Int;
  var ShipEditor: Int;
  var SkillBar: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Input_category_Impl_.NAMES.length <= this) {
    }
    return _Data.$Input_category_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Input_category_Impl_.NAMES.length <= this) {
    }
    return _Data.$Input_category_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$Loot_props_flags_Impl_ extends hl.Class {
  var IgnoreSectorMaxLootLevel: Int;
  var IgnoreLootMaterial: Int;
  var IsLootImportant: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Loot_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Loot_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$SpecialProps_props_droneAccess_Impl_ extends hl.Class {
  var BothWays: Int;
  var InOnly: Int;
  var OutOnly: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$SpecialProps_props_droneAccess_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_props_droneAccess_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$SpecialProps_props_droneAccess_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_props_droneAccess_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$SpecialProps_props_flags_Impl_ extends hl.Class {
  var Transparent: Int;
  var Landable: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$SpecialProps_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$SpecialProps_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$Farm_requires_temperature_Impl_ extends hl.Class {
  var Cold: Int;
  var Temperate: Int;
  var Warm: Int;
  var Hot: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$Farm_requires_temperature_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_requires_temperature_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    if (_Data.$Farm_requires_temperature_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_requires_temperature_Impl_.NAMES.array[this];
  }
}

class _Data.$Farm_requires_light_Impl_ extends hl.Class {
  var UV: Int;
  var Natural: Int;
  var Dark: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$Farm_requires_light_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_requires_light_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Farm_requires_light_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_requires_light_Impl_.NAMES.array[this];
  }
}

class _Data.$Farm_props_flags_Impl_ extends hl.Class {
  var NoUpdate: Int;
  var Dead: Int;
  var Gatherable: Int;
  var Seed: Int;
  var NoEncyclopedia: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function getName(): <none> {
    if (_Data.$Farm_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_flags_Impl_.NAMES.array[this];
  }

  dynamic function toString(): <none> {
    if (_Data.$Farm_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_flags_Impl_.NAMES.array[this];
  }
}

class _Data.$Farm_props_bioTag_Impl_ extends hl.Class {
  var Invasive: Int;
  var Reclusive: Int;
  var Putrescent: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$Farm_props_bioTag_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_bioTag_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Farm_props_bioTag_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_bioTag_Impl_.NAMES.array[this];
  }
}

class _Data.$Credits_group_Impl_ extends hl.Class {
  var Root: Int;
  var Shiro: Int;
  var Sections: Int;
  var Localization: Int;
  var Light_Fader: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    if (_Data.$Credits_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Credits_group_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$Credits_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Credits_group_Impl_.NAMES.array[this];
  }
}

class _Data.$RandomProp_sizes_size_Impl_ extends hl.Class {
  var Small: Int;
  var Medium: Int;
  var Big: Int;
  var Giant: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function toString(): <none> {
    if (_Data.$RandomProp_sizes_size_Impl_.NAMES.length <= this) {
    }
    return _Data.$RandomProp_sizes_size_Impl_.NAMES.array[this];
  }

  dynamic function getName(): <none> {
    if (_Data.$RandomProp_sizes_size_Impl_.NAMES.length <= this) {
    }
    return _Data.$RandomProp_sizes_size_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function ofInt(): Int {
    return v;
  }
}

class _Data.$RandomProp_sizes_choices_tags_Impl_ extends hl.Class {
  var Moon: Int;
  var Desert: Int;
  var COUNT: Int;
  var NAMES: hl.types.ArrayObj;

  dynamic function getName(): <none> {
    if (_Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.length <= this) {
    }
    return _Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.array[this];
  }

  dynamic function ofInt(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    if (_Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.length <= this) {
    }
    return _Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.array[this];
  }

  dynamic function toInt(): Int {
    return this;
  }
}

class _Data.$IconKind_Impl_ extends hl.Class {
  var CloseWindow: <none>;
  var Ok: <none>;
  var Cancel: <none>;
  var Exit: <none>;
  var CancelIcon: <none>;
  var Load: <none>;
  var Time: <none>;
  var Power: <none>;
  var GreenCheck: <none>;
  var LeftClick: <none>;
  var RightClick: <none>;
  var FTOil: <none>;
  var Battery: <none>;
  var Hull: <none>;
  var Credits: <none>;
  var SoftMoney: <none>;
  var HardMoney: <none>;
  var Storage: <none>;
  var Health: <none>;
  var Temperature: <none>;
  var TemperatureNormal: <none>;
  var TemperatureHeat: <none>;
  var TemperatureCold: <none>;
  var HotPlanet: <none>;
  var Radioactivity: <none>;
  var DefaultCursor: <none>;
  var ButtonCursor: <none>;
  var GrapCursor: <none>;
  var HelpAttributes: <none>;
  var HelpModules: <none>;
  var HelpTools: <none>;
  var MiningTier: <none>;
  var MouseWheel: <none>;
  var LeftMouseButton: <none>;
  var RightMouseButton: <none>;
  var Join: <none>;
  var Leave: <none>;
  var Edit: <none>;
  var Configure: <none>;
  var Validate: <none>;
  var Add: <none>;
  var Remove: <none>;
  var OptionLeft: <none>;
  var OptionRight: <none>;
  var Delete: <none>;
  var Share: <none>;
  var Max: <none>;
  var CompleteMission: <none>;
  var Start: <none>;
  var Stop: <none>;
  var Pause: <none>;
  var Next: <none>;
  var Previous: <none>;
  var Reset: <none>;
  var Pickup: <none>;
  var MenuOpen: <none>;
  var MenuCharacter: <none>;
  var MenuShip: <none>;
  var MenuInventory: <none>;
  var MenuMissions: <none>;
  var MenuEncyclopedia: <none>;
  var MenuCorpo: <none>;
  var MenuSetup: <none>;
  var MenuKnowledges: <none>;
  var MenuGalaxyMap: <none>;
  var MenuShop: <none>;
  var Close: <none>;
  var Buy: <none>;
  var Sell: <none>;
  var InventoryDrop: <none>;
  var InventoryDropConfirm: <none>;
  var PermitActive: <none>;
  var PermitReady: <none>;
  var CancelMission: <none>;
  var Back: <none>;
  var Fold: <none>;
  var Expand: <none>;
  var Checked: <none>;
  var PermitBuy: <none>;
  var CorpoLicenseBuy: <none>;
  var CorpoPermitBuy: <none>;
  var CorpoPermitRefund: <none>;
  var InstallModules: <none>;
  var ResetPreview: <none>;
  var LeftArrow: <none>;
  var TopArrow: <none>;
  var ModuleSlot: <none>;
  var CraftButton: <none>;
  var SmelterButton: <none>;
  var RecycleButton: <none>;
  var CrystalizeButton: <none>;
  var SynthetizeButton: <none>;
  var FarmButton: <none>;
  var ExtractSeedsButton: <none>;
  var StudyButton: <none>;
  var StudyCancel: <none>;
  var StudyClaim: <none>;
  var StudyLockedPermit: <none>;
  var WorkshopStopButton: <none>;
  var WorkshopInputResearch: <none>;
  var RightExpand: <none>;
  var Search: <none>;
  var JumpHere: <none>;
  var CorpoPageMain: <none>;
  var CorpoPageCreate: <none>;
  var CorpoPageRankings: <none>;
  var CorpoPageLicenses: <none>;
  var CorpoPagePermits: <none>;
  var CorpoPageSetup: <none>;
  var CorpoAcceptInvite: <none>;
  var CorpoDenyInvite: <none>;
  var CorpoCreate: <none>;
  var CorpoRename: <none>;
  var SelectedPermitTab: <none>;
  var Locked: <none>;
  var RadioSelect: <none>;
  var RadioSelected: <none>;
  var ChoiceChecked: <none>;
  var ChoiceUnchecked: <none>;
  var Selected: <none>;
  var NotSelected: <none>;
  var MissionPin: <none>;
  var MissionUnpin: <none>;
  var CorpoInvite: <none>;
  var CorpoCancelInvite: <none>;
  var CorpoUserOptions: <none>;
  var CorpoUserRemove: <none>;
  var CorpoUserPromote: <none>;
  var CorpoTransfer: <none>;
  var CorpoAssetTransfer: <none>;
  var CorpoMemberCount: <none>;
  var CorpoTransferGive: <none>;
  var CorpoTransferSend: <none>;
  var CorpoTransferGiveAssets: <none>;
  var CorpoTransferSendAssets: <none>;
  var CorpoLeave: <none>;
  var CorpoDestroy: <none>;
  var CorpoManageGroups: <none>;
  var CorpoModifyGroup: <none>;
  var CorpoPromoteGroup: <none>;
  var CorpoDemoteGroup: <none>;
  var AcceptCorpoContract: <none>;
  var DeliverCorpoContract: <none>;
  var CorpoSendMessage: <none>;
  var CorpoBackToPage: <none>;
  var ToggleHelmet: <none>;
  var Visible: <none>;
  var PermitLocked: <none>;
  var PermitUnlockable: <none>;
  var PermitUnlocked: <none>;
  var PermitMore: <none>;
  var Locate: <none>;
  var PrimaryColor: <none>;
  var SecondaryColor: <none>;
  var ChatTabProximity: <none>;
  var ChatTabCorpo: <none>;
  var ChatMute: <none>;
  var Chat: <none>;
  var ChatMinimize: <none>;
  var ChatOpenEmotes: <none>;
  var ShopPagePacks: <none>;
  var ShopPageCredits: <none>;
  var ShopItemBuy: <none>;
  var ShopItemSold: <none>;
  var ShopInfo: <none>;
  var RemovePathwayExit: <none>;
  var Save: <none>;
  var MaskChatMessage: <none>;
  var ShowChatMessage: <none>;
  var SendFeedback: <none>;
  var Bug: <none>;
  var Feedback: <none>;
  var FeatureRequest: <none>;
  var ConfirmSendFeedback: <none>;
  var StartMenuConnect: <none>;
  var PlayOffline: <none>;
  var StartMenuConnecting: <none>;
  var StartMenuShutdown: <none>;
  var StartMenuBegin: <none>;
  var StartMenuOptions: <none>;
  var StartMenuFeedback: <none>;
  var StartMenuExit: <none>;
  var StartMenuReturnMenu: <none>;
  var StartMenuOptRegion: <none>;
  var StartMenuOptLang: <none>;
  var StartMenuOptGameplay: <none>;
  var StartMenuOptScreen: <none>;
  var StartMenuOptQuality: <none>;
  var StartMenuOptSound: <none>;
  var StartMenuOptKeyboard: <none>;
  var StartMenuResetAccount: <none>;
  var StartMenuRespawn: <none>;
  var StartMenuChangelog: <none>;
  var StartMenuCredits: <none>;
  var StartMenuCustomServer: <none>;
  var ConnectRetry: <none>;
  var ReturnStartMenu: <none>;
  var OptionsGameplayShipInvertY: <none>;
  var OptionsGameplayPersonaInvertY: <none>;
  var OptionsGameplayCameraShakes: <none>;
  var OptionsGameplayPersonaCamBob: <none>;
  var OptionsGameplayPersonaDefaultRun: <none>;
  var OptionsScreenDisplayMode: <none>;
  var OptionsScreenMonitor: <none>;
  var OptionsScreenResolution: <none>;
  var OptionsScreenFramerate: <none>;
  var OptionsScreenVSync: <none>;
  var OptionsScreenUIScaling: <none>;
  var OptionsQualityMode: <none>;
  var OptionsQualityShadow: <none>;
  var OptionsQualityClouds: <none>;
  var OptionsQualityOcclusion: <none>;
  var OptionsQualityEnvironment: <none>;
  var OptionsQualityTexture: <none>;
  var OptionsQualityDlss: <none>;
  var OptionsReset: <none>;
  var OptionsApply: <none>;
  var DemoWishlist: <none>;
  var DemoPlay: <none>;
  var OfflineConfirm: <none>;
  var QuadrantLoad0: <none>;
  var QuadrantLoad1: <none>;
  var QuadrantLoad2: <none>;
  var QuadrantOverload: <none>;
  var QuadrantHasFriend: <none>;
  var CorpoContractCycleRefresh: <none>;
  var ConfirmLoadAutosave: <none>;
  var ChooseBaseName: <none>;
  var SearchUserName: <none>;
  var DropAll: <none>;
  var CorpoChangeMemberGroup: <none>;
  var CorpoCreateGroup: <none>;
  var RenameShuttlePadDlg: <none>;
  var ConfirmRemovePathway: <none>;
  var AutoCraft: <none>;
  var AllStorages: <none>;
  var PlayerStorage: <none>;
  var LocationStorage: <none>;
  var LinkDataRelay: <none>;
  var Capsule: <none>;
  var Disconnected: <none>;
  var Disabled: <none>;
  var AddDroneRoute: <none>;
  var DroneRouteStatus_Ok: <none>;
  var DroneRouteStatus_WarningMaterials: <none>;
  var DroneRouteStatus_WarningNoInput: <none>;
  var DroneRouteStatus_WarningOutput: <none>;
  var DroneRouteStatus_WarningInput: <none>;
  var AddSpaceRoute: <none>;
  var RenameShuttlePad: <none>;
  var Store: <none>;
  var Take: <none>;
  var TakeAll: <none>;
  var AddAll: <none>;
  var AccessStorage: <none>;
  var TextFilter: <none>;
  var TankTransferFrom: <none>;
  var TankTransferTo: <none>;
  var TankClear: <none>;
  var MarketBuy: <none>;
  var MarketSell: <none>;
  var MarketOrders: <none>;
  var MarketConfirmBuy: <none>;
  var MarketConfirmSell: <none>;
  var MarketDeleteOrder: <none>;
  var BuyoutCap: <none>;
  var NumberMinus: <none>;
  var NumberPlus: <none>;
  var Transfer: <none>;
  var PayFee: <none>;
  var ExtractorSlot: <none>;
  var JoinShuttle: <none>;
  var LoadShip: <none>;
  var RenameShip: <none>;
  var NewShip: <none>;
  var ValidateShip: <none>;
  var StoreShip: <none>;
  var CreateShip: <none>;
  var ResetShip: <none>;
  var ExitShipEditor: <none>;
  var DismantleShip: <none>;
  var LoadBlueprint: <none>;
  var SaveBlueprint: <none>;
  var ExportBlueprint: <none>;
  var RenameShipDlg: <none>;
  var ExportFBX: <none>;
  var GroupLocked: <none>;
  var GroupUnlocked: <none>;
  var RemoveDecal: <none>;
  var RemoveModule: <none>;
  var KeyHelper: <none>;
  var XFlip: <none>;
  var YFlip: <none>;
  var ZFlip: <none>;
  var CycleSkillBar: <none>;
  var HorizontalInclination: <none>;
  var VerticalInclination: <none>;
  var PieceShapeA: <none>;
  var PieceShapeB: <none>;
  var PieceShapeC: <none>;
  var PieceShapeD: <none>;
  var PieceShapeE: <none>;
  var PieceShapeF: <none>;
  var PieceShapeG: <none>;
  var PieceShapeH: <none>;
  var PieceShapeI: <none>;
  var PieceShapeJ: <none>;
  var PieceShapeK: <none>;
  var PieceShapeL: <none>;
  var PieceShapeM: <none>;
  var PieceShapeN: <none>;
  var Hangar: <none>;
  var PlayerShip: <none>;
  var Base: <none>;
  var Instance: <none>;
  var SpaceStation: <none>;
  var GalaxyLabelIcon: <none>;
  var SystemLabelIcon: <none>;
  var StarLabelIcon: <none>;
  var PlanetLabelIcon: <none>;
  var AsteroidLabelIcon: <none>;
  var DefaultLabelIcon: <none>;
  var PlayerPositionIcon: <none>;
  var MissionTargetIcon: <none>;
  var BeaconBase: <none>;
  var BeaconArrow: <none>;
  var DepositExploited: <none>;
  var DepositNearBase: <none>;
  var DefaultResourceIcon: <none>;
  var Unknown: <none>;
  var NpcHasMission: <none>;
  var NpcMissionTarget: <none>;
  var Speed_Gauge_Icon: <none>;
  var Speed_Backward_Gauge_Icon: <none>;
  var Speed_Forward_Gauge_Icon: <none>;
  var DropDown: <none>;
  var Night: <none>;
  var TorchlightBattery: <none>;
  var TorchlightBattery_Low: <none>;
  var Navigation: <none>;
  var InstanceLootRecap: <none>;
  var Speed_Separator_Deco: <none>;
  var Gauge_Separator_Tip_Deco: <none>;
  var Resource_Deco: <none>;
  var Deposit_Deco: <none>;
  var ResourceBeacon_Deco: <none>;
  var Mining_ProgressBar_Deco: <none>;
  var Speed_Gauge: <none>;
  var Speed_Gauge_Mask: <none>;
  var Speed_Gauge_Gradient_Forward: <none>;
  var Boost_Gauge_Gradient_Forward: <none>;
  var Hull_Gauge: <none>;
  var Hull_Gauge_Mask: <none>;
  var Battery_Gauge: <none>;
  var Battery_Gauge_Mask: <none>;
  var Power_Charge: <none>;
  var Power_Charge_Mask: <none>;
  var FToil_Gauge: <none>;
  var FToil_Gauge_Mask: <none>;
  var Heat_Gauge: <none>;
  var Heat_Gauge_Mask: <none>;
  var NearbyRadar_1: <none>;
  var NearbyRadar_2: <none>;
  var NearbyRadar_3: <none>;
  var NearbyRadar_4: <none>;
  var SkillIcon_Border_1: <none>;
  var SkillIcon_Border_2: <none>;
  var SkillIcon_Border_Empty: <none>;
  var SkillIcon_Background_1: <none>;
  var SkillIcon_Background_2: <none>;
  var SkillIcon_Background_Dots: <none>;
  var SkillIcon_Overlay_1: <none>;
  var SkillIcon_Overlay_2: <none>;
  var SkillIcon_ArrowTip: <none>;
  var SkillIcon_Warning: <none>;
  var FlightView_Background: <none>;
  var DockAccessShip: <none>;
  var POIIndicator: <none>;
  var Beacon_Wheel: <none>;
  var Exploration_Gauge: <none>;
  var RadarList: <none>;
  var FightList: <none>;
  var LockWarning: <none>;
  var ScienceProcessing: <none>;
  var Exploration_Gauge_Mask: <none>;
  var Deco_Grid: <none>;
  var PlayerOnline: <none>;
  var PlayerOffline: <none>;
  var DlgAccept: <none>;
  var DlgAcceptMission: <none>;
  var DlgRefuse: <none>;
  var DlgAsk: <none>;
  var DlgThank: <none>;
  var DlgTrade: <none>;
  var DlgBuy: <none>;
  var DlgSell: <none>;
  var DlgTakeOff: <none>;
  var DlgAccessStorage: <none>;
  var DlgRepair: <none>;
  var DlgRestore: <none>;
  var DlgContinue: <none>;
  var DlgListen: <none>;
  var DlgFTLRefill: <none>;
  var DlgTake: <none>;
  var DlgLeave: <none>;
  var DlgRepay: <none>;
  var DlgConfirm: <none>;
  var DlgGive: <none>;
  var DlgShow: <none>;
  var DlgTell: <none>;
  var DlgRead: <none>;
  var DlgLocate: <none>;
  var DlgLie: <none>;
  var DlgReturn: <none>;
  var DlgSkip: <none>;
  var DlgSetReturnSpot: <none>;
  var ActNone: <none>;
  var ActUse: <none>;
  var ActOpen: <none>;
  var ActTalk: <none>;
  var ActCancel: <none>;
  var ActTrade: <none>;
  var ActUpgrade: <none>;
  var ActBoardShip: <none>;
  var ActInspectShip: <none>;
  var ActEditShip: <none>;
  var ActLoadShip: <none>;
  var ActNewShip: <none>;
  var ActResumeShip: <none>;
  var ActRetrieveShip: <none>;
  var ActRequesDock: <none>;
  var ActEnter: <none>;
  var ActExit: <none>;
  var ActWireBuildings: <none>;
  var ActUnplugBuildings: <none>;
  var ActRenameBase: <none>;
  var ActAbandonBase: <none>;
  var ActCollect: <none>;
  var ActUnroot: <none>;
  var ActRemove: <none>;
  var ActSearch: <none>;
  var ActEditBeacon: <none>;
  var ActShowTechXP: <none>;
  var ActPick: <none>;
  var ActBus: <none>;
  var ActPatch: <none>;
  var ActInstanceComplete: <none>;
  var CombatApproaching: <none>;
  var CombatLongRangeFront: <none>;
  var CombatLongRangeFlank: <none>;
  var CombatLongRangeBack: <none>;
  var CombatShortRangeFront: <none>;
  var CombatShortRangeFlank: <none>;
  var CombatShortRangeBack: <none>;
  var Destination_All: <none>;
  var Destination_OwnBases: <none>;
  var Destination_CorpoBases: <none>;
  var Destination_Stations: <none>;
  var Logistics_CreateRoute: <none>;
  var Logistics_RoundWayTrip: <none>;
  var Logistics_ModifyRoute: <none>;
  var Logistics_ReturnHere: <none>;
  var Logistics_AbandonShuttle: <none>;
  var InputCategory_General: <none>;
  var InputCategory_All: <none>;
  var InputCategory_Persona: <none>;
  var InputCategory_Ship: <none>;
  var InputCategory_ShipEditor: <none>;
  var InputCategory_SkillBar: <none>;
  var EmoteCommand_Cheer: <none>;
  var EmoteCommand_Clap: <none>;
  var EmoteCommand_Salute: <none>;
  var EmoteCommand_Wave: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Icon_Impl_ extends hl.Class {

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function get_text(): <none> {
    return this.text;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$ConstantKind_Impl_ extends hl.Class {
  var SpeedAttenuationFactor: <none>;
  var MinModuleConsumptionDuration: <none>;
  var ThrustPower: <none>;
  var LowEnergyPowerThreshold: <none>;
  var ResourceScanningTimeBase: <none>;
  var ResourceScanningTimePerTier: <none>;
  var LowEnergyBoostAlert: <none>;
  var MinThrustTrail: <none>;
  var MaxThrustTrail: <none>;
  var ThrustTrail_CombatScale: <none>;
  var PersonaDeployMaxDistance: <none>;
  var PersonaDismantleMaxDistance: <none>;
  var ShipInteractDistance: <none>;
  var MaxStorageInteractionDistance: <none>;
  var MaxCapsuleInteractionDistance: <none>;
  var PopupTime: <none>;
  var CombatPopupTime: <none>;
  var EntitySyncInterpolatePosSpeed: <none>;
  var EntitySyncInterpolatePosDist: <none>;
  var EntitySyncInterpolateTurnSpeed: <none>;
  var EntityDynamicSyncDuration: <none>;
  var LiquidTransitionSpeed: <none>;
  var InstanceDiscoverRange: <none>;
  var PlayerAttributeBaseXP: <none>;
  var PlayerAttributeMultiplierXP: <none>;
  var PlayerAttributeMultiplierXP_2: <none>;
  var PlayerAttributeMaxLevel: <none>;
  var RadioactivityAttenuation: <none>;
  var RadioactivityToHealth: <none>;
  var RadioactivityToDurability: <none>;
  var RadioactivityDamageLimit: <none>;
  var HeatToDurability: <none>;
  var InstanceDeathRespawnHealthPercent: <none>;
  var PersonaDeathRespawnHealthPercent: <none>;
  var DeathTowingCargoLossProbability: <none>;
  var RespawnTowingDelay: <none>;
  var TorchlightBatteryDrainSpeed: <none>;
  var ShipOnBoardSmelterTimeFactor: <none>;
  var PersonaDefaultEquipPoints: <none>;
  var PersonaMaxDamages: <none>;
  var PersonaHealStartDelay: <none>;
  var PersonaHealTickDelay: <none>;
  var PersonaHealAmount: <none>;
  var PersonaHandsDamage: <none>;
  var Persona_RoamingHandlingDistance: <none>;
  var PersonaTemperatureDisplayLag: <none>;
  var PersonaBaseColdProtection: <none>;
  var PersonaBaseHeatProtection: <none>;
  var PersonaTemperatureToDamage: <none>;
  var PersonaUnderwaterDamage: <none>;
  var PersonaUnderwaterDamageCooldown: <none>;
  var PersonaFreezeCamDistance: <none>;
  var PersonaFPS_PitchOffset: <none>;
  var PersonaFPS_BobHorizontalAmount: <none>;
  var PersonaFPS_BobVerticalAmount: <none>;
  var PersonaFPS_BobRollAmount: <none>;
  var PersonaFPS_BobFrequency: <none>;
  var PersonaFPS_BobLag: <none>;
  var PersonaFPS_BobFactorInBuilding: <none>;
  var PersonaResourceCollectTime: <none>;
  var PersonaResourceUnrootTime: <none>;
  var Roaming_MeleeMinDist: <none>;
  var Roaming_AggroMinDist: <none>;
  var Roaming_RepelRange: <none>;
  var PersonaBusBaseCost: <none>;
  var PersonaBusPerDistanceCost: <none>;
  var PersonaBusPerJumpCost: <none>;
  var PersonaBusInventoryCost: <none>;
  var PersonaBusInventoryFranchise: <none>;
  var LandingZCalculationStepSize: <none>;
  var LandingZAreaRatioThreshold: <none>;
  var LandingPointsRemovePercent: <none>;
  var LandingPointsStepSizeX: <none>;
  var LandingPointsStepSizeY: <none>;
  var LandingGroundDistanceCheck: <none>;
  var LandingGroundDistanceCheckDiscard: <none>;
  var LandingGroundVariationThreshold: <none>;
  var LandingPitchThreshold: <none>;
  var LandingPersonaGroundDistanceCheck: <none>;
  var Landing_LevitateFrequency: <none>;
  var Landing_LevitateAxisAmplitude: <none>;
  var TakeOffAboveDistance: <none>;
  var TakeOffPower: <none>;
  var TakeOffPowerPad: <none>;
  var TakeOffDelay: <none>;
  var TakeOffDuration: <none>;
  var HeatToTemperatureRatio: <none>;
  var NaturalHeatPlanetAdjustScale: <none>;
  var NaturalHeatSpaceAdjustScale: <none>;
  var ByproductHeatProdColdPlanetScale: <none>;
  var ByproductHeatDiffHotPlanetScale: <none>;
  var PlanetExternalTemperatureThreshold: <none>;
  var PlanetExternalTemperatureAltitudeOffset: <none>;
  var PlanetExternalTemperatureDarknessPower: <none>;
  var PlanetExternalTemperatureDarknessOffset: <none>;
  var PlanetExternalTemperatureDarknessLight: <none>;
  var SystemHotTemperature: <none>;
  var StarHeatMinDistance: <none>;
  var StarHeatMaxDistance: <none>;
  var StarTemperature: <none>;
  var DeathByStarDistance: <none>;
  var VisibleTempAtTrueTemp0: <none>;
  var VisibleTempAtTrueTempNeg100: <none>;
  var VisibleTempAtTrueTempPos100: <none>;
  var VisibleTempSlopeAt0: <none>;
  var OverheatTemperature: <none>;
  var CriticalHeatTemperature: <none>;
  var ColdTemperature: <none>;
  var FreezeTemperature: <none>;
  var CriticalColdTemperature: <none>;
  var OverheatSkillAccidentalityScale: <none>;
  var OverheatSkillAccidentalityHullDamageMin: <none>;
  var OverheatSkillAccidentalityHullDamageMax: <none>;
  var OverheatCooldown: <none>;
  var HullHeatDamageScale: <none>;
  var HullHeatDamagePower: <none>;
  var ToolColdFactorScale: <none>;
  var HeatFxTrigger: <none>;
  var HeatFxMultiplier: <none>;
  var HeatFxMax: <none>;
  var FrostFxTrigger: <none>;
  var FrostFxMultiplier: <none>;
  var FrostFxMax: <none>;
  var OverheatProgressWidgetVisible: <none>;
  var FreezeProgressWidgetVisible: <none>;
  var BaseOverpressure: <none>;
  var MetersPerPressureUnderwater: <none>;
  var PressureCrushingPerSecond: <none>;
  var PressureRestorationSpeed: <none>;
  var PressureRestorationPower: <none>;
  var AverageTimeBetweenPressureHit: <none>;
  var MinTimeBetweenPressureHit: <none>;
  var CrushingPerPressureHit: <none>;
  var DamagePerPressureHit: <none>;
  var PressureShipResistance: <none>;
  var ResourceRadarAltitudeFar: <none>;
  var ResourceRadarAltitudeFarFadeDistance: <none>;
  var ResourceRadarProximityDistance: <none>;
  var ResourceRadarDiscoveryDistance: <none>;
  var ResourceRadarMaxScale: <none>;
  var ResourceRadarMinScale: <none>;
  var ResourceRadarFar: <none>;
  var ResourceRadarGaugeFadeInSpeed: <none>;
  var ResourceRadarIconFadeInSpeed: <none>;
  var ResourceRadarIconFadeOutSpeed: <none>;
  var ResourceRadarMaskingFadeSpeed: <none>;
  var ResourceRadarIconActivationDelay: <none>;
  var ResourceRadarIconStickSpeed: <none>;
  var ResourceRadarFxDuration: <none>;
  var ResourceRadarFxFadeDuration: <none>;
  var ResourceRadarSplitThreshold: <none>;
  var ResourceRadarMergeThreshold: <none>;
  var ResourceRadarImportantRandomPos: <none>;
  var ResourceRadarImportantDistFactor: <none>;
  var ResourceRadarDepositRangeBonus: <none>;
  var ShipRadarDetectDistance: <none>;
  var ShipAutoDetectDistance: <none>;
  var RadarRotSpeed: <none>;
  var RadarRotCurve: <none>;
  var RadarRotFxSpeed: <none>;
  var NearbyRadarLookFrontDistance: <none>;
  var NearbyRadarFrequency: <none>;
  var NearbyRadarAmplitude: <none>;
  var NearbyRadarTimeOffset: <none>;
  var RadarWreckFinderDistanceFactor: <none>;
  var ResourceRadarBlipAngle: <none>;
  var ResourceRadarBlipFadeInSpeed: <none>;
  var ResourceRadarBlipDuration: <none>;
  var ResourceRadarBlipFadeOutSpeed: <none>;
  var DismantleDuration: <none>;
  var DiscoveryHudDuration: <none>;
  var RespawnPopupDelay: <none>;
  var DiscoveryRange: <none>;
  var StationDistance: <none>;
  var StationDistanceLightVisibility: <none>;
  var DistanceImpostor: <none>;
  var DisplayResHudShipRangeScale: <none>;
  var ShipGatherDistance: <none>;
  var ResourceInteractiveRadiusCoef: <none>;
  var MinResourceInteractiveRadius: <none>;
  var MiningBaseTime: <none>;
  var DepositMiningBaseTime: <none>;
  var OfflineProduceSpeed: <none>;
  var ToolSlowdownLowTier: <none>;
  var ToolSpeedupHighTier: <none>;
  var MultiLaserPowerScale: <none>;
  var MiningIdleTimeout: <none>;
  var ResourceLocateTimeout: <none>;
  var OreMiningAspirationTime: <none>;
  var OreMiningProgressUpdateBeam: <none>;
  var OreMiningBeamMoveAdjust: <none>;
  var MiningShakeMaxTime: <none>;
  var MiningShakeStartAmplitude: <none>;
  var TargetInputFacingDeactivationThreshold: <none>;
  var ResourceRegenTime: <none>;
  var ResourceAntiStarvationMinRatio: <none>;
  var PlanetWaterPumpingRatio: <none>;
  var MiningDefaultPower: <none>;
  var TurretRotationSpeed: <none>;
  var TurretFireDelay: <none>;
  var MissileMinDistance: <none>;
  var FTLAnimMinTravelDelay: <none>;
  var FTLShieldStartTime: <none>;
  var FTLJumpPlanetProximity: <none>;
  var FTLJumpMinPlanetAngle: <none>;
  var FTLJumpMaxPlanetAngle: <none>;
  var FTOilStaticCost: <none>;
  var FTOilCostPerNP: <none>;
  var FTOilWeightCostPower: <none>;
  var FTOilCostUndiscovered: <none>;
  var FTLMinDamageRatio: <none>;
  var FTLMaxDamageRatio: <none>;
  var FTLMinCritDamageRatio: <none>;
  var FTLMaxCritDamageRatio: <none>;
  var FTLMaxUsefulOverflowRatio: <none>;
  var FTLMaxCritProba: <none>;
  var FTLDamageFactor: <none>;
  var FTLMaxCritDamageRatioAnomaly: <none>;
  var FTLMaxUsefulOverflowRatioAnomaly: <none>;
  var FTLOilUsageOffsetAnomaly: <none>;
  var TowingBaseCost: <none>;
  var TowingPerDistanceCost: <none>;
  var TowingPerJumpCost: <none>;
  var CombatDeathSequenceTime: <none>;
  var CombatMaxEngageDist: <none>;
  var CombatEvasionDistance: <none>;
  var GroupHudSplitDistance: <none>;
  var CombatMaxRange: <none>;
  var Combat_EquilibriumSpeed_Ratio: <none>;
  var Combat_AttractSpeedWeight: <none>;
  var CombatManeuveringBaseValue: <none>;
  var CombatManeuveringExponent: <none>;
  var GainAccuracyFromTagShortRange: <none>;
  var GainAccuracyFromShortRangeBack: <none>;
  var GainAgilityFromSpeed: <none>;
  var LoseAgilityFromWeight: <none>;
  var GainAgilityFromSlippery: <none>;
  var MaxWeightPercentIgnoredForAgility: <none>;
  var HitChanceExpScale: <none>;
  var BaseCriticalProba: <none>;
  var BaseMissProba: <none>;
  var CriticalHitDamageMultiplier: <none>;
  var SustainPhase_BaseMinDuration: <none>;
  var SustainPhase_BaseMaxDuration: <none>;
  var TransitionPhase_BaseMinDuration: <none>;
  var TransitionPhase_BaseMaxDuration: <none>;
  var TransitionPhase_RandCoeffMax: <none>;
  var TransitionPhase_BonusForBestScore: <none>;
  var TransitionPhase_LowScoreCutoff: <none>;
  var TransitionPhase_DisplayRemainingTime: <none>;
  var PositioningDistance_ShortRange_Min_Scale: <none>;
  var PositioningDistance_ShortRange_Min_Margin: <none>;
  var PositioningDistance_ShortRange_Max_Scale: <none>;
  var PositioningDistance_ShortRange_Max_Margin: <none>;
  var PositioningDistance_LongRange_Min_Scale: <none>;
  var PositioningDistance_LongRange_Min_Margin: <none>;
  var PositioningDistance_LongRange_Max_Scale: <none>;
  var PositioningDistance_LongRange_Max_Margin: <none>;
  var PositioningDistance_Approaching_Min_Scale: <none>;
  var PositioningDistance_Approaching_Min_Margin: <none>;
  var PositioningDistance_Approaching_Max_Scale: <none>;
  var PositioningDistance_Approaching_Max_Margin: <none>;
  var PositioningProgressSustain_SlopeAtZero: <none>;
  var LightEnableDarkThreshold: <none>;
  var ShadowFactorMax: <none>;
  var LightToggleSpeed: <none>;
  var LightMaxPower: <none>;
  var NoLightProductionAlertThreshold: <none>;
  var LightInfoFormula_LightDotFactor: <none>;
  var LightInfoFormula_HeightLightFactor: <none>;
  var SystemDisplayDistance: <none>;
  var SystemReducedScaleDistance: <none>;
  var SystemFarReducedScaleDistance: <none>;
  var SystemMaxDepthScaleBias: <none>;
  var PlanetPropsMaskRadius: <none>;
  var PlanetPropsUnloadDistance: <none>;
  var OuterSpaceTemperatureGradientDistance: <none>;
  var OuterSpaceTemperature: <none>;
  var OuterSpaceStarDistance: <none>;
  var OuterSpacePlanetDistance: <none>;
  var OuterSpaceIntercomWarningDistance: <none>;
  var OuterSpaceTurnBackDistance: <none>;
  var OuterSpaceTurnBackDuration: <none>;
  var ModelPreviewRotationSpeed: <none>;
  var ModelPreviewMinHeight: <none>;
  var WarningDefaultDuration: <none>;
  var BatteryGaugeColorRefreshSampleRate: <none>;
  var BatteryGaugeColorRefreshSampleCount: <none>;
  var BatteryGaugeColorRefreshAmount: <none>;
  var BatteryGaugeColorMaxChange: <none>;
  var DialogSpeed: <none>;
  var DialogSkipSpeed: <none>;
  var DialogPauseTime: <none>;
  var PinnedDeltaTimeDelay: <none>;
  var PinnedDeltaTimeDelayCredits: <none>;
  var DistantHudHorizonLowAngle: <none>;
  var DistantHudHorizonHighAngle: <none>;
  var SceneViewerDragRotationSpeed: <none>;
  var ItemViewerMaxLength: <none>;
  var NumberPushTimeDelay: <none>;
  var NumberPushTimeRepeat: <none>;
  var NameLength: <none>;
  var CorpoNameLength: <none>;
  var PriorityHairs: <none>;
  var ChatHudMessageDuration: <none>;
  var ChatHudMaxMessages: <none>;
  var ChatMaxProximityMessages: <none>;
  var ChatMaxCorpoMessages: <none>;
  var ChatProximityPersonaDistance: <none>;
  var ChatProximityShipDistance: <none>;
  var ChatMaxCharacters: <none>;
  var ChatCorpoMaxCharacters: <none>;
  var ItemGenYaw: <none>;
  var ItemGenPitch: <none>;
  var GalaxyCameraSmooth: <none>;
  var GalaxyTransitionTime: <none>;
  var GalaxyMouseWheelSpeedFactor: <none>;
  var GalaxyCameraDefaultDistance: <none>;
  var GalaxyCameraDragSpeed: <none>;
  var GalaxyCameraMoveSpeed: <none>;
  var GalaxyCameraMarginBounds: <none>;
  var GalaxyConstantScreenSizeFactor: <none>;
  var GalaxyGlobalScale: <none>;
  var GalaxyStarFarMaxScale: <none>;
  var GalaxyStarFarMinScale: <none>;
  var GalaxyStarFarMaxScaleZoom: <none>;
  var GalaxyStarFarMinScaleZoom: <none>;
  var GalaxyCameraMarginZoomMin: <none>;
  var GalaxyCameraZoomMax: <none>;
  var GalaxyCameraFovMin: <none>;
  var GalaxyCameraFovMax: <none>;
  var GalaxySectorEllipseWidth: <none>;
  var GalaxySectorEllipseHeight: <none>;
  var GalaxySectorDistanceFadeBorder: <none>;
  var GalaxyCameraZoomMinSystems: <none>;
  var GalaxyCameraZoomMaxSystems: <none>;
  var GalaxyCameraZoomMaxSystemsName: <none>;
  var GalaxyCameraZoomMaxSectorName: <none>;
  var GalaxyCameraZoomMaxSegments: <none>;
  var GalaxyUnknownSegDarken: <none>;
  var GalaxyUnknownSegSize: <none>;
  var GalaxyPathFadeMinDist: <none>;
  var GalaxyPathFadeMaxDist: <none>;
  var GalaxyPathFadeBlendRange: <none>;
  var GalaxyPathDotLength: <none>;
  var GalaxyCameraZoomMinMaxRatio: <none>;
  var GalaxyCameraZoomMinLimit: <none>;
  var GalaxyStarLinkInteractScale: <none>;
  var GalaxySectorColors: <none>;
  var GalaxySegmentPathColor: <none>;
  var GalaxySegmentColor: <none>;
  var GalaxyParallaxSpeed: <none>;
  var GalaxyParallaxZoomScale_Galaxy: <none>;
  var GalaxyParallaxZoomScale_System: <none>;
  var GalaxyParallaxZoomScale_Planet: <none>;
  var GalaxyParallaxStarsBloomMin: <none>;
  var GalaxyParallaxStarsBloomMax: <none>;
  var GalaxyParallaxSystemBloom: <none>;
  var GalaxyMap_StationHoverScale: <none>;
  var GalaxyMap_PlanetHoverScale: <none>;
  var GalaxyMap_AsteroidHoverScale: <none>;
  var GalaxyMap_StarHoverScale: <none>;
  var GalaxyMap_StarHoverMinSize: <none>;
  var GalaxyMap_StarHoverMaxSize: <none>;
  var GalaxyMap_BodyHudHeightFactor: <none>;
  var GalaxyMap_BodyHudMinHeight: <none>;
  var GalaxyMap_BodyHudMaxHeight: <none>;
  var GalaxyMap_Backgrounds: <none>;
  var GalaxySystemScale: <none>;
  var GalaxyStarScale: <none>;
  var GalaxyPlanetScale: <none>;
  var GalaxyAsteroidScale: <none>;
  var SolarSystemScaleDistanceToStar: <none>;
  var SolarSystemCameraZoomMax: <none>;
  var SolarSystemCameraFovMin: <none>;
  var SolarSystemCameraFovMax: <none>;
  var GalaxyCameraAngle: <none>;
  var Station_TextColor: <none>;
  var BeaconWheelRadius: <none>;
  var GalaxyCameraZoomFactor: <none>;
  var PlanetDefaultFaceFactor: <none>;
  var PlanetOceanThreshold: <none>;
  var PlanetMaxVerticalTilt: <none>;
  var PlanetRotationFriction: <none>;
  var PlanetSpringForce: <none>;
  var Planet_ExplorationPoints_Explored: <none>;
  var Asteroid_ExplorationPoints_Explored: <none>;
  var Planet_ExplorationPoints_Resource: <none>;
  var SystemMinCount: <none>;
  var SystemMaxCount: <none>;
  var SystemMinDist: <none>;
  var SystemsDistanceScale: <none>;
  var SystemsMaxZ: <none>;
  var StarMinSize: <none>;
  var StarMaxSize: <none>;
  var SystemSpreadRadiusBegin: <none>;
  var GraphML_Scale: <none>;
  var SystemAngle: <none>;
  var SystemAngleIncr: <none>;
  var SystemMinPlanets: <none>;
  var SystemMaxPlanets: <none>;
  var PlanetMinSunDistance: <none>;
  var PlanetMaxSunDistance: <none>;
  var PlanetZSpacingCoef: <none>;
  var PlanetMinSpacing: <none>;
  var PlanetMinSpacing2D: <none>;
  var PlanetMaxSpacing: <none>;
  var PlanetMinSpacingIncrease: <none>;
  var PlanetZRange: <none>;
  var StarZOffset: <none>;
  var PlanetResGenWreckProba: <none>;
  var PlanetResGenWreckCyclePeriodDays: <none>;
  var PlanetResGenWreckCycleRemovalFactor: <none>;
  var PlanetResGenWreckMinTimeToRemoveDays: <none>;
  var PlanetResGenMaxInitialWrecks: <none>;
  var MaxWreckPerPlanet: <none>;
  var PlanetResGenExplorationProba: <none>;
  var PlanetResourcesLines: <none>;
  var PlanetMinResources: <none>;
  var PlanetMaxResources: <none>;
  var PlanetMinPOI: <none>;
  var PlanetMaxPOI: <none>;
  var POIMinResources: <none>;
  var POIMaxResources: <none>;
  var PlanetMaxDistinctResources: <none>;
  var POIMaxDistinctResources: <none>;
  var AsteroidField_ResourcesLines: <none>;
  var AsteroidField_MinResources: <none>;
  var AsteroidField_MaxResources: <none>;
  var AsteroidField_Scale: <none>;
  var System_AsteroidField_GenProba: <none>;
  var System_AsteroidField_Max: <none>;
  var StarDisplayScale: <none>;
  var OrbitDistance: <none>;
  var OrbitWidth: <none>;
  var SystemColliderScreenHeightAmount: <none>;
  var StationColliderSize: <none>;
  var EmptySystemEntryDist: <none>;
  var InWorldDistance: <none>;
  var SyncWorldCheckDistance: <none>;
  var StartMoney: <none>;
  var StartDebt: <none>;
  var SoldValueDailyRegen: <none>;
  var SoldValueMaxCap: <none>;
  var CraftPriceFactor: <none>;
  var FTLRefillPrice: <none>;
  var StructureRepairPrice: <none>;
  var LocatePriceNewResource: <none>;
  var LocatePriceNewDeposit: <none>;
  var LocatePriceKnownItem: <none>;
  var LocatePriceKnownResource: <none>;
  var LocatePriceKnownDeposit: <none>;
  var LocateAbandonedBasePrice: <none>;
  var LocateInstanceBasePrice: <none>;
  var LocateInstanceIncrementUse: <none>;
  var LocateInstanceIncrementPow: <none>;
  var CorpoCreateCost: <none>;
  var CorpoRenameCost: <none>;
  var CorpoStorageCost: <none>;
  var CorpoStorageCapacity: <none>;
  var CorpoInviteTimeoutHours: <none>;
  var CorpoPermitRefundFactor: <none>;
  var CorpoPermitUpkeepFactor: <none>;
  var CorpoPermitUpkeepPlayerScalePow: <none>;
  var CorpoPermitUpkeepPlayerOffset: <none>;
  var MaxCorpoUpkeepDaysNeg: <none>;
  var CorpoLicenseToReputConvert: <none>;
  var AttachedPatchPriceModifier: <none>;
  var RecyclingPatchProba: <none>;
  var RecyclingPriceFactor: <none>;
  var MarketMinPriceFactor: <none>;
  var MarketBuyTaxPercent: <none>;
  var MarketSellTaxFixed: <none>;
  var MarketSellTaxVariable: <none>;
  var MarketSellTaxPower: <none>;
  var MarkerOrderTimeoutDays: <none>;
  var FTOilPerBottle: <none>;
  var ContractsDrawnPerLevel: <none>;
  var ContractLevelBaseXP: <none>;
  var ContractXPPerLevel: <none>;
  var ContractXPPer1000G: <none>;
  var ContratXPDiminish: <none>;
  var ContratXPBonus: <none>;
  var ContractXPCompetitiveFactor: <none>;
  var MaxNXTStock: <none>;
  var NXTGainLevelBase: <none>;
  var NXTGainLevelIncrease: <none>;
  var RankingMinReput: <none>;
  var RankingResultPerPage: <none>;
  var DockingShipBaseZ: <none>;
  var DockingParkingSpeed: <none>;
  var DockingApproachSpeed: <none>;
  var DockingSlowdownSpeed: <none>;
  var DockingCorridorSpeed: <none>;
  var DockingFinalDistance: <none>;
  var DockingSlowdownDistance: <none>;
  var DockingPadApproachSpeed: <none>;
  var DockingPadDownSpeed: <none>;
  var DockingPadZPathAnchor: <none>;
  var UndockBackwardDistance: <none>;
  var UndockBackwardSpeed: <none>;
  var UndockRotateDistance: <none>;
  var UndockRotateSpeed: <none>;
  var UndockFullSpeed: <none>;
  var ElevatorMaxSpeed: <none>;
  var ElevatorAccelerate: <none>;
  var ElevatorDeceleratePower: <none>;
  var ElevatorDuration: <none>;
  var ElevatorDoorSpeed: <none>;
  var PlanetPseudoGravity: <none>;
  var PlanetLowGravityAmount: <none>;
  var PlanetJetpackPower: <none>;
  var PlanetJumpPower: <none>;
  var FallingTerminalSpeed: <none>;
  var CameraRotationTurn: <none>;
  var CameraRotationTilt: <none>;
  var CameraRotationLag: <none>;
  var CameraRotationMaxTilt: <none>;
  var CameraConstrainedTurn: <none>;
  var CameraConstrainedTilt: <none>;
  var CameraRotationMaxTiltOrbit: <none>;
  var CameraRotationMinTilt: <none>;
  var CameraAdjustDirectionLag: <none>;
  var CameraRecalForwardSpeed: <none>;
  var CameraTargetRecalMove: <none>;
  var CameraZoomFactor: <none>;
  var CameraZoomMin: <none>;
  var CameraDefaultZoom: <none>;
  var CameraZoomMax: <none>;
  var CameraZoomLag: <none>;
  var CameraBoostLag: <none>;
  var CameraFov: <none>;
  var CameraFovAdjustZoom: <none>;
  var CameraFovAdjustBoost: <none>;
  var CameraNear: <none>;
  var CameraFar: <none>;
  var CockpitCameraNear: <none>;
  var CockpitCameraRotationLag: <none>;
  var CockpitCameraMaxTurn: <none>;
  var CockpitCameraTilt: <none>;
  var CockpitCameraDragReleaseLag: <none>;
  var CockpitCameraTransitionDuration: <none>;
  var CockpitViewToggleThreshold: <none>;
  var CameraFrontAngleScale: <none>;
  var CameraBackAngleScale: <none>;
  var CameraFlyOffsetZ: <none>;
  var CameraOrbitRotationY: <none>;
  var CameraOrbitTransitionDuration: <none>;
  var CameraOrbitZoomTransitionSpeed: <none>;
  var CameraOrbitZoomMin: <none>;
  var DeathCamRotationSpeed: <none>;
  var CameraElasticity: <none>;
  var CameraMaxBackwardElasticityOffset: <none>;
  var CameraTiltOffsetSpeed: <none>;
  var CameraTiltOffsetX: <none>;
  var CameraTiltOffsetY: <none>;
  var FixedCameraTransitionLag: <none>;
  var FixedCameraTransitionLag_Death: <none>;
  var MaxHorizonStickiness: <none>;
  var MaxPitchForHorizonStickiness: <none>;
  var MinPitchForHorizonStickiness: <none>;
  var PersonaRunSpeed: <none>;
  var PersonaWalkSpeed: <none>;
  var PersonaCrouchSpeed: <none>;
  var PersonaWalkAnimSpeed: <none>;
  var PersonaRunAnimSpeed: <none>;
  var PersonaMoveSpeedAdjust: <none>;
  var PersonaStopSpeedAdjust: <none>;
  var PersonaFallSpeedAdjust: <none>;
  var PersonaRotationSpeed: <none>;
  var PersonaRotationZSpeed: <none>;
  var PersonaZoomSpeed: <none>;
  var PersonaTransitionZoomSpeed: <none>;
  var PersonaTransitionZoomTarget: <none>;
  var PersonadDeadTransitionZoomTarget: <none>;
  var PersonaRotationZMin: <none>;
  var PersonaRotationZMax: <none>;
  var PersonaRotationZLag: <none>;
  var PersonaCrouchCamAdjust: <none>;
  var PersonaCrouchAttemptCamMagnitude: <none>;
  var PersonaInteractDistance: <none>;
  var InteractPhysicsRayHitDistanceMargin: <none>;
  var PersonaNpcTalkDistance: <none>;
  var PersonaConnectorPlacementStartDistance: <none>;
  var PersonaShipBoardDistance: <none>;
  var PersonaShipBoardDistancePlanet: <none>;
  var PersonaResourceCollectDistance: <none>;
  var PersonaBaseBuildingInteractDistance: <none>;
  var PersonaMaxStepHeight: <none>;
  var PersonaMaxFallHeight: <none>;
  var PersonaSlopeThreshold: <none>;
  var PersonaStairsThreshold: <none>;
  var PersonaFallingThreshold: <none>;
  var PersonaFallingFromJumpThreshold: <none>;
  var PersonaCollisionMinimumDepth: <none>;
  var PersonaCollisionMaxSteps: <none>;
  var PersonaSkillDefaultInteractDistance: <none>;
  var PersonaSkillDismantleInteractDistance: <none>;
  var PersonaSkillDroneRouteSetupInteractDistance: <none>;
  var LadderClimbSpeed: <none>;
  var LadderJumpPower: <none>;
  var LadderUpDownMarginAngle: <none>;
  var LadderCenterAlignSpeed: <none>;
  var LadderYawAlignSpeed: <none>;
  var LadderMaxYaw: <none>;
  var LadderMaxPitch: <none>;
  var LadderEntryMinAngle: <none>;
  var PersonaLadderClimbAnimSpeed: <none>;
  var PersonaCrouchAttemptTime: <none>;
  var PersonaLocomotionWalkingThreshold: <none>;
  var PersonaLocomotionMoveSpeedCutoff: <none>;
  var ShipControlTargetDeadZone: <none>;
  var ShipControlTargetSnapZone: <none>;
  var ShipControlTargetSnapAmount: <none>;
  var ShipControlTargetHudMaxDist: <none>;
  var ShipControlTargetHudLag: <none>;
  var ShipControlTargetHudDrag: <none>;
  var ShipControlTargetRecalDrag: <none>;
  var ShipControlTargetHudSpeed: <none>;
  var ShipControlTargetPointFadeSpeed: <none>;
  var ShipControlMovementCap: <none>;
  var ShipControlTiltAmountX: <none>;
  var ShipControlTiltAmountY: <none>;
  var ShipControlTiltDelay: <none>;
  var CockpitControlTiltAmountX: <none>;
  var CockpitControlTiltAmountY: <none>;
  var ShipSpaceDustSpeedFadeInStart: <none>;
  var ShipSpaceDustSpeedFadeInEnd: <none>;
  var ShipSpaceDustSpeedRatio: <none>;
  var ShipSpaceDustSpawnDistRatio: <none>;
  var ShipSpaceDustEmitRate: <none>;
  var ShipEngineStartThreshold: <none>;
  var ShipMaxThrust: <none>;
  var ShipAddMaxThrustAmount: <none>;
  var ShipAutoBoostDelay: <none>;
  var ShipAutoMineDelay: <none>;
  var ShipOrientTurn: <none>;
  var ShipOrientTilt: <none>;
  var ShipOrientUpForceSpace: <none>;
  var ShipFollowPathMaxRollInDegrees: <none>;
  var ShipFollowPathMaxPitchInDegrees: <none>;
  var ShipOrientUpForceOrbit: <none>;
  var ShipOrientUpSpeed: <none>;
  var ShipOrientUpControlThreshold: <none>;
  var ShipOrientSlowDownLimit: <none>;
  var ShipOrientPitchControlAngle: <none>;
  var ShipOrientPitchControlSpeed: <none>;
  var ShipDeadZoneStabilizationSpeed: <none>;
  var ShipNegativePitchYawControl: <none>;
  var ShipManeuvrabilityScale: <none>;
  var ShipManeuvrabilityWeightPower: <none>;
  var ShipAutoAlignHorizonThreshold: <none>;
  var ShipStartSpeed: <none>;
  var ShipStopSpeed: <none>;
  var ShipAcceleration: <none>;
  var ShipBoostAcceleration: <none>;
  var ShipAccelCurve: <none>;
  var ShipDecelCurve: <none>;
  var ShipDeceleration: <none>;
  var ShipBraking: <none>;
  var ShipBoostGaugeAdjust: <none>;
  var ShipMaxThrustControlLag: <none>;
  var ShipMaxThrustOverweight: <none>;
  var ShipMaxThrustLowPower: <none>;
  var ShipProgressiveSpeedCoeff: <none>;
  var ShipThrustCurve: <none>;
  var ShipThrusterEmissive: <none>;
  var ShipBoostUpCurve: <none>;
  var ShipBoostDownPower: <none>;
  var ShipPlanetMassRay: <none>;
  var ShipStationMassInnerRay: <none>;
  var ShipStationMassRay: <none>;
  var ShipStationSpeedLimit: <none>;
  var ShipBuildingMassInnerRay: <none>;
  var ShipBuildingMassRay: <none>;
  var ShipBuildingSpeedLimit: <none>;
  var ShipStrafeXSpeed: <none>;
  var ShipStrafeZSpeed: <none>;
  var ShipStrafeSpaceYaw: <none>;
  var ShipStrafeSpaceSpeedMult: <none>;
  var ShipStrafeXLiquidSpeed: <none>;
  var ShipStrafeZLiquidSpeed: <none>;
  var ShipStrafeAccelX: <none>;
  var ShipStrafeAccelY: <none>;
  var ShipStrafeAccelZ: <none>;
  var ShipStrafeLandingAccelZ: <none>;
  var ShipStrafeToTiltScale: <none>;
  var ShipStrafeUpAlignSpeed: <none>;
  var ShipStrafeUpAlignCloseGroundSpeed: <none>;
  var ShipStrafeUpAlignGroundDistance: <none>;
  var ShipStrafeUpAlignMinGroundDistance: <none>;
  var ShipStrafeTargetControlGroundDistance: <none>;
  var ShipStrafeMinTargetControl: <none>;
  var StrafeBrakingStartingGroundDistance: <none>;
  var StrafeBrakingGroundDistancePow: <none>;
  var StrafeBrakingGroundDistancePowTakeoff: <none>;
  var StrafeMinBraking: <none>;
  var GroundDamages: <none>;
  var ShipCollisionThreshold: <none>;
  var ShipBouncePowerThreshold: <none>;
  var ShipBounceThrustRatio: <none>;
  var ShipCollisionForceDuration: <none>;
  var ShipCollisionAccelerationScale: <none>;
  var ShipCollisionRecoveryTime: <none>;
  var ShipBounceMinVAngle: <none>;
  var ShipBounceMinHAngle: <none>;
  var ShipBounceMaxHAngle: <none>;
  var ShipLock_Orient_CloseRangeScale: <none>;
  var ShipLock_Orient_MediumRangeScale: <none>;
  var ShipLock_Range_SpeedScale: <none>;
  var ShipLock_EngagedReposition_SpeedScale: <none>;
  var ShipLock_AvoidRange: <none>;
  var ShipLock_AvoidScale: <none>;
  var ShipLock_SteeringSmooth_Scale: <none>;
  var ShipLock_SteeringSmooth_Exponent: <none>;
  var ShipLock_lockImpulse_SpeedScale: <none>;
  var ShipLock_lockImpulse_DecreasePower: <none>;
  var NpcDialogCameraOffsetX: <none>;
  var NpcDialogCameraOffsetY: <none>;
  var NpcDialogCameraOffsetZ: <none>;
  var NpcDialogCameraRoll: <none>;
  var NpcDialogCameraPitch: <none>;
  var NpcDialogCameraYaw: <none>;
  var NpcDialogCameraFov: <none>;
  var NpcDialogCameraNear: <none>;
  var NpcDialogCameraFar: <none>;
  var NpcDialogTurnSpeed: <none>;
  var NPCDialogTurnMaxAngle: <none>;
  var NPCDialogTurnMinAngle: <none>;
  var LipSyncThreshold: <none>;
  var LookAt_HeadWeight: <none>;
  var LookAt_NeckWeight: <none>;
  var LookAt_MaxHorizontalAngle: <none>;
  var LookAt_MaxVerticalAngle: <none>;
  var LookAt_HorizontalSmooth: <none>;
  var LookAt_VerticalSmooth: <none>;
  var LookAt_DelayBeforeReset: <none>;
  var LookAt_ResetFactor: <none>;
  var POIRefSize: <none>;
  var POIDarkSidePercent: <none>;
  var PlanetReferenceSize: <none>;
  var PlanetSizeGalaxyMapVariation: <none>;
  var PlanetLowGravityScale: <none>;
  var PlanetGlobalResourceDensityAmount: <none>;
  var PlanetDensityPOIScale: <none>;
  var ResGenSlotSize: <none>;
  var ResGenSlopeAmount: <none>;
  var FlatTerrainResGenSlopeAmount: <none>;
  var InstanceLookAroundSize: <none>;
  var InstanceFlatRequirements: <none>;
  var AsteroidCount: <none>;
  var ConnectorMaxRange: <none>;
  var ConnectorInteractiveOffsetFromPoint: <none>;
  var ConnectorInteractiveLength: <none>;
  var ConnectorInteractiveRadius: <none>;
  var BuildingPlacementCellsize: <none>;
  var ExtractorDeploymentSnappingRadius: <none>;
  var DeployBuildingRotateSpeed: <none>;
  var CapsuleLifeTime: <none>;
  var CapsuleOtherPlayersDistance: <none>;
  var ControlBaseOtherPlayersDistance: <none>;
  var ControlBaseHudMinDistance: <none>;
  var AbandonedBaseRadarDistance: <none>;
  var PathwayPointInteractDistanceInSpace: <none>;
  var PathwayPointInteractDistanceInOrbit: <none>;
  var PathwayDeployDistance: <none>;
  var CapsuleDropOffsetDistance: <none>;
  var ConnectedBuildingHUDDistance: <none>;
  var CapsuleDropOffsetServerDistance: <none>;
  var CapsuleReuseRadius: <none>;
  var BuildingConstructionOffset: <none>;
  var BuildingMinSpaceBetween: <none>;
  var FoundationWidth: <none>;
  var FoundationHeightSnap: <none>;
  var FoundationMargin: <none>;
  var FoundationDefaultHeightRatio: <none>;
  var FoundationFirstBuildingHeightStepBias: <none>;
  var FoundationMaxStairSteps: <none>;
  var ConstructionDuration: <none>;
  var SolarPanelArmMaxSpeed: <none>;
  var SolarPanelBaseMaxSpeed: <none>;
  var SolarPanelBaseOffset: <none>;
  var SolarPanelArmOffset: <none>;
  var SolarPanelMinLightDot: <none>;
  var SolarPanelDotPower: <none>;
  var SolarPanelOptimalLight: <none>;
  var SolarPanelOptimalLightPower: <none>;
  var SolarPanelRotationSpeedLag: <none>;
  var WorkshopAutoCraftDelay: <none>;
  var WorkshopEndCraftDuration: <none>;
  var WorkshopEndSmeltDuration: <none>;
  var WorkshopDelayUI: <none>;
  var WorkshopManualCrafterHeadSpeed: <none>;
  var TechXPCoefficient: <none>;
  var TechXPExponent: <none>;
  var FootprintToTechXP: <none>;
  var FarmEnergyScale: <none>;
  var FarmLightEnergy: <none>;
  var FarmZoneSupplementCount: <none>;
  var FarmZoneStorageCapacityPerSupplement: <none>;
  var FarmZoneLiquidConsumption: <none>;
  var FarmZoneSupplementsConsumption: <none>;
  var FarmZoneGrowthUpdateRate: <none>;
  var FarmZoneConsumptionUpdateRate: <none>;
  var FarmPlantDeathTime: <none>;
  var FarmPlantDiscoverEnrichmentTime: <none>;
  var FarmPlantInvasiveSpreadEmptyChance: <none>;
  var FarmPlantInvasiveSpreadOccupiedChance: <none>;
  var FarmBaseLiquidGradient: <none>;
  var PowerStateOverloaded: <none>;
  var PowerStateCritical: <none>;
  var PowerRatioToEfficiencyCurve: <none>;
  var RouteTransfertDuration: <none>;
  var DistancePerDrone: <none>;
  var DroneCarryItemScale: <none>;
  var DroneEntryInDistance: <none>;
  var DroneEntryOutDistance: <none>;
  var DroneMinGroundDistance: <none>;
  var DroneMaxGroundDistance: <none>;
  var DroneSpawnDelay: <none>;
  var DroneBaseSpeed: <none>;
  var DroneSlowSpeed: <none>;
  var DroneSpeedAdjust: <none>;
  var DroneMaxSteerForce: <none>;
  var DroneTargetDistanceSq: <none>;
  var DroneTargetWeight: <none>;
  var DroneAvoidWeight: <none>;
  var DroneCollisionAvoidDistance: <none>;
  var SteeringDirAdjust: <none>;
  var SteeringUpAdjust: <none>;
  var SteeringTiltAngleControl: <none>;
  var SteeringTiltAdjust: <none>;
  var EnemyPatrolSpeed: <none>;
  var EnemyPatrolRadius: <none>;
  var EnemyPatrolLeaderSpeedMimic: <none>;
  var EnemyBaseTopSpeed: <none>;
  var EnemyBaseOrientSpeed: <none>;
  var EnemyAggroRange: <none>;
  var EnemyAggroRange_Region: <none>;
  var EnemyBaseAttackRange: <none>;
  var EnemyTargetOrbitRatio: <none>;
  var StarNearFlareDist: <none>;
  var StarMidFlareDist: <none>;
  var StarNearFlareFadeSpeed: <none>;
  var TexturesMipbiasBuildings: <none>;
  var TexturesMipbiasEnviro: <none>;
  var TexturesMipbiasVehicule: <none>;
  var TexturesMipbiasTrimSheets: <none>;
  var AtmosphereEntryLow: <none>;
  var AtmosphereEntryHigh: <none>;
  var AtmosphereExitLow: <none>;
  var AtmosphereExitHigh: <none>;
  var AtmosphereSmooth: <none>;
  var AtmosphereMinAngle: <none>;
  var AtmosphereOverSpeedMin: <none>;
  var AtmosphereOverSpeedMax: <none>;
  var AtmosphereOverSpeedMinAlt: <none>;
  var AtmosphereOverSpeedMaxAlt: <none>;
  var MinAtmosphereBurnSpeed: <none>;
  var AtmosphereHeatAdjust: <none>;
  var FxBaseDisplayDist: <none>;
  var ShipMinHeightDustFX: <none>;
  var ShipMaxHeightDustFX: <none>;
  var ShipDustFXGroundOffset: <none>;
  var ShipBoostFxTransitionMultiplier: <none>;
  var ResourceMaxScaleDiminution: <none>;
  var DecalDepthBias: <none>;
  var FarCloudsDepthBias: <none>;
  var ShipFxSize: <none>;
  var ShipShieldMargin: <none>;
  var ShipShieldEllipsoidFactor: <none>;
  var BaseWireGravity: <none>;
  var BaseWireWind: <none>;
  var SMCascadeCount: <none>;
  var SMFirstCascade: <none>;
  var SMMaxDist: <none>;
  var PlanetFXTop: <none>;
  var PlanetFXBottom: <none>;
  var AsteroidFXFar: <none>;
  var CameraSpeed: <none>;
  var EditorMinZoom: <none>;
  var EditorMaxZoom: <none>;
  var EditorMaxZoomLimit: <none>;
  var ConnectorsDistance: <none>;
  var SnapDistance: <none>;
  var OutlineScale: <none>;
  var EditorSmoothMotionFactor: <none>;
  var ScaleLinearMin: <none>;
  var ScaleLinearMax: <none>;
  var ScaleRatioMax: <none>;
  var ScaleThicknessMin: <none>;
  var ScaleThicknessMax: <none>;
  var OutlinePieceOver: <none>;
  var OutlinePieceOver_Invalid: <none>;
  var OutlinePieceSelected: <none>;
  var OutlinePieceSelected_Invalid: <none>;
  var UnlinkedPiece: <none>;
  var DragPieceColor: <none>;
  var DragPieceCollide: <none>;
  var ModuleEquipable: <none>;
  var ShipDecalPbrTexture: <none>;
  var ShipMaterialsPrefab: <none>;
  var StateBuilding_Disconnected: <none>;
  var StateBuilding_Idle: <none>;
  var StateBuilding_Working: <none>;
  var StateBuilding_Warning: <none>;
  var ShipStatSysSupportNormalization: <none>;
  var ShipStatSysSupportScale: <none>;
  var ShipStatIntegrityFactor: <none>;
  var ShipStatMinIntegrity: <none>;
  var ShipStatMinHullRequirement: <none>;
  var ShipStatMultiThrustScale: <none>;
  var ShipStatMultiBoostThrustScale: <none>;
  var ShipStatHeatInterfaceScale: <none>;
  var ShipStatHeatInterfacePower: <none>;
  var ShipPointsCoeff: <none>;
  var ShipDecoSupportCoeff: <none>;
  var ShipPointsHullCoeff: <none>;
  var ShipPointsSupportCoeff: <none>;
  var ItemDurabilityWarningThreshold: <none>;
  var ItemDurabilityCriticalThreshold: <none>;
  var ShipStatAccelFactorPower: <none>;
  var ShipStatAccelFactorMult: <none>;
  var ShipStatSpeedFactorScale: <none>;
  var ShipStatBoostSpeedFactorScale: <none>;
  var ShipStatSpeedFactorThrustScale: <none>;
  var ShipStatBoostSpeedFactorThrustScale: <none>;
  var ShipStatSpeedFactorForceScale: <none>;
  var ShipStatDefaultSpaceSpeed: <none>;
  var ShipStatSpaceSpeedFactor: <none>;
  var ShipStatSpaceSpeedPower: <none>;
  var ShipStatDefaultSpaceBoostSpeed: <none>;
  var ShipStatSpaceBoostSpeedPower: <none>;
  var ShipStatDefaultOrbitSpeed: <none>;
  var ShipStatOrbitSpeedFactor: <none>;
  var ShipStatOrbitSpeedPower: <none>;
  var ShipStatDefaultOrbitBoostSpeed: <none>;
  var ShipStatOrbitBoostSpeedPower: <none>;
  var ShipStatDefaultLiquidSpeed: <none>;
  var ShipStatLiquidSpeedFactor: <none>;
  var ShipStatLiquidSpeedPower: <none>;
  var ShipStatDefaultLiquidBoostSpeed: <none>;
  var ShipStatLiquidBoostSpeedPower: <none>;
  var ShipStatDefaultCombatSpeed: <none>;
  var ShipStatCombatSpeedFactor: <none>;
  var ShipStatCombatSpeedPower: <none>;
  var ShipStatDefaultCombatBoostSpeed: <none>;
  var ShipStatCombatBoostSpeedPower: <none>;
  var DefaultBlendDuration: <none>;
  var Jump_BlendDuration: <none>;
  var JumpEnd_BlendDuration: <none>;
  var Punch_BlendDuration: <none>;
  var Locomotion_FromCrouchWalk_BlendDuration: <none>;
  var Locomotion_FromJumpEnd_BlendDuration: <none>;
  var FallLoop_FromLocomotion_BlendDuration: <none>;
  var FallLoop_FromJump_BlendDuration: <none>;
  var MaxAudioVolume: <none>;
  var AudioCameraDistanceRatio: <none>;
  var FmodMaxChannels: <none>;
  var MinRoamingCountForDangerMaxMood: <none>;
  var FallingSoundParamRatio: <none>;
  var MaxDistanceShipSfx: <none>;
  var AsteroidDotMinDurationBetweenHits: <none>;
  var AsteroidDotAverageTimeBetweenHits: <none>;
  var AsteroidHitChance: <none>;
  var AsteroidAverageDot: <none>;
  var AsteroidDotMaxMultiplicator: <none>;
  var SystemDebrisDensity: <none>;
  var AsteroidResSizeScale: <none>;
  var AsteroidResDensityScale: <none>;
  var AsteroidHitPrefab: <none>;
  var AsteroidFogDisplayDist: <none>;
  var Loot_Secondary_Overflow: <none>;
  var Loot_Secondary_SmallestStack: <none>;
  var Loot_Primary_ItemTypeLevel_ToolModule: <none>;
  var Loot_Primary_ItemTypeLevel_Patch: <none>;
  var Loot_Primary_ItemTypeLevel_Blueprint: <none>;
  var Loot_Primary_ItemTypeLevel_ShipDecorative: <none>;
  var Loot_MinDurabilityNorm: <none>;
  var Loot_RefPrice: <none>;
  var InterplanetaryLogistics_RouteDuration_C1: <none>;
  var InterplanetaryLogistics_RouteDuration_C2: <none>;
  var InterplanetaryLogistics_RouteDuration_C3: <none>;
  var InterplanetaryLogistics_RouteDuration_Min: <none>;
  var ShopTopIllustration: <none>;
  var EmoteCameraRadius: <none>;
  var EmoteCameraHeight: <none>;
  var EmoteCameraTargetHeight: <none>;
  var EmoteCameraTransitionSpeed: <none>;
  var EmoteStartDelay: <none>;
  var EmoteEndDelay: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Constant_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_val(): other {
    // get@636
    return get(this.val);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$TextKind_Impl_ extends hl.Class {
  var ui_time_days: <none>;
  var ui_time_hours: <none>;
  var ui_time_minutes: <none>;
  var ui_time_seconds: <none>;
  var ui_input: <none>;
  var ui_output: <none>;
  var ui_skills: <none>;
  var ui_submit: <none>;
  var ui_yes: <none>;
  var ui_no: <none>;
  var ui_warning: <none>;
  var ui_continue_btn: <none>;
  var ui_cancel: <none>;
  var ui_planet: <none>;
  var ui_sector: <none>;
  var ui_distance: <none>;
  var ui_distance_meters: <none>;
  var ui_price: <none>;
  var ui_ingredients: <none>;
  var ui_msg_docking_to: <none>;
  var ui_msg_undocking: <none>;
  var ui_inventory: <none>;
  var ui_all: <none>;
  var ui_select_item: <none>;
  var ui_select_craft: <none>;
  var ui_select_building: <none>;
  var ui_deploy_base: <none>;
  var ui_deploy_for_corpo: <none>;
  var ui_beacon: <none>;
  var ui_storage: <none>;
  var ui_chest: <none>;
  var ui_description: <none>;
  var ui_specs: <none>;
  var ui_recipes: <none>;
  var ui_comp: <none>;
  var ui_press_to_action: <none>;
  var ui_elevator: <none>;
  var ui_max_thrust: <none>;
  var ui_sector_label: <none>;
  var ui_navigator_target: <none>;
  var ui_item_column_name: <none>;
  var ui_planet_fully_discovered: <none>;
  var ui_level_up: <none>;
  var ui_unlocked_recipes: <none>;
  var ui_message_title: <none>;
  var ui_confirm_title: <none>;
  var ui_permit_unlocked: <none>;
  var ui_corpo_license_unlocked: <none>;
  var ui_corpo_contract_completed: <none>;
  var ui_custo_unlocked: <none>;
  var ui_discover_sector: <none>;
  var ui_improved_knowledge: <none>;
  var ui_discover_enrichment: <none>;
  var ui_science: <none>;
  var ui_start_mission_confirm: <none>;
  var ui_start_mission_notify: <none>;
  var ui_mission_target_sector: <none>;
  var ui_mission_target_system: <none>;
  var ui_mission_target_system_unknown: <none>;
  var ui_intercom_continue: <none>;
  var ui_intercom_finish: <none>;
  var ui_beacon_name: <none>;
  var ui_mission_completed: <none>;
  var ui_mission_failed: <none>;
  var ui_techXP: <none>;
  var ui_default_chest_name: <none>;
  var ui_towing_title: <none>;
  var ui_towing_desc: <none>;
  var ui_towing_confirm: <none>;
  var ui_towing_timer_text: <none>;
  var ui_death_title: <none>;
  var ui_death_desc: <none>;
  var ui_death_confirm: <none>;
  var ui_death_overweight: <none>;
  var ui_towing_cargo_loss_title: <none>;
  var ui_towing_cargo_loss_description: <none>;
  var ui_blueprint_item_name: <none>;
  var ui_bus_title: <none>;
  var ui_bus_desc: <none>;
  var ui_bus_confirm: <none>;
  var ui_show_battery_breakdown: <none>;
  var ui_feedback: <none>;
  var ui_patch_notes_title: <none>;
  var ui_modding: <none>;
  var ui_no_shuttle_in_inventory: <none>;
  var ui_instance_loot_recap: <none>;
  var ui_skill_selected_attachment: <none>;
  var ui_not_assigned: <none>;
  var ui_requires_navigator: <none>;
  var ui_max_thrust_change_tip: <none>;
  var ui_emote_selector: <none>;
  var ui_global_shutdown: <none>;
  var shop_item_confirm: <none>;
  var shop_thank_you: <none>;
  var shop_info: <none>;
  var transfer_quadrant_title: <none>;
  var transfer_quadrant_help: <none>;
  var transfer_quadrant_confirm: <none>;
  var ui_gain_xp: <none>;
  var ui_choose_ship: <none>;
  var options_volume: <none>;
  var options_reset_account_success: <none>;
  var options_reset_account_failed: <none>;
  var options_rebind: <none>;
  var options_press_a_key: <none>;
  var options_mouse_sensitivity_ship: <none>;
  var options_mouse_sensitivity_persona: <none>;
  var options_fov: <none>;
  var options_zone_not_available: <none>;
  var options_restart_game: <none>;
  var locate_resource_title: <none>;
  var locate_resource_desc: <none>;
  var locate_resource_new_res: <none>;
  var locate_resource_new_deposit: <none>;
  var locate_resource_confirm: <none>;
  var locate_resource_not_found: <none>;
  var locate_resource_found: <none>;
  var corpo_title_resources: <none>;
  var corpo_title_assets: <none>;
  var corpo_title_infos: <none>;
  var corpo_title_contracts: <none>;
  var corpo_title_members: <none>;
  var corpo_title_log: <none>;
  var corpo_title_setup_groups: <none>;
  var corpo_title_description: <none>;
  var corpo_no_corpo_message: <none>;
  var corpo_ships: <none>;
  var corpo_bases: <none>;
  var corpo_debt: <none>;
  var corpo_name: <none>;
  var corpo_location: <none>;
  var corpo_invites: <none>;
  var corpo_pending_invites: <none>;
  var corpo_rename_title: <none>;
  var corpo_create_title: <none>;
  var corpo_create_label: <none>;
  var corpo_invalid_name: <none>;
  var corpo_duplicate_name: <none>;
  var corpo_create_desc: <none>;
  var corpo_contracts_count_solo: <none>;
  var corpo_contract_bad_level: <none>;
  var corpo_contract_completed: <none>;
  var corpo_contract_completed_desc: <none>;
  var corpo_name_confirm: <none>;
  var corpo_no_invite_message: <none>;
  var corpo_group_name: <none>;
  var corpo_admin_group: <none>;
  var corpo_member_group: <none>;
  var corpo_null_group: <none>;
  var corpo_invite_sent: <none>;
  var corpo_joined_message: <none>;
  var corpo_invited_by: <none>;
  var corpo_dismantled_name: <none>;
  var corpo_transfer_amount: <none>;
  var corpo_transfer_title: <none>;
  var corpo_transfer_assets_title: <none>;
  var corpo_transfer_asset: <none>;
  var corpo_transfer_select: <none>;
  var corpo_transfer_to: <none>;
  var corpo_transfer_confirm_give: <none>;
  var corpo_transfer_confirm: <none>;
  var corpo_transfer_confirm_give_asset: <none>;
  var corpo_transfer_confirm_asset: <none>;
  var corpo_infos_default: <none>;
  var corpo_description_default: <none>;
  var corpo_no_public_desc: <none>;
  var corpo_send_required_rights: <none>;
  var corpo_send_assets_required_rights: <none>;
  var corpo_logs: <none>;
  var corpo_storages: <none>;
  var corpo_storage_amount: <none>;
  var corpo_contract_level: <none>;
  var corpo_contract_level_desc: <none>;
  var corpo_contract_completion_help: <none>;
  var corpo_contract_time_help: <none>;
  var ranking_corpo_empty: <none>;
  var corpo_ranking_desc: <none>;
  var mission_title: <none>;
  var mission_empty_pin: <none>;
  var mission_title_list: <none>;
  var mission_title_main: <none>;
  var mission_title_active: <none>;
  var mission_title_complete: <none>;
  var mission_title_info: <none>;
  var mission_title_achievements: <none>;
  var mission_toggle_pin_help: <none>;
  var mission_title_goals: <none>;
  var mission_title_reward: <none>;
  var mission_custo_reward: <none>;
  var loadout_inventory_title: <none>;
  var loadout_progression_title: <none>;
  var loadout_belongings_title: <none>;
  var loadout_equipments_title: <none>;
  var loadout_equipments_points: <none>;
  var loadout_equipments_range: <none>;
  var loadout_rank_label: <none>;
  var loadout_rank_level: <none>;
  var loadout_temperature_range: <none>;
  var loadout_custo: <none>;
  var encyclopedia_title: <none>;
  var encyclopedia_cant_be_crafted: <none>;
  var encyclopedia_craft_permit_required: <none>;
  var encyclopedia_link_to_encyclopedia: <none>;
  var encyclopedia_link_to_permit: <none>;
  var encyclopedia_level_req: <none>;
  var encyclopedia_science_req: <none>;
  var encyclopedia_goto_permit: <none>;
  var encyclopedia_study_levels: <none>;
  var encyclopedia_can_be_studied: <none>;
  var encyclopedia_study_count: <none>;
  var encyclopedia_study_progress: <none>;
  var encyclopedia_loot: <none>;
  var encyclopedia_rare_finds: <none>;
  var encyclopedia_sources: <none>;
  var encyclopedia_recipe: <none>;
  var encyclopedia_recipes: <none>;
  var encyclopedia_blueprint_recipe: <none>;
  var encyclopedia_blueprint_recipes: <none>;
  var encyclopedia_construction: <none>;
  var encyclopedia_knowledge_progress: <none>;
  var craft_time: <none>;
  var craft_added_value: <none>;
  var craft_auto_craft_activated: <none>;
  var craft_auto_craft_disabled: <none>;
  var craft_item: <none>;
  var craft_auto: <none>;
  var craft_recipes: <none>;
  var craft_busy: <none>;
  var craft_additional_outputs: <none>;
  var craft_shortcut: <none>;
  var dlg_connecting_to_server: <none>;
  var dlg_changing_server: <none>;
  var dlg_loading_game: <none>;
  var dlg_disconnected: <none>;
  var dlg_connect_wait: <none>;
  var dlg_couldnt_connect: <none>;
  var dlg_wrong_version: <none>;
  var dlg_client_error: <none>;
  var dlg_init_error: <none>;
  var dlg_connecting_title: <none>;
  var dlg_empty: <none>;
  var dlg_choice_cost_not: <none>;
  var dlg_choice_cost_has: <none>;
  var dlg_choice_cost_zero: <none>;
  var dlg_choice_gain: <none>;
  var dlg_choice_cost_use: <none>;
  var dlg_choice_cost_use_item: <none>;
  var dlg_copyright: <none>;
  var dlg_community: <none>;
  var contracts_title: <none>;
  var contracts_level: <none>;
  var contracts_location: <none>;
  var contracts_rewards: <none>;
  var contracts_expired: <none>;
  var ship_ship: <none>;
  var ship_attributes: <none>;
  var ship_modules: <none>;
  var ship_ground_not_flat: <none>;
  var ship_landing_not_allowed: <none>;
  var ship_underwater: <none>;
  var ship_ship_points: <none>;
  var ship_player_name_ship: <none>;
  var ship_crushing: <none>;
  var ship_pressure: <none>;
  var ship_cannot_board_invalid: <none>;
  var battery_title: <none>;
  var battery_power_prod: <none>;
  var battery_power_conso: <none>;
  var battery_power_diff: <none>;
  var battery_efficiency: <none>;
  var battery_waste: <none>;
  var battery_total: <none>;
  var battery_no_batteries: <none>;
  var battery_outrage: <none>;
  var battery_modules_efficiency: <none>;
  var tanks_full: <none>;
  var tanks_clear_confirm: <none>;
  var fluid_gather_action: <none>;
  var fluid_gather_no_module: <none>;
  var fluid_gather_collecting_item: <none>;
  var fluid_gather_collecting_nothing: <none>;
  var building_turn_on: <none>;
  var building_turn_off: <none>;
  var building_exchange: <none>;
  var building_energy_management: <none>;
  var building_energy_consumption: <none>;
  var building_energy_production: <none>;
  var building_status: <none>;
  var building_efficiency: <none>;
  var building_build_points: <none>;
  var building_exp_avail: <none>;
  var building_deco_points: <none>;
  var building_networks: <none>;
  var building_power_state: <none>;
  var building_load: <none>;
  var building_status_values: <none>;
  var building_power_state_values: <none>;
  var building_select_fuel: <none>;
  var building_set_liquid: <none>;
  var building_select_liquid: <none>;
  var building_liquid: <none>;
  var building_progress: <none>;
  var building_logistics: <none>;
  var building_solar_panel_tilt: <none>;
  var building_solar_panel_orient: <none>;
  var building_filter_drone_item: <none>;
  var building_drone_route_requires: <none>;
  var building_help_adjust_rotation: <none>;
  var building_help_adjust_level: <none>;
  var building_help_connector: <none>;
  var building_help_connect_to: <none>;
  var building_help_solar_panel: <none>;
  var building_obstructed_by: <none>;
  var building_remove_blueprint_confirm: <none>;
  var building_abandoned_base: <none>;
  var building_power_transmitter_choose: <none>;
  var building_pathway_no_exit_point: <none>;
  var building_processing: <none>;
  var building_no_cistern: <none>;
  var building_farm_temperature: <none>;
  var building_farm_light: <none>;
  var building_farm_settings: <none>;
  var building_farm_zone: <none>;
  var building_farm_supplements: <none>;
  var building_farm_filter_supplement: <none>;
  var farm_plant_properties: <none>;
  var farm_plant_duration: <none>;
  var farm_plant_duration_seed: <none>;
  var farm_plant_requirements: <none>;
  var farm_plant_requirements_neg: <none>;
  var farm_plant_biotags: <none>;
  var farm_plant_biotag_descs: <none>;
  var farm_plant_neighbor_biotag: <none>;
  var farm_plant_variants: <none>;
  var farm_plant_grows_into: <none>;
  var farm_plant_products: <none>;
  var farm_plant_adjacency: <none>;
  var farm_plant_enrichment: <none>;
  var logistics_import: <none>;
  var logistics_export: <none>;
  var logistics_no_export: <none>;
  var logistics_no_import: <none>;
  var logistics_inactive: <none>;
  var logistics_returning: <none>;
  var logistics_incoming: <none>;
  var logistics_outgoing: <none>;
  var logistics_select_destination: <none>;
  var logistics_start_route: <none>;
  var logistics_create_route: <none>;
  var logistics_modify_route: <none>;
  var logistics_edit_route: <none>;
  var logistics_send_shuttle: <none>;
  var logistics_return_here: <none>;
  var logistics_returning_route: <none>;
  var logistics_select_item_to_import: <none>;
  var logistics_select_item_to_export: <none>;
  var logistics_set_max: <none>;
  var logistics_cannot_create_route_with_no_items: <none>;
  var logistics_export_item_unavailable: <none>;
  var logistics_name_already_used: <none>;
  var logistics_name_must_not_be_empty: <none>;
  var logistics_station_no_storage: <none>;
  var logistics_station_no_storage_possible: <none>;
  var logistics_target_too_far: <none>;
  var market_store_name: <none>;
  var market_buy: <none>;
  var market_sell: <none>;
  var market_trade: <none>;
  var market_store: <none>;
  var market_store_in: <none>;
  var market_store_out: <none>;
  var market_tradestation: <none>;
  var market_unsellable: <none>;
  var market_balance: <none>;
  var market_confirmBuyoutSell: <none>;
  var market_confirmBuyoutBuy: <none>;
  var market_confirmBuyoutTradeWinCredits: <none>;
  var market_confirmBuyoutTradeLoseCredits: <none>;
  var market_title: <none>;
  var market_select_item: <none>;
  var market_sell_amount: <none>;
  var market_sell_price: <none>;
  var market_buy_avg_text: <none>;
  var market_sell_avg_text: <none>;
  var market_sell_no_price: <none>;
  var market_tax_text: <none>;
  var market_orders: <none>;
  var market_sell_tax_tip: <none>;
  var market_sell_avg_price_tip: <none>;
  var market_select_buy_title: <none>;
  var market_select_sell_title: <none>;
  var market_no_corpo: <none>;
  var market_no_storage: <none>;
  var market_not_enough_storage: <none>;
  var market_not_enough_fee_money: <none>;
  var market_sell_order_done: <none>;
  var market_sell_order_fail: <none>;
  var market_no_item_order: <none>;
  var market_buy_order_done: <none>;
  var market_buy_order_fail: <none>;
  var market_price_too_low: <none>;
  var market_order_expire: <none>;
  var market_sellOrder: <none>;
  var market_sellOrderFor: <none>;
  var market_seller: <none>;
  var huds_space_base_default_name: <none>;
  var huds_resource_need_scan: <none>;
  var huds_pathway: <none>;
  var tips_ftl_requires: <none>;
  var tips_ftl_required_attribute_error: <none>;
  var tips_unknown_system: <none>;
  var tips_default_item_desc: <none>;
  var tips_required_attribute_error: <none>;
  var tips_ftl_skill_key: <none>;
  var tips_ftl_charging: <none>;
  var tips_teleporting_to: <none>;
  var tips_equipment_destroyed: <none>;
  var tips_experience_required: <none>;
  var tips_ship_user: <none>;
  var combat_unknown_model: <none>;
  var combat_remaining_dist_to_engage: <none>;
  var combat_nearest_lock: <none>;
  var combat_engage_action: <none>;
  var combat_approach_warning: <none>;
  var combat_miss: <none>;
  var combat_absorb: <none>;
  var ship_editor_choose_ship: <none>;
  var ship_editor_blueprint: <none>;
  var ship_editor_from_clipboard: <none>;
  var ship_editor_ship: <none>;
  var ship_editor_piece: <none>;
  var ship_editor_label_rotate: <none>;
  var ship_editor_label_scale: <none>;
  var ship_editor_label_alpha: <none>;
  var ship_editor_label_stretch: <none>;
  var ship_editor_label_thickness: <none>;
  var ship_editor_label_priority: <none>;
  var ship_editor_load_blueprint: <none>;
  var ship_editor_no_files: <none>;
  var ship_editor_delete: <none>;
  var ship_editor_load: <none>;
  var ship_editor_confirm_delete: <none>;
  var ship_editor_default_group_title: <none>;
  var ship_editor_leave_confirm_message: <none>;
  var ship_editor_invalid_ship_title: <none>;
  var ship_editor_color: <none>;
  var ship_editor_colors: <none>;
  var ship_editor_decal: <none>;
  var ship_editor_decals: <none>;
  var ship_editor_skills_selector: <none>;
  var ship_editor_skill_settings: <none>;
  var ship_editor_power_toggle: <none>;
  var ship_editor_ammo_selection: <none>;
  var ship_editor_no_module: <none>;
  var ship_editor_ship_stats: <none>;
  var ship_editor_modify_skill: <none>;
  var ship_editor_color_uppercase: <none>;
  var ship_editor_ship_colors_uppercase: <none>;
  var ship_editor_group_colors_uppercase: <none>;
  var ship_editor_custom_color_uppercase: <none>;
  var ship_editor_material_uppercase: <none>;
  var ship_editor_assembly: <none>;
  var ship_editor_tools: <none>;
  var ship_editor_customization: <none>;
  var ship_editor_inventory: <none>;
  var ship_editor_requires_structure_access: <none>;
  var ship_editor_requires_deco_access: <none>;
  var ship_editor_requires_decal_access: <none>;
  var ship_editor_need_repair: <none>;
  var ship_editor_remove_unknown_decal: <none>;
  var character_creation_title: <none>;
  var character_creation_name: <none>;
  var character_creation_invalid_name: <none>;
  var character_creation_validate: <none>;
  var character_creation_body: <none>;
  var character_creation_body_type: <none>;
  var character_creation_outfit: <none>;
  var character_creation_face: <none>;
  var character_creation_face_type: <none>;
  var character_creation_skin_color: <none>;
  var character_creation_eyes_color: <none>;
  var character_creation_hair: <none>;
  var character_creation_haircut: <none>;
  var character_creation_hair_color: <none>;
  var character_creation_hair_secondary_color: <none>;
  var galaxy_discovered: <none>;
  var galaxy_not_discovered: <none>;
  var galaxy_telluric_planet: <none>;
  var galaxy_ocean_planet: <none>;
  var galaxy_station: <none>;
  var galaxy_stations: <none>;
  var galaxy_deposits: <none>;
  var galaxy_resources: <none>;
  var galaxy_conditions: <none>;
  var galaxy_missions: <none>;
  var galaxy_floors: <none>;
  var galaxy_sector: <none>;
  var galaxy_owner: <none>;
  var galaxy_finished: <none>;
  var galaxy_accessible: <none>;
  var galaxy_required_level: <none>;
  var galaxy_map_pan: <none>;
  var galaxy_map_zoom: <none>;
  var galaxy_map_show_path: <none>;
  var galaxy_nav_no_path: <none>;
  var galaxy_nav_unknown: <none>;
  var galaxy_distance: <none>;
  var interaction_wire_details: <none>;
  var ctrl_alt_mouse: <none>;
  var menu_quadrant: <none>;
  var menu_region: <none>;
  var menu_choose_quadrant: <none>;
  var menu_confirm_quadrant: <none>;
  var menu_choose_save: <none>;
  var menu_default_save: <none>;
  var menu_player: <none>;
  var demo: <none>;
  var cistern_tank: <none>;
  var cistern_other: <none>;
  var popups_planet_discover_progress: <none>;
  var permits_requires: <none>;
  var permits_upkeep_price: <none>;
  var unknown_object: <none>;
  var welcome_tests: <none>;
  var regions: <none>;
  var teleport_target_tip: <none>;
  var teleport_target_not_set_tip: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Text_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): other {
    // get@646
    return get(this.value);
  }
}

class $Text_valueHelper extends hl.Class {

  dynamic function get(): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["text"] != null) {
      obj["__value"] = Text(obj["text"]);
      return Text(obj["text"]);
    }
    if (obj["group"] != null) {
      obj["__value"] = Group(obj["group"]);
      return Group(obj["group"]);
    }
    if (obj["list"] != null) {
      obj["__value"] = List(obj["list"]);
      return List(obj["list"]);
    }
    return null;
  }
}

class _Data.$Text_value_groupKind_Impl_ extends hl.Class {
  var format: <none>;
  var deposits: <none>;
  var found_deposit: <none>;
  var position: <none>;
  var instance: <none>;
  var abandoned_base: <none>;
  var altitude_tag: <none>;
  var temperature_tag: <none>;
  var temperature_val: <none>;
  var pressure_tag: <none>;
  var level_control: <none>;
  var services: <none>;
  var docks: <none>;
  var ships_docked: <none>;
  var no_docks: <none>;
  var no_services: <none>;
  var laboratory: <none>;
  var study_materials_title: <none>;
  var studying_title: <none>;
  var study_complete: <none>;
  var study_rewards_title: <none>;
  var study_ready: <none>;
  var study_labels: <none>;
  var title: <none>;
  var desc: <none>;
  var full: <none>;
  var to_claim: <none>;
  var no_claim: <none>;
  var claim_xp: <none>;
  var category: <none>;
  var message: <none>;
  var confirm: <none>;
  var sent: <none>;
  var set_item: <none>;
  var set_patches: <none>;
  var item: <none>;
  var slots: <none>;
  var global: <none>;
  var music: <none>;
  var ambient: <none>;
  var sfx: <none>;
  var voice: <none>;
  var chat: <none>;
  var contract: <none>;
  var contract_fail: <none>;
  var memberjoined: <none>;
  var memberleft: <none>;
  var farm_cold: <none>;
  var farm_temperate: <none>;
  var farm_warm: <none>;
  var farm_hot: <none>;
  var farm_uv: <none>;
  var farm_natural: <none>;
  var farm_dark: <none>;
  var biotag_invasive: <none>;
  var biotag_reclusive: <none>;
  var biotag_putrescent: <none>;
  var end_title: <none>;
  var end_subtitle: <none>;
  var start_title: <none>;
  var start_text: <none>;
  var eu: <none>;
  var na: <none>;
  var as: <none>;
  var cn: <none>;
  var off: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Text_value_group_Impl_ extends hl.Class {

  dynamic function get_value(): other {
    // get@646
    return get(this.value);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$Text_value_list_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_text(): <none> {
    return this.text;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class $Constant_valHelper extends hl.Class {

  dynamic function get(): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["float"] != null) {
      obj["__value"] = Float(obj["float"]);
      return Float(obj["float"]);
    }
    if (obj["range"] != null) {
      obj["__value"] = Range(obj["range"]);
      return Range(obj["range"]);
    }
    if (obj["color"] != null) {
      obj["__value"] = Color(obj["color"]);
      return Color(obj["color"]);
    }
    if (obj["group"] != null) {
      obj["__value"] = Group(obj["group"]);
      return Group(obj["group"]);
    }
    if (obj["floats"] != null) {
      obj["__value"] = Floats(obj["floats"]);
      return Floats(obj["floats"]);
    }
    if (obj["curve"] != null) {
      obj["__value"] = Curve(obj["curve"]);
      return Curve(obj["curve"]);
    }
    if (obj["int"] != null) {
      obj["__value"] = Int(obj["int"]);
      return Int(obj["int"]);
    }
    if (obj["list"] != null) {
      obj["__value"] = List(obj["list"]);
      return List(obj["list"]);
    }
    if (obj["file"] != null) {
      obj["__value"] = File(obj["file"]);
      return File(obj["file"]);
    }
    if (obj["files"] != null) {
      obj["__value"] = Files(obj["files"]);
      return Files(obj["files"]);
    }
    if (obj["colors"] != null) {
      obj["__value"] = Colors(obj["colors"]);
      return Colors(obj["colors"]);
    }
    if (obj["ident"] != null) {
      obj["__value"] = Ident(obj["ident"]);
      return Ident(obj["ident"]);
    }
    if (obj["gradient"] != null) {
      obj["__value"] = Gradient(obj["gradient"]);
      return Gradient(obj["gradient"]);
    }
    if (obj["ints"] != null) {
      obj["__value"] = Ints(obj["ints"]);
      return Ints(obj["ints"]);
    }
    return null;
  }
}

class _Data.$Constant_val_range_Impl_ extends hl.Class {

  dynamic function get_min(): other {
    return this.min;
  }

  dynamic function get_max(): other {
    return this.max;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Constant_val_groupKind_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Constant_val_group_Impl_ extends hl.Class {

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_val(): other {
    // get@636
    return get(this.val);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Constant_val_floats_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_val(): Float {
    return this.val;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Constant_val_list_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_val(): other {
    // get@636
    return get(this.val);
  }
}

class _Data.$Constant_val_files_Impl_ extends hl.Class {

  dynamic function get_file(): <none> {
    return this.file;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Constant_val_colors_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_val(): Int {
    return this.val;
  }
}

class _Data.$Constant_val_ints_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_val(): Int {
    return this.val;
  }
}

class _Data.$FactionKind_Impl_ extends hl.Class {
  var Players: <none>;
  var TheCo: <none>;
  var SpacePirates: <none>;
  var IUOB: <none>;
  var Stellar: <none>;
  var Ninmah: <none>;
  var Eris: <none>;
  var Vox: <none>;
  var CoG: <none>;
  var Monster: <none>;
  var Republic: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Faction_Impl_ extends hl.Class {

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$Faction_props_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_logo(): other {
    return this.logo;
  }
}

class _Data.$RoamingKind_Impl_ extends hl.Class {
  var PiratePatrol: <none>;
  var DummyTargetPractice: <none>;
  var Critter: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Roaming_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_faction(): other {
    if (this.faction == null) {
      return null;
    }
    // resolve@551
    return $Data.faction.resolve(this.faction, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_factionId(): <none> {
    return this.faction;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$Roaming_attributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Roaming_props_Impl_ extends hl.Class {

  dynamic function get_shipGroup(): hl.types.ArrayObj {
    return this.shipGroup;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Roaming_props_shipGroup_Impl_ extends hl.Class {

  dynamic function get_model(): other {
    // resolve@551
    return $Data.shipModel.resolve(this.model, null, null);
  }

  dynamic function get_stanceId(): <none> {
    return this.stance;
  }

  dynamic function get_stance(): other {
    if (this.stance == null) {
      return null;
    }
    // resolve@551
    return $Data.skill.resolve(this.stance, null, null);
  }

  dynamic function get_reaction(): other {
    return this.reaction;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_modelId(): <none> {
    return this.model;
  }

  dynamic function get_count(): other {
    return this.count;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Roaming_props_shipGroup_reaction_Impl_ extends hl.Class {

  dynamic function get_min(): Float {
    return this.min;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_max(): Float {
    return this.max;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$ShipModelKind_Impl_ extends hl.Class {
  var EditorTemplate: <none>;
  var StartShip: <none>;
  var StartShip_PostTuto: <none>;
  var StartShipShield: <none>;
  var StartShipRadiator: <none>;
  var StartShipDamona: <none>;
  var TargetPractice: <none>;
  var TargetPractice_Headless: <none>;
  var TestShip: <none>;
  var Miner: <none>;
  var Pirate01: <none>;
  var Pirate_Mosquito_Laser: <none>;
  var Pirate_Mosquito_Gun: <none>;
  var Pirate_Mosquito_Missile: <none>;
  var TestWreckFull: <none>;
  var TestWreck1: <none>;
  var TestWreck2: <none>;
  var TestWreck3: <none>;
  var PEBlueShip: <none>;
  var BigMiner: <none>;
  var StartShip_Broken: <none>;
  var LuoRi_Medium: <none>;
  var LuoRi_Big: <none>;
  var LuoRi_Small: <none>;
  var Aegir_Big: <none>;
  var Aegir_Medium: <none>;
  var Aegir_Small: <none>;
  var Damona_Small: <none>;
  var Damona_Medium: <none>;
  var MK_Medium: <none>;
  var Small_A: <none>;
  var Small_B: <none>;
  var Small_C: <none>;
  var Medium_A: <none>;
  var Medium_B: <none>;
  var Engine_Fiesta: <none>;
  var Mako_QA: <none>;
  var Scrappy_Snake: <none>;
  var Scrappy_Samurai: <none>;
  var Scrappy_Trandscendance: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$ShipModel_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_startItems(): hl.types.ArrayObj {
    return this.startItems;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$ShipModel_props_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_blueprint(): <none> {
    return this.blueprint;
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function get_jitterMove(): other {
    return this.jitterMove;
  }
}

class _Data.$ShipModel_props_jitterMove_Impl_ extends hl.Class {

  dynamic function get_minDelay(): Float {
    return this.minDelay;
  }

  dynamic function get_maxDelay(): Float {
    return this.maxDelay;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_maxAngle(): Float {
    return this.maxAngle;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$ShipModel_attributes_Impl_ extends hl.Class {

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }
}

class _Data.$ShipModel_startItems_Impl_ extends hl.Class {

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_qty(): other {
    return this.qty;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }
}

class _Data.$SpaceObjectKind_Impl_ extends hl.Class {
  var Empty: <none>;
  var Station_Start: <none>;
  var Station_Threshold: <none>;
  var Station_Cairn: <none>;
  var Station_Justice: <none>;
  var Station_Horizon: <none>;
  var Station_Terminus: <none>;
  var Test_Pirates: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$SpaceObject_Impl_ extends hl.Class {

  dynamic function get_building(): other {
    // resolve@551
    return $Data.item.resolve(this.building, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_region(): other {
    return this.region;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_ownerId(): <none> {
    return this.owner;
  }

  dynamic function get_buildingId(): <none> {
    return this.building;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_owner(): other {
    // resolve@551
    return $Data.faction.resolve(this.owner, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$SpaceObject_region_Impl_ extends hl.Class {

  dynamic function get_patrolType(): other {
    return this.patrolType;
  }

  dynamic function get_roamings(): hl.types.ArrayObj {
    return this.roamings;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_orbitalRange(): other {
    return this.orbitalRange;
  }

  dynamic function get_range(): other {
    return this.range;
  }
}

class _Data.$SpaceObject_region_roamings_Impl_ extends hl.Class {

  dynamic function get_roamingId(): <none> {
    return this.roaming;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_count(): Int {
    return this.count;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_roaming(): other {
    if (this.roaming == null) {
      return null;
    }
    // resolve@551
    return $Data.roaming.resolve(this.roaming, null, null);
  }
}

class _Data.$SpaceObject_props_Impl_ extends hl.Class {

  dynamic function get_ftlPriceFactor(): other {
    return this.ftlPriceFactor;
  }

  dynamic function get_floors(): hl.types.ArrayObj {
    return this.floors;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_repairPriceFactor(): other {
    return this.repairPriceFactor;
  }

  dynamic function get_buyout(): hl.types.ArrayObj {
    return this.buyout;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$SpaceObject_props_floors_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_instance(): other {
    if (this.instance == null) {
      return null;
    }
    // resolve@551
    return $Data.instance.resolve(this.instance, null, null);
  }

  dynamic function get_instanceId(): <none> {
    return this.instance;
  }
}

class _Data.$SpaceObject_props_buyout_Impl_ extends hl.Class {

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_elementId(): <none> {
    return this.element;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }
}

class _Data.$SpaceObject_props_buyout_props_Impl_ extends hl.Class {

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function get_mission(): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  dynamic function get_requiredEventId(): <none> {
    return this.requiredEvent;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$SpaceObject_props_floors_props_Impl_ extends hl.Class {

  dynamic function get_forceHide(): other {
    return this.forceHide;
  }

  dynamic function get_showEventId(): <none> {
    return this.showEvent;
  }

  dynamic function get_mission(): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function get_hideEventId(): <none> {
    return this.hideEvent;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$InstanceGuid_Impl_ extends hl.Class {

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.instance.byId.get(kind).guid);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function getKind(): <none> {
    // get@809
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.instance.getUID(this);
  }
}

class _Data.$InstanceKind_Impl_ extends hl.Class {
  var TestInstance: <none>;
  var TestNarra: <none>;
  var TestDarkInstance: <none>;
  var ProspectingRelay: <none>;
  var AbandonedMine: <none>;
  var LabCameras: <none>;
  var LabMonsters: <none>;
  var DarkInstance: <none>;
  var DarkInstance2: <none>;
  var DarkInstance3: <none>;
  var DarkInstance4: <none>;
  var IntelligenceCenter5: <none>;
  var IntelligenceCenter6: <none>;
  var IntelligenceCenter7: <none>;
  var Warehouse5: <none>;
  var CorpoTrainingCenter: <none>;
  var IntelligenceCenter: <none>;
  var IntelligenceCenter2: <none>;
  var IntelligenceCenter3: <none>;
  var IntelligenceCenter4: <none>;
  var Warehouse: <none>;
  var Warehouse2: <none>;
  var Warehouse3: <none>;
  var IntroScene: <none>;
  var DockStart: <none>;
  var DockEmpty: <none>;
  var DockJustice: <none>;
  var DockThreshold: <none>;
  var DockTerminus: <none>;
  var DockHorizon: <none>;
  var DockCairn: <none>;
  var ShipYard: <none>;
  var Laboratory: <none>;
  var MiningBureau: <none>;
  var MarketplaceTerminus: <none>;
  var MarketplaceHorizon: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Instance_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_type(): Int {
    return this.type;
  }

  dynamic function get_status(): <none> {
    return this.status;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }
}

class _Data.$Instance_props_Impl_ extends hl.Class {

  dynamic function get_finishedInstance(): other {
    // resolve@551
    return $Data.instance.resolve(this.finishedInstance, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_autoMissionId(): <none> {
    return this.autoMission;
  }

  dynamic function get_finishedInstanceId(): <none> {
    return this.finishedInstance;
  }

  dynamic function get_musicThemeId(): <none> {
    return this.musicTheme;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_soundTheme(): other {
    return this.soundTheme;
  }

  dynamic function get_entrance(): <none> {
    return this.entrance;
  }

  dynamic function get_prefab(): <none> {
    return this.prefab;
  }

  dynamic function get_musicTheme(): other {
    // resolve@551
    return $Data.sound.resolve(this.musicTheme, null, null);
  }

  dynamic function get_ambiance(): <none> {
    return this.ambiance;
  }

  dynamic function get_autoMission(): other {
    // resolve@551
    return $Data.mission.resolve(this.autoMission, null, null);
  }
}

class _Data.$PlanetGenKind_Impl_ extends hl.Class {
  var DefaultGen: <none>;
  var HotGen: <none>;
  var ColdGen: <none>;
  var Mountain: <none>;
  var Desert: <none>;
  var Flat: <none>;
  var HighCanyon: <none>;
  var Noise0: <none>;
  var MaterialDesert: <none>;
  var MaterialMoon: <none>;
  var MaterialMoutain: <none>;
  var Props: <none>;
  var HotProps: <none>;
  var ColdProps: <none>;
  var Craters: <none>;
  var Moutains: <none>;
  var Positive_Canyons: <none>;
  var Canyon: <none>;
  var NegativeCrater: <none>;
  var None: <none>;
  var Water: <none>;
  var LowWater: <none>;
  var HighWater: <none>;
  var Default: <none>;
  var Fog: <none>;
  var DefaultGrass: <none>;
  var NoGrass: <none>;
  var FewGrass: <none>;
  var DenseGrass: <none>;
  var DefaultStar: <none>;
  var BlueStar: <none>;
  var RedStar: <none>;
  var PurpleStar: <none>;
  var NoClouds: <none>;
  var Clouds: <none>;
  var FewClouds: <none>;
  var DenseClouds: <none>;
  var NoParticles: <none>;
  var SnowParticles: <none>;
  var EmberParticles: <none>;
  var AsteroidParticles: <none>;
  var PlanetBlendShader_Default: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$PlanetGen_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_files(): hl.types.ArrayObj {
    return this.files;
  }
}

class _Data.$ElementKind_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Element_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_script(): <none> {
    return this.script;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_dialog(): hl.types.ArrayObj {
    return this.dialog;
  }
}

class _Data.$Element_dialogKind_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Element_dialog_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_text(): <none> {
    return this.text;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_choices(): hl.types.ArrayObj {
    return this.choices;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Element_props_Impl_ extends hl.Class {

  dynamic function get_content(): hl.types.ArrayObj {
    return this.content;
  }

  dynamic function get_lootId(): <none> {
    return this.loot;
  }

  dynamic function get_scriptItem(): other {
    // resolve@551
    return $Data.item.resolve(this.scriptItem, null, null);
  }

  dynamic function get_contractsDrawnPerLevel(): other {
    return this.contractsDrawnPerLevel;
  }

  dynamic function get_actionMaxDistance(): other {
    return this.actionMaxDistance;
  }

  dynamic function get_loot(): other {
    // resolve@551
    return $Data.loot.resolve(this.loot, null, null);
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_womanSoundLines(): <none> {
    return this.womanSoundLines;
  }

  dynamic function get_manSoundLines(): <none> {
    return this.manSoundLines;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_vars(): Dynamic {
    return this.vars;
  }

  dynamic function get_scriptItemId(): <none> {
    return this.scriptItem;
  }

  dynamic function get_holdType(): other {
    return this.holdType;
  }

  dynamic function get_scriptElementId(): <none> {
    return this.scriptElement;
  }

  dynamic function get_baseElementId(): <none> {
    return this.baseElement;
  }

  dynamic function get_actionId(): <none> {
    return this.action;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_classType(): <none> {
    return this.classType;
  }

  dynamic function get_actionError(): <none> {
    return this.actionError;
  }

  dynamic function get_actionDetails(): <none> {
    return this.actionDetails;
  }

  dynamic function get_hideCycleInfoInContractList(): other {
    return this.hideCycleInfoInContractList;
  }

  dynamic function get_npcNameTag(): <none> {
    return this.npcNameTag;
  }

  dynamic function get_action(): other {
    // resolve@551
    return $Data.icon.resolve(this.action, null, null);
  }

  dynamic function get_job(): <none> {
    return this.job;
  }

  dynamic function get_contractsDrawn(): hl.types.ArrayObj {
    return this.contractsDrawn;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Element_props_content_Impl_ extends hl.Class {

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): other {
    return this.value;
  }
}

class _Data.$Element_props_contractsDrawn_Impl_ extends hl.Class {

  dynamic function get_level(): Int {
    return this.level;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_count(): Int {
    return this.count;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Element_dialog_choices_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_targetId(): <none> {
    return this.target;
  }

  dynamic function get_verb(): other {
    if (this.verb == null) {
      return null;
    }
    // resolve@551
    return $Data.icon.resolve(this.verb, null, null);
  }

  dynamic function get_verbId(): <none> {
    return this.verb;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$Element_dialog_props_Impl_ extends hl.Class {

  dynamic function get_altTextId(): <none> {
    return this.altText;
  }

  dynamic function get_emote(): <none> {
    return this.emote;
  }

  dynamic function get_pose(): <none> {
    return this.pose;
  }

  dynamic function get_useChoicesId(): <none> {
    return this.useChoices;
  }

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_mission(): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  dynamic function get_face(): <none> {
    return this.face;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Element_dialog_choices_props_Impl_ extends hl.Class {

  dynamic function get_isHighlight(): other {
    return this.isHighlight;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_eventRepeat(): other {
    return this.eventRepeat;
  }

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function get_mission(): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  dynamic function get_cost(): hl.types.ArrayObj {
    return this.cost;
  }

  dynamic function get_eventId(): <none> {
    return this.event;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_subText(): <none> {
    return this.subText;
  }

  dynamic function get_gain(): hl.types.ArrayObj {
    return this.gain;
  }

  dynamic function get_isWarning(): other {
    return this.isWarning;
  }

  dynamic function get_specialAction(): other {
    return this.specialAction;
  }

  dynamic function get_isDanger(): other {
    return this.isDanger;
  }

  dynamic function get_confirmText(): <none> {
    return this.confirmText;
  }
}

class _Data.$Element_dialog_choices_props_cost_Impl_ extends hl.Class {

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_count(): other {
    return this.count;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }
}

class _Data.$Element_dialog_choices_props_gain_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_count(): other {
    return this.count;
  }
}

class _Data.$PlanetGen_props_Impl_ extends hl.Class {

  dynamic function get_poiIndicatorId(): <none> {
    return this.poiIndicator;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_maxScale(): other {
    return this.maxScale;
  }

  dynamic function get_blendShaderParams(): other {
    return this.blendShaderParams;
  }

  dynamic function get_notIf(): hl.types.ArrayObj {
    return this.notIf;
  }

  dynamic function get_onlyIf(): hl.types.ArrayObj {
    return this.onlyIf;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_minSize(): other {
    return this.minSize;
  }

  dynamic function get_applyToAll(): other {
    return this.applyToAll;
  }

  dynamic function get_maxSize(): other {
    return this.maxSize;
  }

  dynamic function get_proba(): other {
    return this.proba;
  }

  dynamic function get_minScale(): other {
    return this.minScale;
  }

  dynamic function get_offset(): other {
    return this.offset;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_poiIndicator(): other {
    // resolve@551
    return $Data.resource.resolve(this.poiIndicator, null, null);
  }
}

class _Data.$PlanetGen_props_attributes_Impl_ extends hl.Class {

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$PlanetGen_props_onlyIf_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_genId(): <none> {
    return this.gen;
  }

  dynamic function get_gen(): other {
    if (this.gen == null) {
      return null;
    }
    // resolve@551
    return $Data.planetGen.resolve(this.gen, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$PlanetGen_props_notIf_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_genId(): <none> {
    return this.gen;
  }

  dynamic function get_gen(): other {
    if (this.gen == null) {
      return null;
    }
    // resolve@551
    return $Data.planetGen.resolve(this.gen, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$PlanetGen_props_blendShaderParams_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_flatBlendNormalIntensity(): other {
    return this.flatBlendNormalIntensity;
  }

  dynamic function get_blendRange(): other {
    return this.blendRange;
  }

  dynamic function get_bendNormalRange(): other {
    return this.bendNormalRange;
  }

  dynamic function get_blendIntensity(): other {
    return this.blendIntensity;
  }

  dynamic function get_blendSmoothness(): other {
    return this.blendSmoothness;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_flatBlendNormalSmoothness(): other {
    return this.flatBlendNormalSmoothness;
  }
}

class _Data.$PlanetGen_files_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_file(): <none> {
    return this.file;
  }

  dynamic function get_kind(): Int {
    return this.kind;
  }

  dynamic function get_enable(): other {
    return this.enable;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$MiningBureau_Impl_ extends hl.Class {

  dynamic function get_resourceId(): <none> {
    return this.resource;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_index(): Int {
    return this.index;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_level(): Int {
    return this.level;
  }

  dynamic function get_resource(): other {
    if (this.resource == null) {
      return null;
    }
    // resolve@551
    return $Data.resource.resolve(this.resource, null, null);
  }
}

class _Data.$MiningBureau_props_Impl_ extends hl.Class {

  dynamic function get_checkInPOI(): other {
    return this.checkInPOI;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$SectorGuid_Impl_ extends hl.Class {

  dynamic function getKind(): <none> {
    // get@1022
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.sector.byId.get(kind).guid);
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.sector.getUID(this);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }
}

class _Data.$SectorKind_Impl_ extends hl.Class {
  var Sec_Tuto: <none>;
  var Sec_Threshold: <none>;
  var Sec_Terminus: <none>;
  var Sec_Cairn: <none>;
  var Sec_Landmark: <none>;
  var Sec_Moor: <none>;
  var Sec_Rim: <none>;
  var Sec_Strand: <none>;
  var Sec_Horizon: <none>;
  var Sec_Ebb: <none>;
  var Sec_Axon: <none>;
  var Sec_Idol: <none>;
  var Sec_Vestige: <none>;
  var Sec_Obst_Hubris1: <none>;
  var Sec_Obst_HubrisBig: <none>;
  var Sec_Obst_Hubris2: <none>;
  var Sec_Obst_Jester: <none>;
  var Sec_Justice: <none>;
  var Sec_Glimmer: <none>;
  var Sec_Obst_Riddle: <none>;
  var Sec_Obst_Blank: <none>;
  var Sec_Chimera: <none>;
  var Sec_Zenith: <none>;
  var Test: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Sector_Impl_ extends hl.Class {

  dynamic function get_generation(): other {
    return this.generation;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_content(): hl.types.ArrayObj {
    return this.content;
  }

  dynamic function get_resLevel(): Int {
    return this.resLevel;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }
}

class _Data.$Sector_props_Impl_ extends hl.Class {

  dynamic function get_enterMissionId(): <none> {
    return this.enterMission;
  }

  dynamic function get_maxLootLevel(): other {
    return this.maxLootLevel;
  }

  dynamic function get_outlineColor(): other {
    return this.outlineColor;
  }

  dynamic function get_resourceRegenTimeMultiplier(): other {
    return this.resourceRegenTimeMultiplier;
  }

  dynamic function get_enterMission(): other {
    // resolve@551
    return $Data.mission.resolve(this.enterMission, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_genLevel(): Int {
    return this.genLevel;
  }

  dynamic function get_lootMaterial(): hl.types.ArrayObj {
    return this.lootMaterial;
  }

  dynamic function get_requirements(): hl.types.ArrayObj {
    return this.requirements;
  }
}

class _Data.$Sector_generation_Impl_ extends hl.Class {

  dynamic function get_asteroidResGen(): hl.types.ArrayObj {
    return this.asteroidResGen;
  }

  dynamic function get_planetAttributes(): hl.types.ArrayObj {
    return this.planetAttributes;
  }

  dynamic function get_minSystem(): other {
    return this.minSystem;
  }

  dynamic function get_graviteResGen(): hl.types.ArrayObj {
    return this.graviteResGen;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_ftlLinkAttributes(): hl.types.ArrayObj {
    return this.ftlLinkAttributes;
  }

  dynamic function get_resGenExplorationProba(): other {
    return this.resGenExplorationProba;
  }

  dynamic function get_wreckResGen(): hl.types.ArrayObj {
    return this.wreckResGen;
  }

  dynamic function get_maxSystem(): other {
    return this.maxSystem;
  }

  dynamic function get_systemAttributes(): hl.types.ArrayObj {
    return this.systemAttributes;
  }

  dynamic function get_constants(): hl.types.ArrayObj {
    return this.constants;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_asteroidDensities(): hl.types.ArrayObj {
    return this.asteroidDensities;
  }

  dynamic function get_regularResGen(): hl.types.ArrayObj {
    return this.regularResGen;
  }
}

class _Data.$Sector_generation_constants_Impl_ extends hl.Class {

  dynamic function get_constant(): other {
    if (this.constant == null) {
      return null;
    }
    // resolve@551
    return $Data.constant.resolve(this.constant, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_constantId(): <none> {
    return this.constant;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Sector_generation_planetAttributes_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_weight(): Float {
    return this.weight;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }
}

class _Data.$Sector_generation_planetAttributes_props_Impl_ extends hl.Class {

  dynamic function get_forcedRegularResGen(): hl.types.ArrayObj {
    return this.forcedRegularResGen;
  }

  dynamic function get_forcedIfId(): <none> {
    return this.forcedIf;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_forcedIf(): other {
    // resolve@551
    return $Data.attribute.resolve(this.forcedIf, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Sector_generation_planetAttributes_props_forcedRegularResGen_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_resGen(): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }

  dynamic function get_resGenId(): <none> {
    return this.resGen;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Sector_generation_graviteResGen_Impl_ extends hl.Class {

  dynamic function get_resGenId(): <none> {
    return this.resGen;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_resGen(): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }
}

class _Data.$Sector_generation_wreckResGen_Impl_ extends hl.Class {

  dynamic function get_resGen(): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_resGenId(): <none> {
    return this.resGen;
  }
}

class _Data.$Sector_generation_regularResGen_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_resGen(): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }

  dynamic function get_resGenId(): <none> {
    return this.resGen;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Sector_generation_systemAttributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_weight(): Float {
    return this.weight;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }
}

class _Data.$Sector_generation_asteroidResGen_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_resGen(): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }

  dynamic function get_resGenId(): <none> {
    return this.resGen;
  }
}

class _Data.$Sector_generation_asteroidDensities_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_weight(): Float {
    return this.weight;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_density(): Float {
    return this.density;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Sector_generation_asteroidDensities_props_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_forcedRegularResGen(): hl.types.ArrayObj {
    return this.forcedRegularResGen;
  }
}

class _Data.$Sector_generation_asteroidDensities_props_forcedRegularResGen_Impl_ extends hl.Class {

  dynamic function get_resGenId(): <none> {
    return this.resGen;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_resGen(): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Sector_generation_ftlLinkAttributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_weight(): Float {
    return this.weight;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }
}

class _Data.$Sector_content_Impl_ extends hl.Class {

  dynamic function get_system(): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  dynamic function get_instance(): other {
    // resolve@551
    return $Data.instance.resolve(this.instance, null, null);
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_planetId(): <none> {
    return this.planet;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_planet(): other {
    // resolve@551
    return $Data.planet.resolve(this.planet, null, null);
  }

  dynamic function get_object(): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.object, null, null);
  }

  dynamic function get_instanceId(): <none> {
    return this.instance;
  }

  dynamic function get_objectId(): <none> {
    return this.object;
  }

  dynamic function get_systemId(): <none> {
    return this.system;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Sector_content_props_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }
}

class _Data.$Sector_props_requirements_Impl_ extends hl.Class {

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_level(): Int {
    return this.level;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Sector_props_lootMaterial_Impl_ extends hl.Class {

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }
}

class _Data.$Icon_props_Impl_ extends hl.Class {

  dynamic function get_shortcut(): other {
    // resolve@551
    return $Data.input.resolve(this.shortcut, null, null);
  }

  dynamic function get_confirmText(): <none> {
    return this.confirmText;
  }

  dynamic function get_cursor(): other {
    return this.cursor;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_shortcutId(): <none> {
    return this.shortcut;
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Icon_props_cursor_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_offsetY(): Int {
    return this.offsetY;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_offsetX(): Int {
    return this.offsetX;
  }
}

class _Data.$SystemKind_Impl_ extends hl.Class {
  var Sys_Start: <none>;
  var Sys_Test: <none>;
  var Sys_Test2: <none>;
  var Sys_ThresholdStation: <none>;
  var Sys_CairnStation: <none>;
  var Sys_TerminusStation: <none>;
  var Sys_HorizonStation: <none>;
  var Sys_JusticeStation: <none>;
  var Sys_RimSecretSystem: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$System_Impl_ extends hl.Class {

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_genProps(): other {
    return this.genProps;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }
}

class _Data.$System_props_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_star(): other {
    // resolve@551
    return $Data.planetGen.resolve(this.star, null, null);
  }

  dynamic function get_layout(): <none> {
    return this.layout;
  }

  dynamic function get_starId(): <none> {
    return this.star;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_starSize(): other {
    return this.starSize;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$System_props_attributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function get_target(): other {
    // resolve@551
    return $Data.system.resolve(this.target, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_targetId(): <none> {
    return this.target;
  }
}

class _Data.$System_genProps_Impl_ extends hl.Class {

  dynamic function get_seed(): other {
    return this.seed;
  }

  dynamic function get_distance(): other {
    return this.distance;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$PlanetKind_Impl_ extends hl.Class {
  var Start1: <none>;
  var Start2: <none>;
  var P_Cairn_RadioactiveSpaceWheat: <none>;
  var P_Rim_Secret: <none>;
  var P_Test_DesertSpiral: <none>;
  var P_Test_BasicDesert: <none>;
  var P_Test_FunkyMoon: <none>;
  var P_Test_AsteroidField: <none>;
  var P_Test_Cold: <none>;
  var P_Test_Hot: <none>;
  var P_Test_Water: <none>;
  var P_Test_WaterHigh: <none>;
  var P_Test_WaterHigh2: <none>;
  var P_Test_WaterLow: <none>;
  var P_Test_ShipWreck: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Planet_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_resources(): hl.types.ArrayObj {
    return this.resources;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$ResGenKind_Impl_ extends hl.Class {
  var GraviteCommon: <none>;
  var GraviteLight: <none>;
  var GraviteDark: <none>;
  var GraviteFragmentsCommon: <none>;
  var GraviteFragmentsGroup: <none>;
  var Gravite_SecretPlanet: <none>;
  var GraviteFragmentsLight: <none>;
  var GraviteFragmentsDark: <none>;
  var GraviteMix: <none>;
  var AntiGravite: <none>;
  var ShelledGravite: <none>;
  var FakeGravite: <none>;
  var ShipWreck_Small_0: <none>;
  var ShipWreck_Big_0: <none>;
  var ShipWreck_Small_1: <none>;
  var ShipWreck_Big_1: <none>;
  var ShipWreck_Small_2: <none>;
  var ShipWreck_Big_2: <none>;
  var IronCopper1: <none>;
  var IronCopper1_NoDeposit: <none>;
  var IronCarbon1: <none>;
  var IronCarbon1_NoDeposit: <none>;
  var AluCopper1: <none>;
  var AluCopper1_NoDeposit: <none>;
  var Iron3: <none>;
  var Copper1: <none>;
  var Copper1_NoDeposit: <none>;
  var Carbon1: <none>;
  var QuartzPlanet: <none>;
  var GraphitePlanet: <none>;
  var AquamarinePlanet: <none>;
  var IronTitanium1: <none>;
  var IronTitanium1_NoDeposit: <none>;
  var AluTitanium1: <none>;
  var AluTitanium1_NoDeposit: <none>;
  var Elmerium3: <none>;
  var Cold2_PlatinumCopper: <none>;
  var Cold2_PlatinumCopper_NoBrine: <none>;
  var Cold2_PlatinumCopper_NoDeposit: <none>;
  var Hot1_TungstenIronCarbon: <none>;
  var Hot1_TungstenIronCarbon_NoBrine: <none>;
  var Hot2_TungstenIronCarbon: <none>;
  var Hot2_TungstenIronCarbon_NoBrine: <none>;
  var Hot2_TungstenIronCarbon_NoTungstenDeposit: <none>;
  var Hot1_TungstenIronMercury: <none>;
  var Hot1_TungstenIronMercury_NoDeposit: <none>;
  var Hot2_TungstenIronMercury: <none>;
  var Hot2_TungstenIronMercury_NoDeposit: <none>;
  var SiliciumCarbon1: <none>;
  var SiliciumCarbon_NoDeposit: <none>;
  var CopperSulfur1: <none>;
  var CarbonSulfur1: <none>;
  var CarbonSulfur1_NoDeposit: <none>;
  var IronSulfur1: <none>;
  var IronSulfur1_NoDeposit: <none>;
  var UW1_Zircon: <none>;
  var UW1_AluZircon: <none>;
  var UW2_DiamondTungstenAluZircon: <none>;
  var UW2_DiamondTungstenZircon_NoAlu: <none>;
  var Glimmer_Vanadium_Carbon: <none>;
  var Glimmer_Vanadium_Sulfur: <none>;
  var Glimmer_Vanadium_Brine: <none>;
  var Justice_Vanadium: <none>;
  var Justice_Vanadium_Sulfur: <none>;
  var Threshold_Iron: <none>;
  var Threshold_Copper: <none>;
  var Threshold_Carbon: <none>;
  var Threshold_Silicium: <none>;
  var Cairn_Copper: <none>;
  var Cairn_IronCarbon: <none>;
  var Terminus_CopperSulfur: <none>;
  var Terminus_Silicium: <none>;
  var Terminus_AluCopper: <none>;
  var Landmark_AluCarbon: <none>;
  var Moor_IronAlu: <none>;
  var Moor_CopperCarbon: <none>;
  var Rim_ClayWater: <none>;
  var Rim_Mercury: <none>;
  var Idol_Hot1_Rockwood_Co: <none>;
  var Start1: <none>;
  var Start2: <none>;
  var Start2Gravite: <none>;
  var CairnSpaceWheatPlanet: <none>;
  var RimSecretPlanet: <none>;
  var TestBaseResources: <none>;
  var TestGeysers: <none>;
  var TestShipWrecks: <none>;
  var AsteroidTest: <none>;
  var AsteroidDefault: <none>;
  var AsteroidCarbon: <none>;
  var AsteroidIron: <none>;
  var AsteroidIronTitane: <none>;
  var AsteroidSilicate: <none>;
  var Asteroid2PlatineIron: <none>;
  var Asteroid2PlatineIronTitane: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$ResGen_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_resources(): hl.types.ArrayObj {
    return this.resources;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$ResGroupGuid_Impl_ extends hl.Class {

  dynamic function getKind(): <none> {
    // get@1204
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.resGroup.byId.get(kind).guid);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.resGroup.getUID(this);
  }
}

class _Data.$ResGroupKind_Impl_ extends hl.Class {
  var GGravite_1: <none>;
  var GGravite: <none>;
  var GAntiGravite: <none>;
  var GMiniGravite_3: <none>;
  var GMiniGravite_1: <none>;
  var GMiniGravite_ShelledGravite: <none>;
  var GAntiGravite_1: <none>;
  var GShelledGravite: <none>;
  var GShelledGravite_1: <none>;
  var GFakeGravite: <none>;
  var GFakeGravite_1: <none>;
  var GAluClusterEmerald: <none>;
  var GTuto_SolarAlpha1: <none>;
  var GTuto_SolarAlpha2_Iron: <none>;
  var GTuto_SolarAlpha2_Copper: <none>;
  var GIron_Small_Lvl1_Var1: <none>;
  var GIron_Small_Lvl1_Var2: <none>;
  var GIron_Small_Lvl1_Var3: <none>;
  var GIron_Large_Lvl1: <none>;
  var GWolframite_Small_Lvl3_Var1: <none>;
  var GWolframite_Small_Lvl3_Var2: <none>;
  var GWolframite_Small_Lvl3_Var3: <none>;
  var GTitanium_Small_Lvl2_Var1: <none>;
  var GTitanium_Small_Lvl2_Var2: <none>;
  var GTitanium_Small_Lvl2_Var3: <none>;
  var GAugurite_Small_Lvl2_Var1: <none>;
  var GAugurite_Small_Lvl2_Var2: <none>;
  var GMagnetite_Small_Lvl2_Var1: <none>;
  var GMagnetite_Small_Lvl2_Var2_withTitane: <none>;
  var GCopper_Small_Lvl1_Var1: <none>;
  var GCopper_Small_Lvl1_Var2: <none>;
  var GCopper_Small_Lvl1_Var3: <none>;
  var GCopper_Large_Lvl1: <none>;
  var GPlatinum_Cooperite_Lvl3: <none>;
  var GChalcopyrite_Small_Lvl1_Var1: <none>;
  var GChalcopyrite_Small_Lvl1_Var2: <none>;
  var GChalcocite_Small_Lvl1: <none>;
  var GChalcopyrite_Small_Lvl1_Var3: <none>;
  var GSulfur_Small_Lvl3_Var1: <none>;
  var GSulfur_Small_Lvl3_Var2: <none>;
  var GSulfur_Small_Lvl3_Var3: <none>;
  var GQuartz_Small_Lvl1: <none>;
  var GVanadium_Small_Lvl1: <none>;
  var GPyrite_Small_Lvl1: <none>;
  var GCinnabar_Small_Lvl1: <none>;
  var GDiamond_Cluster: <none>;
  var GDiamond_Small_Lvl3: <none>;
  var GQuartz_Small_Lvl2_Var1: <none>;
  var GQuartz_Small_Lvl2_Var2: <none>;
  var GQuartz_Small_Lvl2_Var3: <none>;
  var GQuartz_Small_Lvl2_Var4: <none>;
  var GZircon_Small_Lvl2: <none>;
  var GAquamarine_Small_Lvl2: <none>;
  var GGraphite_Small_Lvl2: <none>;
  var GEmeraldAquamarine_Small_Lvl2: <none>;
  var GCoal_Small_Lvl1: <none>;
  var GCoal_Big_Lvl2: <none>;
  var GSiderite_Small_Lvl1_VarI: <none>;
  var GSiderite_Small_Lvl1_VarC: <none>;
  var GBauxite_Small_Iron_Lvl1_Var1: <none>;
  var GBauxite_Small_Iron_Lvl1_Var2: <none>;
  var GBauxite_Small_Iron_Lvl1_Var3: <none>;
  var GBauxite_Small_Silice_Lvl1_Var1: <none>;
  var GBauxite_Small_Silice_Lvl1_Var2: <none>;
  var GBauxite_Small_Silice_Lvl1_Var3: <none>;
  var GFeldspate_Small_Lvl1_VarS: <none>;
  var GFeldspate_Small_Lvl1_Var2: <none>;
  var GSandstone_Small_Lvl1: <none>;
  var GSandstone_Small_Lvl2_Quartz: <none>;
  var GSandstone_Small_Lvl2_Chalcedony: <none>;
  var GAquamarine_Small_Lvl1: <none>;
  var GGraphite_Small_Lvl1: <none>;
  var GAzurite_Small_Lvl1: <none>;
  var GTenorite_Small_Lvl2_VarA: <none>;
  var GTenorite_Small_Lvl2_VarM: <none>;
  var GTurquoise_Small_Lvl1: <none>;
  var GUraninite_Small_Lvl1: <none>;
  var GElmerite_Small_Night: <none>;
  var GElmerite_Big_Night: <none>;
  var GElmerite_Small_Day: <none>;
  var GPatronite_Small_Lvl1_Sulfur: <none>;
  var GPatronite_Small_Lvl1_Carbon: <none>;
  var GPatronite_Small_Lvl1_Quartz: <none>;
  var GUWAlu_Small_Lvl2: <none>;
  var GUWTungsten_Small_Lvl2: <none>;
  var GAstTitanite_Small_Lvl1: <none>;
  var GAstCarbon_Small_Lvl1: <none>;
  var GAstGraphite_Small_Lvl2: <none>;
  var GAstQuartz_Small_Lvl2: <none>;
  var GAstPlatinomagnetite_Small_Lvl2: <none>;
  var GBasalt_Small_Lvl1: <none>;
  var GClay_Small_Lvl1: <none>;
  var GChalcedony_Small_Lvl1: <none>;
  var GAstIronShell_Small_Lvl1: <none>;
  var GWaterGeyser_Single: <none>;
  var GWaterGeyser_Large_Lvl1: <none>;
  var PGWaterGeyser_Large_Lvl1: <none>;
  var GBrineGeyser_Large_Lvl1: <none>;
  var PGBrineGeyser_Large_Lvl1: <none>;
  var GRadonGeyser_Single: <none>;
  var GChalcociteGeyser_Large_Lvl1: <none>;
  var PGChalcociteGeyser_Large_Lvl1: <none>;
  var GChalcopyriteGeyser_Large_Lvl1: <none>;
  var PGChalcopyriteGeyser_Large_Lvl1: <none>;
  var Override_GChalcopyriteGeyser_Large_Lvl1: <none>;
  var GSulfurGeyser_Large_Lvl2: <none>;
  var PGSulfurGeyser_Large_Lvl2: <none>;
  var GMercuryGeyser_Large_Lvl3: <none>;
  var PGMercuryGeyser_Large_Lvl3: <none>;
  var GD_0_IronOre: <none>;
  var GD_0_CopperOre: <none>;
  var GD_1_Sandstone: <none>;
  var GD_1_IronOre_CopperOre: <none>;
  var GD_1_AluOre_CopperOre: <none>;
  var GD_1_Sulfur_Coal: <none>;
  var GD_1_IronOre_Coal: <none>;
  var GD_1_Sandstone_IronOre: <none>;
  var GD_1_Sandstone_CopperOre: <none>;
  var GD_1_Sandstone_Coal: <none>;
  var GD_1_IronNugget: <none>;
  var GD_1_CopperNugget: <none>;
  var GD_1_AluNugget: <none>;
  var GD_1_Coal: <none>;
  var GD_2_Pyrite: <none>;
  var GD_2_TitaniumOre: <none>;
  var GD_2_TitaniumOre_Iron: <none>;
  var GD_2_TitaniumOre_Alu: <none>;
  var GD_2_VanadiumOre_Vitriol: <none>;
  var GD_2_VanadiumOre_Water: <none>;
  var GD_2_Vitriol_Carbon: <none>;
  var GD_2_VanadiumOre_Carbon: <none>;
  var GD_3_PlatinumOre_Iron: <none>;
  var GD_3_PlatinumOre_Copper: <none>;
  var GD_3_PlatinumOre_Titanium: <none>;
  var GD_3_PlatinumOre_Water: <none>;
  var GD_3_TungstenOre_Iron: <none>;
  var GD_3_TungstenOre_Carbon: <none>;
  var GD_3_TungstenOre_Water: <none>;
  var GD_3_IronTitaniumCarbon: <none>;
  var GD_2_CarbonBrineWater: <none>;
  var GD_2_BrineWater: <none>;
  var GD_2_Vitriol: <none>;
  var GBio_SpaceWheat: <none>;
  var SpaceWheatRootGroup: <none>;
  var SpaceWheatDecoOverride: <none>;
  var GBio_Rockwood: <none>;
  var RockwoodDecoOverride: <none>;
  var GShipWreck_Big_lvl0: <none>;
  var GShipWreck_Small_lvl0: <none>;
  var GShipWreck_Big_lvl1: <none>;
  var GShipWreck_Small_lvl1: <none>;
  var GShipWreck_Big_lvl2: <none>;
  var GShipWreck_Small_lvl2: <none>;
  var ShipWreck_JunkGroup_lvl0: <none>;
  var ShipWreck_DismantledJunkGroup_lvl0: <none>;
  var ShipWreck_DismantledJunkGroup_lvl0_Small: <none>;
  var ShipWreck_DismantledJunkGroup_lvl1: <none>;
  var ShipWreck_DismantledJunkGroup_lvl1_Small: <none>;
  var ShipWreck_DismantledJunkGroup_lvl2: <none>;
  var ShipWreck_DismantledJunkGroup_lvl2_Small: <none>;
  var ShipWreck_JunkGroup_lvl0_BlackBox: <none>;
  var ShipWreck_JunkGroup_lvl1: <none>;
  var ShipWreck_JunkGroup_lvl1_BlackBox: <none>;
  var ShipWreck_JunkGroup_lvl2: <none>;
  var ShipWreck_JunkGroup_lvl2_BlackBox: <none>;
  var ShipWreck_BasicLoot_lvl0: <none>;
  var ShipWreck_BasicLoot_lvl1: <none>;
  var ShipWreck_BasicLoot_lvl2: <none>;
  var ShipWreck_RareLoot_lvl0: <none>;
  var ShipWreck_RareLoot_lvl1: <none>;
  var ShipWreck_RareLoot_lvl2: <none>;
  var DebugResourceGroup: <none>;
  var DebugWingGroup: <none>;
  var GTestBaseResources: <none>;
  var GTestAllNodes: <none>;
  var GTestShipWreck: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$ResGroup_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_generation(): other {
    // get@1213
    return get(this.generation);
  }
}

class $ResGroup_generationHelper extends hl.Class {

  dynamic function get(): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["groups"] != null) {
      obj["__value"] = Groups(obj["groups"]);
      return Groups(obj["groups"]);
    }
    if (obj["overrides"] != null) {
      obj["__value"] = Overrides(obj["overrides"]);
      return Overrides(obj["overrides"]);
    }
    return null;
  }
}

class _Data.$ResGroup_generation_groups_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_gen(): other {
    // get@1221
    return get(this.gen);
  }

  dynamic function get_min(): Int {
    return this.min;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_max(): Int {
    return this.max;
  }
}

class $ResGroup_generation_groups_genHelper extends hl.Class {

  dynamic function get(): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["res"] != null) {
      // resolve@551
      obj["__value"] = Res($Data.resource.resolve(obj["res"], null, null));
      return Res($Data.resource.resolve(obj["res"], null, null));
    }
    if (obj["group"] != null) {
      // resolve@551
      obj["__value"] = Group($Data.resGroup.resolve(obj["group"], null, null));
      return Group($Data.resGroup.resolve(obj["group"], null, null));
    }
    return null;
  }
}

class _Data.$ResGroup_generation_overrides_Impl_ extends hl.Class {

  dynamic function get_gen(): other {
    // get@1229
    return get(this.gen);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_weight(): Float {
    return this.weight;
  }
}

class $ResGroup_generation_overrides_genHelper extends hl.Class {

  dynamic function get(): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["res"] != null) {
      // resolve@551
      obj["__value"] = Res($Data.resource.resolve(obj["res"], null, null));
      return Res($Data.resource.resolve(obj["res"], null, null));
    }
    if (obj["group"] != null) {
      // resolve@551
      obj["__value"] = Group($Data.resGroup.resolve(obj["group"], null, null));
      return Group($Data.resGroup.resolve(obj["group"], null, null));
    }
    return null;
  }
}

class _Data.$ResGroup_props_Impl_ extends hl.Class {

  dynamic function get_explodingChance(): other {
    return this.explodingChance;
  }

  dynamic function get_flatTerrain(): other {
    return this.flatTerrain;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_groupDensity(): other {
    return this.groupDensity;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_size(): other {
    return this.size;
  }
}

class _Data.$ResGen_resources_Impl_ extends hl.Class {

  dynamic function get_resId(): <none> {
    return this.res;
  }

  dynamic function get_res(): other {
    if (this.res == null) {
      return null;
    }
    // resolve@551
    return $Data.resGroup.resolve(this.res, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_weight(): Float {
    return this.weight;
  }

  dynamic function get_density(): other {
    return this.density;
  }
}

class _Data.$ResGen_resources_props_Impl_ extends hl.Class {

  dynamic function get_lightMax(): other {
    return this.lightMax;
  }

  dynamic function get_forceIf(): other {
    // resolve@551
    return $Data.resGroup.resolve(this.forceIf, null, null);
  }

  dynamic function get_forceIfId(): <none> {
    return this.forceIf;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_poiIndex(): other {
    return this.poiIndex;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_altitudeMax(): other {
    return this.altitudeMax;
  }

  dynamic function get_lightMin(): other {
    return this.lightMin;
  }

  dynamic function get_altitudeMin(): other {
    return this.altitudeMin;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$ResGen_props_Impl_ extends hl.Class {

  dynamic function get_minPoiCount(): other {
    return this.minPoiCount;
  }

  dynamic function get_requireAttributeId(): <none> {
    return this.requireAttribute;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_maxSectorLevel(): other {
    return this.maxSectorLevel;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_requireAttribute(): other {
    // resolve@551
    return $Data.attribute.resolve(this.requireAttribute, null, null);
  }

  dynamic function get_minSectorLevel(): other {
    return this.minSectorLevel;
  }
}

class _Data.$ResourceGuid_Impl_ extends hl.Class {

  dynamic function getKind(): <none> {
    // get@1271
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.resource.byId.get(kind).guid);
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.resource.getUID(this);
  }
}

class _Data.$ResourceKind_Impl_ extends hl.Class {
  var Unknown: <none>;
  var Unidentified: <none>;
  var UnidentifiedDeposit: <none>;
  var BalisePOI: <none>;
  var BalisePOI1: <none>;
  var BalisePOI2: <none>;
  var BalisePOI3: <none>;
  var BackgroundPOIAny: <none>;
  var BackgroundPOI1: <none>;
  var BackgroundPOI2: <none>;
  var BackgroundPOI3: <none>;
  var BackgroundPOI4: <none>;
  var BackgroundPOI5: <none>;
  var ColorPOI1: <none>;
  var ColorPOI2: <none>;
  var ColorPOI3: <none>;
  var ColorPOI4: <none>;
  var ColorPOI5: <none>;
  var BaliseInstance: <none>;
  var BaliseBeacon: <none>;
  var RadarConfig: <none>;
  var Gravite: <none>;
  var GraviteAfar: <none>;
  var MiniGravite: <none>;
  var MiniGravite_ShelledGravite: <none>;
  var AntiGravite: <none>;
  var ShelledGravite: <none>;
  var ShelledGravite_Encyclopedia: <none>;
  var FakeGravite: <none>;
  var IronCluster_IronStone: <none>;
  var IronCluster_NickelIron: <none>;
  var IronCluster_NickelIron_Big: <none>;
  var IronCluster_Specularite: <none>;
  var IronCluster_Magnetite: <none>;
  var IronCluster_Magnetite_Big: <none>;
  var CopperCluster_CopperStone: <none>;
  var CopperCluster_NativeCopper: <none>;
  var CopperCluster_NativeCopper_Big: <none>;
  var CopperCluster_Chalcocite: <none>;
  var CopperCluster_Tenorite: <none>;
  var CopperCluster_Azurite: <none>;
  var CopperCluster_Malachite: <none>;
  var ZirconiumCluster_Zircon: <none>;
  var CarbonCluster_Coal: <none>;
  var CarbonCluster_Coal_Big: <none>;
  var CarbonCluster_Vitrous: <none>;
  var CarbonCluster_Vitrous_Big: <none>;
  var GraphiteCluster: <none>;
  var DiamondCluster: <none>;
  var Silicate_Sandstone: <none>;
  var Quartz_Grey: <none>;
  var Quartz_White: <none>;
  var Quartz_Red: <none>;
  var AluCluster_WhiteFeldspar: <none>;
  var AluCluster_UnderwaterNative: <none>;
  var AluCluster_TurquoiseStone: <none>;
  var AluCluster_Turquoise: <none>;
  var AluCluster_Aquamarine: <none>;
  var AluCluster_Emerald: <none>;
  var VanadiumCluster_Vanadinite: <none>;
  var VanadiumCluster_Patronite: <none>;
  var UraniumVanadiumCluster_Carnotite: <none>;
  var TitaneCluster_Titanite: <none>;
  var TitaneCluster_Titanite_Big: <none>;
  var PlatinumCluster_Platinomagnetite: <none>;
  var PlatinumCluster_Platinomagnetite_Big: <none>;
  var PlatinumCluster_Cooperite: <none>;
  var PlatinumCluster_Cooperite_Big: <none>;
  var UraniumCluster_Uraninite: <none>;
  var UraniumCluster_Uraninite_Big: <none>;
  var ElmeriumCluster_Elmerite_Night: <none>;
  var ElmeriumCluster_Elmerite_Night_Big: <none>;
  var ElmeriumCluster_Elmerite_Day: <none>;
  var ElmeriumCluster_Elmerite_Day_Big: <none>;
  var IronCarbonCluster_Siderite: <none>;
  var CopperIronCluster_Chalcopyrite: <none>;
  var Sulfur_Stone: <none>;
  var IronTitaneCluster_Titanomagnetite: <none>;
  var IronTitaneCluster_Titanomagnetite_Big: <none>;
  var AluTitaneCluster_Augurite: <none>;
  var AluTitaneCluster_Augurite_Big: <none>;
  var AluIronCluster_Bauxite: <none>;
  var AluIronCluster_Bauxite_Big: <none>;
  var IronTungstenCluster_Wolframite: <none>;
  var IronTungstenCluster_Wolframite_Big: <none>;
  var Cinnabar: <none>;
  var Pyrite: <none>;
  var TungstenCluster_UnderwaterNative: <none>;
  var IronDeposit: <none>;
  var IronNuggetDeposit: <none>;
  var CoalDeposit: <none>;
  var SulfurDeposit: <none>;
  var SandstoneDeposit: <none>;
  var CopperDeposit: <none>;
  var CopperNuggetDeposit: <none>;
  var TitaniumDeposit: <none>;
  var VanadiumDeposit: <none>;
  var PyriteDeposit: <none>;
  var AluDeposit: <none>;
  var AluNuggetDeposit: <none>;
  var PlatinumDeposit: <none>;
  var PlatNuggetDeposit: <none>;
  var TungstenDeposit: <none>;
  var WaterDeposit: <none>;
  var VitriolDeposit: <none>;
  var MercuryDeposit: <none>;
  var BasaltShell: <none>;
  var ClayShell: <none>;
  var ChalcedonyShell: <none>;
  var IronAsteroidShell: <none>;
  var BasaltShell_Big: <none>;
  var GranitShell: <none>;
  var BlueGranitShell: <none>;
  var IceShell: <none>;
  var ObsidianShell: <none>;
  var OpalShell: <none>;
  var VolcanicShell: <none>;
  var PumiceShell: <none>;
  var ScoriaShell: <none>;
  var GabbroShell: <none>;
  var ChondriteShell: <none>;
  var SpaceWheatCore: <none>;
  var SpaceWheatDeco_A: <none>;
  var SpaceWheatDeco_B: <none>;
  var SpaceWheatRoot: <none>;
  var RockwoodCore: <none>;
  var RockwoodDeco_A: <none>;
  var RockwoodDeco_B: <none>;
  var RockwoodRoot: <none>;
  var ShipWreck_Core: <none>;
  var ShipWreck_Encyclopedia: <none>;
  var ShipWreck_Lvl0: <none>;
  var ShipWreck_Lvl1: <none>;
  var ShipWreck_Lvl2: <none>;
  var ShipWreck_BigPiece1_lvl0: <none>;
  var ShipWreck_BigPiece2_lvl0: <none>;
  var ShipWreck_SmallPiece1: <none>;
  var ShipWreck_SmallPiece2: <none>;
  var ShipWreck_BigPiece1_lvl1: <none>;
  var ShipWreck_BigPiece2_lvl1: <none>;
  var ShipWreck_BigPiece1_lvl2: <none>;
  var ShipWreck_BigPiece2_lvl2: <none>;
  var ShipWreck_LootChestRare_lvl0: <none>;
  var ShipWreck_LootChestRare_lvl1: <none>;
  var ShipWreck_LootChestRare_lvl2: <none>;
  var ShipWreck_BlackBox: <none>;
  var ShipWreck_SteelScraps: <none>;
  var ShipWreck_SteelHullScraps: <none>;
  var ShipWreck_SystemScraps: <none>;
  var ShipWreck_SteelBeam: <none>;
  var ShipWreck_TitaniumBeam: <none>;
  var ShipWreck_IronSheet: <none>;
  var ShipWreck_Plate1: <none>;
  var ShipWreck_CopperTube: <none>;
  var ShipWreck_ZirconiumTube: <none>;
  var ShipWreck_Wire: <none>;
  var ShipWreck_Coil: <none>;
  var ShipWreck_Motor: <none>;
  var ShipWreck_SolarCell: <none>;
  var ShipWreck_Microchip: <none>;
  var ShipWreck_Deco_01: <none>;
  var ShipWreck_Deco_04: <none>;
  var ShipWreck_Deco_05: <none>;
  var ShipWreck_Wing_01: <none>;
  var ShipWreck_Wing_02: <none>;
  var ShipWreck_Wing_04: <none>;
  var Geyser_Deco: <none>;
  var WaterGeyser_Decal: <none>;
  var WaterGeyser: <none>;
  var BrineGeyser_Decal: <none>;
  var BrineGeyser: <none>;
  var VitriolGeyser_Decal: <none>;
  var VitriolGeyser: <none>;
  var MercuryGeyser_Decal: <none>;
  var MercuryGeyser: <none>;
  var HeliumGeyser: <none>;
  var RadonGeyser: <none>;
  var DebugShipWreck: <none>;
  var DRes1: <none>;
  var DRes2: <none>;
  var DRes3: <none>;
  var DRes4: <none>;
  var DRes5: <none>;
  var DRes6: <none>;
  var DRes7: <none>;
  var DRes8: <none>;
  var DRes9: <none>;
  var DRes10: <none>;
  var DRes11: <none>;
  var DRes12: <none>;
  var DRes13: <none>;
  var DRes14: <none>;
  var DRes15: <none>;
  var DRes16: <none>;
  var DRes17: <none>;
  var DRes18: <none>;
  var DRes19: <none>;
  var DRes20: <none>;
  var DRes21: <none>;
  var DRes22: <none>;
  var DRes23: <none>;
  var DRes24: <none>;
  var DRes25: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Resource_Impl_ extends hl.Class {

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function get_items(): hl.types.ArrayObj {
    return this.items;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_timeFactor(): other {
    return this.timeFactor;
  }

  dynamic function get_color(): other {
    return this.color;
  }

  dynamic function get_type(): Int {
    return this.type;
  }

  dynamic function get_generation(): other {
    return this.generation;
  }

  dynamic function get_tier(): other {
    return this.tier;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_visuals(): other {
    return this.visuals;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_bgIcon(): other {
    return this.bgIcon;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }
}

class _Data.$Resource_generation_Impl_ extends hl.Class {

  dynamic function get_secondaryMax(): other {
    return this.secondaryMax;
  }

  dynamic function get_amounts(): hl.types.ArrayObj {
    return this.amounts;
  }

  dynamic function get_flatTerrain(): other {
    return this.flatTerrain;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_size(): other {
    return this.size;
  }

  dynamic function get_secondaryProba(): other {
    return this.secondaryProba;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Resource_items_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_loot(): other {
    // resolve@551
    return $Data.loot.resolve(this.loot, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_qtyMin(): other {
    return this.qtyMin;
  }

  dynamic function get_lootId(): <none> {
    return this.loot;
  }

  dynamic function get_kind(): Int {
    return this.kind;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_proba(): Float {
    return this.proba;
  }

  dynamic function get_qtyMax(): other {
    return this.qtyMax;
  }
}

class _Data.$Resource_visuals_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_models(): hl.types.ArrayObj {
    return this.models;
  }

  dynamic function get_scale(): other {
    return this.scale;
  }

  dynamic function get_alignToLocalUp(): other {
    return this.alignToLocalUp;
  }

  dynamic function get_gradientOff(): other {
    return this.gradientOff;
  }

  dynamic function get_gradientB(): other {
    return this.gradientB;
  }

  dynamic function get_gradientA(): other {
    return this.gradientA;
  }

  dynamic function get_gradient(): other {
    return this.gradient;
  }

  dynamic function get_collectFx(): <none> {
    return this.collectFx;
  }

  dynamic function get_maxScaleDiminution(): other {
    return this.maxScaleDiminution;
  }

  dynamic function get_crumbleBig(): <none> {
    return this.crumbleBig;
  }

  dynamic function get_collectSfx(): other {
    return this.collectSfx;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function get_crumbleSmall(): <none> {
    return this.crumbleSmall;
  }
}

class _Data.$Resource_visuals_models_Impl_ extends hl.Class {

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Resource_props_Impl_ extends hl.Class {

  dynamic function get_depositItem(): other {
    // resolve@551
    return $Data.item.resolve(this.depositItem, null, null);
  }

  dynamic function get_gainAttribute(): other {
    // resolve@551
    return $Data.attribute.resolve(this.gainAttribute, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_heat(): other {
    return this.heat;
  }

  dynamic function get_itemTypeId(): <none> {
    return this.itemType;
  }

  dynamic function get_persistance(): other {
    return this.persistance;
  }

  dynamic function get_groundType(): <none> {
    return this.groundType;
  }

  dynamic function get_detectMission(): other {
    // resolve@551
    return $Data.mission.resolve(this.detectMission, null, null);
  }

  dynamic function get_rangeScale(): other {
    return this.rangeScale;
  }

  dynamic function get_radar(): other {
    return this.radar;
  }

  dynamic function get_geyser(): other {
    return this.geyser;
  }

  dynamic function get_linkedResourceId(): <none> {
    return this.linkedResource;
  }

  dynamic function get_maxRadioactivity(): other {
    return this.maxRadioactivity;
  }

  dynamic function get_depositItemId(): <none> {
    return this.depositItem;
  }

  dynamic function get_scanRangeSize(): other {
    return this.scanRangeSize;
  }

  dynamic function get_loot(): hl.types.ArrayObj {
    return this.loot;
  }

  dynamic function get_detectMissionId(): <none> {
    return this.detectMission;
  }

  dynamic function get_category(): other {
    // resolve@551
    return $Data.resource.resolve(this.category, null, null);
  }

  dynamic function get_gainAttributeId(): <none> {
    return this.gainAttribute;
  }

  dynamic function get_itemType(): other {
    // resolve@551
    return $Data.itemType.resolve(this.itemType, null, null);
  }

  dynamic function get_gainAttributeValue(): other {
    return this.gainAttributeValue;
  }

  dynamic function get_categoryId(): <none> {
    return this.category;
  }

  dynamic function get_resGroupSpawnId(): <none> {
    return this.resGroupSpawn;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_linkedResource(): other {
    // resolve@551
    return $Data.resource.resolve(this.linkedResource, null, null);
  }

  dynamic function get_resGroupSpawn(): other {
    // resolve@551
    return $Data.resGroup.resolve(this.resGroupSpawn, null, null);
  }
}

class _Data.$Resource_props_loot_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_items(): hl.types.ArrayObj {
    return this.items;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_proba(): Float {
    return this.proba;
  }
}

class _Data.$Resource_props_radar_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_states(): hl.types.ArrayObj {
    return this.states;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Resource_props_heat_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_damageRadius(): Float {
    return this.damageRadius;
  }

  dynamic function get_damage(): Float {
    return this.damage;
  }

  dynamic function get_dissipation(): Float {
    return this.dissipation;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_maxTolerance(): Float {
    return this.maxTolerance;
  }
}

class _Data.$Resource_props_geyser_Impl_ extends hl.Class {

  dynamic function get_activeTime(): Float {
    return this.activeTime;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_delay(): Float {
    return this.delay;
  }

  dynamic function get_fluidId(): <none> {
    return this.fluid;
  }

  dynamic function get_quantity(): Int {
    return this.quantity;
  }

  dynamic function get_fluid(): other {
    if (this.fluid == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.fluid, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Resource_props_radar_states_Impl_ extends hl.Class {

  dynamic function get_iconVisible(): Int {
    return this.iconVisible;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_color(): Int {
    return this.color;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_distance(): Float {
    return this.distance;
  }
}

class _Data.$Resource_props_loot_items_Impl_ extends hl.Class {

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_qtyMin(): other {
    return this.qtyMin;
  }

  dynamic function get_qtyMax(): other {
    return this.qtyMax;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Resource_generation_amounts_Impl_ extends hl.Class {

  dynamic function get_proba(): Int {
    return this.proba;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Planet_resources_Impl_ extends hl.Class {

  dynamic function get_group(): other {
    if (this.group == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.group, null, null);
  }

  dynamic function get_poiIndex(): other {
    return this.poiIndex;
  }

  dynamic function get_resource(): other {
    // resolve@551
    return $Data.resGroup.resolve(this.resource, null, null);
  }

  dynamic function get_resourceId(): <none> {
    return this.resource;
  }

  dynamic function get_groupId(): <none> {
    return this.group;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Planet_props_Impl_ extends hl.Class {

  dynamic function get_scale(): other {
    return this.scale;
  }

  dynamic function get_poiCount(): other {
    return this.poiCount;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_resourcesPlacementSeed(): other {
    return this.resourcesPlacementSeed;
  }

  dynamic function get_prefab(): <none> {
    return this.prefab;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }
}

class _Data.$Planet_attributes_Impl_ extends hl.Class {

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_value(): other {
    return this.value;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$ItemGuid_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.item.byId.get(kind).guid);
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.item.getUID(this);
  }

  dynamic function getKind(): <none> {
    // get@1423
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }
}

class _Data.$ItemKind_Impl_ extends hl.Class {
  var IronOre: <none>;
  var IronNugget: <none>;
  var Hematite: <none>;
  var Carbon: <none>;
  var GraphiteCrystal: <none>;
  var Diamond: <none>;
  var CopperOre: <none>;
  var CopperNugget: <none>;
  var AzuriteStone: <none>;
  var MalachiteStone: <none>;
  var ZirconiumOre: <none>;
  var ZirconiumNugget: <none>;
  var Quartz: <none>;
  var Sandstone: <none>;
  var Kaolinite: <none>;
  var QuartzShavings: <none>;
  var Calcite: <none>;
  var TitaniumOre: <none>;
  var TitaniumNugget: <none>;
  var AluminiumOre: <none>;
  var AluminiumNugget: <none>;
  var Turquoise: <none>;
  var Aquamarine: <none>;
  var Emerald: <none>;
  var Pyrite: <none>;
  var Cinnabar: <none>;
  var Sulfur: <none>;
  var VanadiumOre: <none>;
  var SilverNugget: <none>;
  var PlatinumOre: <none>;
  var PlatinumNugget: <none>;
  var TungstenOre: <none>;
  var TungstenNugget: <none>;
  var UraniumNugget: <none>;
  var ElmeriumNugget: <none>;
  var ElmeriumShavings: <none>;
  var LowCrystal: <none>;
  var Crystal: <none>;
  var BigCrystal: <none>;
  var HudgeCrystal: <none>;
  var TurquoiseBead: <none>;
  var CalcifiedInvariant: <none>;
  var SpaceWheat_Seed: <none>;
  var SpaceWheat_PlainPulp: <none>;
  var SpaceWheat_SourPulp: <none>;
  var SpaceWheat_WoolyKorn: <none>;
  var SpaceWheat_FrostPulp: <none>;
  var Rockwood_Seed: <none>;
  var Rockwood_DreamwoodFruit: <none>;
  var Rockwood_GlowwoodFruit: <none>;
  var Rockwood_GlowwoodBark: <none>;
  var Water: <none>;
  var Water_Brine: <none>;
  var Water_Waste: <none>;
  var Ethanol: <none>;
  var XenicOil: <none>;
  var ThermalPaste: <none>;
  var Mercury: <none>;
  var Vitriol: <none>;
  var Helium: <none>;
  var Radon: <none>;
  var FToiL: <none>;
  var Bottle_Empty: <none>;
  var Bottle_Water: <none>;
  var Bottle_WaterBrine: <none>;
  var Bottle_Ethanol: <none>;
  var Bottle_XenicOil: <none>;
  var Bottle_ThermalPaste: <none>;
  var Bottle_Vitriol: <none>;
  var Bottle_Mercury: <none>;
  var BottlePlasma_Empty: <none>;
  var BottlePlasma_FToiL: <none>;
  var IronIngot: <none>;
  var Graphene: <none>;
  var CopperIngot: <none>;
  var ZirconiumIngot: <none>;
  var TitaniumIngot: <none>;
  var SiliciumIngot: <none>;
  var AluminiumIngot: <none>;
  var VanadiumIngot: <none>;
  var SilverIngot: <none>;
  var PlatinumIngot: <none>;
  var TungstenIngot: <none>;
  var Steel: <none>;
  var AluK: <none>;
  var BTitanium: <none>;
  var Levinium: <none>;
  var Unbendinium: <none>;
  var Elmerium: <none>;
  var Wire: <none>;
  var Pipe1: <none>;
  var Pipe2: <none>;
  var Coil: <none>;
  var Motor: <none>;
  var Pump: <none>;
  var Actuator: <none>;
  var ElmeriumEngine: <none>;
  var Focuser: <none>;
  var Focuser2: <none>;
  var Focuser3: <none>;
  var Graphenoid: <none>;
  var Alternator: <none>;
  var Grating: <none>;
  var MagneticChamber: <none>;
  var MetalBolt: <none>;
  var MetalSheet1: <none>;
  var MetalSheet2: <none>;
  var MetalSheet3: <none>;
  var MagSheet: <none>;
  var ThermalSheet: <none>;
  var Plate1: <none>;
  var Plate2: <none>;
  var Plate_Light: <none>;
  var Beam1: <none>;
  var Beam2: <none>;
  var Beam3: <none>;
  var SolarCell: <none>;
  var SiliconeGel: <none>;
  var Semiconductor: <none>;
  var MicroChip: <none>;
  var Gunpowder: <none>;
  var AluPowder: <none>;
  var Fertilizer_Neutral: <none>;
  var Fertilizer_Acidic: <none>;
  var Fertilizer_Carbonic: <none>;
  var Fertilizer_Metallic: <none>;
  var ActivatedCoal: <none>;
  var CarbonicFuel: <none>;
  var Battery: <none>;
  var ThermalIsolant: <none>;
  var Antimatter_Empty: <none>;
  var Antimatter_Full: <none>;
  var MissileAirframe_Small: <none>;
  var Concrete: <none>;
  var Protein: <none>;
  var Lime: <none>;
  var CrystalLattice_M: <none>;
  var CrystalLattice_H: <none>;
  var CrystalLattice_C: <none>;
  var SteelScraps: <none>;
  var AluScraps: <none>;
  var IronScraps: <none>;
  var TitaniumScraps: <none>;
  var BuildingScraps: <none>;
  var SystemScraps: <none>;
  var SteelHullScraps: <none>;
  var ModuleCasing1: <none>;
  var ModuleCasing2: <none>;
  var ModuleCasing3: <none>;
  var SupportCasing: <none>;
  var SteelCasingMK1: <none>;
  var TitaniumCasingMK1: <none>;
  var TitaniumCasingMK2: <none>;
  var PlatinumCasingMK1: <none>;
  var PlatinumCasingMK2: <none>;
  var LeviniumCasingMK1: <none>;
  var AlloyXCasingMK1: <none>;
  var AlloyXCasingMK2: <none>;
  var ControlBaseKit: <none>;
  var ControlBaseCore: <none>;
  var HullMK1_Flat_Steel_Virtual: <none>;
  var HullMK1_Steel_Virtual: <none>;
  var HullMK1_Titanium_Virtual: <none>;
  var HullMK2_Titanium_Virtual: <none>;
  var HullMK1_004: <none>;
  var Wing_01: <none>;
  var Wing_02: <none>;
  var Wing_03: <none>;
  var HullMK1_005: <none>;
  var HullMK1_006: <none>;
  var HullMK1_001: <none>;
  var HullMK1_002: <none>;
  var HullMK1_003: <none>;
  var HullMK1_004_Steel_AluK: <none>;
  var Wing_01_Steel_AluK: <none>;
  var Wing_02_Steel_AluK: <none>;
  var Wing_03_Steel_AluK: <none>;
  var HullMK1_005_Steel_AluK: <none>;
  var HullMK1_006_Steel_AluK: <none>;
  var HullMK1_001_Steel_AluK: <none>;
  var HullMK1_002_Steel_AluK: <none>;
  var HullMK1_003_Steel_AluK: <none>;
  var HullMK1_004_Tit: <none>;
  var HullMK1_005_Tit: <none>;
  var HullMK1_006_Tit: <none>;
  var HullMK1_001_Tit: <none>;
  var HullMK1_002_Tit: <none>;
  var HullMK1_003_Tit: <none>;
  var HullMK2_004_Tit: <none>;
  var Wing_04: <none>;
  var HullMK2_005_Tit: <none>;
  var HullMK2_006_Tit: <none>;
  var HullMK1_004_Tit_AluK: <none>;
  var HullMK1_005_Tit_AluK: <none>;
  var HullMK1_006_Tit_AluK: <none>;
  var HullMK1_001_Tit_AluK: <none>;
  var HullMK1_002_Tit_AluK: <none>;
  var HullMK1_003_Tit_AluK: <none>;
  var HullMK2_004_Tit_AluK: <none>;
  var Wing_04_Tit_AluK: <none>;
  var HullMK2_005_Tit_AluK: <none>;
  var HullMK2_006_Tit_AluK: <none>;
  var HullMK1_001_Pla: <none>;
  var HullMK1_002_Pla: <none>;
  var HullMK1_003_Pla: <none>;
  var HullMK2_001_Pla: <none>;
  var HullMK2_002_Pla: <none>;
  var HullMK2_003_Pla: <none>;
  var HullMK1_006_Lev: <none>;
  var HullMK1_005_Lev: <none>;
  var HullMK1_004_Lev: <none>;
  var HullMK1_001_Lev: <none>;
  var HullMK1_002_Lev: <none>;
  var HullMK1_003_Lev: <none>;
  var HullMK1_004_Plat: <none>;
  var HullMK1_005_Plat: <none>;
  var HullMK1_006_Plat: <none>;
  var HullMK2_004_Plat: <none>;
  var HullMK2_005_Plat: <none>;
  var HullMK2_006_Plat: <none>;
  var HullMK1_004_AX: <none>;
  var HullMK1_005_AX: <none>;
  var HullMK1_006_AX: <none>;
  var HullMK1_001_AX: <none>;
  var HullMK1_002_AX: <none>;
  var HullMK1_003_AX: <none>;
  var HullMK2_004_AX: <none>;
  var HullMK2_005_AX: <none>;
  var HullMK2_006_AX1: <none>;
  var HullMK2_007_AX: <none>;
  var HullMK2_008_AX1: <none>;
  var Cockpit_LR1: <none>;
  var Cockpit_LR2: <none>;
  var Cockpit_LR3: <none>;
  var Cockpit_AE1: <none>;
  var Cockpit_AE2: <none>;
  var Cockpit_AE3: <none>;
  var Cockpit_TC1: <none>;
  var Cockpit_MK1: <none>;
  var Cockpit_MK2: <none>;
  var Cockpit_MK3: <none>;
  var Cockpit_DA1: <none>;
  var Cockpit_DA2: <none>;
  var Cockpit_DA3: <none>;
  var Deco_01: <none>;
  var Deco_04: <none>;
  var Deco_05: <none>;
  var Light_01: <none>;
  var Light_02: <none>;
  var Light_03: <none>;
  var Thruster0: <none>;
  var Thruster1: <none>;
  var Thruster2: <none>;
  var ThrusterAE1: <none>;
  var ThrusterMK1: <none>;
  var ThrusterDA1: <none>;
  var Storage1: <none>;
  var Storage2: <none>;
  var Storage3: <none>;
  var LiquidStorage1: <none>;
  var LiquidStorage2: <none>;
  var LiquidStorage3PH: <none>;
  var PressureStorage1: <none>;
  var PressureStorage2PH: <none>;
  var PressureStorage3PH: <none>;
  var FTLEngine1: <none>;
  var FTLEngine2_Light: <none>;
  var FTLEngine2_Medium: <none>;
  var FTLEngine2_Heavy: <none>;
  var FTLEngine3_Solo: <none>;
  var FTLEngine3_Support: <none>;
  var FTLTank1: <none>;
  var FTLTank2: <none>;
  var FTLTank3: <none>;
  var Navigator: <none>;
  var Battery0: <none>;
  var Battery1: <none>;
  var Battery2: <none>;
  var RBattery0: <none>;
  var PBattery: <none>;
  var IsotopicGenerator: <none>;
  var FusionGenerator: <none>;
  var PowerSharerPH: <none>;
  var Nitrogenerator: <none>;
  var CarbonGenerator: <none>;
  var CarbonGenerator2: <none>;
  var Heater: <none>;
  var Heater2: <none>;
  var HeatRecouper: <none>;
  var KineticShield1: <none>;
  var KineticShield2: <none>;
  var KineticShield3: <none>;
  var BarrierShield1: <none>;
  var BarrierShield2: <none>;
  var BarrierShield3: <none>;
  var HeavyShield2: <none>;
  var HeavyShield3: <none>;
  var KineticShield_Group: <none>;
  var HeatShield: <none>;
  var MagShield: <none>;
  var StealthModule_Personnal: <none>;
  var StealthModule_Group: <none>;
  var AutoBoostModule: <none>;
  var AutoMineModule: <none>;
  var EngineBooster: <none>;
  var SolarPanel1: <none>;
  var SolarPanel2: <none>;
  var SolarPanel3: <none>;
  var Radiator: <none>;
  var Radiator1: <none>;
  var Radar0: <none>;
  var RadarMK1: <none>;
  var Radar_Sniffer: <none>;
  var Radar_Smart: <none>;
  var GraviteDetector: <none>;
  var Scanner0: <none>;
  var Scanner1: <none>;
  var MiningTool0: <none>;
  var MiningTool1: <none>;
  var MiningTool1_OC: <none>;
  var MiningTool_Cold: <none>;
  var MiningTool2: <none>;
  var MiningTool2_OC: <none>;
  var MiningTool3: <none>;
  var MiningTool3_OC: <none>;
  var FluidPumpingTool1: <none>;
  var ExplodingToolMk1: <none>;
  var ExplodingToolMk2: <none>;
  var GunTurretTool: <none>;
  var GunTurretTool1: <none>;
  var PathwayPuncher: <none>;
  var SeekerMissile0: <none>;
  var BlastMissile0: <none>;
  var CombatMissile_AntiMatter: <none>;
  var Beacon: <none>;
  var PathwayAmmo: <none>;
  var HypergateBeacon: <none>;
  var LockedCapsule: <none>;
  var BeaconKey: <none>;
  var NitroCapsule: <none>;
  var Cartridge_Iron: <none>;
  var P_MultiTool: <none>;
  var P_ConstructionTool: <none>;
  var P_DismentlingTool: <none>;
  var P_MovingTool: <none>;
  var P_FarmingTool: <none>;
  var P_Jetpack: <none>;
  var P_JetpackV2: <none>;
  var P_CritterPheromon: <none>;
  var P_ThermoSuit: <none>;
  var P_HeatSuit: <none>;
  var P_ColdSuit: <none>;
  var P_RadSuit: <none>;
  var Access_Corpo1: <none>;
  var Access_Corpo2: <none>;
  var Access_Warehouse: <none>;
  var Access_Prospecting: <none>;
  var Access_Mine1: <none>;
  var Access_Mine2: <none>;
  var Access_LabMonsters: <none>;
  var Access_Dark2: <none>;
  var Access_Dark4: <none>;
  var QuestFakeAlienArtefact: <none>;
  var WreckBlackBox: <none>;
  var InfoItemCompanyCommon: <none>;
  var InfoItemCompanyUnco: <none>;
  var InfoItemCompanyRare: <none>;
  var InfoItemRepublicCommon: <none>;
  var InfoItemRepublicUnco: <none>;
  var InfoItemRepublicRare: <none>;
  var InfoItemPiratesCommon: <none>;
  var InfoItemPiratesUnco: <none>;
  var InfoItemPiratesRare: <none>;
  var InfoItemConglomeratesCommon: <none>;
  var InfoItemConglomeratesUnco: <none>;
  var InfoItemConglomeratesRare: <none>;
  var InfoItemAliensCommon: <none>;
  var InfoItemAliensUnco: <none>;
  var InfoItemAliensRare: <none>;
  var KnowCompany1: <none>;
  var KnowCompany2: <none>;
  var KnowCompany3: <none>;
  var KnowCompany4: <none>;
  var KnowCompany5: <none>;
  var KnowCompany6: <none>;
  var KnowCompanySpecific: <none>;
  var KnowCompanySpecific2: <none>;
  var KnowRepublic1: <none>;
  var KnowRepublic2: <none>;
  var KnowRepublic3: <none>;
  var KnowRepublic4: <none>;
  var KnowRepublic5: <none>;
  var KnowRepublic6: <none>;
  var KnowRepublic7: <none>;
  var KnowRepublicSpecific: <none>;
  var KnowPirates1: <none>;
  var KnowPirates2: <none>;
  var KnowPirates3: <none>;
  var KnowPirates4: <none>;
  var KnowPirates5: <none>;
  var KnowPirates6: <none>;
  var KnowPirates7: <none>;
  var KnowPirates8: <none>;
  var KnowPirates9: <none>;
  var KnowPiratesSpecific: <none>;
  var KnowConglomerates1: <none>;
  var KnowConglomerates2: <none>;
  var KnowConglomerates3: <none>;
  var KnowConglomerates4: <none>;
  var KnowConglomerates5: <none>;
  var KnowConglomerates6: <none>;
  var KnowConglomerates7: <none>;
  var KnowConglomerates8: <none>;
  var KnowConglomerates9: <none>;
  var KnowConglomeratesSpecific: <none>;
  var KnowConglomeratesSpecific2: <none>;
  var KnowConglomeratesSpecific3: <none>;
  var KnowAliens: <none>;
  var Drone0: <none>;
  var Shuttle0: <none>;
  var Shuttle1: <none>;
  var PShuttle: <none>;
  var FPS_Instance_Entrance: <none>;
  var SpaceStation0: <none>;
  var SpaceStation1: <none>;
  var SpaceStation4: <none>;
  var SpaceStation5: <none>;
  var SpaceStation2: <none>;
  var SpaceStation3: <none>;
  var Knowledge_ShipControl: <none>;
  var Knowledge_Landing: <none>;
  var Knowledge_Mining: <none>;
  var Knowledge_Gravite: <none>;
  var Knowledge_OrganicResource: <none>;
  var Knowledge_Exploration: <none>;
  var Knowledge_Science: <none>;
  var Knowledge_BaseBuilding: <none>;
  var Knowledge_FTL: <none>;
  var Knowledge_Wreck: <none>;
  var Knowledge_ShipEditor: <none>;
  var Knowledge_Fluid: <none>;
  var Knowledge_Shell: <none>;
  var Knowledge_Radioactivity: <none>;
  var Knowledge_Heat: <none>;
  var Knowledge_Instances: <none>;
  var B_ControlBase: <none>;
  var B_ControlBase2: <none>;
  var B_ControlBase3PH: <none>;
  var B_ControlBase_Corpo1: <none>;
  var B_Extractor: <none>;
  var B_LiquidExtractor: <none>;
  var B_Extractor1PH: <none>;
  var B_SolarPanel: <none>;
  var B_Warehouse: <none>;
  var B_Organiser: <none>;
  var B_Chest: <none>;
  var B_Cistern: <none>;
  var B_FTLCistern: <none>;
  var B_FTLGatherer: <none>;
  var B_Crystaliser: <none>;
  var B_Farm: <none>;
  var B_AntimatterSynthPH: <none>;
  var B_LaboPH: <none>;
  var B_Connector: <none>;
  var B_ElectricPillar: <none>;
  var B_Generator: <none>;
  var B_Generator2: <none>;
  var B_FusionGenerator: <none>;
  var B_HeatRecouper: <none>;
  var B_PowerTransmitter: <none>;
  var B_Battery: <none>;
  var B_Factory1: <none>;
  var B_Factory2: <none>;
  var B_Smelter: <none>;
  var B_SmelterSA: <none>;
  var B_Chemical: <none>;
  var B_BottlingPlant: <none>;
  var B_RecyclingPlant: <none>;
  var B_ShuttlePad: <none>;
  var B_LandingPad: <none>;
  var B_Shipyard: <none>;
  var B_StandaloneFoundation: <none>;
  var B_PathwayHolder: <none>;
  var B_AtmoDome: <none>;
  var B_Observatory: <none>;
  var B_Hypergate: <none>;
  var B_SunStation: <none>;
  var B_DecoTest: <none>;
  var B_DecoPirate: <none>;
  var B_DecoTranscendance: <none>;
  var B_DecoPlanet: <none>;
  var B_DecoSakura: <none>;
  var B_DecoSnake: <none>;
  var B_DecoDiver: <none>;
  var EmptyInventory: <none>;
  var EmptyAttachment: <none>;
  var ScriptItem: <none>;
  var Unknown: <none>;
  var Deprecated: <none>;
  var RegionPiratesSpawn: <none>;
  var InstanceEntrance: <none>;
  var InstanceBuilding: <none>;
  var StationFloor: <none>;
  var EmptySlot: <none>;
  var EmptyCraft: <none>;
  var EmptyFuel: <none>;
  var EmptyLiquid: <none>;
  var EmptyPatch: <none>;
  var Foundation: <none>;
  var ScienceXP: <none>;
  var Credits: <none>;
  var CorpoCredits: <none>;
  var SoftMoney: <none>;
  var HardMoney: <none>;
  var CorpoReputation: <none>;
  var LicensePoints: <none>;
  var RandomLoot: <none>;
  var PlumbingLoot: <none>;
  var ForbiddenLoot: <none>;
  var EditorDecal: <none>;
  var PatchDescHolder: <none>;
  var TestReadable: <none>;
  var Blueprint: <none>;
  var Patch_SystemIntegration_1: <none>;
  var Patch_SystemIntegration_2: <none>;
  var Patch_SystemIntegration_3: <none>;
  var Patch_HeatAbsorber_1: <none>;
  var Patch_HeatAbsorber_2: <none>;
  var Patch_HeatAbsorber_3: <none>;
  var Patch_PowerEfficiency_1: <none>;
  var Patch_PowerEfficiency_2: <none>;
  var Patch_PowerEfficiency_3: <none>;
  var Patch_FuelEfficiency_1: <none>;
  var Patch_FuelEfficiency_2: <none>;
  var Patch_FuelEfficiency_3: <none>;
  var Patch_BatteryMultiplicator_1: <none>;
  var Patch_BatteryMultiplicator_2: <none>;
  var Patch_BatteryMultiplicator_3: <none>;
  var Patch_PrecisionTargeting_1: <none>;
  var Patch_PrecisionTargeting_2: <none>;
  var Patch_PrecisionTargeting_3: <none>;
  var Patch_WildShot_1: <none>;
  var Patch_WildShot_2: <none>;
  var Patch_WildShot_3: <none>;
  var Patch_SureShot_1: <none>;
  var Patch_SureShot_2: <none>;
  var Patch_SureShot_3: <none>;
  var Patch_EdgeExplorer_1: <none>;
  var Patch_EdgeExplorer_2: <none>;
  var Patch_Magplasma_1: <none>;
  var Patch_Magplasma_2: <none>;
  var Patch_Magplasma_3: <none>;
  var Patch_FTLDodge_1: <none>;
  var Patch_FTLDodge_2: <none>;
  var Patch_FTLDodge_3: <none>;
  var Patch_Charted_1: <none>;
  var Patch_Charted_2: <none>;
  var Patch_Charted_3: <none>;
  var Patch_MiningTier_1: <none>;
  var Patch_MiningTier_2: <none>;
  var Patch_LastYield_1: <none>;
  var Patch_MiningPower_1: <none>;
  var Patch_MiningPower_2: <none>;
  var Patch_MiningPower_3: <none>;
  var Patch_IncreasedOutput_1: <none>;
  var Patch_IncreasedOutput_2: <none>;
  var Patch_IncreasedOutput_3: <none>;
  var Patch_RareFind_1: <none>;
  var Patch_RareFind_2: <none>;
  var Patch_RareFind_3: <none>;
  var Patch_PowerProduction_1: <none>;
  var Patch_PowerProduction_2: <none>;
  var Patch_PowerProduction_3: <none>;
  var Patch_RadarRange_1: <none>;
  var Patch_RadarRange_2: <none>;
  var Patch_RadarRange_3: <none>;
  var Patch_BarrierToughness_1: <none>;
  var Patch_BarrierToughness_2: <none>;
  var Patch_BarrierToughness_3: <none>;
  var Patch_FastShield_1: <none>;
  var Patch_FastShield_2: <none>;
  var Patch_FastShield_3: <none>;
  var Patch_HeavyBarrier_1: <none>;
  var Patch_HeavyBarrier_2: <none>;
  var Patch_HeavyBarrier_3: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Item_Impl_ extends hl.Class {

  dynamic function get_storage(): Float {
    return this.storage;
  }

  dynamic function get_visual(): other {
    return this.visual;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_lootLevel(): other {
    return this.lootLevel;
  }

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_price(): other {
    return this.price;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_typeId(): <none> {
    return this.type;
  }

  dynamic function get_type(): other {
    if (this.type == null) {
      return null;
    }
    // resolve@551
    return $Data.itemType.resolve(this.type, null, null);
  }

  dynamic function get_color(): other {
    return this.color;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_artToDo(): Bool {
    return this.artToDo;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$Item_attributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }
}

class _Data.$Item_props_Impl_ extends hl.Class {

  dynamic function get_tagId(): <none> {
    return this.tag;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_compatibleBuildings(): hl.types.ArrayObj {
    return this.compatibleBuildings;
  }

  dynamic function get_uxType(): other {
    return this.uxType;
  }

  dynamic function get_tags(): hl.types.ArrayObj {
    return this.tags;
  }

  dynamic function get_mustNotHave(): hl.types.ArrayObj {
    return this.mustNotHave;
  }

  dynamic function get_stationMassInnerRay(): other {
    return this.stationMassInnerRay;
  }

  dynamic function get_stationMassRay(): other {
    return this.stationMassRay;
  }

  dynamic function get_compatibleSkills(): hl.types.ArrayObj {
    return this.compatibleSkills;
  }

  dynamic function get_tag(): other {
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }

  dynamic function get_deleteInstanceId(): <none> {
    return this.deleteInstance;
  }

  dynamic function get_skills(): hl.types.ArrayObj {
    return this.skills;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_craft(): other {
    // resolve@551
    return $Data.craft.resolve(this.craft, null, null);
  }

  dynamic function get_craftId(): <none> {
    return this.craft;
  }

  dynamic function get_refKnowledgeId(): <none> {
    return this.refKnowledge;
  }

  dynamic function get_stationDockingSpeedScale(): other {
    return this.stationDockingSpeedScale;
  }

  dynamic function get_mustHaveAnyOf(): hl.types.ArrayObj {
    return this.mustHaveAnyOf;
  }

  dynamic function get_deleteInstance(): other {
    // resolve@551
    return $Data.instance.resolve(this.deleteInstance, null, null);
  }

  dynamic function get_lootMaterial(): hl.types.ArrayObj {
    return this.lootMaterial;
  }

  dynamic function get_stationSpeedLimit(): other {
    return this.stationSpeedLimit;
  }

  dynamic function get_effects(): hl.types.ArrayObj {
    return this.effects;
  }

  dynamic function get_iconLevel(): other {
    return this.iconLevel;
  }

  dynamic function get_refDesc(): other {
    // resolve@551
    return $Data.item.resolve(this.refDesc, null, null);
  }

  dynamic function get_building(): other {
    return this.building;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_refDescId(): <none> {
    return this.refDesc;
  }

  dynamic function get_refKnowledge(): other {
    // resolve@551
    return $Data.item.resolve(this.refKnowledge, null, null);
  }
}

class _Data.$Item_visual_Impl_ extends hl.Class {

  dynamic function get_basePart(): other {
    return this.basePart;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_gradientA(): other {
    return this.gradientA;
  }

  dynamic function get_color(): other {
    return this.color;
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function get_modelAddition(): <none> {
    return this.modelAddition;
  }

  dynamic function get_gradientB(): other {
    return this.gradientB;
  }

  dynamic function get_variants(): hl.types.ArrayObj {
    return this.variants;
  }

  dynamic function get_brandLogo(): other {
    return this.brandLogo;
  }

  dynamic function get_mapModel(): <none> {
    return this.mapModel;
  }

  dynamic function get_texture(): <none> {
    return this.texture;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_gradient(): other {
    return this.gradient;
  }

  dynamic function get_craftViewScale(): other {
    return this.craftViewScale;
  }
}

class _Data.$Item_visual_variants_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_icon(): other {
    // resolve@551
    return $Data.icon.resolve(this.icon, null, null);
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function get_iconId(): <none> {
    return this.icon;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Item_visual_basePart_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_partRef(): other {
    if (this.partRef == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.partRef, null, null);
  }

  dynamic function get_multiplier(): Int {
    return this.multiplier;
  }

  dynamic function get_partRefId(): <none> {
    return this.partRef;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Item_props_skills_Impl_ extends hl.Class {

  dynamic function get_skill(): other {
    if (this.skill == null) {
      return null;
    }
    // resolve@551
    return $Data.skill.resolve(this.skill, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_skillId(): <none> {
    return this.skill;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Item_props_skills_attributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Item_props_building_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_actionId(): <none> {
    return this.action;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function get_requiredLevel(): hl.types.ArrayObj {
    return this.requiredLevel;
  }

  dynamic function get_radiusFx(): hl.types.ArrayObj {
    return this.radiusFx;
  }

  dynamic function get_placementCellSize(): other {
    return this.placementCellSize;
  }

  dynamic function get_abandonedModel(): <none> {
    return this.abandonedModel;
  }

  dynamic function get_action(): other {
    // resolve@551
    return $Data.icon.resolve(this.action, null, null);
  }

  dynamic function get_image(): other {
    return this.image;
  }

  dynamic function get_workingFx(): <none> {
    return this.workingFx;
  }
}

class _Data.$Item_props_building_requiredLevel_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): Int {
    return this.value;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }
}

class _Data.$Item_props_building_radiusFx_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_borderRatio(): Float {
    return this.borderRatio;
  }

  dynamic function get_path(): <none> {
    return this.path;
  }

  dynamic function get_radiusAttribute(): other {
    if (this.radiusAttribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.radiusAttribute, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_radiusAttributeId(): <none> {
    return this.radiusAttribute;
  }
}

class _Data.$Item_props_tags_Impl_ extends hl.Class {

  dynamic function get_tag(): other {
    if (this.tag == null) {
      return null;
    }
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_tagId(): <none> {
    return this.tag;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Item_props_compatibleSkills_Impl_ extends hl.Class {

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_skillId(): <none> {
    return this.skill;
  }

  dynamic function get_skill(): other {
    if (this.skill == null) {
      return null;
    }
    // resolve@551
    return $Data.skill.resolve(this.skill, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Item_props_effects_Impl_ extends hl.Class {

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_percent(): Bool {
    return this.percent;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function get_skill(): other {
    // resolve@551
    return $Data.skill.resolve(this.skill, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function get_skillId(): <none> {
    return this.skill;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_hidden(): Bool {
    return this.hidden;
  }
}

class _Data.$Item_props_mustHaveAnyOf_Impl_ extends hl.Class {

  dynamic function get_lessThan(): other {
    return this.lessThan;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_skill(): other {
    // resolve@551
    return $Data.skill.resolve(this.skill, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attribute(): other {
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function get_skillId(): <none> {
    return this.skill;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }
}

class _Data.$Item_props_mustNotHave_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attribute(): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }
}

class _Data.$Item_props_lootMaterial_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Item_props_compatibleBuildings_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_building(): other {
    if (this.building == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.building, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_buildingId(): <none> {
    return this.building;
  }
}

class _Data.$Item_props_compatibleBuildings_attributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }
}

class _Data.$Item_props_compatibleSkills_attributes_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function get_value(): Float {
    return this.value;
  }
}

class _Data.$ItemTypeKind_Impl_ extends hl.Class {
  var Virtual: <none>;
  var QuestItem: <none>;
  var DataDisc: <none>;
  var InstanceItem: <none>;
  var Readable: <none>;
  var BeaconData: <none>;
  var Blueprint: <none>;
  var Patch: <none>;
  var Knowledge: <none>;
  var Knowledge_Factions: <none>;
  var Knowledge_Tuto: <none>;
  var AnyResource: <none>;
  var PureComponents: <none>;
  var Fluid: <none>;
  var Ingots: <none>;
  var CrystalMatrix: <none>;
  var Liquid: <none>;
  var Gas: <none>;
  var Plasma: <none>;
  var Minerals: <none>;
  var Metal: <none>;
  var MetalOre: <none>;
  var MetalNugget: <none>;
  var MetalShavings: <none>;
  var MineralParent: <none>;
  var MineralOre: <none>;
  var MineralNugget: <none>;
  var MineralShavings: <none>;
  var Scrap: <none>;
  var Crystal: <none>;
  var Biological_Extra: <none>;
  var Biological_Fruit: <none>;
  var FactoredMaterial: <none>;
  var SimpleFactoredMaterial: <none>;
  var ComplexFactoredMaterial: <none>;
  var Bottles: <none>;
  var BottlesFull: <none>;
  var Casings: <none>;
  var Automate: <none>;
  var Shuttle: <none>;
  var Luxuries: <none>;
  var PlanetResource: <none>;
  var PlanetResource_RegularNode: <none>;
  var PlanetResource_Exploration: <none>;
  var PlanetResource_Deposit: <none>;
  var PlanetResource_Shell: <none>;
  var PlanetResource_Geyser: <none>;
  var FarmPlant: <none>;
  var ShipElement: <none>;
  var ShipPart: <none>;
  var ShipHull: <none>;
  var ShipHull_Steel: <none>;
  var ShipHull_Steel_AluK: <none>;
  var ShipHull_Titanium: <none>;
  var ShipHull_Titanium_AluK: <none>;
  var ShipHull_Platinum: <none>;
  var ShipHull_Levinium: <none>;
  var ShipHull_AlloyX: <none>;
  var ShipHull_WreckOnly: <none>;
  var ShipCockpit: <none>;
  var ShipEngine: <none>;
  var ShipWing: <none>;
  var ShipDecorative: <none>;
  var ShipTool: <none>;
  var ShipGatheringTools: <none>;
  var ShipRadars: <none>;
  var ShipPowerTools: <none>;
  var ShipHeatTools: <none>;
  var ShipWeapon: <none>;
  var ShipBooster: <none>;
  var ShipLight: <none>;
  var ShipToolSpecial: <none>;
  var ShipModule: <none>;
  var ShipInventoryModules: <none>;
  var ShipFTLModules: <none>;
  var ShipShields: <none>;
  var ShipPowerGenerators: <none>;
  var ShipBattery: <none>;
  var ShipHeatModule: <none>;
  var ShipControlModule: <none>;
  var ShipAmmunition: <none>;
  var MiningTool: <none>;
  var Building: <none>;
  var BaseBuilding: <none>;
  var Pylon: <none>;
  var BaseBuilding_Crafting: <none>;
  var BaseBuilding_Gathering: <none>;
  var BaseBuilding_Power: <none>;
  var BaseBuilding_Storage: <none>;
  var BaseBuilding_Logistic: <none>;
  var BaseBuilding_Command: <none>;
  var BaseBuilding_Deco: <none>;
  var SpaceStation: <none>;
  var Craft_RawResource: <none>;
  var Craft_CrystalSmelting: <none>;
  var Craft_Mixing: <none>;
  var Craft_Alloy: <none>;
  var Craft_IntermediaryComponent: <none>;
  var Craft_CrystalLattice: <none>;
  var Craft_PlayerItem: <none>;
  var Craft_Tools: <none>;
  var Craft_Modules: <none>;
  var Craft_Casings: <none>;
  var Craft_Parts: <none>;
  var Craft_Parts_Plating: <none>;
  var Craft_Patch: <none>;
  var Craft_BuildingKit: <none>;
  var Craft_Seed: <none>;
  var Craft_Crystal: <none>;
  var Craft_Recycle: <none>;
  var Craft_StudyCrystal: <none>;
  var Craft_StudyMineral: <none>;
  var Craft_StudyOrganic: <none>;
  var Craft_StudyQuest: <none>;
  var Craft_BottleIn: <none>;
  var Craft_BottleOut: <none>;
  var Craft_Other: <none>;
  var Craft_Dismantle: <none>;
  var PlayerItem: <none>;
  var PlayerHands: <none>;
  var PlayerConsumable: <none>;
  var PlayerSuitChip: <none>;
  var Clothes: <none>;
  var Drone: <none>;
  var Region: <none>;
  var Empty: <none>;
  var Category_All: <none>;
  var Category_Craft: <none>;
  var Category_Blueprint: <none>;
  var Category_Others: <none>;
  var Category_Decals: <none>;
  var Category_InStorage: <none>;
  var Custo_Parts: <none>;
  var Custo_Building: <none>;
  var Custo_Material: <none>;
  var Custo_Decal: <none>;
  var Custo_Suit: <none>;
  var Custo_Trail: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$ItemType_Impl_ extends hl.Class {

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_defaultAttributes(): hl.types.ArrayObj {
    return this.defaultAttributes;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_parentId(): <none> {
    return this.parent;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_parent(): other {
    // resolve@551
    return $Data.itemType.resolve(this.parent, null, null);
  }

  dynamic function get_icon(): other {
    return this.icon;
  }
}

class _Data.$ItemTagKind_Impl_ extends hl.Class {
  var Station: <none>;
  var InstanceEntrance: <none>;
  var InstanceBuilding: <none>;
  var Region: <none>;
  var MainBaseBuilding: <none>;
  var DepositExtractor: <none>;
  var LiquidExtractor: <none>;
  var Factory: <none>;
  var Recycler: <none>;
  var Warehouse: <none>;
  var Pylon: <none>;
  var SolarPanel: <none>;
  var Generator: <none>;
  var PowerStorage: <none>;
  var PowerTransmitter: <none>;
  var Cistern: <none>;
  var FTOilCistern: <none>;
  var Farm: <none>;
  var ShuttlePad: <none>;
  var LandingPad: <none>;
  var Shipyard: <none>;
  var PathwayHolder: <none>;
  var UniqueBuilding: <none>;
  var Workshop_Smelter: <none>;
  var Workshop_Recycle: <none>;
  var Workshop_Atelier: <none>;
  var Workshop_Factory: <none>;
  var Workshop_Factory2: <none>;
  var Workshop_Chemical: <none>;
  var Workshop_Bottle: <none>;
  var Workshop_Crystalizer: <none>;
  var Workshop_Antimatter: <none>;
  var Workshop_Seed: <none>;
  var Workshop_Uncraftable: <none>;
  var Workshop_Science: <none>;
  var Workshop_Building: <none>;
  var Engine: <none>;
  var Booster: <none>;
  var ShipSolarPanel: <none>;
  var Light: <none>;
  var Heater: <none>;
  var Radiator: <none>;
  var FTLEngine: <none>;
  var Shield: <none>;
  var Battery: <none>;
  var AutoBoost: <none>;
  var AutoMine: <none>;
  var Seeker: <none>;
  var Imprecise: <none>;
  var PointBlank: <none>;
  var FastTracking: <none>;
  var DropWeapon: <none>;
  var ShortRange: <none>;
  var Material_Default: <none>;
  var Material_Steel: <none>;
  var Material_Steel_AluK: <none>;
  var Material_Titanium: <none>;
  var Material_Titanium_AluK: <none>;
  var Material_Platinum: <none>;
  var Material_Levinum: <none>;
  var Material_Alloy: <none>;
  var Material_Default_Secondary: <none>;
  var FarmSeed: <none>;
  var FarmLiquid: <none>;
  var FarmSupplement: <none>;
  var MissionTuto: <none>;
  var MissionTuto2: <none>;
  var MissionProgress: <none>;
  var MissionBase: <none>;
  var MissionCorpo: <none>;
  var MissionScience: <none>;
  var MissionExploration: <none>;
  var MissionBureau: <none>;
  var PermitPermit: <none>;
  var PermitExperience: <none>;
  var PermitCorpoPermit: <none>;
  var PermitCorpoLicense: <none>;
  var PermitOrganic: <none>;
  var PermitScience: <none>;
  var ConstructionTool: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$ItemTag_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$ItemTag_props_Impl_ extends hl.Class {

  dynamic function get_color(): other {
    return this.color;
  }

  dynamic function get_craftIndex(): other {
    return this.craftIndex;
  }

  dynamic function get_autoCraftTime(): other {
    return this.autoCraftTime;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_craftActionId(): <none> {
    return this.craftAction;
  }

  dynamic function get_craftAction(): other {
    // resolve@551
    return $Data.icon.resolve(this.craftAction, null, null);
  }

  dynamic function get_manualCraftTime(): other {
    return this.manualCraftTime;
  }

  dynamic function get_label(): <none> {
    return this.label;
  }
}

class _Data.$ItemType_defaultAttributes_Impl_ extends hl.Class {

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_value(): Float {
    return this.value;
  }
}

class _Data.$ItemType_props_Impl_ extends hl.Class {

  dynamic function get_categoryIndex(): other {
    return this.categoryIndex;
  }

  dynamic function get_actionId(): <none> {
    return this.action;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_action(): other {
    // resolve@551
    return $Data.icon.resolve(this.action, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_craftTimeFactor(): other {
    return this.craftTimeFactor;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_viewerMinPitch(): other {
    return this.viewerMinPitch;
  }

  dynamic function get_actionName(): <none> {
    return this.actionName;
  }
}

class _Data.$AttributeKind_Impl_ extends hl.Class {
  var Default: <none>;
  var Meters: <none>;
  var StorageUnits: <none>;
  var Price: <none>;
  var FluidPrice_Display: <none>;
  var PriceFromCraftOutput: <none>;
  var MaxSpeed: <none>;
  var MaxBoostSpeed: <none>;
  var PowerStorage: <none>;
  var MaxPowerStorage: <none>;
  var CurrentPower_Display: <none>;
  var SolidStorage: <none>;
  var CurrentSolidStorage_Display: <none>;
  var OutputStorage: <none>;
  var InputStorage: <none>;
  var ConstructionTime: <none>;
  var CraftTime: <none>;
  var CraftTax: <none>;
  var Duration: <none>;
  var PersonaEquipCost: <none>;
  var ItemDurability: <none>;
  var Temperature: <none>;
  var HeatProtection: <none>;
  var ColdProtection: <none>;
  var Radioactivity: <none>;
  var RadioactivityProtection: <none>;
  var BeaconRange: <none>;
  var MaxTechXP: <none>;
  var PatchSlots: <none>;
  var ShuttleSlots: <none>;
  var ShuttleRange: <none>;
  var Frame: <none>;
  var ShipWeight: <none>;
  var Hull: <none>;
  var CurrentHull_Display: <none>;
  var HeatCapacity: <none>;
  var HeatInterfaceMaterial: <none>;
  var HeatInterfaceParts: <none>;
  var HeatInterfaceShip: <none>;
  var SystemSupport: <none>;
  var SystemRequirement: <none>;
  var SystemMalusForShipPoints: <none>;
  var SystemEfficiency: <none>;
  var EngineForce: <none>;
  var EngineThrust: <none>;
  var EngineThrustBonusUpwards: <none>;
  var FTOilStorage: <none>;
  var FTLEngineJumpCost: <none>;
  var FTLEngineWeightCapacity: <none>;
  var FakeFTLEngineClass: <none>;
  var FakeFTLOptimalMaxWeight: <none>;
  var FTOilConsumptionFactor: <none>;
  var FTOilConsumptionFactorOnVisitedPath: <none>;
  var Integrity: <none>;
  var SpotLightAngle: <none>;
  var SpotLightRange: <none>;
  var SpotLightPower: <none>;
  var EnableNavigator: <none>;
  var SteeringStrength: <none>;
  var Maneuvrability: <none>;
  var AccelerationTime: <none>;
  var ShipDecoSupport: <none>;
  var MaximumBases: <none>;
  var CorpoPermitAccess: <none>;
  var MaximumShips: <none>;
  var MaximumMembers: <none>;
  var CorpoUnlockAttribute: <none>;
  var CorpoUnlockAttribute1: <none>;
  var CorpoUnlockGroupConfig: <none>;
  var CorpoUnlockAttribute2: <none>;
  var CorpoUnlockCredits: <none>;
  var CorpoUnlockAttribute3: <none>;
  var CorpoUnlockAttribute4: <none>;
  var CorpoLicenseToReput: <none>;
  var CorpoBaseFootprint: <none>;
  var CorpoStorageBonus: <none>;
  var CorpoManageStorage: <none>;
  var CorpoUnlockStorage: <none>;
  var CorpoUseStorage: <none>;
  var MaximumContracts: <none>;
  var CorpoContractReputationBonus: <none>;
  var CorpoContractLPBonus: <none>;
  var CorpoContractCreditsBonus: <none>;
  var CorpoUpkeep: <none>;
  var CorpoCanInvite: <none>;
  var CorpoCanRemoveUser: <none>;
  var CorpoCanPromoteUser: <none>;
  var CorpoCanDemoteUser: <none>;
  var CorpoCanEditInternalInfos: <none>;
  var CorpoCanAcceptContract: <none>;
  var CorpoCanTransferCredits: <none>;
  var CorpoCanTransferAssets: <none>;
  var CorpoCanManageBases: <none>;
  var CorpoCanSpendLP: <none>;
  var CorpoCanManagePermits: <none>;
  var CorpoCanManageStorage: <none>;
  var CorpoCanUseStorage: <none>;
  var CorpoDefaultGroup: <none>;
  var MiningPower: <none>;
  var MiningSpeed: <none>;
  var MiningTier: <none>;
  var MiningLastYield: <none>;
  var MiningOutputIncrease: <none>;
  var MiningSecondaryChanceIncrease: <none>;
  var ResourceScanningPower: <none>;
  var MaxScanningTier: <none>;
  var FluidStorage: <none>;
  var FluidPumpingSpeed: <none>;
  var ActiveHeatGeneration: <none>;
  var EngineHeatGeneration: <none>;
  var BoosterHeatGeneration: <none>;
  var FakeAllActiveHeatGeneration: <none>;
  var HeatGeneration: <none>;
  var HeatDissipation: <none>;
  var EngineHeatDissipation: <none>;
  var NoNaturalHeatDissipationOnNotColdEnvironement: <none>;
  var BatteryChargeSpeed: <none>;
  var BatteryEfficiency: <none>;
  var BatteryWastage: <none>;
  var BoostThrust: <none>;
  var PowerProduction: <none>;
  var PowerUsage: <none>;
  var FakeAllPowerConsumption: <none>;
  var EngineConsumption: <none>;
  var EngineConsumptionReductionInDark: <none>;
  var BoostConsumption: <none>;
  var FTLMaxCritProbaReduction: <none>;
  var FTLDamageAbsorption: <none>;
  var HullImpactDamageReduction: <none>;
  var RadarRange: <none>;
  var RadarRevealFromAfar: <none>;
  var WreckFinder: <none>;
  var ShieldMaxCharge: <none>;
  var DamageNegation: <none>;
  var RegenPowerConsumption: <none>;
  var RegenDelay: <none>;
  var RegenSpeed: <none>;
  var RegenSpeedDeactivated: <none>;
  var Cooldown: <none>;
  var ChargeDuration: <none>;
  var SkillDurabilityCostInstant: <none>;
  var SkillDurabilityCostPerSecond: <none>;
  var WarmupTime: <none>;
  var Sustain: <none>;
  var Damage: <none>;
  var BurstShotCount: <none>;
  var BurstShotDuration: <none>;
  var AmmoConsumption: <none>;
  var ProjectileSpeed: <none>;
  var Accuracy: <none>;
  var CurrentAgility_Display: <none>;
  var AgilityIgnoreWeightThroughEngineForce: <none>;
  var Reliability: <none>;
  var AllowDismantleShipWrecks: <none>;
  var MaxConnectorAmount: <none>;
  var ControlBaseRadius: <none>;
  var EnergyDemand: <none>;
  var EnergyOffer: <none>;
  var EnergyStockCapacity: <none>;
  var EnergyTransferCapacity: <none>;
  var FuelConversion: <none>;
  var FuelConsumption: <none>;
  var ProduceTimeFactor: <none>;
  var UseManualCraftingTime: <none>;
  var BuildPointsCost: <none>;
  var DecoPointsCost: <none>;
  var MaxBuildPoints: <none>;
  var MaxDecoPoints: <none>;
  var DroneRouteCount: <none>;
  var DeployXP: <none>;
  var FakeGiveTechXP: <none>;
  var FarmPlantGrowthSpeed: <none>;
  var FarmPlantGrowthSpeedMult: <none>;
  var FarmPlantFruitProductionSpeed: <none>;
  var FarmPlantFruitProductionSpeedMult: <none>;
  var FarmPlantExtraProductionSpeed: <none>;
  var FarmPlantExtraProductionSpeedMult: <none>;
  var FarmPlantAllSpeed: <none>;
  var FarmPlantDeathSpeed: <none>;
  var FarmPlantDissolveDead: <none>;
  var FarmPlantSeedGerminateSpeed: <none>;
  var FarmPlantSeedDeathSpeed: <none>;
  var FarmPlantLiquidConsumption: <none>;
  var FarmPlantLiquidConsumptionMult: <none>;
  var FarmPlantSupplementConsumption: <none>;
  var FarmPlantSupplementConsumptionMult: <none>;
  var FarmPlantIgnoreMinRequirement: <none>;
  var FarmPlantSetLightToUV: <none>;
  var PlayerStructureAccess: <none>;
  var PlayerShipDecoAccess: <none>;
  var PlayerShipDecalAccess: <none>;
  var PlayerJetpackLevel: <none>;
  var PlayerFightSkillsAccess: <none>;
  var SoldCapBonus: <none>;
  var Exploration: <none>;
  var Technology: <none>;
  var Science: <none>;
  var Social: <none>;
  var Combat: <none>;
  var RequiredExploration: <none>;
  var RequiredTechnology: <none>;
  var RequiredCombat: <none>;
  var RequiredScience: <none>;
  var RequiredSocial: <none>;
  var ExplorationLevelReduction: <none>;
  var MaxHealth: <none>;
  var MoveSpeed: <none>;
  var RunSpeed: <none>;
  var AggroRange: <none>;
  var AttackDelay: <none>;
  var PlanetNothing: <none>;
  var PlanetWater: <none>;
  var PlanetWaterLow: <none>;
  var PlanetWaterHigh: <none>;
  var PlanetTemperate: <none>;
  var PlanetHot1: <none>;
  var PlanetHot2: <none>;
  var PlanetHot3: <none>;
  var PlanetCold1: <none>;
  var PlanetCold2: <none>;
  var PlanetCold3: <none>;
  var PlanetLowGravity: <none>;
  var PlanetRadioactive: <none>;
  var PlanetCorrosive: <none>;
  var PlanetElectromagnetic: <none>;
  var PlanetFoggy: <none>;
  var PlanetOrganic1: <none>;
  var PlanetOrganic2: <none>;
  var PlanetOrganic3: <none>;
  var AsteroidDensity: <none>;
  var SystemNothing: <none>;
  var SystemHot: <none>;
  var SystemDebris: <none>;
  var SystemSecret: <none>;
  var LinkNothing: <none>;
  var LinkMagneticAnomaly: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Attribute_Impl_ extends hl.Class {

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_unit(): <none> {
    return this.unit;
  }

  dynamic function get_note(): <none> {
    return this.note;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$StatCategoryKind_Impl_ extends hl.Class {
  var CurrentStatus: <none>;
  var HeatManagement: <none>;
  var Power: <none>;
  var Engine: <none>;
  var Storages: <none>;
  var ShipEditor_AssemblyView: <none>;
  var ShipEditor_ToolsCommon: <none>;
  var ShipEditor_ToolsBattery: <none>;
  var ShipEditor_ToolsHeat: <none>;
  var ShipEditor_ToolsStorage: <none>;
  var ShipEditor_ToolsPowerProd: <none>;
  var ShipEditor_ToolsBooster: <none>;
  var ShipEditor_ToolsFTL: <none>;
  var ShipEditor_ToolsLights: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$StatCategory_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_content(): hl.types.ArrayObj {
    return this.content;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_icon(): other {
    if (this.icon == null) {
      return null;
    }
    // resolve@551
    return $Data.icon.resolve(this.icon, null, null);
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_iconId(): <none> {
    return this.icon;
  }
}

class _Data.$StatCategory_content_Impl_ extends hl.Class {

  dynamic function get_alias(): <none> {
    return this.alias;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_maxAttribute(): other {
    if (this.maxAttribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.maxAttribute, null, null);
  }

  dynamic function get_currentAttributeId(): <none> {
    return this.currentAttribute;
  }

  dynamic function get_maxAttributeId(): <none> {
    return this.maxAttribute;
  }

  dynamic function get_alwaysShow(): Bool {
    return this.alwaysShow;
  }

  dynamic function get_updatable(): Bool {
    return this.updatable;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_currentAttribute(): other {
    // resolve@551
    return $Data.attribute.resolve(this.currentAttribute, null, null);
  }
}

class _Data.$StatCategory_props_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_context(): Int {
    return this.context;
  }
}

class _Data.$CraftValuesKind_Impl_ extends hl.Class {
  var PriceRatioAtZero: <none>;
  var MinPriceRatio: <none>;
  var PriceRatioHalfLife: <none>;
  var PowerBaseCost: <none>;
  var PowerOutStorageCost: <none>;
  var PowerInStorageCost: <none>;
  var PowerOutQtyCost: <none>;
  var PowerInQtyCost: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$CraftValues_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_values(): hl.types.ArrayObj {
    return this.values;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$CraftValues_values_Impl_ extends hl.Class {

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_craftKindId(): <none> {
    return this.craftKind;
  }

  dynamic function get_craftKind(): other {
    if (this.craftKind == null) {
      return null;
    }
    // resolve@551
    return $Data.itemTag.resolve(this.craftKind, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Attribute_props_Impl_ extends hl.Class {

  dynamic function get_levelTargetId(): <none> {
    return this.levelTarget;
  }

  dynamic function get_baseCorpoValue(): other {
    return this.baseCorpoValue;
  }

  dynamic function get_descCorpoModifier(): <none> {
    return this.descCorpoModifier;
  }

  dynamic function get_corpoName(): <none> {
    return this.corpoName;
  }

  dynamic function get_objectCount(): other {
    return this.objectCount;
  }

  dynamic function get_descModifier(): <none> {
    return this.descModifier;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_permitImage(): <none> {
    return this.permitImage;
  }

  dynamic function get_parentAttribute(): other {
    // resolve@551
    return $Data.attribute.resolve(this.parentAttribute, null, null);
  }

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_tempRange(): other {
    return this.tempRange;
  }

  dynamic function get_diameter(): other {
    return this.diameter;
  }

  dynamic function get_farmValues(): hl.types.ArrayObj {
    return this.farmValues;
  }

  dynamic function get_parentAttributeId(): <none> {
    return this.parentAttribute;
  }

  dynamic function get_displayScale(): other {
    return this.displayScale;
  }

  dynamic function get_baseValue(): other {
    return this.baseValue;
  }

  dynamic function get_resGenCount(): other {
    return this.resGenCount;
  }

  dynamic function get_shipName(): <none> {
    return this.shipName;
  }

  dynamic function get_color(): other {
    return this.color;
  }

  dynamic function get_levelTarget(): other {
    // resolve@551
    return $Data.attribute.resolve(this.levelTarget, null, null);
  }

  dynamic function get_flags(): other {
    return this.flags;
  }
}

class _Data.$Attribute_props_farmValues_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_energy(): Int {
    return this.energy;
  }

  dynamic function get_temp(): Int {
    return this.temp;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Attribute_props_tempRange_Impl_ extends hl.Class {

  dynamic function get_min(): Float {
    return this.min;
  }

  dynamic function get_max(): Float {
    return this.max;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$CraftGuid_Impl_ extends hl.Class {

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.craft.byId.get(kind).guid);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.craft.getUID(this);
  }

  dynamic function getKind(): <none> {
    // get@1734
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }
}

class _Data.$CraftKind_Impl_ extends hl.Class {
  var IronIngot: <none>;
  var IronIngot_Nugget: <none>;
  var IronIngot_Hematite: <none>;
  var CopperIngot: <none>;
  var CopperIngot_Nugget: <none>;
  var CopperIngot_Malachite: <none>;
  var CopperIngot_Azurite: <none>;
  var ZirconiumIngot: <none>;
  var ZirconiumIngot_Nugget: <none>;
  var AluminiumIngot: <none>;
  var AluminiumIngot_Nugget: <none>;
  var AluminiumIngot_Aquamarine: <none>;
  var AluminiumIngot_Emerald: <none>;
  var Steel: <none>;
  var AluK: <none>;
  var BTitanium: <none>;
  var Unbendinium: <none>;
  var TitaniumIngot: <none>;
  var TitaniumIngot_Nugget: <none>;
  var SiliciumIngot_Sandstone: <none>;
  var SiliciumIngot_Shavings: <none>;
  var SiliciumIngot_Quartz: <none>;
  var VanadiumIngot: <none>;
  var SilverIngot_Nugget: <none>;
  var PlatinumIngot: <none>;
  var PlatinumIngot_Nugget: <none>;
  var TungstenIngot: <none>;
  var TungstenIngot_Nugget: <none>;
  var Sulfur_Pyrite: <none>;
  var Lime: <none>;
  var ElmerCore: <none>;
  var ElmerCore_Shavings: <none>;
  var IronSheet: <none>;
  var BP_CopperSheet: <none>;
  var BP_AluminiumSiliciumSheet: <none>;
  var BP_TitaniumSheet: <none>;
  var TitaniumStrongSheet: <none>;
  var BP_StrongSheet: <none>;
  var BP_BTitaniumStrongSheet: <none>;
  var PlatiniumHighSheet: <none>;
  var MagSheet: <none>;
  var ThermalSheet: <none>;
  var IronBolt: <none>;
  var BP_TitaniumBolt: <none>;
  var Wire: <none>;
  var BP_IronWire: <none>;
  var BP_AluminiumWire: <none>;
  var Concrete: <none>;
  var BP_Concrete_QuartzPowder: <none>;
  var SiliconeGel: <none>;
  var Semiconductor: <none>;
  var Semiconductor_Graphene: <none>;
  var Semiconductor_Pyrite: <none>;
  var MicroChip: <none>;
  var CopperTube: <none>;
  var BP_AluCopperTube: <none>;
  var BP_AluCopperTube1: <none>;
  var ZirconiumTube: <none>;
  var SteelBeam: <none>;
  var BP_Beam1_Platinium: <none>;
  var TitaniumBeam: <none>;
  var UnbendiniumBeam: <none>;
  var AluminiumPlatings: <none>;
  var BP_AluminiumIronPlatings: <none>;
  var BP_SteelPlatings: <none>;
  var TitaniumPlate: <none>;
  var LeviniumPlate: <none>;
  var Coil: <none>;
  var BP_Coil_Semiconductor: <none>;
  var SolarCell: <none>;
  var Gunpowder: <none>;
  var Thermite: <none>;
  var CarboFuel_Carbon: <none>;
  var CarboFuel_Graphite: <none>;
  var ActivatedCoal: <none>;
  var Kaowool: <none>;
  var Graphene: <none>;
  var Focuser: <none>;
  var Focuser_HLattice: <none>;
  var Focuser_MLattice: <none>;
  var Focuser_CLattice: <none>;
  var Focuser2: <none>;
  var Focuser3: <none>;
  var Graphenoid: <none>;
  var Alternator: <none>;
  var Grating: <none>;
  var Grating_CLattice: <none>;
  var Grating_Semiconductor: <none>;
  var Motor: <none>;
  var ElmeriumEngine: <none>;
  var Pump: <none>;
  var MagneticChamber: <none>;
  var TurquoiseBead: <none>;
  var Bottle: <none>;
  var BottlePlasma: <none>;
  var Diamond: <none>;
  var Graphite: <none>;
  var Hematite: <none>;
  var Quartz: <none>;
  var Aquamarine: <none>;
  var Emerald: <none>;
  var Azurite: <none>;
  var Pyrite: <none>;
  var BP_Kaolinite_AluNSilicate: <none>;
  var Hematite_Lattice: <none>;
  var Quartz_Lattice: <none>;
  var Graphite_Lattice: <none>;
  var Aquamarine_Lattice: <none>;
  var Emerald_Lattice: <none>;
  var Pyrite_Lattice: <none>;
  var Diamond_Lattice: <none>;
  var Azurite_Lattice: <none>;
  var Malachite_Lattice: <none>;
  var Chemical_Vitriol_Reduction: <none>;
  var Chemical_Vitriol_Production: <none>;
  var Chemical_Brine_Purification: <none>;
  var Chemical_Brine_MercuryReduction: <none>;
  var Chemical_VanadiumBattery: <none>;
  var Chemical_Actuator: <none>;
  var Chemical_Cinnabar: <none>;
  var Chemical_XenicOil: <none>;
  var Chemical_Ethanol: <none>;
  var Chemical_ThermalPaste: <none>;
  var Fertilizer_Acidic: <none>;
  var Fertilizer_Neutral: <none>;
  var Fertilizer_Carbonic: <none>;
  var Fertilizer_Metallic: <none>;
  var Levinium: <none>;
  var Grinder_WoolyKorn: <none>;
  var Grinder_DreamSporule: <none>;
  var Grinder_PlainPulp: <none>;
  var WaterBottle_In: <none>;
  var WaterBottle_Out: <none>;
  var BrineBottle_In: <none>;
  var BrineBottle_Out: <none>;
  var EthanolBottle_In: <none>;
  var EthanolBottle_Out: <none>;
  var XenicOilBottle_In: <none>;
  var XenicOilBottle_Out: <none>;
  var ThermalPasteBottle_In: <none>;
  var ThermalPasteBottle_Out: <none>;
  var VitriolBottle_In: <none>;
  var VitriolBottle_Out: <none>;
  var MercuryBottle_In: <none>;
  var MercuryBottle_Out: <none>;
  var FToiLBottle_In: <none>;
  var FToiLBottle_Out: <none>;
  var AntimatterCorePH: <none>;
  var PowerToAntimatter: <none>;
  var AntimatterToPower: <none>;
  var ModuleCasing1: <none>;
  var ModuleCasing2: <none>;
  var ModuleCasing3: <none>;
  var SupportCasing: <none>;
  var SteelCasingMK1: <none>;
  var TitaniumCasingMK1: <none>;
  var TitaniumCasingMK2: <none>;
  var PlatiniumCasingMK1: <none>;
  var PlatiniumCasingMK2: <none>;
  var LeviniumCasingMK1: <none>;
  var AlloyXCasingMK1: <none>;
  var AlloyXCasingMK2: <none>;
  var Storage1: <none>;
  var Storage2: <none>;
  var Storage3: <none>;
  var LiquidStorage1: <none>;
  var LiquidStorage2: <none>;
  var LiquidStorage3: <none>;
  var PressureStorage1: <none>;
  var Heater1: <none>;
  var Heater2: <none>;
  var Radiator1: <none>;
  var Radiator2: <none>;
  var FTLEngine1: <none>;
  var FTLEngine2_LightPH: <none>;
  var FTLEngine2_MediumPH: <none>;
  var FTLEngine2_HeavyPH: <none>;
  var FTLTank1: <none>;
  var FTLTank2: <none>;
  var FTLTank3PH: <none>;
  var Navigator: <none>;
  var AutoBooster: <none>;
  var AutoMining: <none>;
  var KineticShield1: <none>;
  var KineticShield2: <none>;
  var BP_KineticShield3: <none>;
  var BP_BarrierShield1: <none>;
  var BP_BarrierShield2: <none>;
  var BP_BarrierShield3: <none>;
  var BP_HeavyShield2: <none>;
  var BP_HeavyShield3: <none>;
  var KineticShieldGroupPH: <none>;
  var HeatShieldPH: <none>;
  var HeatRecoup_ShipPH: <none>;
  var SolarPanel1: <none>;
  var SolarPanel2: <none>;
  var SolarPanel3: <none>;
  var BatteryModule1: <none>;
  var BatteryModule2: <none>;
  var RBattery1: <none>;
  var MiningTool1: <none>;
  var MiningTool1_OC: <none>;
  var MiningTool2: <none>;
  var MiningTool2_OC: <none>;
  var BP_ColdMiningTool: <none>;
  var PumpingTool1: <none>;
  var PathwayPuncher: <none>;
  var MissileLauncher0: <none>;
  var GunTurretPH: <none>;
  var Scanner0: <none>;
  var Scanner1: <none>;
  var RadarMK1: <none>;
  var RadarSmart: <none>;
  var RadarSniffer: <none>;
  var GravitronPH: <none>;
  var PbatteryPH: <none>;
  var IsotopicGenPH: <none>;
  var FusionGenPH: <none>;
  var CarbonGenerator: <none>;
  var PowerSharerPH: <none>;
  var Stealth0PH: <none>;
  var Stealth1PH: <none>;
  var Part_Mk1_Steel_SimpleFlat: <none>;
  var Wing_Steel_01: <none>;
  var Wing_Steel_02: <none>;
  var Wing_Steel_03: <none>;
  var Part_Mk1_Steel_MediumFlat: <none>;
  var Part_Mk1_Steel_DoubleFlat: <none>;
  var Part_Mk1_Steel_Simple: <none>;
  var Part_Mk1_Steel_Medium: <none>;
  var Part_Mk1_Steel_Double: <none>;
  var Part_Mk1_Steel_SimpleFlat_AluK: <none>;
  var Wing_Steel_01_AluK: <none>;
  var Wing_Steel_02_AluK: <none>;
  var Wing_Steel_03_AluK: <none>;
  var Part_Mk1_Steel_MediumFlat_AluK: <none>;
  var Part_Mk1_Steel_DoubleFlat_AluK: <none>;
  var Part_Mk1_Steel_Simple_AluK: <none>;
  var Part_Mk1_Steel_Medium_AluK: <none>;
  var Part_Mk1_Steel_Double_AluK: <none>;
  var Part_Mk1_Titanium_SimpleFlat: <none>;
  var Part_Mk1_Titanium_MediumFlat: <none>;
  var Part_Mk1_Titanium_DoubleFlat: <none>;
  var Part_Mk1_Titanium_Simple: <none>;
  var Part_Mk1_Titanium_Medium: <none>;
  var Part_Mk1_Titanium_Double: <none>;
  var Part_Mk2_Titanium_SimpleFlat: <none>;
  var Wing_Titanium_01: <none>;
  var Part_Mk2_Titanium_MediumFlat: <none>;
  var Part_Mk2_Titanium_DoubleFlat: <none>;
  var Part_Mk1_Titanium_SimpleFlat_AluK: <none>;
  var Part_Mk1_Titanium_MediumFlat_AluK: <none>;
  var Part_Mk1_Titanium_DoubleFlat_AluK: <none>;
  var Part_Mk1_Titanium_Simple_AluK: <none>;
  var Part_Mk1_Titanium_Medium_AluK: <none>;
  var Part_Mk1_Titanium_Double_AluK: <none>;
  var Part_Mk2_Titanium_SimpleFlat_AluK: <none>;
  var Wing_Titanium_01_AluK: <none>;
  var Part_Mk2_Titanium_MediumFlat_AluK: <none>;
  var Part_Mk2_Titanium_DoubleFlat_AluK: <none>;
  var Part_Mk1_Levinium_Simple: <none>;
  var Part_Mk1_Levinium_Medium1: <none>;
  var Part_Mk1_Levinium_Double1: <none>;
  var Part_Mk1_Platinium_SimpleFlat: <none>;
  var Part_Mk1_Platinium_MediumFlat: <none>;
  var Part_Mk1_Platinium_DoubleFlat: <none>;
  var Part_Mk2_Platinium_SimpleFlat: <none>;
  var Part_Mk2_Platinium_MediumFlat: <none>;
  var Part_Mk2_Platinium_DoubleFlat: <none>;
  var Part_Mk1_AlloyX_SimpleFlat: <none>;
  var Part_Mk1_AlloyX_MediumFlat: <none>;
  var Part_Mk1_AlloyX_DoubleFlat: <none>;
  var Part_Mk1_AlloyX_Simple: <none>;
  var Part_Mk1_AlloyX_Medium: <none>;
  var Part_Mk1_AlloyX_Double: <none>;
  var Part_Mk2_AlloyX_SimpleFlat: <none>;
  var Part_Mk2_AlloyX_MediumFlat: <none>;
  var Part_Mk2_AlloyX_DoubleFlat: <none>;
  var Cockpit_0: <none>;
  var Cockpit_LR1: <none>;
  var Cockpit_AE1: <none>;
  var Cockpit_MK1: <none>;
  var Cockpit_DA1: <none>;
  var Cockpit_LR2PH: <none>;
  var Cockpit_AE2PH: <none>;
  var Cockpit_MK2: <none>;
  var Cockpit_LR3: <none>;
  var Cockpit_AE3: <none>;
  var Cockpit_MK3: <none>;
  var Thruster_0: <none>;
  var Booster_0: <none>;
  var Thruster_1: <none>;
  var Thruster_2: <none>;
  var Thruster_AE1: <none>;
  var Thruster_MK1: <none>;
  var Thruster_DA1: <none>;
  var Light_Steel_02: <none>;
  var Light_Steel_03: <none>;
  var Light_Steel_04: <none>;
  var Airframe_Small: <none>;
  var BlastingMissile: <none>;
  var SeekerMissile: <none>;
  var AntiMatterMissilePH: <none>;
  var Cartridges: <none>;
  var BeaconPH: <none>;
  var PathwayAmmo: <none>;
  var LockedCapsulePH: <none>;
  var HypergateBeaconPH: <none>;
  var Patch_BatteryMultiplicator1: <none>;
  var Patch_BatteryMultiplicator2: <none>;
  var Patch_BatteryMultiplicator3: <none>;
  var Patch_HeatAbsorber1: <none>;
  var Patch_HeatAbsorber2PH: <none>;
  var Patch_HeatAbsorber3: <none>;
  var Patch_SystemIntegration1: <none>;
  var Patch_SystemIntegration2PH: <none>;
  var Patch_SystemIntegration3: <none>;
  var Patch_PowerEfficiency1: <none>;
  var Patch_PowerEfficiency2PH: <none>;
  var Patch_PowerEfficiency3: <none>;
  var Patch_MiningPower1: <none>;
  var Patch_MiningPower2PH: <none>;
  var Patch_MiningPower3: <none>;
  var Patch_MiningTier1PH: <none>;
  var Patch_MiningTier2PH: <none>;
  var Patch_FuelEfficiency1: <none>;
  var Patch_FuelEfficiency2PH: <none>;
  var Patch_FuelEfficiency2PH1: <none>;
  var Patch_PowerProduction1: <none>;
  var Patch_PowerProduction2PH: <none>;
  var Patch_PowerProduction3: <none>;
  var Patch_EdgeExplorer1: <none>;
  var Patch_EdgeExplorer2: <none>;
  var Patch_MagPlasma1: <none>;
  var Patch_MagPlasma2: <none>;
  var Patch_MagPlasma3: <none>;
  var Patch_FTLDodge1: <none>;
  var Patch_FTLDodge2: <none>;
  var Patch_FTLDodge3: <none>;
  var Patch_Charted1: <none>;
  var Patch_Charted2: <none>;
  var Patch_Charted3: <none>;
  var Patch_LastYield: <none>;
  var Patch_IncreasedOutput1: <none>;
  var Patch_IncreasedOutput2: <none>;
  var Patch_IncreasedOutput3: <none>;
  var Patch_RareFind1: <none>;
  var Patch_RareFind2: <none>;
  var Patch_RareFind3: <none>;
  var Patch_RadarRange1: <none>;
  var Patch_RadarRange2: <none>;
  var Patch_RadarRange3: <none>;
  var Patch_BarrierToughness1: <none>;
  var Patch_BarrierToughness2: <none>;
  var Patch_BarrierToughness3: <none>;
  var BaseHQ_Kit: <none>;
  var BaseHQ: <none>;
  var BaseHQ2: <none>;
  var BaseHQ_Corpo: <none>;
  var AtmoDomePH: <none>;
  var ObservatoryPH: <none>;
  var FTLGathererPH: <none>;
  var LaboPH: <none>;
  var Extractor0: <none>;
  var LiquidExtractor: <none>;
  var Extractor1PH: <none>;
  var DecoTest: <none>;
  var DecoPirate: <none>;
  var DecoDiver: <none>;
  var DecoPlanet: <none>;
  var DecoSakura: <none>;
  var DecoSnake: <none>;
  var DecoTranscendance: <none>;
  var FuelGenerator0: <none>;
  var FuelGenerator1PH: <none>;
  var PowerTransmitterPH: <none>;
  var SolarGenerator0: <none>;
  var FusionCentral0PH: <none>;
  var BatteryArray: <none>;
  var HeatRecouper_BuildingPH: <none>;
  var SunStationPH: <none>;
  var Pylon0: <none>;
  var Cable0: <none>;
  var Smelter0: <none>;
  var SmelterSA: <none>;
  var Factory0: <none>;
  var Factory2: <none>;
  var ChemicalFactory: <none>;
  var Crystaliser0: <none>;
  var Farm0PH: <none>;
  var AntimatterSynthPH: <none>;
  var RecyclingPlant: <none>;
  var Warehouse: <none>;
  var Chest: <none>;
  var Organiser: <none>;
  var Cistern: <none>;
  var BottlingPlant: <none>;
  var FTLCistern: <none>;
  var LandingPad0: <none>;
  var ShuttlePad0PH: <none>;
  var Shipyard0: <none>;
  var PathwayHolder: <none>;
  var HypergatePH: <none>;
  var Drone0: <none>;
  var Shuttle0: <none>;
  var Shuttle1PH: <none>;
  var PShuttlePH: <none>;
  var ConstructionTool: <none>;
  var DismantlingTool: <none>;
  var MovingTool: <none>;
  var FarmingTool: <none>;
  var CritterPheromonPH: <none>;
  var ThermoSuit: <none>;
  var HeatSuit: <none>;
  var ColdSuitPH: <none>;
  var RadSuit: <none>;
  var RecycleSteel: <none>;
  var RecycleAlu: <none>;
  var RecycleIron: <none>;
  var RecycleTitanium: <none>;
  var RecycleBuilding: <none>;
  var RecycleSystem: <none>;
  var RecycleSteelHull: <none>;
  var BeaconKeyPricer: <none>;
  var Deprecated: <none>;
  var StudySandstone: <none>;
  var StudyCalcite: <none>;
  var StudyKaolinite: <none>;
  var StudyElmerium: <none>;
  var StudyTurquoise: <none>;
  var StudyCinnabar: <none>;
  var StudyCalcifiedInvariant: <none>;
  var StudyHematite: <none>;
  var StudyQuartz: <none>;
  var StudyGraphite: <none>;
  var StudyDiamond: <none>;
  var StudyAquamarine: <none>;
  var StudyEmerald: <none>;
  var StudyMalachite: <none>;
  var StudyAzurite: <none>;
  var StudyPyrite: <none>;
  var StudySpaceWheat_Raw: <none>;
  var StudySpaceWheat_PlainPulp: <none>;
  var StudySpaceWheat_SourPulp: <none>;
  var StudySpaceWheat_SourPulp1: <none>;
  var StudyRockwood_Seed: <none>;
  var StudyQuestFakeArtefact: <none>;
  var Dismantle_B_ControlBase: <none>;
  var Dismantle_B_ControlBase2: <none>;
  var Dismantle_B_ControlBase2PH: <none>;
  var Dismantle_B_ControlBase3: <none>;
  var Dismantle_B_Extractor: <none>;
  var Dismantle_B_LiquidExtractor: <none>;
  var Dismantle_B_StandaloneFoundation: <none>;
  var Dismantle_B_Generator: <none>;
  var Dismantle_B_PowerTransmiterPH: <none>;
  var Dismantle_B_SolarPanel: <none>;
  var Dismantle_B_Battery: <none>;
  var Dismantle_B_ElectricPillar: <none>;
  var Dismantle_B_Connector: <none>;
  var Dismantle_B_Smelter: <none>;
  var Dismantle_B_SmelterSA: <none>;
  var Dismantle_B_Factory1: <none>;
  var Dismantle_B_Factory2: <none>;
  var Dismantle_B_ChemFactory: <none>;
  var Dismantle_B_Crystaliser: <none>;
  var Dismantle_B_Farm: <none>;
  var Dismantle_B_Warehouse: <none>;
  var Dismantle_B_Organiser: <none>;
  var Dismantle_B_Chest: <none>;
  var Dismantle_B_Labo: <none>;
  var Dismantle_B_Cistern: <none>;
  var Dismantle_B_BottlingPlant: <none>;
  var Dismantle_B_RecyclingPlant: <none>;
  var Dismantle_B_FTLCistern: <none>;
  var Dismantle_B_LandingPad: <none>;
  var Dismantle_B_Shipyard: <none>;
  var Dismantle_B_ShuttlePad: <none>;
  var Dismantle_B_PathwayHolder: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Craft_Impl_ extends hl.Class {

  dynamic function get_categoryId(): <none> {
    return this.category;
  }

  dynamic function get_lootLevel(): other {
    return this.lootLevel;
  }

  dynamic function get_unlockType(): Int {
    return this.unlockType;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_outputs(): hl.types.ArrayObj {
    return this.outputs;
  }

  dynamic function get_category(): other {
    if (this.category == null) {
      return null;
    }
    // resolve@551
    return $Data.itemType.resolve(this.category, null, null);
  }

  dynamic function get_note(): <none> {
    return this.note;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_inputs(): hl.types.ArrayObj {
    return this.inputs;
  }

  dynamic function get_where(): other {
    // resolve@551
    return $Data.itemTag.resolve(this.where, null, null);
  }

  dynamic function get_index(): Int {
    return this.index;
  }

  dynamic function get_whereId(): <none> {
    return this.where;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$ContractGuid_Impl_ extends hl.Class {

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.contract.getUID(this);
  }

  dynamic function getKind(): <none> {
    // get@1754
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.contract.byId.get(kind).guid);
  }
}

class _Data.$ContractKind_Impl_ extends hl.Class {
  var Deprecated: <none>;
  var Tuto: <none>;
  var Tuto_Material_Iron: <none>;
  var Tuto_Material_Copper: <none>;
  var Tuto_Material_Alu: <none>;
  var Helicon_1_Licence_Catchup: <none>;
  var Helicon_2_Licence_Beam: <none>;
  var Helicon_2_Licence_Plate: <none>;
  var Helicon_2_Licence_Coil: <none>;
  var Helicon_2_Licence_Motor: <none>;
  var Helicon_3_Licence_Actuator: <none>;
  var Helicon_3_Licence_OrganicBottles: <none>;
  var Helicon_3_Licence_Elmerium: <none>;
  var Horizon_3_Licence_Beam: <none>;
  var Horizon_3_Licence_Batteries: <none>;
  var Horizon_3_Licence_Actuator: <none>;
  var Horizon_4_Licence_Beam: <none>;
  var Horizon_4_Licence_Levinium: <none>;
  var Horizon_4_Licence_ModuleKit: <none>;
  var Helicon_2_Plate: <none>;
  var Helicon_2_Silicium: <none>;
  var Helicon_2_Beam: <none>;
  var Helicon_2_Sheet: <none>;
  var Helicon_2_Wire: <none>;
  var Helicon_2_Sheet2: <none>;
  var Helicon_2_Gunpowder: <none>;
  var Helicon_2_ThermalSheet: <none>;
  var Helicon_3_SupportCasing: <none>;
  var Helicon_3_Cartridge: <none>;
  var Helicon_3_MicroChip: <none>;
  var Helicon_3_SmallModuleKit: <none>;
  var Helicon_3_Coil: <none>;
  var Helicon_4_WaterBottle: <none>;
  var Helicon_4_MissileFrame: <none>;
  var Helicon_4_SmallSteelCasing: <none>;
  var Helicon_4_MercuryBottle: <none>;
  var Raqmu_2_OverclockedLaser: <none>;
  var Raqmu_2_ScanalyserBeta: <none>;
  var Raqmu_2_Reactive: <none>;
  var Raqmu_2_Cargo: <none>;
  var Raqmu_2_StarterModule: <none>;
  var Raqmu_4_ScrappyPioneer: <none>;
  var Raqmu_4_OverclockedHiPi: <none>;
  var Raqmu_4_FuelGenerator: <none>;
  var Raqmu_4_SolarPanel: <none>;
  var Raqmu_4_Thrusters: <none>;
  var Nemea_2_Plate: <none>;
  var Nemea_2_Silicium: <none>;
  var Nemea_2_Beam: <none>;
  var Nemea_2_BTitanium: <none>;
  var Nemea_2_ThermalSheet: <none>;
  var Nemea_3_SupportCasing: <none>;
  var Nemea_3_Cartridge: <none>;
  var Nemea_3_MicroChip: <none>;
  var Nemea_3_LargeModuleKit: <none>;
  var Nemea_3_Sheet3: <none>;
  var Nemea_3_Beam2: <none>;
  var Nemea_4_WaterBottle: <none>;
  var Nemea_4_MissileFrame: <none>;
  var Nemea_4_SmallSteelCasing: <none>;
  var Nemea_4_ChemicalBattery: <none>;
  var Nemea_4_MercuryBottle: <none>;
  var Nemea_5_SolarCell: <none>;
  var Nemea_5_Motor: <none>;
  var Nemea_5_Drones: <none>;
  var Nemea_5_SmallTitaniumCasing: <none>;
  var Nemea_5_ModuleKit: <none>;
  var Horizon_2_Plate: <none>;
  var Horizon_2_Silicium: <none>;
  var Horizon_2_Beam: <none>;
  var Horizon_2_BTitanium: <none>;
  var Horizon_2_ThermalSheet: <none>;
  var Horizon_3_SupportCasing: <none>;
  var Horizon_3_Cartridge: <none>;
  var Horizon_3_MicroChip: <none>;
  var Horizon_3_LargeModuleKit: <none>;
  var Horizon_3_Sheet: <none>;
  var Horizon_3_Beam: <none>;
  var Horizon_4_WaterBottle: <none>;
  var Horizon_4_MissileFrame: <none>;
  var Horizon_4_SmallSteelCasing: <none>;
  var Horizon_4_ChemicalBattery: <none>;
  var Horizon_4_MercuryBottle: <none>;
  var Horizon_5_SolarCell: <none>;
  var Horizon_5_Motor: <none>;
  var Horizon_5_Drones: <none>;
  var Horizon_5_SmallTitaniumCasing: <none>;
  var Horizon_5_ModuleKit: <none>;
  var Syracuse_3_Quartz: <none>;
  var Syracuse_3_Graphite: <none>;
  var Syracuse_3_Pyrite: <none>;
  var Syracuse_3_Hematite: <none>;
  var Syracuse_3_Aquamarine: <none>;
  var Syracuse_3_Graphene: <none>;
  var Syracuse_3_Focuser: <none>;
  var Syracuse_5_Ethanol: <none>;
  var Syracuse_5_Diamond: <none>;
  var Syracuse_5_Emerald: <none>;
  var Syracuse_5_AzuriteMalachite: <none>;
  var Syracuse_5_Focuser2: <none>;
  var Syracuse_5_Graphenoid: <none>;
  var Syracuse_5_Protein: <none>;
  var Assembly_Bolt_2: <none>;
  var Assembly_Wire_2: <none>;
  var Assembly_Bolt_3: <none>;
  var Assembly_Wire_3: <none>;
  var Assembly_Sheet_3: <none>;
  var Assembly_Semiconductor_3: <none>;
  var Assembly_Concrete_3: <none>;
  var Assembly_WireNSemiconductor_3: <none>;
  var Assembly_SheetNBolt_3: <none>;
  var Assembly_Radar_3: <none>;
  var Assembly_Storage_3: <none>;
  var Assembly_WireNSemiconductor_4: <none>;
  var Assembly_WireNSemiconductor_4_Days: <none>;
  var Assembly_WireNSemiconductor_4_Weeks: <none>;
  var Assembly_SheetNBolt_4: <none>;
  var Assembly_SheetNBolt_4_Days: <none>;
  var Assembly_SheetNBolt_4_Weeks: <none>;
  var Assembly_ModuleKit_4: <none>;
  var Assembly_ModuleKit_4_Days: <none>;
  var Assembly_ModuleKit_4_Weeks: <none>;
  var Assembly_Coil_4: <none>;
  var Assembly_Coil_4_Days: <none>;
  var Assembly_Coil_4_Weeks: <none>;
  var Assembly_Plate_4: <none>;
  var Assembly_Plate_4_Days: <none>;
  var Assembly_Plate_4_Weeks: <none>;
  var Assembly_Beam_4: <none>;
  var Assembly_Beam_4_Days: <none>;
  var Assembly_Beam_4_Weeks: <none>;
  var Assembly_Ammo_4: <none>;
  var Assembly_Ammo_4_Days: <none>;
  var Assembly_Ammo_4_Weeks: <none>;
  var Assembly_Missile_4: <none>;
  var Assembly_Missile_4_Days: <none>;
  var Assembly_Missile_4_Weeks: <none>;
  var Assembly_Motor_4_Days: <none>;
  var Assembly_Motor_4_Weeks: <none>;
  var Assembly_ModuleKit2_4_Days: <none>;
  var Assembly_ModuleKit2_4_Weeks: <none>;
  var Crystal_Quartz_3: <none>;
  var Crystal_Hematite_3: <none>;
  var Crystal_Graphite_3: <none>;
  var Crystal_Pyrite_3: <none>;
  var Crystal_Quartz_4: <none>;
  var Crystal_Quartz_4_Days: <none>;
  var Crystal_Quartz_4_Weeks: <none>;
  var Crystal_Hematite_4: <none>;
  var Crystal_Hematite_4_Days: <none>;
  var Crystal_Hematite_4_Weeks: <none>;
  var Crystal_Graphite_4: <none>;
  var Crystal_Graphite_4_Days: <none>;
  var Crystal_Graphite_4_Weeks: <none>;
  var Crystal_Pyrite_4: <none>;
  var Crystal_Pyrite_4_Days: <none>;
  var Crystal_Pyrite_4_Weeks: <none>;
  var Crystal_Aquamarine_4: <none>;
  var Crystal_Aquamarine_4_Days: <none>;
  var Crystal_Aquamarine_4_Weeks: <none>;
  var Assembly_Focuser_4_Days: <none>;
  var Assembly_Focuser_4_Weeks: <none>;
  var Crystal_Emerald_5_Days: <none>;
  var Crystal_Emerald_5_Month: <none>;
  var Crystal_Malachite_5_Days: <none>;
  var Crystal_Malachite_5_Month: <none>;
  var Crystal_Diamond_5: <none>;
  var Crystal_Diamond_5_Month: <none>;
  var Comp_Material_Iron_2: <none>;
  var Comp_Material_Copper_2: <none>;
  var Comp_Material_Alu_2: <none>;
  var Comp_Material_Iron_3: <none>;
  var Comp_Material_Copper_3: <none>;
  var Comp_Material_Alu_3: <none>;
  var Comp_Material_Silicum_3: <none>;
  var Comp_Material_Titanium_3: <none>;
  var Comp_Material_Iron_4: <none>;
  var Comp_Material_Iron_4_Days: <none>;
  var Comp_Material_Iron_4_Weeks: <none>;
  var Comp_Material_Copper_4: <none>;
  var Comp_Material_Copper_4_Days: <none>;
  var Comp_Material_Copper_4_Weeks: <none>;
  var Comp_Material_Alu_4: <none>;
  var Comp_Material_Alu_4_Days: <none>;
  var Comp_Material_Alu_4_Weeks: <none>;
  var Comp_Material_Silicum_4: <none>;
  var Comp_Material_Silicum_4_Days: <none>;
  var Comp_Material_Silicum_4_Weeks: <none>;
  var Comp_Material_Titanium_4: <none>;
  var Comp_Material_Titanium_4_Days: <none>;
  var Comp_Material_Titanium_4_Weeks: <none>;
  var Comp_Material_Steel_4_Days: <none>;
  var Comp_Material_Steel_4_Weeks: <none>;
  var Helicon_4_Licence_Beam3: <none>;
  var Helicon_4_Licence_Levinium: <none>;
  var Helicon_4_Licence_ModuleKit: <none>;
  var Helicon_3_Licence_Beam2: <none>;
  var Helicon_3_Licence_Batteries: <none>;
  var Helicon_5_SolarCell: <none>;
  var Helicon_5_Motor: <none>;
  var Helicon_5_Drones: <none>;
  var Helicon_5_SmallTitaniumCasing: <none>;
  var Helicon_5_ModuleKit: <none>;
  var Helicon_4_ChemicalBattery: <none>;
  var Helicon_3_LargeModuleKit: <none>;
  var Helicon_3_Sheet3: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Contract_Impl_ extends hl.Class {

  dynamic function get_items(): hl.types.ArrayObj {
    return this.items;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_level(): Int {
    return this.level;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_client(): other {
    if (this.client == null) {
      return null;
    }
    // resolve@551
    return $Data.faction.resolve(this.client, null, null);
  }

  dynamic function get_duration(): Float {
    return this.duration;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_title(): <none> {
    return this.title;
  }

  dynamic function get_clientId(): <none> {
    return this.client;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_npcId(): <none> {
    return this.npc;
  }

  dynamic function get_creditFormula(): Float {
    return this.creditFormula;
  }

  dynamic function get_rewards(): hl.types.ArrayObj {
    return this.rewards;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$Contract_items_Impl_ extends hl.Class {

  dynamic function get_qty(): Int {
    return this.qty;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }
}

class _Data.$Contract_props_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_creditFactor(): other {
    return this.creditFactor;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_missions(): hl.types.ArrayObj {
    return this.missions;
  }

  dynamic function get_maxLevel(): other {
    return this.maxLevel;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_maxCompletionsPerCycle(): other {
    return this.maxCompletionsPerCycle;
  }
}

class _Data.$Contract_props_missions_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function get_mission(): other {
    if (this.mission == null) {
      return null;
    }
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Contract_rewards_Impl_ extends hl.Class {

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_count(): Int {
    return this.count;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Craft_outputs_Impl_ extends hl.Class {

  dynamic function get_max(): other {
    return this.max;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_qty(): other {
    return this.qty;
  }
}

class _Data.$Craft_inputs_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_storageOverride(): other {
    return this.storageOverride;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_qty(): Int {
    return this.qty;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Craft_props_Impl_ extends hl.Class {

  dynamic function get_manualTimeFactor(): other {
    return this.manualTimeFactor;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_addedValue(): other {
    return this.addedValue;
  }

  dynamic function get_manualTime(): other {
    return this.manualTime;
  }

  dynamic function get_craftTimeFactor(): other {
    return this.craftTimeFactor;
  }

  dynamic function get_autoTime(): other {
    return this.autoTime;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_lootLevelModifier(): other {
    return this.lootLevelModifier;
  }

  dynamic function get_scienceLevels(): hl.types.ArrayObj {
    return this.scienceLevels;
  }

  dynamic function get_manualCost(): other {
    return this.manualCost;
  }

  dynamic function get_autoPowerCost(): other {
    return this.autoPowerCost;
  }

  dynamic function get_proba(): other {
    return this.proba;
  }
}

class _Data.$Craft_props_scienceLevels_Impl_ extends hl.Class {

  dynamic function get_time(): Float {
    return this.time;
  }

  dynamic function get_count(): Int {
    return this.count;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_xp(): Int {
    return this.xp;
  }
}

class _Data.$SkillKind_Impl_ extends hl.Class {
  var Empty: <none>;
  var GenericMessage: <none>;
  var Progression: <none>;
  var Ship: <none>;
  var ResGenCsv: <none>;
  var Debug: <none>;
  var BaseBuilding: <none>;
  var Persona: <none>;
  var Combat: <none>;
  var Corpo: <none>;
  var Base: <none>;
  var AnySkill: <none>;
  var AnyCombatSkill: <none>;
  var EmptySlot: <none>;
  var Mine: <none>;
  var MinerAttack: <none>;
  var MiningMissile: <none>;
  var MissileAttack: <none>;
  var GunFire: <none>;
  var RadarPing: <none>;
  var DetectItem: <none>;
  var Travel: <none>;
  var Scan: <none>;
  var FluidGather: <none>;
  var UnlockShip: <none>;
  var FuelGenerator: <none>;
  var Nitrogenerator: <none>;
  var Shield: <none>;
  var OnBoardSmelter: <none>;
  var TeleportBack: <none>;
  var DeployPathwayExit: <none>;
  var StandGround: <none>;
  var KeepDistance: <none>;
  var Evasion: <none>;
  var Slippery: <none>;
  var Dismantle: <none>;
  var Deploy: <none>;
  var MoveBuilding: <none>;
  var TeleportToShip: <none>;
  var DeployBeacon: <none>;
  var PlantSeed: <none>;
  var Exit: <none>;
  var DropItems: <none>;
  var RequestDock: <none>;
  var StationEditShip: <none>;
  var DroneRouteSetup: <none>;
  var Workshop: <none>;
  var SolarPanel: <none>;
  var Laboratory: <none>;
  var Depot: <none>;
  var GameplayInstance: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Skill_Impl_ extends hl.Class {

  dynamic function get_texts(): hl.types.ArrayObj {
    return this.texts;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$AffinityKind_Impl_ extends hl.Class {
  var StandGround: <none>;
  var KeepDistance: <none>;
  var Slippery: <none>;
  var Evasion: <none>;
  var LongRangeFront: <none>;
  var LongRangeFlank: <none>;
  var LongRangeBack: <none>;
  var ShortRangeFront: <none>;
  var ShortRangeFlank: <none>;
  var ShortRangeBack: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Affinity_Impl_ extends hl.Class {

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_values(): hl.types.ArrayObj {
    return this.values;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Affinity_values_Impl_ extends hl.Class {

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_state(): Int {
    return this.state;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Skill_props_Impl_ extends hl.Class {

  dynamic function get_action(): <none> {
    return this.action;
  }

  dynamic function get_tags(): hl.types.ArrayObj {
    return this.tags;
  }

  dynamic function get_positioningTransitions(): hl.types.ArrayObj {
    return this.positioningTransitions;
  }

  dynamic function get_affinity(): other {
    // resolve@551
    return $Data.affinity.resolve(this.affinity, null, null);
  }

  dynamic function get_attachmentTypeText(): <none> {
    return this.attachmentTypeText;
  }

  dynamic function get_displayAttributes(): hl.types.ArrayObj {
    return this.displayAttributes;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_affinityId(): <none> {
    return this.affinity;
  }

  dynamic function get_allowedLocations(): other {
    return this.allowedLocations;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_isCombatSkill(): other {
    return this.isCombatSkill;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_tag(): other {
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }

  dynamic function get_context(): other {
    return this.context;
  }

  dynamic function get_tagId(): <none> {
    return this.tag;
  }
}

class _Data.$Skill_props_displayAttributes_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }
}

class _Data.$Skill_props_positioningTransitions_Impl_ extends hl.Class {

  dynamic function get_values(): hl.types.ArrayObj {
    return this.values;
  }

  dynamic function get_currentState(): Int {
    return this.currentState;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_onlyIfTargeting(): other {
    return this.onlyIfTargeting;
  }
}

class _Data.$Skill_props_tags_Impl_ extends hl.Class {

  dynamic function get_tagId(): <none> {
    return this.tag;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_tag(): other {
    if (this.tag == null) {
      return null;
    }
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }
}

class _Data.$Skill_props_positioningTransitions_values_Impl_ extends hl.Class {

  dynamic function get_nextState(): Int {
    return this.nextState;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): other {
    return this.value;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_combatManeuverScale(): other {
    return this.combatManeuverScale;
  }
}

class _Data.$Skill_textsKind_Impl_ extends hl.Class {
  var OperationFailed: <none>;
  var NotEnoughMoney: <none>;
  var UnavailableShip: <none>;
  var AccessDenied: <none>;
  var Engaged: <none>;
  var NoAmmo: <none>;
  var NoAmmoSelected: <none>;
  var NotEnoughItem: <none>;
  var OutOfRange: <none>;
  var DeprecatedSkill: <none>;
  var Dead: <none>;
  var InvalidData: <none>;
  var UserNotFound: <none>;
  var NotEnoughLicensePoints: <none>;
  var NoCorpoRight: <none>;
  var NameAlreadyTaken: <none>;
  var NoPower: <none>;
  var NoItemSelected: <none>;
  var CannotLocateInstance: <none>;
  var LocateInstanceAddedBeacon: <none>;
  var CannotLocateAbandonedBase: <none>;
  var LocateAbandonedBaseAddedBeacon: <none>;
  var DiscoverItem: <none>;
  var PermitScienceLevel: <none>;
  var PermitUnknownItem: <none>;
  var PermitAttributeLevel: <none>;
  var Overheat: <none>;
  var CriticalHeat: <none>;
  var Freeze: <none>;
  var CriticalCold: <none>;
  var Overweight: <none>;
  var StructureDamages: <none>;
  var LowPower: <none>;
  var NoLightPowerProduction: <none>;
  var AllItemsDisabled: <none>;
  var InvalidName: <none>;
  var CantRetrieveTooFar: <none>;
  var RetrievedAtDock: <none>;
  var RetrievedStored: <none>;
  var Generated: <none>;
  var AlreadyGenerated: <none>;
  var CopiedToClipboard: <none>;
  var ConnectorOutOfRange: <none>;
  var MaxConnectorAmount: <none>;
  var AbandonNotAllowed: <none>;
  var NotAllowedLocation: <none>;
  var HoldingSomething: <none>;
  var NoTarget: <none>;
  var TargetTooFar: <none>;
  var PointBlankInLongRange: <none>;
  var NotDropWeaponInEvasion: <none>;
  var DropWeaponNoEnemyBehind: <none>;
  var AlreadyInCorpo: <none>;
  var CorpoCantLeave: <none>;
  var GroupIsUsed: <none>;
  var GroupInvalidName: <none>;
  var CantAcceptContract: <none>;
  var TooManyContracts: <none>;
  var TransferTooManyBases: <none>;
  var TransferTooManyShips: <none>;
  var MissingPermitRequires: <none>;
  var TransferUnauthorizedBuilding: <none>;
  var CantTransferLastShip: <none>;
  var CorpoCantDestroyOwned: <none>;
  var CantTransferShipInUse: <none>;
  var Disabled: <none>;
  var Unscanned: <none>;
  var Gravite: <none>;
  var UseExplosives: <none>;
  var UseExtractor: <none>;
  var UseFluidGather: <none>;
  var TierDifference: <none>;
  var UnvalidTarget: <none>;
  var TooHighOnPlanet: <none>;
  var NoTargetShipFound: <none>;
  var NoAttachment: <none>;
  var NoFTLEngine: <none>;
  var NoFTLActive: <none>;
  var NoFTLOrbit: <none>;
  var NoFluidStorage: <none>;
  var NoTankAvailable: <none>;
  var NoFluidToGather: <none>;
  var NoFluidInGeyser: <none>;
  var FullPower: <none>;
  var NoReturnSpot: <none>;
  var DestinationAbandoned: <none>;
  var DestinationDismantled: <none>;
  var NoPathwayHolder: <none>;
  var CloseToObstacle: <none>;
  var ChooseTarget: <none>;
  var Action: <none>;
  var ErrorBuildings: <none>;
  var ErrorAbandon: <none>;
  var ShuttlePadTransit: <none>;
  var ErrorNoAccess: <none>;
  var InvalidShipDocked: <none>;
  var NoNearSpaceBase: <none>;
  var NoNearOwnedSpaceBase: <none>;
  var NearSpaceBase: <none>;
  var NearInstance: <none>;
  var UnsuitableTerrain: <none>;
  var NeedResource: <none>;
  var NeedScanResource: <none>;
  var ResourceOccupied: <none>;
  var TooCloseBuilding: <none>;
  var OutsideFoundation: <none>;
  var NotExposedToLight: <none>;
  var NotEnoughBuildPoints: <none>;
  var NotEnoughDecoPoints: <none>;
  var MaximumBasesReachedPlayer: <none>;
  var MaximumBasesReachedCorpo: <none>;
  var Obstructed: <none>;
  var OverPlayer: <none>;
  var OverResource: <none>;
  var GroundNotFlat: <none>;
  var Underwater: <none>;
  var NoDepositNearby: <none>;
  var BaseInTheDark: <none>;
  var NoMoreBeacon: <none>;
  var WrongOwner: <none>;
  var NotAllowed: <none>;
  var DropPosTooFar: <none>;
  var NoAvailableSlots: <none>;
  var AlreadyDocked: <none>;
  var LowIntegrity: <none>;
  var LowHull: <none>;
  var LowForce: <none>;
  var LowSystemSupport: <none>;
  var LowPowerProduction: <none>;
  var LowPowerStorage: <none>;
  var CockpitConsistency: <none>;
  var HanglingPieces: <none>;
  var CollidingPieces: <none>;
  var MissingItems: <none>;
  var MaximumShipsReachedPlayer: <none>;
  var MaximumShipsReachedCorpo: <none>;
  var TooManyItemTag: <none>;
  var EmptyShip: <none>;
  var MaxDecorativePointsExceeded: <none>;
  var ValidTarget: <none>;
  var InvalidTarget: <none>;
  var ItemNotProduced: <none>;
  var ItemNotReceived: <none>;
  var RouteAlreadyExists: <none>;
  var MaxOutputRoutesExceeded: <none>;
  var MaxInputRoutesExceeded: <none>;
  var RouteCreated: <none>;
  var InvalidRecipe: <none>;
  var MissingResources: <none>;
  var OutputFull: <none>;
  var InvalidParameters: <none>;
  var AlreadyCrafting: <none>;
  var FeeOwed: <none>;
  var CraftFinished: <none>;
  var MaximumScienceLevel: <none>;
  var CantStudyMore: <none>;
  var AlreadyRunning: <none>;
  var NotInInstance: <none>;
  var ConfirmLeave: <none>;
  var MissionOverOverlayMessage: <none>;
  var MissionOver: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Skill_texts_Impl_ extends hl.Class {

  dynamic function get_kind(): <none> {
    return this.kind;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_text(): <none> {
    return this.text;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Skill_attributes_Impl_ extends hl.Class {

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function get_value(): Float {
    return this.value;
  }
}

class _Data.$PermitGuid_Impl_ extends hl.Class {

  dynamic function getKind(): <none> {
    // get@1917
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.permit.getUID(this);
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.permit.byId.get(kind).guid);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }
}

class _Data.$PermitKind_Impl_ extends hl.Class {
  var Locked: <none>;
  var Deprecated: <none>;
  var P_Modular0: <none>;
  var P_SheetAndCargo: <none>;
  var P_ShipColors: <none>;
  var P_ShipDecals: <none>;
  var P_CrystalOptic: <none>;
  var P_ElectricMotors: <none>;
  var P_Explosives: <none>;
  var P_Asteroid: <none>;
  var P_FirstBase: <none>;
  var P_PowerBasic: <none>;
  var P_EngineCrafting: <none>;
  var P_BaseFactory: <none>;
  var P_ShipCrafting: <none>;
  var P_ShipCrafting2: <none>;
  var P_Levinium: <none>;
  var P_ShipCrafting3: <none>;
  var P_Modular2: <none>;
  var P_Modular3: <none>;
  var P_Plumbing: <none>;
  var P_Module_Placeholder: <none>;
  var P_VanadiumBattery: <none>;
  var P_Bottling: <none>;
  var P_AutoControl: <none>;
  var P_Iron: <none>;
  var P_Iron2: <none>;
  var P_Copper: <none>;
  var P_Copper2: <none>;
  var P_Zirco: <none>;
  var P_Zirco2: <none>;
  var P_Titanium: <none>;
  var P_Titanium2: <none>;
  var P_Aluminium: <none>;
  var P_Aluminium_Nugget: <none>;
  var P_Platinum: <none>;
  var P_Platinum_Nugget: <none>;
  var P_Tungsten: <none>;
  var P_Tungsten_Nugget: <none>;
  var P_Vanadium: <none>;
  var P_Silver: <none>;
  var P_ThermalPlating: <none>;
  var P_ThermalPlating2: <none>;
  var P_Vitriol: <none>;
  var P_VitriolBottling: <none>;
  var P_VitriolBottle: <none>;
  var P_Brine: <none>;
  var P_BrineBottling: <none>;
  var P_BrineBottle: <none>;
  var P_EthanolBottling: <none>;
  var P_EthanolBottle: <none>;
  var P_XenoticOilBottling: <none>;
  var P_XenoticOilBottle: <none>;
  var P_ThermalPasteBottling: <none>;
  var P_ThermalPasteBottle: <none>;
  var P_MercuryBottling: <none>;
  var P_MercuryBottle: <none>;
  var P_WaterBottling: <none>;
  var P_WaterBottle: <none>;
  var P_WoolyKorn: <none>;
  var P_DreamSporule: <none>;
  var P_Elmerium: <none>;
  var P_Calcite: <none>;
  var P_Silicium: <none>;
  var P_Kaolinite: <none>;
  var P_CalcifiedInvariant: <none>;
  var P_Turquoise: <none>;
  var P_Cinnabar: <none>;
  var P_QuartzCrystal1: <none>;
  var P_QuartzCrystal2: <none>;
  var P_QuartzCrystal3: <none>;
  var P_QuartzCrystal4: <none>;
  var P_HematiteCrystal1: <none>;
  var P_HematiteCrystal2: <none>;
  var P_HematiteCrystal3: <none>;
  var P_GraphiteCrystal1: <none>;
  var P_GraphiteCrystal2: <none>;
  var P_GraphiteCrystal3: <none>;
  var P_GraphiteCrystal4: <none>;
  var P_Pyrite1: <none>;
  var P_Pyrite2: <none>;
  var P_Pyrite3: <none>;
  var P_Pyrite4: <none>;
  var P_DiamondCrystal1: <none>;
  var P_DiamondCrystal2: <none>;
  var P_AquamarineCrystal1: <none>;
  var P_AquamarineCrystal2: <none>;
  var P_AquamarineCrystal3: <none>;
  var P_AquamarineCrystal4: <none>;
  var P_EmeraldCrystal1: <none>;
  var P_EmeraldCrystal2: <none>;
  var P_AzuriteCrystal1: <none>;
  var P_AzuriteMalachiteCrystal2: <none>;
  var P_AzuriteMalachiteCrystal3: <none>;
  var P_AzuriteCrystal4: <none>;
  var P_MalachiteCrystal1: <none>;
  var P_MalachiteCrystal2: <none>;
  var P_MalachiteCrystal3: <none>;
  var P_MalachiteCrystal4: <none>;
  var P_WheatFarming: <none>;
  var P_WheatFarmingSeed2: <none>;
  var P_WheatFarmingPlain: <none>;
  var P_WheatFarmingSour: <none>;
  var P_WheatFarmingFrost: <none>;
  var P_RockwoodFarming: <none>;
  var P_Exploration1: <none>;
  var P_Exploration2: <none>;
  var P_Exploration3: <none>;
  var P_Exploration4: <none>;
  var P_Exploration5: <none>;
  var P_Exploration6: <none>;
  var P_Exploration7: <none>;
  var P_Exploration8: <none>;
  var P_Exploration9: <none>;
  var P_Exploration10: <none>;
  var P_Social1: <none>;
  var P_Social2: <none>;
  var P_Social3: <none>;
  var P_Social4: <none>;
  var P_Social5: <none>;
  var P_Combat1: <none>;
  var P_Combat2: <none>;
  var P_Combat3: <none>;
  var P_Combat4: <none>;
  var P_Combat5: <none>;
  var P_Combat6: <none>;
  var P_Combat7: <none>;
  var P_Combat8: <none>;
  var P_Combat9: <none>;
  var P_Combat10: <none>;
  var P_Technology1: <none>;
  var P_Technology2: <none>;
  var P_Technology3: <none>;
  var P_Technology4: <none>;
  var P_Technology5: <none>;
  var P_Technology6: <none>;
  var P_Technology7: <none>;
  var P_Technology8: <none>;
  var P_Technology9: <none>;
  var P_Technology10: <none>;
  var P_Science1: <none>;
  var P_Science2: <none>;
  var P_Science3: <none>;
  var P_Science4: <none>;
  var P_Science5: <none>;
  var P_Science6: <none>;
  var P_Science7: <none>;
  var P_Science8: <none>;
  var P_Science9: <none>;
  var P_Science10: <none>;
  var PCorpo_L_PermitAccess: <none>;
  var PCorpo_L_MoneySharing: <none>;
  var PCorpo_L_Marketplace: <none>;
  var PCorpo_L_Base: <none>;
  var PCorpo_L_Footprint: <none>;
  var PCorpo_L_Ship: <none>;
  var PCorpo_Bases1: <none>;
  var PCorpo_Bases2: <none>;
  var PCorpo_Bases3: <none>;
  var PCorpo_Bases4: <none>;
  var PCorpo_Bases5: <none>;
  var PCorpo_Ships1: <none>;
  var PCorpo_Ships2: <none>;
  var PCorpo_Ships3: <none>;
  var PCorpo_Ships4: <none>;
  var PCorpo_Contract_Slot1: <none>;
  var PCorpo_Contract_Slot2: <none>;
  var PCorpo_Contract_Slot3: <none>;
  var PCorpo_Contract_Slot4: <none>;
  var PCorpo_Contract_Repu1: <none>;
  var PCorpo_Contract_Repu2: <none>;
  var PCorpo_Contract_Repu3: <none>;
  var PCorpo_Contract_Repu4: <none>;
  var PCorpo_Contract_Repu5: <none>;
  var PCorpo_Contract_Credit1: <none>;
  var PCorpo_Contract_Credit2: <none>;
  var PCorpo_Contract_Credit3: <none>;
  var PCorpo_Contract_Credit4: <none>;
  var PCorpo_Contract_Credit5: <none>;
  var PCorpo_Reputation_FromLicence1: <none>;
  var PCorpo_Reputation_FromLicence2: <none>;
  var PCorpo_Reputation_FromLicence3: <none>;
  var PCorpo_Reputation_FromLicence4: <none>;
  var PCorpo_Reputation_FromLicence5: <none>;
  var PCorpo_StationStorage1: <none>;
  var PCorpo_StationStorage2: <none>;
  var PCorpo_StationStorage3: <none>;
  var PCorpo_StationStorage4: <none>;
  var PCorpo_StationStorage5: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Permit_Impl_ extends hl.Class {

  dynamic function get_cost(): Int {
    return this.cost;
  }

  dynamic function get_requires(): hl.types.ArrayObj {
    return this.requires;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_pos_x(): other {
    return this.pos_x;
  }

  dynamic function get_pos_y(): other {
    return this.pos_y;
  }

  dynamic function get_unlocks(): other {
    return this.unlocks;
  }
}

class _Data.$Permit_requires_Impl_ extends hl.Class {

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attribute(): other {
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  dynamic function get_attributeId(): <none> {
    return this.attribute;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_level(): other {
    return this.level;
  }

  dynamic function get_permitId(): <none> {
    return this.permit;
  }

  dynamic function get_permit(): other {
    // resolve@551
    return $Data.permit.resolve(this.permit, null, null);
  }
}

class _Data.$Permit_props_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_hidden(): other {
    return this.hidden;
  }
}

class _Data.$Permit_unlocks_Impl_ extends hl.Class {

  dynamic function get_item(): hl.types.ArrayObj {
    return this.item;
  }

  dynamic function get_mission(): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attributes(): hl.types.ArrayObj {
    return this.attributes;
  }

  dynamic function get_craft(): hl.types.ArrayObj {
    return this.craft;
  }

  dynamic function get_plantId(): <none> {
    return this.plant;
  }

  dynamic function get_custo(): other {
    // resolve@551
    return $Data.custo.resolve(this.custo, null, null);
  }

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function get_plant(): other {
    // resolve@551
    return $Data.farm.resolve(this.plant, null, null);
  }

  dynamic function get_custoId(): <none> {
    return this.custo;
  }
}

class _Data.$Permit_unlocks_craft_Impl_ extends hl.Class {

  dynamic function get_craft(): other {
    if (this.craft == null) {
      return null;
    }
    // resolve@551
    return $Data.craft.resolve(this.craft, null, null);
  }

  dynamic function get_craftId(): <none> {
    return this.craft;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Permit_unlocks_attributes_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }
}

class _Data.$Permit_unlocks_item_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }
}

class _Data.$MissionGuid_Impl_ extends hl.Class {

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.mission.byId.get(kind).guid);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.mission.getUID(this);
  }

  dynamic function getKind(): <none> {
    // get@1970
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }
}

class _Data.$MissionKind_Impl_ extends hl.Class {
  var TutoIntercomMission: <none>;
  var Intro: <none>;
  var Start: <none>;
  var FirstGather: <none>;
  var FirstCraft: <none>;
  var FindQuartz: <none>;
  var ScanPlanet: <none>;
  var MerchantLicense: <none>;
  var CraftFTL: <none>;
  var SkinEquip: <none>;
  var PatchEquip: <none>;
  var OuterSpaceTuto: <none>;
  var ReachThresholdStation: <none>;
  var UpgradeTheShip: <none>;
  var UpgradeTheShip2: <none>;
  var UpgradeTheShip2_1: <none>;
  var UpgradeTheShip3: <none>;
  var UpgradeTheShip4: <none>;
  var UpgradeTheShip_ModuleManagement: <none>;
  var CustoShip1: <none>;
  var CustoShip2: <none>;
  var CorpoTraining: <none>;
  var CorpoCreateJoin: <none>;
  var CorpoFirstContract: <none>;
  var CorpoBigContract: <none>;
  var BaseIntro: <none>;
  var FirstBase: <none>;
  var BaseSmelter: <none>;
  var BaseXP: <none>;
  var BaseAutomate: <none>;
  var BaseLandingPad: <none>;
  var TechnologyLV2: <none>;
  var Dismantle: <none>;
  var BaseLiquids: <none>;
  var DismantleWrecks: <none>;
  var BaseShuttle: <none>;
  var BaseContractLv2: <none>;
  var CorpoContractLevel: <none>;
  var ScienceIntro: <none>;
  var ArtefactDelivery: <none>;
  var FirstScience: <none>;
  var ScienceLv2: <none>;
  var ScienceLv4: <none>;
  var SpaceWheatQuestIntro: <none>;
  var SpaceWheatQuest: <none>;
  var ScienceTuto2: <none>;
  var SpaceWheatQuest_2: <none>;
  var Bureau01: <none>;
  var Bureau02: <none>;
  var BureauInstance01: <none>;
  var BureauInstance02: <none>;
  var Bureau03: <none>;
  var MoreShells: <none>;
  var Bureau04: <none>;
  var Deprecated: <none>;
  var BlackBox: <none>;
  var BlackBox2: <none>;
  var BlackBox3: <none>;
  var BlackBox4: <none>;
  var Merchant02: <none>;
  var Merchant03: <none>;
  var Merchant04: <none>;
  var MerchantCorpo01: <none>;
  var MerchantCorpo02: <none>;
  var ShipWreck: <none>;
  var ReachHorizonStation: <none>;
  var PlanetHeat: <none>;
  var Test: <none>;
  var TestEditor: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Mission_Impl_ extends hl.Class {

  dynamic function get_steps(): hl.types.ArrayObj {
    return this.steps;
  }

  dynamic function get_title(): <none> {
    return this.title;
  }

  dynamic function get_script(): <none> {
    return this.script;
  }

  dynamic function get_intercom(): hl.types.ArrayObj {
    return this.intercom;
  }

  dynamic function get_goal(): <none> {
    return this.goal;
  }

  dynamic function get_values(): other {
    return this.values;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_event(): hl.types.ArrayObj {
    return this.event;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_requires(): hl.types.ArrayObj {
    return this.requires;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_categoryId(): <none> {
    return this.category;
  }

  dynamic function get_category(): other {
    // resolve@551
    return $Data.itemTag.resolve(this.category, null, null);
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$Mission_requires_Impl_ extends hl.Class {

  dynamic function get_missionId(): <none> {
    return this.mission;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_mission(): other {
    if (this.mission == null) {
      return null;
    }
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }
}

class _Data.$Mission_values_Impl_ extends hl.Class {

  dynamic function get_permit(): other {
    // resolve@551
    return $Data.permit.resolve(this.permit, null, null);
  }

  dynamic function get_loot(): other {
    // resolve@551
    return $Data.loot.resolve(this.loot, null, null);
  }

  dynamic function get_reward(): other {
    return this.reward;
  }

  dynamic function get_rewardCustoId(): <none> {
    return this.rewardCusto;
  }

  dynamic function get_count(): other {
    return this.count;
  }

  dynamic function get_rewardAttr(): other {
    // resolve@551
    return $Data.attribute.resolve(this.rewardAttr, null, null);
  }

  dynamic function get_resource(): other {
    // resolve@551
    return $Data.resource.resolve(this.resource, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_targetId(): <none> {
    return this.target;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_rewardNXT(): other {
    return this.rewardNXT;
  }

  dynamic function get_permitId(): <none> {
    return this.permit;
  }

  dynamic function get_systemId(): <none> {
    return this.system;
  }

  dynamic function get_rewardXP(): other {
    return this.rewardXP;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_lootId(): <none> {
    return this.loot;
  }

  dynamic function get_phReward(): <none> {
    return this.phReward;
  }

  dynamic function get_rewardAttrId(): <none> {
    return this.rewardAttr;
  }

  dynamic function get_targetObj(): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.targetObj, null, null);
  }

  dynamic function get_target(): other {
    // resolve@551
    return $Data.planet.resolve(this.target, null, null);
  }

  dynamic function get_item2Id(): <none> {
    return this.item2;
  }

  dynamic function get_system(): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  dynamic function get_resourceId(): <none> {
    return this.resource;
  }

  dynamic function get_poiIndex(): other {
    return this.poiIndex;
  }

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_count2(): other {
    return this.count2;
  }

  dynamic function get_item2(): other {
    // resolve@551
    return $Data.item.resolve(this.item2, null, null);
  }

  dynamic function get_targetObjId(): <none> {
    return this.targetObj;
  }

  dynamic function get_vars(): Dynamic {
    return this.vars;
  }

  dynamic function get_rewardCusto(): other {
    // resolve@551
    return $Data.custo.resolve(this.rewardCusto, null, null);
  }
}

class _Data.$Mission_steps_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_cond(): <none> {
    return this.cond;
  }

  dynamic function get_target(): other {
    return this.target;
  }

  dynamic function get_text(): <none> {
    return this.text;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_group(): other {
    return this.group;
  }
}

class _Data.$Mission_steps_target_Impl_ extends hl.Class {

  dynamic function get_hide(): other {
    return this.hide;
  }

  dynamic function get_planet(): other {
    // resolve@551
    return $Data.planet.resolve(this.planet, null, null);
  }

  dynamic function get_instance(): other {
    // resolve@551
    return $Data.instance.resolve(this.instance, null, null);
  }

  dynamic function get_planetId(): <none> {
    return this.planet;
  }

  dynamic function get_object(): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.object, null, null);
  }

  dynamic function get_system(): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  dynamic function get_objectId(): <none> {
    return this.object;
  }

  dynamic function get_instanceId(): <none> {
    return this.instance;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_systemId(): <none> {
    return this.system;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Mission_steps_props_Impl_ extends hl.Class {

  dynamic function get_showCompleted(): other {
    return this.showCompleted;
  }

  dynamic function get_ignoreTarget(): other {
    return this.ignoreTarget;
  }

  dynamic function get_endText(): <none> {
    return this.endText;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_endId(): <none> {
    return this.end;
  }

  dynamic function get_npcId(): <none> {
    return this.npc;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_intercomId(): <none> {
    return this.intercom;
  }

  dynamic function get_showInShipEditor(): other {
    return this.showInShipEditor;
  }

  dynamic function get_lookupItems(): hl.types.ArrayObj {
    return this.lookupItems;
  }

  dynamic function get_subGoal(): other {
    return this.subGoal;
  }
}

class _Data.$Mission_steps_props_lookupItems_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Mission_eventKind_Impl_ extends hl.Class {
  var FirstWildSector: <none>;
  var FirstLaserLost: <none>;
  var FirstRadarLost: <none>;
  var FirstSectorSellQuartz: <none>;
  var dock: <none>;
  var debtExplained: <none>;
  var firstConditionAccepted: <none>;
  var secondConditionAccepted: <none>;
  var thirdConditionAccepted: <none>;
  var end: <none>;
  var custoDone: <none>;
  var stopped: <none>;
  var knowToAccelerate: <none>;
  var knowToSteer: <none>;
  var RadarUsed: <none>;
  var ResourceGathered: <none>;
  var knowToDecelerate: <none>;
  var SmelterUsed: <none>;
  var WorkshopUsed: <none>;
  var ScanalyzerInstalled: <none>;
  var PermitUnlocked: <none>;
  var QuartzScanned: <none>;
  var QuartzGathered: <none>;
  var GraviteScanned: <none>;
  var NearGravite: <none>;
  var PlanetDiscovered: <none>;
  var CopperScanned: <none>;
  var IronScanned: <none>;
  var SaleDone: <none>;
  var PurchaseDone: <none>;
  var Reached: <none>;
  var ClerkMet: <none>;
  var Pitched: <none>;
  var NPC1_Introduced: <none>;
  var NPC1_Quested: <none>;
  var NPC2_Introduced: <none>;
  var NPC2_Quested: <none>;
  var NPC3_Introduced: <none>;
  var NPC3_Quested: <none>;
  var NPC4_Introduced: <none>;
  var NPC4_Quested: <none>;
  var FinishedTalking: <none>;
  var BetterMiningLaser: <none>;
  var BetterRadar: <none>;
  var BetterStorage: <none>;
  var BetterBatteries: <none>;
  var EnoughUpgrades: <none>;
  var RenamedShip: <none>;
  var CountReached: <none>;
  var TestEvent: <none>;
  var EngineSet: <none>;
  var ShipPartInstalled: <none>;
  var BadLaserUsed: <none>;
  var BadRadarUsed: <none>;
  var LaserConfigured: <none>;
  var RadarConfigured: <none>;
  var instructorTalk: <none>;
  var entrance: <none>;
  var desk1: <none>;
  var desk2: <none>;
  var warning1: <none>;
  var warning2: <none>;
  var room4: <none>;
  var done: <none>;
  var GotFreeKit: <none>;
  var Extractor: <none>;
  var Smelter: <none>;
  var E_Connected: <none>;
  var S_Connected: <none>;
  var Pylon: <none>;
  var claimed: <none>;
  var connected: <none>;
  var haswarehouse: <none>;
  var hasPad: <none>;
  var BuiltFactory: <none>;
  var BuiltSolar: <none>;
  var BuiltSmelter: <none>;
  var filled: <none>;
  var Built: <none>;
  var corpoChange: <none>;
  var RefusedQuest: <none>;
  var GetArtefact: <none>;
  var TalkToClerk: <none>;
  var Studied: <none>;
  var ScienceOpen: <none>;
  var GetRadSuit: <none>;
  var GetSample: <none>;
  var StudySample: <none>;
  var BuildFarm: <none>;
  var WheatCrafted: <none>;
  var GrowPlain: <none>;
  var GrowSour: <none>;
  var GrowFrost: <none>;
  var Beacon: <none>;
  var Planet0: <none>;
  var Planet1: <none>;
  var Planet2: <none>;
  var Bought: <none>;
  var Check: <none>;
  var deploy: <none>;
  var give: <none>;
  var testEvent: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Mission_event_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$Mission_intercomKind_Impl_ extends hl.Class {
  var FirstWildSector: <none>;
  var Welcome: <none>;
  var WelcomeP2: <none>;
  var End: <none>;
  var ProxyRadarExplained: <none>;
  var Deny: <none>;
  var BadLaserUsed: <none>;
  var BadRadarUsed: <none>;
  var Desk: <none>;
  var Desk2: <none>;
  var TutoLP: <none>;
  var XPTuto: <none>;
  var Start: <none>;
  var Test: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Mission_intercom_Impl_ extends hl.Class {

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_text(): <none> {
    return this.text;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }
}

class _Data.$Mission_intercom_props_Impl_ extends hl.Class {

  dynamic function get_portraitId(): <none> {
    return this.portrait;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Mission_props_Impl_ extends hl.Class {

  dynamic function get_screenshot(): <none> {
    return this.screenshot;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }
}

class _Data.$SpecialProps_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_kind(): other {
    return this.kind;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_props(): other {
    return this.props;
  }
}

class _Data.$ShakeKind_Impl_ extends hl.Class {
  var ShipThrottleUp: <none>;
  var ShipThrottleDown: <none>;
  var ShipBrake: <none>;
  var AtmosphericEntry: <none>;
  var AtmosphericOverSpeed: <none>;
  var MiningLaser: <none>;
  var DismantleLaser: <none>;
  var EnginesIgnition: <none>;
  var FtlIn: <none>;
  var FtlOut: <none>;
  var SkillAccidentality: <none>;
  var PressureHit: <none>;
  var FtlDamage: <none>;
  var FinalExplosion: <none>;
  var PersonaAttack: <none>;
  var ShipCollision: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Shake_Impl_ extends hl.Class {

  dynamic function get_mode(): Int {
    return this.mode;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_frequency(): Float {
    return this.frequency;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_fadeIn(): other {
    return this.fadeIn;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_fadeOut(): other {
    return this.fadeOut;
  }

  dynamic function get_amplitude(): Float {
    return this.amplitude;
  }

  dynamic function get_duration(): other {
    return this.duration;
  }

  dynamic function get_easing(): other {
    return this.easing;
  }
}

class _Data.$SoundKind_Impl_ extends hl.Class {
  var Global: <none>;
  var Entity: <none>;
  var UI: <none>;
  var Play_Music: <none>;
  var Play_Ambient: <none>;
  var Test: <none>;
  var Silent: <none>;
  var TestLoop: <none>;
  var NPC_VO: <none>;
  var NPC_VO_Intercom: <none>;
  var NPC_VO_Operator: <none>;
  var UI_Button_Hover: <none>;
  var UI_Button_Click_Gen: <none>;
  var UI_Dialog_Choice: <none>;
  var UI_Dialog_Choice_Hover: <none>;
  var UI_Mission_Started: <none>;
  var UI_Mission_Success: <none>;
  var UI_Mission_FinishAndExit: <none>;
  var UI_Mission_Fail: <none>;
  var UI_Notify_Unlock_Permit: <none>;
  var UI_Notify_Unlock_Suit: <none>;
  var UI_Notify_Discover_NewPlanet: <none>;
  var UI_Notify_PlanetDiscovery_Progress: <none>;
  var UI_Notify_Xp_Progress: <none>;
  var UI_Notify_Scan_Resource_Successful: <none>;
  var UI_Notify_ActionFail: <none>;
  var UI_Event_Intercom_Loop: <none>;
  var UI_Event_Intercom_Talk: <none>;
  var UI_Radar_Proximity: <none>;
  var UI_ScienceGain: <none>;
  var UI_Workshop_CraftProgress: <none>;
  var UI_FTOilUsage: <none>;
  var UI_FluidGather_Progress: <none>;
  var ShipEditor_Open: <none>;
  var ShipEditor_Close: <none>;
  var ShipEditor_MenuChange: <none>;
  var ShipEditor_AddPiece: <none>;
  var ShipEditor_AddModule: <none>;
  var ShipEditor_SnapPiece: <none>;
  var ShipEditor_SnapModule: <none>;
  var ShipEditor_RemovePiece: <none>;
  var ShipEditor_FlipPiece: <none>;
  var ShipEditor_ShipValidation: <none>;
  var Shipyard_ShipLoad: <none>;
  var Shipyard_ShipUnload: <none>;
  var UI_Menu_Open: <none>;
  var UI_Menu_Close: <none>;
  var UI_Buyout_Buy: <none>;
  var UI_Buyout_Sell: <none>;
  var UI_Buyout_Trade: <none>;
  var UI_Buyout_NotEnoughMoney: <none>;
  var UI_Buyout_BuyLocateResource: <none>;
  var UI_Player_CollectingResource_Progress: <none>;
  var UI_Player_ItemObtained: <none>;
  var UI_GalaxyMap_MouseZoom: <none>;
  var UI_GalaxyMap_Hover: <none>;
  var UI_GalaxyMap_SectorZoom_In: <none>;
  var UI_GalaxyMap_SectorZoom_Out: <none>;
  var UI_GalaxyMap_PlanetZoom_In: <none>;
  var UI_GalaxyMap_PlanetZoom_Out: <none>;
  var UI_GalaxyMap_PlanetBeacon_Hover: <none>;
  var UI_Skill_Hover: <none>;
  var UI_Skill_Click: <none>;
  var UI_Loading_Start: <none>;
  var UI_Loading_End: <none>;
  var UI_DropItems: <none>;
  var UI_ModuleItem_Select: <none>;
  var UI_ModuleItem_Unselect: <none>;
  var UI_ModuleItem_Attachment: <none>;
  var UI_Player_ItemEquip: <none>;
  var UI_Player_ItemUnequip: <none>;
  var UI_Building_Open: <none>;
  var UI_Building_Close: <none>;
  var Ship_Engine: <none>;
  var Ship_Enter: <none>;
  var Ship_Boost: <none>;
  var Skill_RadarPing: <none>;
  var Skill_Loop_Mine: <none>;
  var Skill_Loop_Scan: <none>;
  var Skill_Loop_Travel: <none>;
  var Skill_Loop_TeleportBack: <none>;
  var Ship_Damages_Hull: <none>;
  var Ship_Damages_Collision: <none>;
  var Ship_Splash_Enter: <none>;
  var Ship_Splash_Exit: <none>;
  var Ship_PressureHit: <none>;
  var Ship_HoverGround: <none>;
  var Ship_AtmosphericEntry: <none>;
  var Ship_AtmosphericExit: <none>;
  var Ship_AtmosphericFast: <none>;
  var FTL_Enter: <none>;
  var FTL_Exit: <none>;
  var UI_Dialog_Open: <none>;
  var UI_Dialog_Close: <none>;
  var Persona_Step: <none>;
  var Footstep_Land: <none>;
  var Player_Item_PickUp: <none>;
  var Player_Damaged: <none>;
  var Player_RemainingHealth: <none>;
  var Player_Die: <none>;
  var Player_Item_Drop: <none>;
  var Activate_Element: <none>;
  var Workshop_ManualCrafter_Move_Small: <none>;
  var Workshop_ManualCrafter_Move_Big: <none>;
  var Workshop_ManualCrafter_On: <none>;
  var Workshop_ManualCrafter_Off: <none>;
  var Workshop_ManualCrafter_Cancel: <none>;
  var Workshop_ManualCrafter_ShaderCraft: <none>;
  var Workshop_ManualSmelter_On: <none>;
  var Workshop_ManualSmelter_Off: <none>;
  var Workshop_ManualSmelter_Reposition: <none>;
  var Workshop_ManualSmelter_Cancel: <none>;
  var Workshop_ManualSeeder_On: <none>;
  var Workshop_ManualSeeder_Off: <none>;
  var Workshop_ManualSeeder_Cancel: <none>;
  var Depot_On: <none>;
  var Depot_Off: <none>;
  var Elevator_Move: <none>;
  var Elevator_Door_Open: <none>;
  var Elevator_Door_Close: <none>;
  var Elevator_Barrier_Open: <none>;
  var Elevator_Barrier_Close: <none>;
  var CorridorEnter: <none>;
  var CorridorExit: <none>;
  var BuildingPreview_Loop: <none>;
  var BuildingPreview_Move: <none>;
  var BuildingPreview_Valid: <none>;
  var BuildingPreview_Invalid: <none>;
  var BuildingConstruction: <none>;
  var BuildingDismantle: <none>;
  var BuildingWireConnect: <none>;
  var Drone_Route_Add: <none>;
  var Drone_Route_Remove: <none>;
  var SolarPanel_Moving: <none>;
  var SolarPanel_Stop: <none>;
  var SolarPanel_ChangeDir: <none>;
  var Door_Open: <none>;
  var Door_Close: <none>;
  var Interruptor_Activate: <none>;
  var Interruptor_NoItem: <none>;
  var Chest_Open: <none>;
  var Chest_Close: <none>;
  var Chest_Looted: <none>;
  var Slot_Activate: <none>;
  var Slot_Deactivate: <none>;
  var Camera_Detect: <none>;
  var Camera_Shoot: <none>;
  var Torchlight_SwitchOn: <none>;
  var Torchlight_SwitchOff: <none>;
  var Torchlight_Blink: <none>;
  var Torchlight_BatteryFilled: <none>;
  var Torchlight_State: <none>;
  var Geyser_Erupt_Close: <none>;
  var Geyser_Erupt_Far: <none>;
  var Geyser_Erupt_Empty: <none>;
  var Critters_Alarm: <none>;
  var Valve_WaterIn: <none>;
  var Valve_WaterOut: <none>;
  var Critters_Drown: <none>;
  var DarknessKill: <none>;
  var MusicMood_Calm: <none>;
  var MusicMood_Danger: <none>;
  var MusicMood_DangerMax: <none>;
  var MusicMood_Silence: <none>;
  var MusicTheme_Default: <none>;
  var MusicTheme_Republic: <none>;
  var MusicTheme_Pirate: <none>;
  var MusicTheme_Puzzle: <none>;
  var MusicTheme_Critter: <none>;
  var MusicTheme_TheCompany: <none>;
  var MusicTheme_StellarEngine: <none>;
  var Music_Dark: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Sound_Impl_ extends hl.Class {

  dynamic function get_index(): Int {
    return this.index;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_note(): <none> {
    return this.note;
  }

  dynamic function get_eventId(): <none> {
    return this.eventId;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_params(): hl.types.ArrayObj {
    return this.params;
  }
}

class _Data.$CustoGuid_Impl_ extends hl.Class {

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.custo.getUID(this);
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.custo.byId.get(kind).guid);
  }

  dynamic function getKind(): <none> {
    // get@2123
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }
}

class _Data.$CustoKind_Impl_ extends hl.Class {
  var Default: <none>;
  var DefaultRed: <none>;
  var DefaultOrange: <none>;
  var DefaultGreen: <none>;
  var DefaultBlue: <none>;
  var MandK_BlueOrange: <none>;
  var MandK_Sable: <none>;
  var MandK_Cyan: <none>;
  var Aegir_Default: <none>;
  var Aegir_Red: <none>;
  var Aegir_WhiteGold: <none>;
  var Aegir_BlueYellow: <none>;
  var Aegir_Orange: <none>;
  var Luori_Default: <none>;
  var Luori_Orange: <none>;
  var Luori_Purple: <none>;
  var Luori_Red: <none>;
  var Luori_WhiteRed: <none>;
  var Damona_Default: <none>;
  var Damona_Yellow: <none>;
  var Damona_BlueSienna: <none>;
  var Damona_BlueGreen: <none>;
  var Damona_BlackRed: <none>;
  var Police: <none>;
  var Skin_AcidSnake: <none>;
  var Skin_Samurai: <none>;
  var Skin_Transcendance: <none>;
  var Skin_Pioneer: <none>;
  var Skin_Kraken: <none>;
  var Skin_CyberPirate: <none>;
  var DecalPack_CommonShapes: <none>;
  var DecalPack_CommonSignaletics: <none>;
  var DecalPack_CommonLogos: <none>;
  var DecalPack_Damona: <none>;
  var DecalPack_Snake_Custom: <none>;
  var DecalPack_Snake_Decal: <none>;
  var DecalPack_Samurai_Custom: <none>;
  var DecalPack_Samurai_Decal: <none>;
  var DecalPack_Transcendance: <none>;
  var DecalPack_Transcendance_Custom: <none>;
  var DecalPack_Kraken: <none>;
  var DecalPack_Kraken_Custom: <none>;
  var DecalPack_Pioneer: <none>;
  var DecalPack_Pioneer_Custom: <none>;
  var Building_DecoTest: <none>;
  var BuildingHolo_Pirate: <none>;
  var BuildingHolo_Diver: <none>;
  var BuildingHolo_Planet: <none>;
  var BuildingHolo_Sakura: <none>;
  var BuildingHolo_Snake: <none>;
  var BuildingHolo_Transcendance: <none>;
  var Material_BasicWhite: <none>;
  var Material_MilitaryGreen: <none>;
  var Material_Diver: <none>;
  var Material_Pirate: <none>;
  var Material_Samurai: <none>;
  var Material_Acid: <none>;
  var Material_Transcendance: <none>;
  var Material_ShinyWhite: <none>;
  var Material_Pioneer: <none>;
  var ShipDecorative01: <none>;
  var ShipDecorative02: <none>;
  var ShipDecorative03: <none>;
  var ShipTrail_Default: <none>;
  var ShipTrailSamurai: <none>;
  var ShipTrailAcid: <none>;
  var ShipTrailTranscendance: <none>;
  var ShipTrailPioneer: <none>;
  var ShipTrailKraken: <none>;
  var ShopData_Pioneer: <none>;
  var ShopData_Snake: <none>;
  var ShopData_Kraken: <none>;
  var ShopData_Samurai: <none>;
  var ShopData_Transcendance: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Custo_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemType(): other {
    // resolve@551
    return $Data.itemType.resolve(this.itemType, null, null);
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function get_content(): hl.types.ArrayObj {
    return this.content;
  }

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function get_itemTypeId(): <none> {
    return this.itemType;
  }

  dynamic function get_prefab(): <none> {
    return this.prefab;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_decals(): hl.types.ArrayObj {
    return this.decals;
  }
}

class _Data.$Custo_decals_Impl_ extends hl.Class {

  dynamic function get_file(): <none> {
    return this.file;
  }

  dynamic function get_stretchable(): Bool {
    return this.stretchable;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_colorizable(): Bool {
    return this.colorizable;
  }
}

class _Data.$Custo_content_Impl_ extends hl.Class {

  dynamic function get_price(): Int {
    return this.price;
  }

  dynamic function get_custoId(): <none> {
    return this.custo;
  }

  dynamic function get_col(): Int {
    return this.col;
  }

  dynamic function get_custo(): other {
    if (this.custo == null) {
      return null;
    }
    // resolve@551
    return $Data.custo.resolve(this.custo, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_width(): Int {
    return this.width;
  }

  dynamic function get_height(): Int {
    return this.height;
  }

  dynamic function get_row(): Int {
    return this.row;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$Custo_props_Impl_ extends hl.Class {

  dynamic function get_refBuilding(): other {
    // resolve@551
    return $Data.item.resolve(this.refBuilding, null, null);
  }

  dynamic function get_shipColor(): other {
    return this.shipColor;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_materialName(): <none> {
    return this.materialName;
  }

  dynamic function get_refBuildingId(): <none> {
    return this.refBuilding;
  }

  dynamic function get_banner(): <none> {
    return this.banner;
  }

  dynamic function get_illustration(): <none> {
    return this.illustration;
  }

  dynamic function get_trailData(): hl.types.ArrayObj {
    return this.trailData;
  }

  dynamic function get_disabled(): other {
    return this.disabled;
  }

  dynamic function get_isDefault(): other {
    return this.isDefault;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Custo_props_trailData_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_gradient(): other {
    return this.gradient;
  }

  dynamic function get_shaderName(): Int {
    return this.shaderName;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_color(): other {
    return this.color;
  }
}

class _Data.$LootKind_Impl_ extends hl.Class {
  var Mission_CraftFTL_Test: <none>;
  var Test1: <none>;
  var ReproBug: <none>;
  var CoGGreenhouse_Loot_Common: <none>;
  var CoGGreenhouse_Loot_Uncommon: <none>;
  var CoGGreenhouse_Loot_Rare: <none>;
  var FloorNinmah_Loot_Common: <none>;
  var FloorNinmah_Loot_Uncommon: <none>;
  var FloorNinmah_Loot_Rare: <none>;
  var FloorNinmah_Loot_ScientistCupboard: <none>;
  var MutantCritters_Loot_Uncommon: <none>;
  var MutantCritters_Loot_Rare: <none>;
  var SironaLab_Loot_Common: <none>;
  var SironaLab_Loot_Uncommon: <none>;
  var SironaLab_Loot_Rare: <none>;
  var VoxPopCabin_Loot_Common: <none>;
  var VoxPopCabin_Loot_Uncommon: <none>;
  var VoxPopCabin_Loot_Rare: <none>;
  var CorpoTest_Loot_Common: <none>;
  var CorpoTest_Loot_DesignerOffice: <none>;
  var IntelligenceCenter_Loot_Common: <none>;
  var IntelligenceCenter_Loot_Uncommon: <none>;
  var IntelligenceCenter_Loot_FinalReward: <none>;
  var IntelligenceCenter_Loot_RareSecret: <none>;
  var Warehouse_Loot_PassBox: <none>;
  var Warehouse_Loot_Common: <none>;
  var Warehouse_Loot_Uncommon: <none>;
  var Warehouse_Loot_FinalReward: <none>;
  var SurvivalLair_Loot_Common: <none>;
  var SurvivalLair_Loot_Uncommon: <none>;
  var SurvivalLair_Loot_Uncommon_Double: <none>;
  var SurvivalLair_Loot_Rare: <none>;
  var SurvivalLair_Loot_Legendary: <none>;
  var ShipWreck_Loot_4: <none>;
  var ShipWreck_Loot_5: <none>;
  var ShipWreck_Loot_6: <none>;
  var ShipWreck_Loot_7: <none>;
  var ShipWreck_Loot_8: <none>;
  var ShipWreck_Loot_9: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Loot_Impl_ extends hl.Class {

  dynamic function get_size(): Float {
    return this.size;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_level(): Int {
    return this.level;
  }

  dynamic function get_secondaryItemTypes(): Int {
    return this.secondaryItemTypes;
  }

  dynamic function get_primaryItemTypes(): Int {
    return this.primaryItemTypes;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function get_blueprints(): hl.types.ArrayObj {
    return this.blueprints;
  }

  dynamic function get_items(): hl.types.ArrayObj {
    return this.items;
  }
}

class _Data.$InputKind_Impl_ extends hl.Class {
  var Forward: <none>;
  var Backward: <none>;
  var Left: <none>;
  var Right: <none>;
  var Action: <none>;
  var MenuOpen: <none>;
  var Jump: <none>;
  var Crouch: <none>;
  var Walk: <none>;
  var Ascend: <none>;
  var Descend: <none>;
  var Engage: <none>;
  var Booster: <none>;
  var TargetChange: <none>;
  var MaxThrustDown: <none>;
  var MaxThrustUp: <none>;
  var MenuCharacter: <none>;
  var MenuShip: <none>;
  var MenuInventory: <none>;
  var MenuMissions: <none>;
  var MenuEncyclopedia: <none>;
  var MenuCorpo: <none>;
  var MenuShop: <none>;
  var MenuSetup: <none>;
  var MenuKnowledges: <none>;
  var MenuGalaxyMap: <none>;
  var Undo: <none>;
  var Redo: <none>;
  var Save: <none>;
  var Duplicate: <none>;
  var MakeGroup: <none>;
  var BreakGroup: <none>;
  var Focus: <none>;
  var MouseRelease: <none>;
  var Chat: <none>;
  var EmoteSelector: <none>;
  var Skill1: <none>;
  var Skill2: <none>;
  var Skill3: <none>;
  var Skill4: <none>;
  var Skill5: <none>;
  var Skill6: <none>;
  var Skill7: <none>;
  var Skill8: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Input_Impl_ extends hl.Class {

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_category(): Int {
    return this.category;
  }

  dynamic function get_defaultKey(): <none> {
    return this.defaultKey;
  }
}

class _Data.$Loot_items_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_count(): Int {
    return this.count;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_patches(): hl.types.ArrayObj {
    return this.patches;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_durabilityNorm(): other {
    return this.durabilityNorm;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }
}

class _Data.$Loot_blueprints_Impl_ extends hl.Class {

  dynamic function get_craft(): other {
    if (this.craft == null) {
      return null;
    }
    // resolve@551
    return $Data.craft.resolve(this.craft, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_craftId(): <none> {
    return this.craft;
  }
}

class _Data.$Loot_props_Impl_ extends hl.Class {

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_forcePrimaryItem(): other {
    return this.forcePrimaryItem;
  }
}

class _Data.$Loot_items_patches_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_patchId(): <none> {
    return this.patch;
  }

  dynamic function get_patch(): other {
    if (this.patch == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.patch, null, null);
  }
}

class _Data.$Sound_paramsKind_Impl_ extends hl.Class {
  var Where: <none>;
  var Altitude: <none>;
  var UnderWater: <none>;
  var Planet_Water: <none>;
  var Planet_WaterHigh: <none>;
  var Planet_WaterLow: <none>;
  var Planet_Hot1: <none>;
  var Planet_Hot2: <none>;
  var Planet_Hot3: <none>;
  var Planet_ColdGen: <none>;
  var Planet_FewGrass: <none>;
  var Planet_DenseGrass: <none>;
  var Planet_DefaultGrass: <none>;
  var Planet_MaterialDesert: <none>;
  var Room: <none>;
  var State: <none>;
  var Battle: <none>;
  var Camera_Cockpit: <none>;
  var Amb_Darkness: <none>;
  var Amb_PlayerOnPlatform: <none>;
  var SourceType: <none>;
  var GroundType: <none>;
  var FootStepGravel: <none>;
  var FootStepRock: <none>;
  var FootStepSand: <none>;
  var FootStepGrass: <none>;
  var LocationID: <none>;
  var Value: <none>;
  var DynamicKey: <none>;
  var ButtonID: <none>;
  var WindowID: <none>;
  var ChoiceID: <none>;
  var Done: <none>;
  var Full: <none>;
  var Progress: <none>;
  var Item_Type: <none>;
  var Label: <none>;
  var IsInside: <none>;
  var Strafe: <none>;
  var Heat: <none>;
  var CurrentBoost: <none>;
  var GearSpeed: <none>;
  var Hold: <none>;
  var Active: <none>;
  var ActionID: <none>;
  var ElementID: <none>;
  var Speed: <none>;
  var Type: <none>;
  var ModelID: <none>;
  var BatteryValue: <none>;
  var Rate: <none>;
  var Previs: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Sound_params_Impl_ extends hl.Class {

  dynamic function get_paramId(): <none> {
    return this.paramId;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Sound_params_props_Impl_ extends hl.Class {

  dynamic function get_triggerOnId(): <none> {
    return this.triggerOn;
  }

  dynamic function get_dynValue(): other {
    return this.dynValue;
  }

  dynamic function get_bool(): <none> {
    return this.bool;
  }

  dynamic function get_maxValue(): other {
    return this.maxValue;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_minValue(): other {
    return this.minValue;
  }

  dynamic function get_triggerOn(): other {
    // resolve@551
    return $Data.sound.resolve(this.triggerOn, null, null);
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_triggerOffId(): <none> {
    return this.triggerOff;
  }

  dynamic function get_triggerOff(): other {
    // resolve@551
    return $Data.sound.resolve(this.triggerOff, null, null);
  }
}

class _Data.$SpecialProps_props_Impl_ extends hl.Class {

  dynamic function get_obj(): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.obj, null, null);
  }

  dynamic function get_roamingId(): <none> {
    return this.roaming;
  }

  dynamic function get_index(): other {
    return this.index;
  }

  dynamic function get_planetId(): <none> {
    return this.planet;
  }

  dynamic function get_system(): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  dynamic function get_droneAccess(): other {
    return this.droneAccess;
  }

  dynamic function get_planet(): other {
    // resolve@551
    return $Data.planet.resolve(this.planet, null, null);
  }

  dynamic function get_objId(): <none> {
    return this.obj;
  }

  dynamic function get_roaming(): other {
    // resolve@551
    return $Data.roaming.resolve(this.roaming, null, null);
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_size(): other {
    return this.size;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_systemId(): <none> {
    return this.system;
  }
}

class _Data.$SpecialProps_props_size_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_height(): Int {
    return this.height;
  }

  dynamic function get_width(): Int {
    return this.width;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$FarmGuid_Impl_ extends hl.Class {

  dynamic function getKind(): <none> {
    // get@2273
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  dynamic function get(): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.farm.getUID(this);
  }

  dynamic function toString(): <none> {
    // string@388
    return string(this);
  }

  dynamic function fromKind(): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.farm.byId.get(kind).guid);
  }
}

class _Data.$FarmKind_Impl_ extends hl.Class {
  var Unknown: <none>;
  var EmptyPlot: <none>;
  var EinkornSeed: <none>;
  var EinkornSeed_Dead: <none>;
  var Plainkorn: <none>;
  var Plainkorn_Gather: <none>;
  var Plainkorn_Dead: <none>;
  var SourEinkorn: <none>;
  var SourEinkorn_Gather: <none>;
  var SourEinkorn_Dead: <none>;
  var ChillyEinkorn: <none>;
  var ChillyEinkorn_Gather: <none>;
  var ChillyEinkorn_Dead: <none>;
  var RockwoodSeed: <none>;
  var RockwoodSeed_Dead: <none>;
  var Rockwood: <none>;
  var Rockwood_Gather: <none>;
  var Rockwood_Dead: <none>;
  var Whitewood: <none>;
  var Whitewood_Gather: <none>;
  var Whitewood_Dead: <none>;
  var Dreamwood: <none>;
  var Dreamwood_Gather: <none>;
  var Dreamwood_Dead: <none>;
  var Glowwood: <none>;
  var Glowwood_Gather: <none>;
  var Glowwood_Dead: <none>;
  var Sulfwood: <none>;
  var Sulfwood_Gather: <none>;
  var Sulfwood_Dead: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Farm_Impl_ extends hl.Class {

  dynamic function get_fruit(): other {
    return this.fruit;
  }

  dynamic function get_guid(): <none> {
    return this.guid;
  }

  dynamic function get_enrichments(): hl.types.ArrayObj {
    return this.enrichments;
  }

  dynamic function get_adjacency(): hl.types.ArrayObj {
    return this.adjacency;
  }

  dynamic function get_desc(): <none> {
    return this.desc;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function get_extra(): other {
    return this.extra;
  }

  dynamic function get_icon(): other {
    return this.icon;
  }

  dynamic function get_duration(): other {
    return this.duration;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_color(): other {
    return this.color;
  }

  dynamic function get_requires(): other {
    return this.requires;
  }

  dynamic function get_props(): other {
    return this.props;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }
}

class _Data.$Farm_duration_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_max(): Float {
    return this.max;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_min(): Float {
    return this.min;
  }
}

class _Data.$Farm_requires_Impl_ extends hl.Class {

  dynamic function get_noSupplements(): hl.types.ArrayObj {
    return this.noSupplements;
  }

  dynamic function get_temperature(): other {
    return this.temperature;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_light(): other {
    return this.light;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_supplements(): hl.types.ArrayObj {
    return this.supplements;
  }

  dynamic function get_noNeighborBioTag(): other {
    return this.noNeighborBioTag;
  }

  dynamic function get_liquid(): hl.types.ArrayObj {
    return this.liquid;
  }
}

class _Data.$Farm_enrichments_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_effects(): hl.types.ArrayObj {
    return this.effects;
  }

  dynamic function get_cond(): other {
    // get@2318
    return get(this.cond);
  }
}

class $Farm_enrichments_condHelper extends hl.Class {

  dynamic function get(): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["light"] != null) {
      obj["__value"] = Light(obj["light"]);
      return Light(obj["light"]);
    }
    if (obj["temperature"] != null) {
      obj["__value"] = Temperature(obj["temperature"]);
      return Temperature(obj["temperature"]);
    }
    if (obj["supplements"] != null) {
      obj["__value"] = Supplements(obj["supplements"]);
      return Supplements(obj["supplements"]);
    }
    if (obj["yesNeighborBioTag"] != null) {
      obj["__value"] = YesNeighborBioTag(obj["yesNeighborBioTag"]);
      return YesNeighborBioTag(obj["yesNeighborBioTag"]);
    }
    return null;
  }
}

class _Data.$Farm_enrichments_effects_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$Farm_fruit_Impl_ extends hl.Class {

  dynamic function get_duration(): other {
    return this.duration;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }
}

class _Data.$Farm_extra_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function get_duration(): other {
    return this.duration;
  }

  dynamic function get_item(): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }
}

class _Data.$Farm_adjacency_Impl_ extends hl.Class {

  dynamic function get_attrId(): <none> {
    return this.attr;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_value(): Float {
    return this.value;
  }

  dynamic function get_targetId(): <none> {
    return this.target;
  }

  dynamic function get_attr(): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_target(): other {
    // resolve@551
    return $Data.farm.resolve(this.target, null, null);
  }

  dynamic function get_once(): Bool {
    return this.once;
  }
}

class _Data.$Farm_props_Impl_ extends hl.Class {

  dynamic function get_refDescId(): <none> {
    return this.refDesc;
  }

  dynamic function get_itemType(): other {
    // resolve@551
    return $Data.itemType.resolve(this.itemType, null, null);
  }

  dynamic function get_deadVariantId(): <none> {
    return this.deadVariant;
  }

  dynamic function get_deadVariant(): other {
    // resolve@551
    return $Data.farm.resolve(this.deadVariant, null, null);
  }

  dynamic function get_seed(): other {
    // resolve@551
    return $Data.item.resolve(this.seed, null, null);
  }

  dynamic function get_refDescItem(): other {
    // resolve@551
    return $Data.item.resolve(this.refDescItem, null, null);
  }

  dynamic function get_refDescItemId(): <none> {
    return this.refDescItem;
  }

  dynamic function get_seedId(): <none> {
    return this.seed;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_refDesc(): other {
    // resolve@551
    return $Data.farm.resolve(this.refDesc, null, null);
  }

  dynamic function get_model(): <none> {
    return this.model;
  }

  dynamic function get_flags(): other {
    return this.flags;
  }

  dynamic function get_encyclopediaModel(): <none> {
    return this.encyclopediaModel;
  }

  dynamic function get_grownVariants(): hl.types.ArrayObj {
    return this.grownVariants;
  }

  dynamic function get_itemTypeId(): <none> {
    return this.itemType;
  }

  dynamic function get_bioTag(): other {
    return this.bioTag;
  }
}

class _Data.$Farm_props_grownVariants_Impl_ extends hl.Class {

  dynamic function get_plantId(): <none> {
    return this.plant;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_plant(): other {
    if (this.plant == null) {
      return null;
    }
    // resolve@551
    return $Data.farm.resolve(this.plant, null, null);
  }
}

class _Data.$Farm_requires_liquid_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }
}

class _Data.$Farm_requires_supplements_Impl_ extends hl.Class {

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_item(): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  dynamic function get_itemId(): <none> {
    return this.item;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$CreditsKind_Impl_ extends hl.Class {
  var Shiro: <none>;
  var Voice_LightFader: <none>;
  var Localization: <none>;
  var Design: <none>;
  var Programming: <none>;
  var Art: <none>;
  var QA: <none>;
  var Sound: <none>;
  var Marketing: <none>;
  var Studio: <none>;
  var Shiro_Babies: <none>;
  var Art_Dir: <none>;
  var Art_Lead: <none>;
  var Art_UI: <none>;
  var Art_ThreeD: <none>;
  var Art_Chara: <none>;
  var Art_Animation: <none>;
  var Art_VFX: <none>;
  var Dsgn_Dir: <none>;
  var Dsgn_Game: <none>;
  var Dsgn_Narra: <none>;
  var Prog_Lead: <none>;
  var Prog_Game: <none>;
  var Prog_Game_Add: <none>;
  var Prog_Tools: <none>;
  var Prog_Add: <none>;
  var Mrkt_ProdMgt: <none>;
  var Mrkt_Community: <none>;
  var Mrkt_Trailers: <none>;
  var Snd_Lead: <none>;
  var Snd_Composer: <none>;
  var Snd_MusicDesign: <none>;
  var Snd_Designer: <none>;
  var Direction: <none>;
  var Business: <none>;
  var HR: <none>;
  var Loc_Fr: <none>;
  var LightFader_ArtDir: <none>;
  var LightFader_Editing: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$Credits_Impl_ extends hl.Class {

  dynamic function get_members(): hl.types.ArrayObj {
    return this.members;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_group(): Int {
    return this.group;
  }

  dynamic function get_id(): <none> {
    return this.id;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_title(): <none> {
    return this.title;
  }
}

class _Data.$Credits_members_Impl_ extends hl.Class {

  dynamic function get_lastName(): <none> {
    return this.lastName;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_groupId(): <none> {
    return this.group;
  }

  dynamic function get_group(): other {
    // resolve@551
    return $Data.credits.resolve(this.group, null, null);
  }

  dynamic function get_firstName(): <none> {
    return this.firstName;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$RandomPropKind_Impl_ extends hl.Class {
  var Plants: <none>;
  var Rocks: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class _Data.$RandomProp_Impl_ extends hl.Class {

  dynamic function get_sizes(): hl.types.ArrayObj {
    return this.sizes;
  }

  dynamic function get_category(): <none> {
    return this.category;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function fromDef(): other {
    return v;
  }
}

class _Data.$RandomProp_sizes_Impl_ extends hl.Class {

  dynamic function get_choices(): hl.types.ArrayObj {
    return this.choices;
  }

  dynamic function get_size(): Int {
    return this.size;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class _Data.$RandomProp_sizes_choices_Impl_ extends hl.Class {

  dynamic function get_models(): hl.types.ArrayObj {
    return this.models;
  }

  dynamic function toDef(): other {
    return this;
  }

  dynamic function get_name(): <none> {
    return this.name;
  }

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_tags(): Int {
    return this.tags;
  }
}

class _Data.$RandomProp_sizes_choices_models_Impl_ extends hl.Class {

  dynamic function fromDef(): other {
    return v;
  }

  dynamic function get_path(): <none> {
    return this.path;
  }

  dynamic function toDef(): other {
    return this;
  }
}

class $MaskTypeBuilder extends hl.Class {

  dynamic function build(): other {
    switch (v.array(0)) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Invalid value " + string(v))
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

