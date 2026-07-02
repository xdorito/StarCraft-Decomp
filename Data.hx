// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class Data {
  static var root: other;
  static var icon: cdb.IndexId;
  static var constant: cdb.IndexId;
  static var text: cdb.IndexId;
  static var faction: cdb.IndexId;
  static var roaming: cdb.IndexId;
  static var shipModel: cdb.IndexId;
  static var spaceObject: cdb.IndexId;
  static var instance: cdb.IndexGuid;
  static var planetGen: cdb.IndexId;
  static var miningBureau: cdb.Index;
  static var sector: cdb.IndexGuid;
  static var system: cdb.IndexId;
  static var planet: cdb.IndexId;
  static var resGen: cdb.IndexId;
  static var resGroup: cdb.IndexGuid;
  static var resource: cdb.IndexGuid;
  static var item: cdb.IndexGuid;
  static var itemType: cdb.IndexId;
  static var itemTag: cdb.IndexId;
  static var attribute: cdb.IndexId;
  static var statCategory: cdb.IndexId;
  static var craftValues: cdb.IndexId;
  static var craft: cdb.IndexGuid;
  static var contract: cdb.IndexGuid;
  static var skill: cdb.IndexId;
  static var affinity: cdb.IndexId;
  static var permit: cdb.IndexGuid;
  static var mission: cdb.IndexGuid;
  static var shake: cdb.IndexId;
  static var sound: cdb.IndexId;
  static var custo: cdb.IndexGuid;
  static var loot: cdb.IndexId;
  static var input: cdb.IndexId;
  static var farm: cdb.IndexGuid;
  static var credits: cdb.IndexId;
  static var randomProp: cdb.IndexId;

  static function applyLang(xml: <none>, reference: <none>, onMissing: Function): haxe.ds.StringMap {
    var c = new cdb.Lang@10317($Data.root);
    if (onMissing != null) {
      c.onMissing = onMissing;
    }
    // apply@2430
    return c.apply(xml, reference);
  }

  static function load(content: <none>, allowReload: other) {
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

