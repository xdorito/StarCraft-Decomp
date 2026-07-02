// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$Scanner extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@23437
    __constructor__(this, kind, unit, obj, eid);
    // loadCache@11798
    // loadPrefab@13681
    // toFx@22563
    this.scanBeamFx = toFx($Game._inst.cache.loadPrefab(get_loader().loadCache("assets/fx/Ship/Tools/Scaner.fx", hrt.prefab.$Resource), null, null));
    if (this.barrelObj != null) {
      // addChild@3909
      this.barrelObj.addChild(this.scanBeamFx);
    }
    if (this.barrelObj != null) {
      this.barrelObj.flags = this.barrelObj.flags && 2 ^ -1;
    }
    this.scanBeamFx.flags = this.scanBeamFx.flags && 2 ^ -1;
  }
}

class ent.ux.tool.Scanner extends ent.ux.Weapon {
  var scanBeamFx: hrt.prefab.fx.FXAnimation;
  var activationTime: Float;

  static function __constructor__(kind: ent.ux.tool.Scanner, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@23437
    __constructor__(this, kind, unit, obj, eid);
    // loadCache@11798
    // loadPrefab@13681
    // toFx@22563
    this.scanBeamFx = toFx($Game._inst.cache.loadPrefab(get_loader().loadCache("assets/fx/Ship/Tools/Scaner.fx", hrt.prefab.$Resource), null, null));
    if (this.barrelObj != null) {
      // addChild@3909
      this.barrelObj.addChild(this.scanBeamFx);
    }
    if (this.barrelObj != null) {
      this.barrelObj.flags = this.barrelObj.flags && 2 ^ -1;
    }
    this.scanBeamFx.flags = this.scanBeamFx.flags && 2 ^ -1;
  }

  function getPrefab(): hrt.prefab.Resource {
    // loadCache@11798
    return get_loader().loadCache("prefabs/ships/parts/tool/Scanner.prefab", hrt.prefab.$Resource);
  }

  function getRotationSpeed(): Float {
    return $Const.TurretRotationSpeed;
  }

  function onStartFiring() {
    // seek@6389
    this.scanBeamFx.seek(0, null);
  }

  function onStopFiring() {
    if (this.barrelObj != null) {
      this.barrelObj.flags = this.barrelObj.flags && 2 ^ -1;
    }
    this.scanBeamFx.flags = this.scanBeamFx.flags && 2 ^ -1;
  }

  function updateGun(_: Float) {
    this.activationTime = this.activationTime + dt;
    if (this.unit.toolTarget == null) {
      var tp = null;
    } else {
      switch (this.unit.toolTarget.constructorIndex) {
        default:
          tp = null;
        case 0:
          tp = new h3d.VectorImpl@664(this.unit.toolTarget.0, this.unit.toolTarget.1, this.unit.toolTarget.2);
        case 2:
          tp = if (this.unit.toolTarget.1 != null) {
            new h3d.VectorImpl@664(this.unit.toolTarget.1, this.unit.toolTarget.2, this.unit.toolTarget.3);
          } else {
            if (this.unit != null) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
                // thrown@23
                throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
              }
              if (this.unit.__host == null) {
              } else {
                if (this.unit.toolTarget == null) {
                } else {
                  switch (this.unit.toolTarget.constructorIndex) {
                    case 2:
                      // hi64get@14398
                      // check@14
                      if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                    case 3:
                      // hi64get@14398
                      // check@14
                      if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                      if (null != null) {
                        // getClientResourceById@8050
                      }
                  }
                }
              }
            }
            if (null != null) {
              new h3d.VectorImpl@664(null.x, null.y, null.z);
            } else {
              null;
            };
          };
        case 3:
          tp = if (this.unit.toolTarget.2 != null) {
            new h3d.VectorImpl@664(this.unit.toolTarget.2, this.unit.toolTarget.3, this.unit.toolTarget.4);
          } else {
            if (this.unit != null) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
                // thrown@23
                throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
              }
              if (this.unit.__host == null) {
              } else {
                if (this.unit.toolTarget == null) {
                } else {
                  switch (this.unit.toolTarget.constructorIndex) {
                    case 2:
                      // hi64get@14398
                      // check@14
                      if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                    case 3:
                      // hi64get@14398
                      // check@14
                      if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                      if (null != null) {
                        // getClientResourceById@8050
                      }
                  }
                }
              }
            }
            if (null != null) {
              new h3d.VectorImpl@664(null.x, null.y, null.z);
            } else {
              null;
            };
          };
      }
    }
    if (this.barrelObj != null) {
      if (tp != null) {
        // isActive@10748
        if (this.isActive()) {
        }
      }
      if (this.unit.firing) {
      }
      if (false) {
        this.barrelObj.flags = this.barrelObj.flags || 2;
      } else {
        this.barrelObj.flags = this.barrelObj.flags && 2 ^ -1;
      }
    }
    if (null) {
      this.scanBeamFx.flags = this.scanBeamFx.flags || 2;
    } else {
      this.scanBeamFx.flags = this.scanBeamFx.flags && 2 ^ -1;
    }
  }
}

