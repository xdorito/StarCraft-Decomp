// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.$WeaponModel extends hl.Class {
  var WEAPON_DEF_NAME: <none>;
  var PROJECTILE_NAME: <none>;
  var IMPACT_NAME: <none>;
  var EJECT_NAME: <none>;
  var INEFFECTIVE_PREFIX: <none>;
  var cache: haxe.ds.StringMap;

  dynamic function getDefaultTemplate(): other {
    // getDefaultModel@25492
    // loadTemplate@25495
    return loadTemplate(getDefaultModel(inf));
  }

  dynamic function loadPrefab(parent: h3d.scene.Object): h3d.scene.Object {
    // get@25496
    var template = get(kind);
    var res = template.weapon;
    var p = res.reloadedVersion();
    var prevChild = 0;
    var local3d = null;
    local3d = if (parent != null) {
      prevChild = parent.children.length;
      parent;
    } else {
      new h3d.scene.Object@653(null);
    };
    if (p != null) {
    }
    // closure : makePrefab@25497
    var ctx2 = p.<field23>(new hrt.prefab.ContextShared@775(res.entry.<field10>(), null, local3d, null));
    if (local3d != null) {
      if (local3d.children.length == prevChild + 1) {
        if (local3d.children.length <= prevChild) {
        }
        return local3d.children.array[prevChild];
      }
      return null;
    }
    if (local3d.children.length == 1) {
      var obj = if (local3d.children.length <= 0) {
        null;
      } else {
        local3d.children.array[0];
      };
      if ([missing expr]) {
        return obj;
      }
    }
    return local3d;
  }

  dynamic function get(): other {
    // get@532
    var t = ent.ux.$WeaponModel.cache.get(kind);
    if (t == null) {
      // loadItem@25494
      t = loadItem(kind);
      // set@533
      ent.ux.$WeaponModel.cache.set(kind, t);
    }
    return t;
  }

  dynamic function loadTemplate(): other {
    // closure : <none>@28516
    var extract = (def: hrt.prefab.Prefab, name: <none>) -> {
      var ref = def.<field11>(hrt.prefab.$Reference, name, null);
      if (ref == null) {
        return null;
      }
      // load@14468
      // toPrefab@11790
      return load(ref.source).toPrefab();
    };
    new dynobj@10325()["weapon"] = res;
    var template = new dynobj@10325();
    var prefab = res.reloadedVersion();
    var def = prefab.<field11>(null, ent.ux.$WeaponModel.WEAPON_DEF_NAME, null);
    if (def != null) {
      var defaultSet = {eject: extract(def, ent.ux.$WeaponModel.EJECT_NAME), impact: extract(def, ent.ux.$WeaponModel.IMPACT_NAME), projectile: extract(def, ent.ux.$WeaponModel.PROJECTILE_NAME)};
      template.defaultSet = defaultSet;
      // __add__@21
      // __add__@21
      // __add__@21
      var ineffectiveSet = {eject: extract(def, ent.ux.$WeaponModel.INEFFECTIVE_PREFIX + ent.ux.$WeaponModel.EJECT_NAME), impact: extract(def, ent.ux.$WeaponModel.INEFFECTIVE_PREFIX + ent.ux.$WeaponModel.IMPACT_NAME), projectile: extract(def, ent.ux.$WeaponModel.INEFFECTIVE_PREFIX + ent.ux.$WeaponModel.PROJECTILE_NAME)};
      template.ineffectiveSet = ineffectiveSet;
    }
    return template;
  }

  dynamic function makePrefab() {
    if (p.name == ent.ux.$WeaponModel.WEAPON_DEF_NAME) {
      return;
    }
  }

  dynamic function loadItem(): other {
    // get@532
    var inf = $Data.item.byId.get(kind);
    if (inf.visual.model == null) {
      if (kind == null) {
      }
      // __add__@21
      // __add__@21
      // color@28515
      new dynobj@10325()["fileName"] = "src/ent/ux/WeaponModel.hx";
      new dynobj@10325()["lineNumber"] = 41;
      new dynobj@10325()["className"] = "ent.ux.WeaponModel";
      new dynobj@10325()["methodName"] = "loadItem";
      trace(color("" + kind + ": don't have a model.", [unknown enum variant], null, null));
      // getDefaultTemplate@25493
      return getDefaultTemplate(inf);
    }
    // load@14468
    var res = load(inf.visual.model);
    if (res == null) {
      if (reg11 == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // color@28515
      new dynobj@10325()["fileName"] = "src/ent/ux/WeaponModel.hx";
      new dynobj@10325()["lineNumber"] = 47;
      new dynobj@10325()["className"] = "ent.ux.WeaponModel";
      new dynobj@10325()["methodName"] = "loadItem";
      trace(color("" + reg11 + ": " + inf.visual.model + " not found.", [unknown enum variant], null, null));
      // getDefaultTemplate@25493
      return getDefaultTemplate(inf);
    }
    // toPrefab@11790
    var prefab = res.toPrefab();
    if (prefab == null) {
      if (reg11 == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // color@28515
      new dynobj@10325()["fileName"] = "src/ent/ux/WeaponModel.hx";
      new dynobj@10325()["lineNumber"] = 53;
      new dynobj@10325()["className"] = "ent.ux.WeaponModel";
      new dynobj@10325()["methodName"] = "loadItem";
      trace(color("" + reg11 + ": " + inf.visual.model + " is not a prefab.", [unknown enum variant], null, null));
      // getDefaultTemplate@25493
      return getDefaultTemplate(inf);
    }
    // loadTemplate@25495
    return loadTemplate(prefab);
  }

  dynamic function getDefaultModel(): hrt.prefab.Resource {
    if (inf.props.uxType == null) {
      // loadCache@11798
      return get_loader().loadCache("prefabs/ships/parts/tool/DefaultWeapon.prefab", hrt.prefab.$Resource);
    }
    switch (inf.props.uxType) {
      default:
        // loadCache@11798
        return get_loader().loadCache("prefabs/ships/parts/tool/DefaultWeapon.prefab", hrt.prefab.$Resource);
        // loadCache@11798
        return get_loader().loadCache("prefabs/ships/parts/tool/DefaultLaser.prefab", hrt.prefab.$Resource);
        // loadCache@11798
        return get_loader().loadCache("prefabs/ships/parts/tool/DefaultMissileLauncher.prefab", hrt.prefab.$Resource);
    }
  }
}

static function <none>(def: hrt.prefab.Prefab, name: <none>): hrt.prefab.Resource {
  var ref = def.<field11>(hrt.prefab.$Reference, name, null);
  if (ref == null) {
    return null;
  }
  // load@14468
  // toPrefab@11790
  return load(ref.source).toPrefab();
}

