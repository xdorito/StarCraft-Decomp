// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.ShieldBase {
  var ship: ent.Unit;
  var scaledParent: h3d.scene.Object;

  static function __constructor__(ship: gfx.ShieldBase, _: ent.Unit) {
    this.ship = ship;
  }

  static function getShieldScale(ship: ent.Unit, extraScale: other): h3d.VectorImpl {
    extraScale = if (extraScale == null) {
      1;
    } else {
      extraScale;
    };
    var margin = $Const.ShipShieldMargin;
    var ellipsoidFactor = $Const.ShipShieldEllipsoidFactor;
    var fxBaseSize = $Const.ShipFxSize;
    var s = new h3d.VectorImpl@664(ship.model.size.x, ship.model.size.y, ship.model.size.z);
    s.x = s.x + margin;
    s.y = s.y + margin;
    s.z = s.z + margin;
    // math_sqrt@15808
    var boundingSphereRadius = math_sqrt(s.x * s.x + s.y * s.y + s.z * s.z);
    s.x = boundingSphereRadius + ellipsoidFactor * s.x - boundingSphereRadius;
    s.y = boundingSphereRadius + ellipsoidFactor * s.y - boundingSphereRadius;
    s.z = boundingSphereRadius + ellipsoidFactor * s.z - boundingSphereRadius;
    s.x = s.x * extraScale / fxBaseSize;
    s.y = s.y * extraScale / fxBaseSize;
    s.z = s.z * extraScale / fxBaseSize;
    return s;
  }

  function playFx(opts: hrt.prefab.Resource, soundParams: other, _: haxe.ds.StringMap): gfx.FxHandler {
    if (this.scaledParent == null) {
      this.scaledParent = new h3d.scene.Object@653(this.ship.obj);
    }
    // getShieldScale@9238
    var scale = getShieldScale(this.ship, this.getExtraScale());
    if (this.scaledParent.scaleX != scale.x) {
      if (true) {
        this.scaledParent.flags = this.scaledParent.flags || 1;
      } else {
        this.scaledParent.flags = this.scaledParent.flags && 1 ^ -1;
      }
      if (true) {
        if (this.scaledParent.flags && 131072 != 0) {
          this.scaledParent.flags = this.scaledParent.flags || 262144;
        }
      }
    }
    this.scaledParent.scaleX = scale.x;
    if (this.scaledParent.scaleY != scale.y) {
      if (true) {
        this.scaledParent.flags = this.scaledParent.flags || 1;
      } else {
        this.scaledParent.flags = this.scaledParent.flags && 1 ^ -1;
      }
      if (true) {
        if (this.scaledParent.flags && 131072 != 0) {
          this.scaledParent.flags = this.scaledParent.flags || 262144;
        }
      }
    }
    this.scaledParent.scaleY = scale.y;
    if (this.scaledParent.scaleZ != scale.z) {
      if (true) {
        this.scaledParent.flags = this.scaledParent.flags || 1;
      } else {
        this.scaledParent.flags = this.scaledParent.flags && 1 ^ -1;
      }
      if (true) {
        if (this.scaledParent.flags && 131072 != 0) {
          this.scaledParent.flags = this.scaledParent.flags || 262144;
        }
      }
    }
    this.scaledParent.scaleZ = scale.z;
    if (opts == null) {
      new dynobj@10325()["follow"] = this.scaledParent;
      opts = new dynobj@10325();
    } else {
      if (opts.follow == null) {
        opts.follow = this.scaledParent;
      }
    }
    // fromPrefabRes@21634
    // playFx@5432
    var fx = this.ship.playFx(fromPrefabRes(res), opts, soundParams);
    return fx;
  }

  function getExtraScale(): Float {
    return 1;
  }

  function contains(_: h3d.VectorImpl): Bool {
    if (this.scaledParent == null) {
      return false;
    }
    // getBounds@3903
    var size.x = this.scaledParent.getBounds(null, null).xMax - this.scaledParent.getBounds(null, null).xMin;
    var size.y = this.scaledParent.getBounds(null, null).yMax - this.scaledParent.getBounds(null, null).yMin;
    var size.z = this.scaledParent.getBounds(null, null).zMax - this.scaledParent.getBounds(null, null).zMin;
    var nx = relPos.x / size.x * 0.5;
    var ny = relPos.y / size.y * 0.5;
    var nz = relPos.z / size.z * 0.5;
    return false;
  }
}

class gfx.Shield extends gfx.ShieldBase {
  var state: st.Shield;
  var idleFadeSpeed: Int;
  var shieldFx: gfx.FxHandler;
  var idleFx: gfx.FxHandler;
  var chargeFx: gfx.FxHandler;

  static function __constructor__(ship: gfx.Shield, shield: ent.Unit, _: st.Shield) {
    this.idleFadeSpeed = 2;
    // __constructor__@9239
    __constructor__(this, ship);
    this.state = shield;
  }

  function update(_: Float) {
    if (this.state.active) {
      if (!this.state.disrupted) {
        if (this.shieldFx == null) {
          // loadCache@11798
          new dynobj@10325()["loop"] = true;
          new dynobj@10325()["lifeStates"] = true;
          // playFx@9235
          this.shieldFx = this.playFx(get_loader().loadCache("assets/fx/Ship/Shields/Shield_Sphere_01.fx", hrt.prefab.$Resource), new dynobj@10325(), null);
        }
        if (this.idleFx == null) {
          // loadCache@11798
          new dynobj@10325()["loop"] = true;
          // playFx@9235
          this.idleFx = this.playFx(get_loader().loadCache("assets/fx/Ship/Shields/Shield_Sphere_Idle.fx", hrt.prefab.$Resource), new dynobj@10325(), null);
          if (this.idleFx.alpha != 0) {
            this.idleFx.changed = true;
          }
          this.idleFx.alpha = 0;
        }
      }
      if (this.idleFx.alpha != this.idleFx.alpha + dt * this.idleFadeSpeed) {
        this.idleFx.changed = true;
      }
      this.idleFx.alpha = this.idleFx.alpha + dt * this.idleFadeSpeed;
    }
    if (this.state.isRegenerating) {
      if (this.chargeFx == null) {
        // loadCache@11798
        new dynobj@10325()["loop"] = true;
        new dynobj@10325()["lifeStates"] = true;
        // playFx@9235
        this.chargeFx = this.playFx(get_loader().loadCache("assets/fx/Ship/Shields/Shield_Sphere_Charge.fx", hrt.prefab.$Resource), new dynobj@10325(), null);
      }
    }
    if (!this.state.isRegenerating) {
      if (this.chargeFx != null) {
        // remove@6022
        this.chargeFx.remove(null);
        this.chargeFx = null;
      }
    }
    if (this.state.disrupted) {
      if (this.shieldFx != null) {
        // stop@6021
        this.shieldFx.stop();
        this.shieldFx = null;
        if (this.chargeFx != null) {
          // stop@6021
          this.chargeFx.stop();
        }
        this.chargeFx = null;
        if (this.idleFx != null) {
          // stop@6021
          this.idleFx.stop();
        }
        this.idleFx = null;
        // loadCache@11798
        // playFx@9235
      }
    }
    if (!this.state.active) {
      if (this.shieldFx != null) {
        // remove@6022
        this.shieldFx.remove(null);
      }
      this.shieldFx = null;
      if (this.chargeFx != null) {
        // remove@6022
        this.chargeFx.remove(null);
      }
      this.chargeFx = null;
      if (this.idleFx != null) {
      }
      if (this.idleFx.alpha != this.idleFx.alpha - dt * this.idleFadeSpeed) {
        this.idleFx.changed = true;
      }
      this.idleFx.alpha = this.idleFx.alpha - dt * this.idleFadeSpeed;
      if (this.idleFx.alpha == 0) {
        // remove@6022
        this.idleFx.remove(null);
        this.idleFx = null;
      }
    }
  }

  function playImpact(_: h3d.VectorImpl) {
    if (!this.state.active) {
      return;
    }
    // loadCache@11798
    // playFx@9235
    var fx = this.playFx(get_loader().loadCache("assets/fx/Ship/Shields/Shield_Sphere_Impact01.fx", hrt.prefab.$Resource), null, null);
    if (fx.dx != dir.x) {
      fx.changed = true;
    }
    fx.dx = dir.x;
    if (fx.dy != dir.y) {
      fx.changed = true;
    }
    fx.dy = dir.y;
    if (fx.dz != dir.z) {
      fx.changed = true;
    }
    fx.dz = dir.z;
  }
}

class gfx.$ShieldBase extends hl.Class {

  dynamic function __constructor__(_: ent.Unit) {
    this.ship = ship;
  }

  dynamic function getShieldScale(extraScale: other): h3d.VectorImpl {
    extraScale = if (extraScale == null) {
      1;
    } else {
      extraScale;
    };
    var margin = $Const.ShipShieldMargin;
    var ellipsoidFactor = $Const.ShipShieldEllipsoidFactor;
    var fxBaseSize = $Const.ShipFxSize;
    var s = new h3d.VectorImpl@664(ship.model.size.x, ship.model.size.y, ship.model.size.z);
    s.x = s.x + margin;
    s.y = s.y + margin;
    s.z = s.z + margin;
    // math_sqrt@15808
    var boundingSphereRadius = math_sqrt(s.x * s.x + s.y * s.y + s.z * s.z);
    s.x = boundingSphereRadius + ellipsoidFactor * s.x - boundingSphereRadius;
    s.y = boundingSphereRadius + ellipsoidFactor * s.y - boundingSphereRadius;
    s.z = boundingSphereRadius + ellipsoidFactor * s.z - boundingSphereRadius;
    s.x = s.x * extraScale / fxBaseSize;
    s.y = s.y * extraScale / fxBaseSize;
    s.z = s.z * extraScale / fxBaseSize;
    return s;
  }
}

class gfx.$Shield extends hl.Class {

  dynamic function __constructor__(shield: ent.Unit, _: st.Shield) {
    this.idleFadeSpeed = 2;
    // __constructor__@9239
    __constructor__(this, ship);
    this.state = shield;
  }
}

