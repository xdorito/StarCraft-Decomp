// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.ship.EngineController extends ent.ux.ship.ShipUx {
  var ftlChargeEffect: gfx.FxHandler;

  static function __constructor__(ship: ent.ux.ship.EngineController, _: ent.Ship) {
    // __constructor__@9249
    __constructor__(this, ship);
  }

  function update(_: Float) {
    // update@9248
    this.update(dt);
    var startThreshold = $Const.ShipEngineStartThreshold;
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null == $Game._inst.me) {
      if (this.ship.speedGear > 0) {
      }
    }
    if (false) {
      // shakeImpulse@14187
      $Game._inst.shake.shakeImpulse("EnginesIgnition", null);
    }
  }

  function playFtlChargeEnd() {
    // loadCache@11798
    // fromPrefabRes@21634
    // playFx@5432
  }

  function startFtlCharge() {
    if (this.ftlChargeEffect == null) {
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["lifeStates"] = true;
      // playFx@5432
      this.ftlChargeEffect = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Effect/FTL/FtlCharge.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      // setParameter@6019
      this.ftlChargeEffect.setParameter("progress", 0);
    }
  }

  function stopFtlCharge() {
    if (this.ftlChargeEffect != null) {
      // setParameter@6019
      this.ftlChargeEffect.setParameter("progress", 0);
      // remove@6022
      this.ftlChargeEffect.remove(null);
      this.ftlChargeEffect = null;
    }
  }

  function setFtlChargeProgress(_: Float) {
    // setParameter@6019
    this.ftlChargeEffect.setParameter("progress", p);
  }
}

class ent.ux.ship.$EngineController extends hl.Class {

  dynamic function __constructor__(_: ent.Ship) {
    // __constructor__@9249
    __constructor__(this, ship);
  }
}

