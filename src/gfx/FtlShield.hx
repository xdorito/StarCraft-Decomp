// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.FtlShield extends gfx.ShieldBase {
  var sphereFx: gfx.FxHandler;

  static function __constructor__(ship: gfx.FtlShield, _: ent.Ship) {
    // __constructor__@9239
    __constructor__(this, ship);
  }

  function start() {
    if (this.sphereFx != null) {
      return;
    }
    // loadCache@11798
    new dynobj@10325()["lifeStates"] = true;
    // playFx@9235
    this.sphereFx = this.playFx(get_loader().loadCache("assets/fx/Ship/Shields/Shield_FTL.fx", hrt.prefab.$Resource), new dynobj@10325(), null);
  }

  function isPlaying(): Bool {
    if (this.sphereFx != null) {
    }
    return false;
  }

  function stop() {
    if (this.sphereFx == null) {
      return;
    }
    // remove@6022
    this.sphereFx.remove(null);
    this.sphereFx = null;
  }

  function playImpact(_: h3d.VectorImpl) {
    // loadCache@11798
    // playFx@9235
    var fx = this.playFx(get_loader().loadCache("assets/fx/Ship/Shields/Shield_FTL_Impact01.fx", hrt.prefab.$Resource), null, null);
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

  function getExtraScale(): Float {
    return 1.1;
  }
}

class gfx.$FtlShield extends hl.Class {

  dynamic function __constructor__(_: ent.Ship) {
    // __constructor__@9239
    __constructor__(this, ship);
  }
}

