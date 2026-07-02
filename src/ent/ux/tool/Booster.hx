// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$Booster extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.wasBosting = false;
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@10744
    this.activeBoosterFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Tools/Booster_Active.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    if (this.activeBoosterFx.alpha != 0) {
      this.activeBoosterFx.changed = true;
    }
    this.activeBoosterFx.alpha = 0;
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@10744
    this.boosterEmissiveFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Emissive.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
  }
}

class ent.ux.tool.Booster extends ent.ux.ExternalTool {
  var activeBoosterFx: gfx.FxHandler;
  var boosterEmissiveFx: gfx.FxHandler;
  var wasBosting: Bool;

  static function __constructor__(kind: ent.ux.tool.Booster, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.wasBosting = false;
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@10744
    this.activeBoosterFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Tools/Booster_Active.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    if (this.activeBoosterFx.alpha != 0) {
      this.activeBoosterFx.changed = true;
    }
    this.activeBoosterFx.alpha = 0;
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@10744
    this.boosterEmissiveFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Emissive.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
  }

  function getPrefab(): hrt.prefab.Resource {
    // loadCache@11798
    return get_loader().loadCache("prefabs/ships/parts/tool/Booster.prefab", hrt.prefab.$Resource);
  }

  function update(_: Float) {
    // update@10750
    this.update(dt);
    // check@14
    var ship = if (ent.$Ship.check(this.unit)) {
      this.unit;
    } else {
      null;
    };
    if (ship == null) {
      return;
    }
    var isBoosting = if (ship.hull > 0) {
      true;
    } else {
      false;
    };
    if (this.wasBosting != isBoosting) {
      this.wasBosting = isBoosting;
      if (isBoosting) {
        // restart@5999
        this.activeBoosterFx.restart();
        // launchBurstFx@28502
        this.launchBurstFx();
      }
    }
    // eval@17872
    var boost = eval($Const.ShipBoostUpCurve, ship.boost);
    if (!isBoosting) {
      // eval@17872
      boost = eval($Const.ShipBoostUpCurve, boost);
    }
    if (this.activeBoosterFx.alpha != boost) {
      this.activeBoosterFx.changed = true;
    }
    this.activeBoosterFx.alpha = boost;
    // setParameter@6019
    this.boosterEmissiveFx.setParameter("intensity", boost);
  }

  function launchBurstFx() {
    // loadCache@11798
    // fromPrefabRes@21634
    // playFx@10744
  }
}

