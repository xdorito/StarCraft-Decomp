// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$Thruster extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.lastBoostTime = 0;
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@10744
    this.engineEmissiveFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Emissive.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
  }
}

class ent.ux.tool.Thruster extends ent.ux.ExternalTool {
  var engineEmissiveFx: gfx.FxHandler;
  var lastBoostTime: Float;

  static function __constructor__(kind: ent.ux.tool.Thruster, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.lastBoostTime = 0;
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@10744
    this.engineEmissiveFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Emissive.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
  }

  function getPrefab(): hrt.prefab.Resource {
    // load@14468
    // toPrefab@11790
    return load(this.inf.visual.model).toPrefab();
  }

  function update(_: Float) {
    // update@10750
    this.update(dt);
    // check@14
    if (ent.$Ship.check(this.unit)) {
    }
    if (null != null) {
    }
    if (null == null) {
    }
    // setThrust@28440
    this.setThrust(this.unit.thrust, null, null);
  }

  function getBoostCurve(_: Float): Float {
    // eval@17872
    v = eval($Const.ShipBoostUpCurve, v);
    // check@14
    if (ent.$Ship.check(this.unit)) {
    }
    if (null != null) {
    }
    if (null != null) {
      return v;
    }
    // math_pow@620
    return math_pow(v, $Const.ShipBoostDownPower);
  }

  function setThrust(boost: Float, ftl: other, _: other) {
    boost = if (boost == null) {
      0;
    } else {
      boost;
    };
    ftl = if (ftl == null) {
      0;
    } else {
      ftl;
    };
    if (this.unit.obj == null) {
      return;
    }
    // eval@17872
    // setParameter@6019
    this.engineEmissiveFx.setParameter("intensity", eval($Const.ShipThrusterEmissive, thrust));
    while (this.unit.obj.thrustersFX.length > 0) {
      if (this.unit.obj.thrustersFX.length <= 0) {
        var fx = null;
      }
      fx = this.unit.obj.thrustersFX.array[0];
      0++;
      // eval@17872
      // setParameter@6381
      fx.setParameter("thrust", eval($Const.ShipThrustCurve, thrust));
      // getBoostCurve@28439
      // setParameter@6381
      fx.setParameter("boost", this.getBoostCurve(boost) * $Const.ShipBoostFxTransitionMultiplier);
      // setParameter@6381
      fx.setParameter("ftl", ftl);
    }
    while (this.unit.obj.trails.length > 0) {
      if (this.unit.obj.trails.length <= 0) {
        var t = null;
      }
      t = this.unit.obj.trails.array[0];
      0++;
      var trail = t.obj;
      var width = 0;
      width = 1;
      width = thrust - $Const.MinThrustTrail / $Const.MaxThrustTrail - $Const.MinThrustTrail;
      trail.sizeMultiplier = width;
      var v = t.lifetime;
      if (this.unit.combat != null) {
        v = v * $Const.ThrustTrail_CombatScale;
      }
      if (trail.prefab.lifetime != v) {
        trail.prefab.lifetime = v;
        // init@6233
        trail.init();
      }
    }
  }

  function playBoostFx() {
    // loadCache@11798
    // fromPrefabRes@21634
    // playFx@10744
    var fx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Engine/Boost_Impact_Engine.fx", hrt.prefab.$Resource)), null, null);
    var thrustPoint = this.obj.cullingCollider("ThrustPoint");
    if (thrustPoint != null) {
      if (fx.x != thrustPoint.x) {
        fx.changed = true;
      }
      fx.x = thrustPoint.x;
      if (fx.y != thrustPoint.y) {
        fx.changed = true;
      }
      fx.y = thrustPoint.y;
      if (fx.z != thrustPoint.z) {
        fx.changed = true;
      }
      fx.z = thrustPoint.z;
    }
    this.lastBoostTime = sys_time();
  }
}

