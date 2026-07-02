// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$Radar extends hl.Class {

  dynamic function __constructor__(ship: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@10756
    __constructor__(this, kind, ship, obj, eid);
    this.radarObj = obj.cullingCollider("Arms");
    if (this.radarObj != null) {
      // loadCache@11798
      // loadPrefab@13681
      // toFx@22563
    }
    this.activeRadarFx = null;
    if (this.radarObj != null) {
      // addChild@3909
      this.radarObj.addChild(this.activeRadarFx);
    }
    this.radarSpeed = $Const.RadarRotSpeed;
    if (this.activeRadarFx != null) {
      // setAlpha@22560
      setAlpha(this.activeRadarFx, 0, true);
    }
  }
}

class ent.ux.tool.Radar extends ent.ux.ExternalTool {
  var radarObj: h3d.scene.Object;
  var radarSpeed: Float;
  var activeRadarFx: hrt.prefab.fx.FXAnimation;

  static function __constructor__(kind: ent.ux.tool.Radar, ship: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@10756
    __constructor__(this, kind, ship, obj, eid);
    this.radarObj = obj.cullingCollider("Arms");
    if (this.radarObj != null) {
      // loadCache@11798
      // loadPrefab@13681
      // toFx@22563
    }
    this.activeRadarFx = null;
    if (this.radarObj != null) {
      // addChild@3909
      this.radarObj.addChild(this.activeRadarFx);
    }
    this.radarSpeed = $Const.RadarRotSpeed;
    if (this.activeRadarFx != null) {
      // setAlpha@22560
      setAlpha(this.activeRadarFx, 0, true);
    }
  }

  function getPrefab(): hrt.prefab.Resource {
    // loadCache@11798
    return get_loader().loadCache("prefabs/ships/parts/tool/Radar.prefab", hrt.prefab.$Resource);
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
    if (ship != null) {
    }
    if (ship.status != [unknown enum variant]) {
      return;
    }
    // isEnabled@10747
    if (!this.isEnabled()) {
      if (this.activeRadarFx != null) {
        // setAlpha@22560
        setAlpha(this.activeRadarFx, 0, true);
      }
      return;
    }
    var duration = $Const.ResourceRadarFxDuration;
    var t = ship.fx.radarTimer / $Const.ResourceRadarFxDuration;
    // eval@17872
    var v = eval($Const.RadarRotCurve, t);
    if (this.activeRadarFx != null) {
      // setAlpha@22560
      setAlpha(this.activeRadarFx, v, true);
    }
    this.radarSpeed = $Const.RadarRotSpeed + v * $Const.RadarRotFxSpeed;
    if (this.activeRadarFx != null) {
      // setAlpha@22560
      setAlpha(this.activeRadarFx, 0, true);
    }
    this.radarSpeed = $Const.RadarRotSpeed;
    if (this.radarObj != null) {
      // rotate@3947
      rotate(this.radarObj, 0, 0, 6.283185307179586 * this.radarSpeed * dt, null);
    }
  }
}

