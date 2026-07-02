// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.MovingObject extends ent.SpaceObject {
  var rotateX: Float;
  var rotateY: Float;
  var rotateZ: Float;
  var rotateUpX: Float;
  var rotateUpY: Float;
  var rotateUpZ: Float;
  var maxSpeed: Float;
  var tiltX: Float;
  var tiltY: Float;
  var thrust: Float;
  var currentSystem: ent.System;
  var locationId: Int;
  var freezeObjRot: Bool;
  var freezeObjPos: Bool;
  var prevPos: h3d.VectorImpl;
  var prevRotQ: h3d.Quat;
  var wasSynchronized: Bool;
  var clientDisableMovementUpdate: Bool;
  var pendingSystemChange: Bool;
  var dynamicSyncPos: h3d.VectorImpl;
  var serverGhost: h3d.scene.Object;
  var posWasSent: Bool;
  var cinematicSystem: ent.System;
  var steerVelocity: h3d.VectorImpl;
  var steerTiltX: Float;
  static var __clid: Int;

  static function detectSystemChangeByPosition(fromSystem: ent.System, fromPosSys: h3d.VectorImpl, debugEntity: ent.Entity): ent.System {
    if (fromSystem == null) {
      return null;
    }
    var dmaxSq = $Const.SystemDisplayDistance;
    dmaxSq = dmaxSq * dmaxSq;
    var distanceToCurrentSystemSq = fromPosSys.x * fromPosSys.x + fromPosSys.y * fromPosSys.y + fromPosSys.z * fromPosSys.z;
    return null;
    var distanceToClosestNearSystemSq = 1000000000000000000000000000000;
    var closestNearSystem = fromSystem;
    var currentSystemPositionG.x = closestNearSystem.x;
    var currentSystemPositionG.y = closestNearSystem.y;
    var currentSystemPositionG.z = closestNearSystem.z;
    if (closestNearSystem.nears == null) {
    }
    while (closestNearSystem.nears.array.length > 0) {
      reg17++;
      if (closestNearSystem.nears.array.length <= 0) {
        var s = null;
      }
      s = closestNearSystem.nears.array.array[0];
      var dist = s.x - currentSystemPositionG.x - fromPosSys.x * s.x - currentSystemPositionG.x - fromPosSys.x + s.y - currentSystemPositionG.y - fromPosSys.y * s.y - currentSystemPositionG.y - fromPosSys.y + s.z - currentSystemPositionG.z - fromPosSys.z * s.z - currentSystemPositionG.z - fromPosSys.z;
      distanceToClosestNearSystemSq = dist;
      closestNearSystem = s;
    }
    return closestNearSystem;
    return null;
  }

  static function __constructor__(parentState: ent.MovingObject, startSystem: shiro.db.State, _: ent.System) {
    this.steerTiltX = 0;
    this.steerVelocity = new h3d.VectorImpl@664(0, 0, 0);
    this.posWasSent = true;
    this.freezeObjPos = false;
    this.freezeObjRot = false;
    this.rotateUpZ = 1;
    this.rotateX = 1;
    // __constructor__@5522
    __constructor__(this, parentState);
    // getClass@15771
    if (getClass(this) == ent.$MovingObject) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.MovingObject) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateX@8716
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateY@8717
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateZ@8718
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateUpX@8719
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateUpY@8720
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateUpZ@8721
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_maxSpeed@8792
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (__this.tiltX != __ctx.input.getFloat(__ctx.inPos)) {
      // networkSetBit@5031
      __this.networkSetBit(14);
    }
    __this.tiltX = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (__this.tiltY != __ctx.input.getFloat(__ctx.inPos)) {
      // networkSetBit@5031
      __this.networkSetBit(15);
    }
    __this.tiltY = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_thrust@8726
    if (!__ctx.forSave) {
      // getInt@5133
      // set_locationId@8803
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.MovingObject) {
    // addFloat@5124
    __ctx.addFloat(__this.rotateX);
    // addFloat@5124
    __ctx.addFloat(__this.rotateY);
    // addFloat@5124
    __ctx.addFloat(__this.rotateZ);
    // addFloat@5124
    __ctx.addFloat(__this.rotateUpX);
    // addFloat@5124
    __ctx.addFloat(__this.rotateUpY);
    // addFloat@5124
    __ctx.addFloat(__this.rotateUpZ);
    // addFloat@5124
    __ctx.addFloat(__this.maxSpeed);
    // addFloat@5124
    __ctx.addFloat(__this.tiltX);
    // addFloat@5124
    __ctx.addFloat(__this.tiltY);
    // addFloat@5124
    __ctx.addFloat(__this.thrust);
    if (__this.currentSystem == null) {
    } else {
      if (__this.currentSystem. == null) {
        __this.currentSystem. = __this.currentSystem;
      }
    }
    __ctx.input(__this.currentSystem);
    if (!__ctx.forSave) {
      // addInt@5121
      __ctx.addInt(__this.locationId);
    }
  }

  function get_maxSteerSpeed(): Float {
    return 0;
  }

  function get_maxSteerForce(): Float {
    return 0;
  }

  function get_dynamicSync(): Bool {
    if (this.dynamicSyncPos != null) {
    }
    return false;
  }

  function set_dynamicSync(_: Bool): Bool {
    if (this.dynamicSyncPos != null) {
    }
    if (b == false) {
      return b;
    }
    if (!b) {
      this.__host = null;
      // set_x@8754
      // set_y@8755
      // set_z@8756
      this.__host = this.__host;
      this.dynamicSyncPos = null;
    } else {
      this.dynamicSyncPos = new h3d.VectorImpl@664(this.x, this.y, this.z);
    }
    return b;
  }

  function updatePosition(y: Float, z: Float, _: Float): Bool {
    if (this.pendingSystemChange) {
      this.__host = null;
      // _updatePosition@8806
      _updatePosition(this, this.locationId, x, y, z);
      this.__host = this.__host;
    } else {
      // _updatePosition@8806
      _updatePosition(this, this.locationId, x, y, z);
    }
    return true;
  }

  function _updatePosition__impl(x: Int, y: Float, z: Float, _: Float) {
    if (!this.executeLocalRPC(1)) {
      return;
    }
    var p = this.getPlayer();
    if (this.clientAuthority(null)) {
    }
    if (this.locationId != loc) {
      return;
    }
    this.__host = null;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      this.wasSynchronized = true;
      if (this.dynamicSyncPos != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (p != get_value(st.$State.CURRENT_MODE).0.me) {
        }
      }
      if (false) {
        this.dynamicSyncPos.x = x;
        this.dynamicSyncPos.y = y;
        this.dynamicSyncPos.z = z;
      } else {
        // set_x@8754
        // set_y@8755
        // set_z@8756
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // set_x@8754
      // set_y@8755
      // set_z@8756
    }
    this.__host = this.__host;
  }

  function updateOrient(up: other, _: other) {
    // _updateOrient@8807
    this._updateOrient(this.locationId, rotate, up);
  }

  function _updateOrient__impl(rotate: Int, up: other, _: other) {
    if (!this.executeLocalRPC(2)) {
      return;
    }
    if (this.locationId != loc) {
      return;
    }
    if (!this.clientAuthority(null)) {
      return;
    }
    this.__host = null;
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    this.__host = this.__host;
  }

  function get_speed(): Float {
    return this.maxSpeed * this.thrust;
  }

  function updateSyncRot() {
    if (this.freezeObjRot) {
      return;
    }
    if (this.__host != null) {
    }
    if (!this.__host.syncingProperties) {
      if (this.obj != null) {
        if (this.tiltX == 0) {
        }
        if (this.tiltY != 0) {
          // multiply@4352
          new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
        }
        // setRotationQuat@3953
        this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
      }
    }
  }

  function checkNaN(_: Float) {}

  function set_rotateX(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.rotateX != v) {
            // networkSetBit@5031
            this.networkSetBit(7);
          }
          this.rotateX = v;
          if (!this.freezeObjRot) {
            if (this.__host != null) {
            }
            if (!this.__host.syncingProperties) {
              if (this.obj != null) {
                if (this.tiltX == 0) {
                }
                if (this.tiltY != 0) {
                  // multiply@4352
                  new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
                }
                // setRotationQuat@3953
                this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
              }
            }
          }
        }
      } else {
        if (this.rotateX != v) {
          // networkSetBit@5031
          this.networkSetBit(7);
        }
        this.rotateX = v;
      }
    } else {
      if (this.rotateX != v) {
        // networkSetBit@5031
        this.networkSetBit(7);
      }
      this.rotateX = v;
    }
    return this.rotateX;
  }

  function set_rotateY(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.rotateY != v) {
            // networkSetBit@5031
            this.networkSetBit(8);
          }
          this.rotateY = v;
          if (!this.freezeObjRot) {
            if (this.__host != null) {
            }
            if (!this.__host.syncingProperties) {
              if (this.obj != null) {
                if (this.tiltX == 0) {
                }
                if (this.tiltY != 0) {
                  // multiply@4352
                  new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
                }
                // setRotationQuat@3953
                this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
              }
            }
          }
        }
      } else {
        if (this.rotateY != v) {
          // networkSetBit@5031
          this.networkSetBit(8);
        }
        this.rotateY = v;
      }
    } else {
      if (this.rotateY != v) {
        // networkSetBit@5031
        this.networkSetBit(8);
      }
      this.rotateY = v;
    }
    return this.rotateY;
  }

  function set_rotateZ(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.rotateZ != v) {
            // networkSetBit@5031
            this.networkSetBit(9);
          }
          this.rotateZ = v;
          if (!this.freezeObjRot) {
            if (this.__host != null) {
            }
            if (!this.__host.syncingProperties) {
              if (this.obj != null) {
                if (this.tiltX == 0) {
                }
                if (this.tiltY != 0) {
                  // multiply@4352
                  new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
                }
                // setRotationQuat@3953
                this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
              }
            }
          }
        }
      } else {
        if (this.rotateZ != v) {
          // networkSetBit@5031
          this.networkSetBit(9);
        }
        this.rotateZ = v;
      }
    } else {
      if (this.rotateZ != v) {
        // networkSetBit@5031
        this.networkSetBit(9);
      }
      this.rotateZ = v;
    }
    return this.rotateZ;
  }

  function set_rotateUpX(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.rotateUpX != v) {
            // networkSetBit@5031
            this.networkSetBit(10);
          }
          this.rotateUpX = v;
          if (!this.freezeObjRot) {
            if (this.__host != null) {
            }
            if (!this.__host.syncingProperties) {
              if (this.obj != null) {
                if (this.tiltX == 0) {
                }
                if (this.tiltY != 0) {
                  // multiply@4352
                  new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
                }
                // setRotationQuat@3953
                this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
              }
            }
          }
        }
      } else {
        if (this.rotateUpX != v) {
          // networkSetBit@5031
          this.networkSetBit(10);
        }
        this.rotateUpX = v;
      }
    } else {
      if (this.rotateUpX != v) {
        // networkSetBit@5031
        this.networkSetBit(10);
      }
      this.rotateUpX = v;
    }
    return this.rotateUpX;
  }

  function set_rotateUpY(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.rotateUpY != v) {
            // networkSetBit@5031
            this.networkSetBit(11);
          }
          this.rotateUpY = v;
          if (!this.freezeObjRot) {
            if (this.__host != null) {
            }
            if (!this.__host.syncingProperties) {
              if (this.obj != null) {
                if (this.tiltX == 0) {
                }
                if (this.tiltY != 0) {
                  // multiply@4352
                  new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
                }
                // setRotationQuat@3953
                this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
              }
            }
          }
        }
      } else {
        if (this.rotateUpY != v) {
          // networkSetBit@5031
          this.networkSetBit(11);
        }
        this.rotateUpY = v;
      }
    } else {
      if (this.rotateUpY != v) {
        // networkSetBit@5031
        this.networkSetBit(11);
      }
      this.rotateUpY = v;
    }
    return this.rotateUpY;
  }

  function set_rotateUpZ(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.rotateUpZ != v) {
            // networkSetBit@5031
            this.networkSetBit(12);
          }
          this.rotateUpZ = v;
          if (!this.freezeObjRot) {
            if (this.__host != null) {
            }
            if (!this.__host.syncingProperties) {
              if (this.obj != null) {
                if (this.tiltX == 0) {
                }
                if (this.tiltY != 0) {
                  // multiply@4352
                  new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
                }
                // setRotationQuat@3953
                this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
              }
            }
          }
        }
      } else {
        if (this.rotateUpZ != v) {
          // networkSetBit@5031
          this.networkSetBit(12);
        }
        this.rotateUpZ = v;
      }
    } else {
      if (this.rotateUpZ != v) {
        // networkSetBit@5031
        this.networkSetBit(12);
      }
      this.rotateUpZ = v;
    }
    return this.rotateUpZ;
  }

  function set_tiltX(_: Float): Float {
    if (this.tiltX != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.tiltX = v;
    return v;
  }

  function set_tiltY(_: Float): Float {
    if (this.tiltY != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.tiltY = v;
    return v;
  }

  function initObject() {
    // initObject@5380
    this.initObject();
    if (this.obj != null) {
      this.obj.flags = this.obj.flags && 8192 ^ -1;
    }
  }

  function getRotationQuat(_: other): h3d.Quat {
    withTilt = if (withTilt == null) {
      true;
    } else {
      withTilt;
    };
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ));
    if (withTilt) {
      if (this.tiltX == 0) {
      }
      if (this.tiltY != 0) {
        var qt = new h3d.Quat@656(null, null, null, null);
        qt = new h3d.Quat@656(this.tiltX, this.tiltY, 0);
        // multiply@4352
        q.multiply(q, qt);
      }
    }
    return q;
  }

  function set_thrust(_: Float): Float {
    // math_isnan@622
    if (math_isnan(v)) {
      // thrown@23
      throw thrown("assert")
    }
    if (this.thrust != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    this.thrust = v;
    return v;
  }

  function isWorldSpace(): Bool {
    return true;
  }

  function get_system(): ent.System {
    if (this.cinematicSystem != null) {
      return this.cinematicSystem;
    }
    return this.currentSystem;
  }

  function set_currentSystem(_: ent.System): ent.System {
    var prev = this.currentSystem;
    if (this.currentSystem != s) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.currentSystem = s;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (prev != null) {
        if (prev != s) {
          if (!this.__host.syncingProperties) {
            // changeLocationId@8742
            this.changeLocationId();
            if (this.<field95>()) {
              // set_x@8754
              // set_y@8755
              // set_z@8756
            }
            if (this.<field100>(null)) {
              // _setPosOrient@8809
              this._setPosOrient(this.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).z, x: this.x, y: this.y, z: this.z});
            }
            // dispatchSystemChange@8808
            this.dispatchSystemChange();
          }
        }
      }
    }
    return s;
  }

  function dispatchSystemChange__impl() {
    if (!this.executeLocalRPC(3)) {
      return;
    }
    if (this.isInWorld()) {
      if (this.stateFlags && 2 == 0) {
        this.init();
      }
    } else {
      this.dispose();
    }
  }

  function syncPosition() {
    // syncPosition@5388
    this.syncPosition();
    // syncRotation@8732
    this.syncRotation(false);
  }

  function syncRotation(_: other) {
    interpolate = if (interpolate == null) {
      true;
    } else {
      interpolate;
    };
    if (this.obj != null) {
    }
    if (this.freezeObjRot) {
      return;
    }
    if (interpolate) {
      // getRotationQuat@3952
      var rotQ = this.obj.getRotationQuat();
      // math_pow@620
      var q = 1 - math_pow(1 - $Const.EntitySyncInterpolateTurnSpeed, hxd.$Timer.dt * 60);
      if (this.tiltX == 0) {
      }
      if (this.tiltY != 0) {
        // multiply@4352
        new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
      }
      // slerp@4355
      rotQ.slerp(rotQ, new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), q);
      // normalize@4350
      rotQ.normalize();
      // setRotationQuat@3953
      this.obj.setRotationQuat(rotQ);
    } else {
      if (this.tiltX == 0) {
      }
      if (this.tiltY != 0) {
        // multiply@4352
        new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
      }
      // setRotationQuat@3953
      this.obj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
    }
  }

  function getOrientation(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ);
  }

  function getBack(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(-this.rotateX, -this.rotateY, -this.rotateZ);
  }

  function getVelocity(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.rotateX * this.maxSpeed * this.thrust * $Const.NANOPARSEC_TO_DISTANCE, this.rotateY * this.maxSpeed * this.thrust * $Const.NANOPARSEC_TO_DISTANCE, this.rotateZ * this.maxSpeed * this.thrust * $Const.NANOPARSEC_TO_DISTANCE);
  }

  function getUp(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ);
  }

  function getRight(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY, this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ, this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX);
  }

  function getRotation(): h3d.Quat {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ));
    return q;
  }

  function getHorizon(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().z - this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().y, this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().x - this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().z, this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().y - this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().x);
  }

  function isUpsideDown(): Bool {
    return false;
  }

  function getPosOrient(): other {
    return {qw: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).z, x: this.x, y: this.y, z: this.z};
  }

  function changeLocationId() {
    // set_locationId@8803
    // set_locationId@8803
  }

  function setPosOrient(_: other) {
    // _setPosOrient@8809
    this._setPosOrient(this.locationId, po);
  }

  function setRawPosOrient(_: other) {
    // set_x@8754
    // set_y@8755
    // set_z@8756
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
  }

  function _setPosOrient__impl(po: Int, _: other) {
    if (!this.executeLocalRPC(4)) {
      return;
    }
    if (this.locationId != loc) {
      return;
    }
    this.__host = null;
    // set_x@8754
    // set_y@8755
    // set_z@8756
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    if (this.obj != null) {
      if (!this.freezeObjPos) {
        if (this.obj.x != this.x) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = this.x;
        if (this.obj.y != this.y) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = this.y;
        if (this.obj.z != this.z) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = this.z;
        if (this.dynamicSyncPos != null) {
          this.dynamicSyncPos.x = this.x;
          this.dynamicSyncPos.y = this.y;
          this.dynamicSyncPos.z = this.z;
        }
        // syncPosition@8731
        this.syncPosition();
      }
    }
    this.__host = this.__host;
  }

  function lookAt(_: h3d.VectorImpl) {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(p.x - this.x, p.y - this.y, p.z - this.z), null);
    // isNearlyZero@17607
    if (isNearlyZero(1 - 2 * q.y * q.y + q.z * q.z - this.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(2 * q.x * q.y + q.z * q.w - this.rotateY, reg31)) {
        // isNearlyZero@17607
        if (isNearlyZero(2 * q.x * q.z - q.y * q.w - this.rotateZ, reg32)) {
          // isNearlyZero@17607
          if (isNearlyZero(2 * q.x * q.z + q.y * q.w - this.rotateUpX, reg33)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * q.y * q.z - q.x * q.w - this.rotateUpY, reg34)) {
              // isNearlyZero@17607
              if (isNearlyZero(1 - 2 * q.x * q.x + q.y * q.y - this.rotateUpZ, reg35)) {
                // isNearlyZero@17607
                if (isNearlyZero(0 - this.tiltX, reg36)) {
                  // isNearlyZero@17607
                }
              }
            }
          }
        }
      }
    }
    if (!isNearlyZero(0 - this.tiltY, reg38)) {
      // _orientTo@8810
      _orientTo(this, this.locationId, 1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w, 2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y, 0, 0);
    }
  }

  function hasServerUpdate(): Bool {
    if (this.maxSpeed * this.thrust != 0) {
    }
    return false;
  }

  function canMove(): Bool {
    return true;
  }

  function stop() {
    // setSpeed@8762
  }

  function resetRotationPlane() {
    // set_rotateZ@8718
    // math_sqrt@15808
    var len = math_sqrt(this.rotateX * this.rotateX + this.rotateY * this.rotateY);
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateUpY@8720
    // set_rotateUpX@8719
    // set_rotateUpZ@8721
  }

  function update(_: Float) {
    // update@5406
    this.update(dt);
    if (this.clientDisableMovementUpdate) {
      return;
    }
    this.updateMovement(dt);
    // syncRotation@8732
    this.syncRotation(null);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
      if (this.prevPos != null) {
        // math_sqrt@15808
      }
    }
    if (false) {
      // set_x@8754
      // set_y@8755
      // set_z@8756
      // set_rotateX@8716
      // set_rotateY@8717
      // set_rotateZ@8718
      // set_rotateUpX@8719
      // set_rotateUpY@8720
      // set_rotateUpZ@8721
    }
    this.wasSynchronized = false;
    if (this.obj != null) {
      if (!this.freezeObjPos) {
        // getAbsPos@3919
        new h3d.VectorImpl@664(0, 0, 0).x = this.obj.getAbsPos()._41;
        new h3d.VectorImpl@664(0, 0, 0).y = this.obj.getAbsPos()._42;
        new h3d.VectorImpl@664(0, 0, 0).z = this.obj.getAbsPos()._43;
        // getScene@3918
        if (this.obj.getScene() == null) {
        }
        var _this.x = this.x - new h3d.VectorImpl@664(reg33.x - this.obj.getScene().x, reg33.y - this.obj.getScene().y, reg33.z - this.obj.getScene().z).x;
        var _this.y = this.y - new h3d.VectorImpl@664(reg33.x - this.obj.getScene().x, reg33.y - this.obj.getScene().y, reg33.z - this.obj.getScene().z).y;
        var _this.z = this.z - new h3d.VectorImpl@664(reg33.x - this.obj.getScene().x, reg33.y - this.obj.getScene().y, reg33.z - this.obj.getScene().z).z;
        var d = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
        var max = $Const.EntitySyncInterpolatePosDist;
        if (this.obj.x != this.x) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = this.x;
        if (this.obj.y != this.y) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = this.y;
        if (this.obj.z != this.z) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = this.z;
      } else {
        var sp = $Const.EntitySyncInterpolatePosSpeed;
        // math_pow@620
        if (this.obj.x != this.obj.x + 1 - math_pow(1 - sp, dt * hxd.$Timer.wantedFPS) * this.x - this.obj.x) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = this.obj.x + 1 - math_pow(1 - sp, dt * hxd.$Timer.wantedFPS) * this.x - this.obj.x;
        // math_pow@620
        if (this.obj.y != this.obj.y + 1 - math_pow(1 - sp, dt * hxd.$Timer.wantedFPS) * this.y - this.obj.y) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = this.obj.y + 1 - math_pow(1 - sp, dt * hxd.$Timer.wantedFPS) * this.y - this.obj.y;
        // math_pow@620
        if (this.obj.z != this.obj.z + 1 - math_pow(1 - sp, dt * hxd.$Timer.wantedFPS) * this.z - this.obj.z) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = this.obj.z + 1 - math_pow(1 - sp, dt * hxd.$Timer.wantedFPS) * this.z - this.obj.z;
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // hasCheat@6951
    if (get_value(st.$State.CURRENT_MODE).0.me.hasCheat([unknown enum variant])) {
    }
    if (this.dynamicSyncPos != null) {
      if (this.serverGhost == null) {
        var tmpObj = this.obj;
        this.createObject();
        this.serverGhost = this.obj;
        this.obj = tmpObj;
        // __add__@21
        this.serverGhost.name = this.serverGhost.name + " [ghost]";
        var s = new h3d.shader.AlphaMult@15155();
        s.alpha__ = 0.2;
        while (this.serverGhost.children(null, null).length > 0) {
          if (this.serverGhost.children(null, null).length <= 0) {
            var m = null;
          }
          m = this.serverGhost.children(null, null).array[0];
          0++;
          // setBlendMode@3467
          m.passes.setBlendMode([unknown enum variant]);
          // addShader@3472
        }
      }
      if (this.serverGhost.x != this.dynamicSyncPos.x) {
        if (true) {
          this.serverGhost.flags = this.serverGhost.flags || 1;
        } else {
          this.serverGhost.flags = this.serverGhost.flags && 1 ^ -1;
        }
        if (true) {
          if (this.serverGhost.flags && 131072 != 0) {
            this.serverGhost.flags = this.serverGhost.flags || 262144;
          }
        }
      }
      this.serverGhost.x = this.dynamicSyncPos.x;
      if (this.serverGhost.y != this.dynamicSyncPos.y) {
        if (true) {
          this.serverGhost.flags = this.serverGhost.flags || 1;
        } else {
          this.serverGhost.flags = this.serverGhost.flags && 1 ^ -1;
        }
        if (true) {
          if (this.serverGhost.flags && 131072 != 0) {
            this.serverGhost.flags = this.serverGhost.flags || 262144;
          }
        }
      }
      this.serverGhost.y = this.dynamicSyncPos.y;
      if (this.serverGhost.z != this.dynamicSyncPos.z) {
        if (true) {
          this.serverGhost.flags = this.serverGhost.flags || 1;
        } else {
          this.serverGhost.flags = this.serverGhost.flags && 1 ^ -1;
        }
        if (true) {
          if (this.serverGhost.flags && 131072 != 0) {
            this.serverGhost.flags = this.serverGhost.flags || 262144;
          }
        }
      }
      this.serverGhost.z = this.dynamicSyncPos.z;
      if (this.tiltX == 0) {
      }
      if (this.tiltY != 0) {
        // multiply@4352
        new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
      }
      // setRotationQuat@3953
      this.serverGhost.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)));
    } else {
      if (this.serverGhost != null) {
        if (this.serverGhost != null) {
          if (this.serverGhost.parent != null) {
            // removeChild@3915
            this.serverGhost.parent.removeChild(this.serverGhost);
          }
        }
        this.serverGhost = null;
      }
    }
    this.prevPos = new h3d.VectorImpl@664(this.x, this.y, this.z);
    if (this.tiltX == 0) {
    }
    if (this.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(this.tiltX, this.tiltY, 0));
    }
    this.prevRotQ = new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ));
  }

  function updateSyncPos() {
    if (this.freezeObjPos) {
      return;
    }
    if (this.__host != null) {
    }
    if (!this.__host.syncingProperties) {
      if (this.obj != null) {
        if (this.obj.x != this.x) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = this.x;
        if (this.obj.y != this.y) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = this.y;
        if (this.obj.z != this.z) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = this.z;
      }
    }
  }

  function clientAuthority(_: st.Player): Bool {
    return false;
  }

  function set_x(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.x != v) {
            // networkSetBit@5031
            this.networkSetBit(1);
          }
          this.x = v;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.x = v;
          }
          // updateSyncPos@8752
          this.updateSyncPos();
        }
      } else {
        if (this.__host != null) {
        }
        if (this.__host.syncingProperties) {
          this.wasSynchronized = true;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.x = v;
          } else {
            if (this.x != v) {
              // networkSetBit@5031
              this.networkSetBit(1);
            }
            this.x = v;
          }
        } else {
          if (this.x != v) {
            // networkSetBit@5031
            this.networkSetBit(1);
          }
          this.x = v;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.x = v;
          }
        }
      }
    } else {
      if (this.x != v) {
        // networkSetBit@5031
        this.networkSetBit(1);
      }
      this.x = v;
    }
    return this.x;
  }

  function set_y(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.y != v) {
            // networkSetBit@5031
            this.networkSetBit(2);
          }
          this.y = v;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.y = v;
          }
          // updateSyncPos@8752
          this.updateSyncPos();
        }
      } else {
        if (this.__host != null) {
        }
        if (this.__host.syncingProperties) {
          this.wasSynchronized = true;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.y = v;
          } else {
            if (this.y != v) {
              // networkSetBit@5031
              this.networkSetBit(2);
            }
            this.y = v;
          }
        } else {
          if (this.y != v) {
            // networkSetBit@5031
            this.networkSetBit(2);
          }
          this.y = v;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.y = v;
          }
        }
      }
    } else {
      if (this.y != v) {
        // networkSetBit@5031
        this.networkSetBit(2);
      }
      this.y = v;
    }
    return this.y;
  }

  function set_z(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.clientAuthority(get_value(st.$State.CURRENT_MODE).0.me)) {
        if (this.__host != null) {
        }
        if (!this.__host.syncingProperties) {
          if (this.z != v) {
            // networkSetBit@5031
            this.networkSetBit(3);
          }
          this.z = v;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.z = v;
          }
          // updateSyncPos@8752
          this.updateSyncPos();
        }
      } else {
        if (this.__host != null) {
        }
        if (this.__host.syncingProperties) {
          this.wasSynchronized = true;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.z = v;
          } else {
            if (this.z != v) {
              // networkSetBit@5031
              this.networkSetBit(3);
            }
            this.z = v;
          }
        } else {
          if (this.z != v) {
            // networkSetBit@5031
            this.networkSetBit(3);
          }
          this.z = v;
          if (this.dynamicSyncPos != null) {
            this.dynamicSyncPos.z = v;
          }
        }
      }
    } else {
      if (this.z != v) {
        // networkSetBit@5031
        this.networkSetBit(3);
      }
      this.z = v;
    }
    return this.z;
  }

  function cull() {}

  function orientToQuat(tx: h3d.Quat, ty: other, _: other): Bool {
    tx = if (tx == null) {
      0;
    } else {
      tx;
    };
    ty = if (ty == null) {
      0;
    } else {
      ty;
    };
    // isNearlyZero@17607
    if (isNearlyZero(1 - 2 * q.y * q.y + q.z * q.z - this.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(2 * q.x * q.y + q.z * q.w - this.rotateY, reg20)) {
        // isNearlyZero@17607
        if (isNearlyZero(2 * q.x * q.z - q.y * q.w - this.rotateZ, reg22)) {
          // isNearlyZero@17607
          if (isNearlyZero(2 * q.x * q.z + q.y * q.w - this.rotateUpX, reg23)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * q.y * q.z - q.x * q.w - this.rotateUpY, reg24)) {
              // isNearlyZero@17607
              if (isNearlyZero(1 - 2 * q.x * q.x + q.y * q.y - this.rotateUpZ, reg25)) {
                // isNearlyZero@17607
                if (isNearlyZero(tx - this.tiltX, reg26)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(ty - this.tiltY, reg28)) {
                    return false;
                  }
                }
              }
            }
          }
        }
      }
    }
    // _orientTo@8810
    _orientTo(this, this.locationId, 1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w, 2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y, tx, ty);
    return true;
  }

  function orientToVec(up: h3d.VectorImpl, tx: h3d.VectorImpl, ty: other, _: other): Bool {
    tx = if (tx == null) {
      0;
    } else {
      tx;
    };
    ty = if (ty == null) {
      0;
    } else {
      ty;
    };
    // isNearlyZero@17607
    if (isNearlyZero(dir.x - this.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(dir.y - this.rotateY, reg17)) {
        // isNearlyZero@17607
        if (isNearlyZero(dir.z - this.rotateZ, reg19)) {
          // isNearlyZero@17607
          if (isNearlyZero(up.x - this.rotateUpX, reg20)) {
            // isNearlyZero@17607
            if (isNearlyZero(up.y - this.rotateUpY, reg21)) {
              // isNearlyZero@17607
              if (isNearlyZero(up.z - this.rotateUpZ, reg22)) {
                // isNearlyZero@17607
                if (isNearlyZero(tx - this.tiltX, reg23)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(ty - this.tiltY, reg25)) {
                    return false;
                  }
                }
              }
            }
          }
        }
      }
    }
    // _orientTo@8810
    _orientTo(this, this.locationId, dir.x, dir.y, dir.z, up.x, up.y, up.z, tx, ty);
    return true;
  }

  function orientTo(y: Float, z: Float, upX: Float, upY: Float, upZ: Float, tx: Float, ty: other, _: other): Bool {
    tx = if (tx == null) {
      0;
    } else {
      tx;
    };
    ty = if (ty == null) {
      0;
    } else {
      ty;
    };
    var e = 0.0001;
    // isNearlyZero@17607
    if (isNearlyZero(x - this.rotateX, e)) {
      // isNearlyZero@17607
      if (isNearlyZero(y - this.rotateY, reg15)) {
        // isNearlyZero@17607
        if (isNearlyZero(z - this.rotateZ, reg16)) {
          // isNearlyZero@17607
          if (isNearlyZero(upX - this.rotateUpX, reg17)) {
            // isNearlyZero@17607
            if (isNearlyZero(upY - this.rotateUpY, reg18)) {
              // isNearlyZero@17607
              if (isNearlyZero(upZ - this.rotateUpZ, reg19)) {
                // isNearlyZero@17607
                if (isNearlyZero(tx - this.tiltX, reg20)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(ty - this.tiltY, reg21)) {
                    return false;
                  }
                }
              }
            }
          }
        }
      }
    }
    // _orientTo@8810
    _orientTo(this, this.locationId, x, y, z, upX, upY, upZ, tx, ty);
    return true;
  }

  function _orientTo__impl(x: Int, y: Float, z: Float, upX: Float, upY: Float, upZ: Float, tx: Float, ty: other, _: other) {
    tx = if (tx == null) {
      0;
    } else {
      tx;
    };
    ty = if (ty == null) {
      0;
    } else {
      ty;
    };
    if (!this.executeLocalRPC(5)) {
      return;
    }
    if (!this.canMove()) {
      return;
    }
    if (this.locationId != loc) {
      return;
    }
    // math_sqrt@15808
    if (math_sqrt(x * x + y * y + z * z) - 1 <= 0.01) {
      // math_sqrt@15808
    }
    if (true) {
      // thrown@23
      throw thrown("assert")
    }
    this.__host = null;
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    if (this.tiltX != tx) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.tiltX = tx;
    if (this.tiltY != ty) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.tiltY = ty;
    this.__host = this.__host;
    // setDataModified@5032
    this.setDataModified();
  }

  function setSpeed(max: Float, _: other): Bool {
    if (this.thrust == thrust) {
      if (max != null) {
      }
      if (max != null) {
        if (max == this.maxSpeed) {
          return false;
        }
      }
    }
    // _setSpeed@8811
    this._setSpeed(thrust, max);
    return true;
  }

  function _setSpeed__impl(max: Float, _: other) {
    if (!this.executeLocalRPC(6)) {
      return;
    }
    if (!this.canMove()) {
      return;
    }
    if (max != null) {
    }
    // math_isnan@622
    if (math_isnan(thrust * 1)) {
      return;
    }
    this.__host = null;
    if (max != null) {
      // set_maxSpeed@8792
    }
    // set_thrust@8726
    this.__host = this.__host;
    // setDataModified@5032
    this.setDataModified();
    // syncServerUpdate@5086
    this.syncServerUpdate();
    // syncServerRegularUpdate@5087
    this.syncServerRegularUpdate();
  }

  function adminSetPosition__impl(_: other) {
    if (!this.executeLocalRPC(7)) {
      return;
    }
    // checkAdminAccess@5069
    this.checkAdminAccess();
    this.__host = null;
    // set_x@8754
    // set_y@8755
    // set_z@8756
    this.__host = this.__host;
  }

  function clientCheckSystemChangeByPosition() {
    if (this.pendingSystemChange) {
      return;
    }
    // detectSystemChangeByPosition@8821
    var s = detectSystemChangeByPosition(this.currentSystem, new h3d.VectorImpl@664(this.x, this.y, this.z), this);
    if (s != null) {
      // string@388
      // __add__@21
      // getName@5534
      // __add__@21
      // __add__@21
      // getName@5534
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ent/MovingObject.hx";
      new dynobj@10325()["lineNumber"] = 663;
      new dynobj@10325()["className"] = "ent.MovingObject";
      new dynobj@10325()["methodName"] = "clientCheckSystemChangeByPosition";
      trace(string(this) + " is too far from system " + this.currentSystem.getName() + ", changing to " + s.getName());
      this.pendingSystemChange = true;
      // closure : <none>@23361
      // rpcChangeSystemByPosition@8813
      this.rpcChangeSystemByPosition(this.<none>);
    }
  }

  function rpcChangeSystemByPosition__impl(): Bool {
    // detectSystemChangeByPosition@8821
    var s = detectSystemChangeByPosition(this.currentSystem, new h3d.VectorImpl@664(this.x, this.y, this.z), null);
    if (s == null) {
      // string@388
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ent/MovingObject.hx";
      new dynobj@10325()["lineNumber"] = 674;
      new dynobj@10325()["className"] = "ent.MovingObject";
      new dynobj@10325()["methodName"] = "rpcChangeSystemByPosition__impl";
      trace(string(this) + " system change by position not matching");
      return false;
    }
    // onSystemChange@6917
    this.getPlayer().onSystemChange(null);
    return true;
  }

  function updateMovement(_: Float) {
    var velocity = this.getVelocity();
    var vl = velocity.x * velocity.x + velocity.y * velocity.y + velocity.z * velocity.z;
    if (vl == 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (this.<field100>(get_value(st.$State.CURRENT_MODE).0.me)) {
          if (!this.posWasSent) {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            if (get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope) {
              get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope = false;
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Throttle within throttle not supported");
              if (null != null) {
              }
              if (null != null) {
              }
              // toString@14286
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 102;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace(toString(callStack()));
              shiro.online.$Log.maxErrorCount = 10;
              if (null == null) {
              }
              // fillExtra@14389
              fillExtra(new dynobj@10325());
              // aggregate@14390
              aggregate("stats.errors.sum", 1);
              // logError@14303
              logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
            }
            get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope = true;
            get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scopeKey = 0;
            if (!get_value(st.$State.CURRENT_MODE).0.rpcThrottler.allowSend) {
            }
            if (this.__host == null) {
              if (this.<field94>(this.x, this.y, this.z)) {
                // onRPC@4988
                get_value(st.$State.CURRENT_MODE).0.rpcThrottler.onRPC(this);
              }
            } else {
              this.__host = null;
              if (this.<field94>(this.x, this.y, this.z)) {
                // onRPC@4988
                get_value(st.$State.CURRENT_MODE).0.rpcThrottler.onRPC(this);
              }
              this.__host = this.__host;
            }
            get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope = false;
            this.posWasSent = false;
          }
        } else {
          if (this.dynamicSyncPos != null) {
            this.__host = null;
            // set_x@8754
            // set_y@8755
            // set_z@8756
            this.__host = this.__host;
          }
        }
      }
    } else {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (this.<field100>(get_value(st.$State.CURRENT_MODE).0.me)) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          if (get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope) {
            get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope = false;
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Throttle within throttle not supported");
            if (null != null) {
            }
            if (null != null) {
            }
            // toString@14286
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 102;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace(toString(callStack()));
            shiro.online.$Log.maxErrorCount = 10;
            if (null == null) {
            }
            // fillExtra@14389
            fillExtra(new dynobj@10325());
            // aggregate@14390
            aggregate("stats.errors.sum", 1);
            // logError@14303
            logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
          }
          get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope = true;
          get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scopeKey = 0;
          if (!get_value(st.$State.CURRENT_MODE).0.rpcThrottler.allowSend) {
          }
          if (this.__host == null) {
            if (this.<field94>(this.x + velocity.x * dt, this.y + velocity.y * dt, this.z + velocity.z * dt)) {
              // onRPC@4988
              get_value(st.$State.CURRENT_MODE).0.rpcThrottler.onRPC(this);
            }
          } else {
            this.__host = null;
            if (this.<field94>(this.x + velocity.x * dt, this.y + velocity.y * dt, this.z + velocity.z * dt)) {
              // onRPC@4988
              get_value(st.$State.CURRENT_MODE).0.rpcThrottler.onRPC(this);
            }
            this.__host = this.__host;
          }
          get_value(st.$State.CURRENT_MODE).0.rpcThrottler.scope = false;
          this.posWasSent = false;
        } else {
          this.__host = null;
          if (this.dynamicSyncPos != null) {
            // math_sqrt@15808
            // math_sqrt@15808
          } else {
            // math_sqrt@15808
          }
          // math_sqrt@15808
          // set_x@8754
          // set_y@8755
          // set_z@8756
          this.dynamicSyncPos = new h3d.VectorImpl@664(this.dynamicSyncPos.x + velocity.x * dt, this.dynamicSyncPos.y + velocity.y * dt, this.dynamicSyncPos.z + velocity.z * dt);
          // set_x@8754
          // set_y@8755
          // set_z@8756
          this.__host = this.__host;
        }
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        if (!this.<field100>(null)) {
          // set_x@8754
          // set_y@8755
          // set_z@8756
        }
      }
    }
  }

  function updateSteering(dt: h3d.VectorImpl, _: Float) {
    this.steerVelocity = new h3d.VectorImpl@664(this.steerVelocity.x + acceleration.x * dt, this.steerVelocity.y + acceleration.y * dt, this.steerVelocity.z + acceleration.z * dt);
    // math_sqrt@15808
    this.steerVelocity.x = this.steerVelocity.x * 1 / math_sqrt(0);
    this.steerVelocity.y = this.steerVelocity.y * 1 / math_sqrt(0);
    this.steerVelocity.z = this.steerVelocity.z * 1 / math_sqrt(0);
    this.steerVelocity.x = this.steerVelocity.x * this.get_maxSteerSpeed();
    this.steerVelocity.y = this.steerVelocity.y * this.get_maxSteerSpeed();
    this.steerVelocity.z = this.steerVelocity.z * this.get_maxSteerSpeed();
    // set_x@8754
    // set_y@8755
    // set_z@8756
    // math_sqrt@15808
    var targetDir.x = this.steerVelocity.x * 1 / math_sqrt(0);
    var targetDir.y = this.steerVelocity.y * 1 / math_sqrt(0);
    var targetDir.z = this.steerVelocity.z * 1 / math_sqrt(0);
    var targetUp = this.getLocalUp();
    // math_atan2@16707
    var angle = math_atan2(acceleration.y * this.steerVelocity.z - acceleration.z * this.steerVelocity.y * targetUp.x + acceleration.z * this.steerVelocity.x - acceleration.x * this.steerVelocity.z * targetUp.y + acceleration.x * this.steerVelocity.y - acceleration.y * this.steerVelocity.x * targetUp.z, this.steerVelocity.x * acceleration.x + this.steerVelocity.y * acceleration.y + this.steerVelocity.z * acceleration.z);
    if (this.steerTiltX != angle * $Const.SteeringTiltAngleControl) {
    }
    if (1 > 0) {
    }
    this.steerTiltX = this.steerTiltX + dt - dt;
    if (this.steerTiltX != 0) {
    }
    if (1 > 0) {
    }
    this.steerTiltX = this.steerTiltX + dt - dt;
    // math_pow@620
    if (this.tiltX != this.tiltX + 1 - math_pow(1 - $Const.SteeringTiltAdjust, dt * hxd.$Timer.wantedFPS) * this.steerTiltX - this.tiltX) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.tiltX = this.tiltX + 1 - math_pow(1 - $Const.SteeringTiltAdjust, dt * hxd.$Timer.wantedFPS) * this.steerTiltX - this.tiltX;
    if (targetDir.x == 0) {
      if (targetDir.y == 0) {
      }
    }
    if (targetDir.z != 0) {
      var dirAdjust = $Const.SteeringDirAdjust;
      // math_pow@620
      // set_rotateX@8716
      // math_pow@620
      // set_rotateY@8717
      // math_pow@620
      // set_rotateZ@8718
    }
    var upAdjust = $Const.SteeringUpAdjust;
    // math_pow@620
    // set_rotateUpX@8719
    // math_pow@620
    // set_rotateUpY@8720
    // math_pow@620
    // set_rotateUpZ@8721
  }

  function steerTowards(_: h3d.VectorImpl): h3d.VectorImpl {
    // math_sqrt@15808
    var steer = new h3d.VectorImpl@664(v.x * 1 / math_sqrt(0) * this.get_maxSteerSpeed() - this.steerVelocity.x, v.y * 1 / math_sqrt(0) * this.get_maxSteerSpeed() - this.steerVelocity.y, v.z * 1 / math_sqrt(0) * this.get_maxSteerSpeed() - this.steerVelocity.z);
    // math_sqrt@15808
    steer.x = steer.x * 1 / math_sqrt(0);
    steer.y = steer.y * 1 / math_sqrt(0);
    steer.z = steer.z * 1 / math_sqrt(0);
    steer.x = steer.x * this.get_maxSteerForce();
    steer.y = steer.y * this.get_maxSteerForce();
    steer.z = steer.z * this.get_maxSteerForce();
    return steer;
  }

  function serverUpdate(_: Float) {
    // serverUpdate@5088
    this.serverUpdate(dt);
    this.updateMovement(dt);
  }

  function syncThrottle(_: Int) {
    switch (key) {
      case 1:
        // _orientTo@8810
        _orientTo(this, this.locationId, this.rotateX, this.rotateY, this.rotateZ, this.rotateUpX, this.rotateUpY, this.rotateUpZ, this.tiltX, this.tiltY);
      case 2:
        // _setSpeed@8811
        this._setSpeed(this.thrust, null);
    }
  }

  function getCLID(): Int {
    return ent.$MovingObject.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5505
    this.serialize(__ctx);
    // doSerialize@8822
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5506
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    if (!true) {
      // push@64
      // push@64
    }
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$MovingObject.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (this.currentSystem != null) {
      // markReferences@5561
      this.currentSystem.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5508
    this.clearReferences(mark);
    if (this.currentSystem != null) {
      if (this.currentSystem.__mark && -2147483648 != 0) {
      } else {
        // clearReferences@5562
        this.currentSystem.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@5452
    this.unserializeInit();
    // set_rotateX@8716
    // set_rotateUpZ@8721
    this.freezeObjRot = false;
    this.freezeObjPos = false;
    this.posWasSent = true;
    this.steerVelocity = new h3d.VectorImpl@664(0, 0, 0);
    this.steerTiltX = 0;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5509
    this.unserialize(__ctx);
    // doUnserialize@8823
    doUnserialize(__ctx, this);
  }

  function __net_mark_rotateX(_: Float): Float {
    if (this.rotateX != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function get_networkPropRotateX(): Int {
    return 7;
  }

  function __net_mark_rotateY(_: Float): Float {
    if (this.rotateY != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function get_networkPropRotateY(): Int {
    return 8;
  }

  function __net_mark_rotateZ(_: Float): Float {
    if (this.rotateZ != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    return v;
  }

  function get_networkPropRotateZ(): Int {
    return 9;
  }

  function __net_mark_rotateUpX(_: Float): Float {
    if (this.rotateUpX != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function get_networkPropRotateUpX(): Int {
    return 10;
  }

  function __net_mark_rotateUpY(_: Float): Float {
    if (this.rotateUpY != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    return v;
  }

  function get_networkPropRotateUpY(): Int {
    return 11;
  }

  function __net_mark_rotateUpZ(_: Float): Float {
    if (this.rotateUpZ != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function get_networkPropRotateUpZ(): Int {
    return 12;
  }

  function __net_mark_maxSpeed(_: Float): Float {
    if (this.maxSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_maxSpeed(_: Float): Float {
    if (this.maxSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.maxSpeed = v;
    return v;
  }

  function get_networkPropMaxSpeed(): Int {
    return 13;
  }

  function __net_mark_tiltX(_: Float): Float {
    if (this.tiltX != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function get_networkPropTiltX(): Int {
    return 14;
  }

  function __net_mark_tiltY(_: Float): Float {
    if (this.tiltY != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function get_networkPropTiltY(): Int {
    return 15;
  }

  function __net_mark_thrust(_: Float): Float {
    if (this.thrust != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    return v;
  }

  function get_networkPropThrust(): Int {
    return 16;
  }

  function __net_mark_currentSystem(_: ent.System): ent.System {
    if (this.currentSystem != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function get_networkPropCurrentSystem(): Int {
    return 17;
  }

  function __net_mark_locationId(_: Int): Int {
    if (this.locationId != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    return v;
  }

  function set_locationId(_: Int): Int {
    if (this.locationId != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    this.locationId = v;
    return v;
  }

  function get_networkPropLocationId(): Int {
    return 18;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5515
        this.networkSetBitCond(b);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
      case 15:
        // networkSetBit@5031
        this.networkSetBit(15);
      case 16:
        // networkSetBit@5031
        this.networkSetBit(16);
      case 17:
        // networkSetBit@5031
        this.networkSetBit(17);
      case 18:
        // networkSetBit@5031
        this.networkSetBit(18);
    }
  }

  function _updatePosition(x: Int, y: Float, z: Float, _: Float) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        if (!this.networkAllow(2, 1, this.__host.self.ownerObject)) {
          var fieldName = this.networkGetName(1, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(loc);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
    }
    // _updatePosition__impl@8710
    _updatePosition__impl(this, loc, x, y, z);
  }

  function _updateOrient(rotate: Int, up: other, _: other) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        if (!this.networkAllow(2, 2, this.__host.self.ownerObject)) {
          var fieldName = this.networkGetName(2, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(loc);
        if (rotate == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(rotate.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(rotate.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(rotate.z);
        if (up == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(up.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(up.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(up.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
    }
    // _updateOrient__impl@8712
    this._updateOrient__impl(loc, rotate, up);
  }

  function dispatchSystemChange() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 3);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null));
        }
        return;
      }
    }
    // dispatchSystemChange__impl@8730
    this.dispatchSystemChange__impl();
  }

  function _setPosOrient(po: Int, _: other) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        if (!this.networkAllow(2, 4, this.__host.self.ownerObject)) {
          var fieldName = this.networkGetName(4, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 4);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(loc);
        if (po == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.qw);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.qx);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.qy);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.qz);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(po.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null));
      }
    }
    // _setPosOrient__impl@8745
    this._setPosOrient__impl(loc, po);
  }

  function _orientTo(x: Int, y: Float, z: Float, upX: Float, upY: Float, upZ: Float, tx: Float, ty: other, _: other) {
    tx = if (tx == null) {
      0;
    } else {
      tx;
    };
    ty = if (ty == null) {
      0;
    } else {
      ty;
    };
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        if (!this.networkAllow(2, 5, this.__host.self.ownerObject)) {
          var fieldName = this.networkGetName(5, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 5);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(loc);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(z);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(upX);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(upY);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(upZ);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(tx);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(ty);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null));
      }
    }
    // _orientTo__impl@8761
    _orientTo__impl(this, loc, x, y, z, upX, upY, upZ, tx, ty);
  }

  function _setSpeed(max: Float, _: other) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        if (!this.networkAllow(2, 6, this.__host.self.ownerObject)) {
          var fieldName = this.networkGetName(6, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(thrust);
        if (max == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(max);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
    }
    // _setSpeed__impl@8763
    this._setSpeed__impl(thrust, max);
  }

  function adminSetPosition(_: other) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        if (!this.networkAllow(2, 7, this.__host.self.ownerObject)) {
          var fieldName = this.networkGetName(7, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null)) {
          continue;
        }
        if (pos == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null));
      }
    }
    // adminSetPosition__impl@8764
    this.adminSetPosition__impl(pos);
  }

  function rpcChangeSystemByPosition(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
      // closure : <none>@23362
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    // rpcChangeSystemByPosition__impl@8766
    var _v = this.rpcChangeSystemByPosition__impl();
    if (onResult != null) {
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
    if (b1 && 128 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotateX);
    }
    if (b1 && 256 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotateY);
    }
    if (b1 && 512 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotateZ);
    }
    if (b1 && 1024 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotateUpX);
    }
    if (b1 && 2048 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotateUpY);
    }
    if (b1 && 4096 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotateUpZ);
    }
    if (b1 && 8192 != 0) {
      // addFloat@5124
      ctx.addFloat(this.maxSpeed);
    }
    if (b1 && 16384 != 0) {
      // addFloat@5124
      ctx.addFloat(this.tiltX);
    }
    if (b1 && 32768 != 0) {
      // addFloat@5124
      ctx.addFloat(this.tiltY);
    }
    if (b1 && 65536 != 0) {
      // addFloat@5124
      ctx.addFloat(this.thrust);
    }
    if (b1 && 131072 != 0) {
      if (this.currentSystem == null) {
      } else {
        if (this.currentSystem. == null) {
          this.currentSystem. = this.currentSystem;
        }
      }
      ctx.input(this.currentSystem);
    }
    if (b1 && 262144 != 0) {
      // addInt@5121
      ctx.addInt(this.locationId);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotateX@8716
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotateY@8717
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotateZ@8718
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotateUpX@8719
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotateUpY@8720
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotateUpZ@8721
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_maxSpeed@8792
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      if (this.tiltX != ctx.input.getFloat(ctx.inPos)) {
        // networkSetBit@5031
        this.networkSetBit(14);
      }
      this.tiltX = ctx.input.getFloat(ctx.inPos);
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      if (this.tiltY != ctx.input.getFloat(ctx.inPos)) {
        // networkSetBit@5031
        this.networkSetBit(15);
      }
      this.tiltY = ctx.input.getFloat(ctx.inPos);
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_thrust@8726
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 262144 != 0) {
      this.__host.isSyncingProperty = 18;
      // getInt@5133
      // set_locationId@8803
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 524160;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 262144 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@5466
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return reg4.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var loc = null;
        var x = null;
        var y = null;
        var z = null;
        // getInt@5133
        loc = __ctx.getInt();
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        x = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        y = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        z = __ctx.input.getFloat(__ctx.inPos);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            if (!this.networkAllow(2, 1, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 1);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg21++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 1, null)) {
                  // addInt@5121
                  this.__host.ctx.addInt(loc);
                  // addFloat@5124
                  this.__host.ctx.addFloat(x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(z);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 1, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // _updatePosition__impl@8710
        _updatePosition__impl(reg4, loc, x, y, z);
      case 2:
        loc = null;
        var rotate = null;
        var up = null;
        // getInt@5133
        loc = __ctx.getInt();
        // getInt@5133
        var fbits = __ctx.getInt();
        rotate = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          var x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // getInt@5133
        fbits = __ctx.getInt();
        up = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            if (!this.networkAllow(2, 2, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 2);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg21++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 2, null)) {
                  // addInt@5121
                  this.__host.ctx.addInt(loc);
                  if (rotate == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  // addInt@5121
                  this.__host.ctx.addInt(0 + 1);
                  // addFloat@5124
                  this.__host.ctx.addFloat(rotate.x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(rotate.y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(rotate.z);
                  if (up == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  // addInt@5121
                  this.__host.ctx.addInt(0 + 1);
                  // addFloat@5124
                  this.__host.ctx.addFloat(up.x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(up.y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(up.z);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 2, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // _updateOrient__impl@8712
        reg4._updateOrient__impl(loc, rotate, up);
      case 3:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // dispatchSystemChange__impl@8730
        reg4.dispatchSystemChange__impl();
      case 4:
        loc = null;
        var po = null;
        // getInt@5133
        loc = __ctx.getInt();
        // getInt@5133
        fbits = __ctx.getInt();
        var v0 = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          var qw_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var qx_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var qy_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var qz_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
        };
        po = v0;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            if (!this.networkAllow(2, 4, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 4);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg21++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 4, null)) {
                  // addInt@5121
                  this.__host.ctx.addInt(loc);
                  if (po == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  // addInt@5121
                  this.__host.ctx.addInt(0 + 1);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.qw);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.qx);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.qy);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.qz);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(po.z);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 4, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // _setPosOrient__impl@8745
        reg4._setPosOrient__impl(loc, po);
      case 5:
        loc = null;
        x = null;
        y = null;
        z = null;
        var upX = null;
        var upY = null;
        var upZ = null;
        var tx = null;
        var ty = null;
        // getInt@5133
        loc = __ctx.getInt();
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        x = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        y = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        z = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        upX = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        upY = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        upZ = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        tx = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        ty = __ctx.input.getFloat(__ctx.inPos);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            if (!this.networkAllow(2, 5, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 5);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg21++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 5, null)) {
                  // addInt@5121
                  this.__host.ctx.addInt(loc);
                  // addFloat@5124
                  this.__host.ctx.addFloat(x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(z);
                  // addFloat@5124
                  this.__host.ctx.addFloat(upX);
                  // addFloat@5124
                  this.__host.ctx.addFloat(upY);
                  // addFloat@5124
                  this.__host.ctx.addFloat(upZ);
                  // addFloat@5124
                  this.__host.ctx.addFloat(tx);
                  // addFloat@5124
                  this.__host.ctx.addFloat(ty);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 5, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // _orientTo__impl@8761
        _orientTo__impl(reg4, loc, x, y, z, upX, upY, upZ, tx, ty);
      case 6:
        var thrust = null;
        var max = null;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        thrust = __ctx.input.getFloat(__ctx.inPos);
        reg7++;
        __ctx.inPos = reg7;
        // get@351
        max = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          __ctx.input.getFloat(__ctx.inPos);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            if (!this.networkAllow(2, 6, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 6);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 6, null)) {
                  // addFloat@5124
                  this.__host.ctx.addFloat(thrust);
                  if (max == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  // addByte@5118
                  this.__host.ctx.addByte(1);
                  // addFloat@5124
                  this.__host.ctx.addFloat(max);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 6, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // _setSpeed__impl@8763
        reg4._setSpeed__impl(thrust, max);
      case 7:
        var pos = null;
        // getInt@5133
        fbits = __ctx.getInt();
        pos = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            if (!this.networkAllow(2, 7, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 7);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 7, null)) {
                  if (pos == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  // addInt@5121
                  this.__host.ctx.addInt(0 + 1);
                  // addFloat@5124
                  this.__host.ctx.addFloat(pos.x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(pos.y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(pos.z);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 7, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // adminSetPosition__impl@8764
        reg4.adminSetPosition__impl(pos);
      case 8:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcChangeSystemByPosition__impl@8766
        var result = reg4.rpcChangeSystemByPosition__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[1] = PObj(<none>(alloc_array([missing expr], 3)));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[2] = PObj(<none>(alloc_array([missing expr], 3)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PObj(<none>(alloc_array([missing expr], 7)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 9)[0] = [unknown enum variant];
    alloc_array([missing expr], 9)[1] = [unknown enum variant];
    alloc_array([missing expr], 9)[2] = [unknown enum variant];
    alloc_array([missing expr], 9)[3] = [unknown enum variant];
    alloc_array([missing expr], 9)[4] = [unknown enum variant];
    alloc_array([missing expr], 9)[5] = [unknown enum variant];
    alloc_array([missing expr], 9)[6] = [unknown enum variant];
    alloc_array([missing expr], 9)[7] = [unknown enum variant];
    alloc_array([missing expr], 9)[8] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PNull([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 3)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (7 > id) {
      // networkGetName@5519
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "rotateX";
        return "rotateY";
        return "rotateZ";
        return "rotateUpX";
        return "rotateUpY";
        return "rotateUpZ";
        return "maxSpeed";
        return "tiltX";
        return "tiltY";
        return "thrust";
        return "currentSystem";
        return "locationId";
        return "_updatePosition";
        return "_updateOrient";
        return "dispatchSystemChange";
        return "_setPosOrient";
        return "_orientTo";
        return "_setSpeed";
        return "adminSetPosition";
        return "rpcChangeSystemByPosition";
    }
  }
}

class ent.$MovingObject extends hl.Class {
  var __clid: Int;

  dynamic function detectSystemChangeByPosition(fromPosSys: h3d.VectorImpl, debugEntity: ent.Entity): ent.System {
    if (fromSystem == null) {
      return null;
    }
    var dmaxSq = $Const.SystemDisplayDistance;
    dmaxSq = dmaxSq * dmaxSq;
    var distanceToCurrentSystemSq = fromPosSys.x * fromPosSys.x + fromPosSys.y * fromPosSys.y + fromPosSys.z * fromPosSys.z;
    return null;
    var distanceToClosestNearSystemSq = 1000000000000000000000000000000;
    var closestNearSystem = fromSystem;
    var currentSystemPositionG.x = closestNearSystem.x;
    var currentSystemPositionG.y = closestNearSystem.y;
    var currentSystemPositionG.z = closestNearSystem.z;
    if (closestNearSystem.nears == null) {
    }
    while (closestNearSystem.nears.array.length > 0) {
      reg17++;
      if (closestNearSystem.nears.array.length <= 0) {
        var s = null;
      }
      s = closestNearSystem.nears.array.array[0];
      var dist = s.x - currentSystemPositionG.x - fromPosSys.x * s.x - currentSystemPositionG.x - fromPosSys.x + s.y - currentSystemPositionG.y - fromPosSys.y * s.y - currentSystemPositionG.y - fromPosSys.y + s.z - currentSystemPositionG.z - fromPosSys.z * s.z - currentSystemPositionG.z - fromPosSys.z;
      distanceToClosestNearSystemSq = dist;
      closestNearSystem = s;
    }
    return closestNearSystem;
    return null;
  }

  dynamic function __constructor__(startSystem: shiro.db.State, _: ent.System) {
    this.steerTiltX = 0;
    this.steerVelocity = new h3d.VectorImpl@664(0, 0, 0);
    this.posWasSent = true;
    this.freezeObjPos = false;
    this.freezeObjRot = false;
    this.rotateUpZ = 1;
    this.rotateX = 1;
    // __constructor__@5522
    __constructor__(this, parentState);
    // getClass@15771
    if (getClass(this) == ent.$MovingObject) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.MovingObject) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateX@8716
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateY@8717
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateZ@8718
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateUpX@8719
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateUpY@8720
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotateUpZ@8721
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_maxSpeed@8792
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (__this.tiltX != __ctx.input.getFloat(__ctx.inPos)) {
      // networkSetBit@5031
      __this.networkSetBit(14);
    }
    __this.tiltX = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (__this.tiltY != __ctx.input.getFloat(__ctx.inPos)) {
      // networkSetBit@5031
      __this.networkSetBit(15);
    }
    __this.tiltY = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_thrust@8726
    if (!__ctx.forSave) {
      // getInt@5133
      // set_locationId@8803
    }
  }

  dynamic function doSerialize(__this: ent.MovingObject) {
    // addFloat@5124
    __ctx.addFloat(__this.rotateX);
    // addFloat@5124
    __ctx.addFloat(__this.rotateY);
    // addFloat@5124
    __ctx.addFloat(__this.rotateZ);
    // addFloat@5124
    __ctx.addFloat(__this.rotateUpX);
    // addFloat@5124
    __ctx.addFloat(__this.rotateUpY);
    // addFloat@5124
    __ctx.addFloat(__this.rotateUpZ);
    // addFloat@5124
    __ctx.addFloat(__this.maxSpeed);
    // addFloat@5124
    __ctx.addFloat(__this.tiltX);
    // addFloat@5124
    __ctx.addFloat(__this.tiltY);
    // addFloat@5124
    __ctx.addFloat(__this.thrust);
    if (__this.currentSystem == null) {
    } else {
      if (__this.currentSystem. == null) {
        __this.currentSystem. = __this.currentSystem;
      }
    }
    __ctx.input(__this.currentSystem);
    if (!__ctx.forSave) {
      // addInt@5121
      __ctx.addInt(__this.locationId);
    }
  }
}

static function <none>(success: ent.MovingObject, _: Bool): Bool {
  success.pendingSystemChange = false;
  return false;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

