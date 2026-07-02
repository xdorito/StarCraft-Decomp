// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$ShipInput extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.fxs = <none>(alloc_array([missing expr], 0));
    this.fxSpeed = 3;
    // __constructor__@13505
    __constructor__(this);
    this.overTargetRule = [unknown enum variant];
    this.autoStop = false;
    this.allowControl = true;
  }
}

class ui.input.ShipInput extends ui.input.Input {
  var fxSpeed: Float;
  var selectedRes: ent.PlanetResource;
  var fxs: hl.types.ArrayObj;

  static function __constructor__(_: ui.input.ShipInput) {
    // alloc_array@333
    // <none>@334
    this.fxs = <none>(alloc_array([missing expr], 0));
    this.fxSpeed = 3;
    // __constructor__@13505
    __constructor__(this);
    this.overTargetRule = [unknown enum variant];
    this.autoStop = false;
    this.allowControl = true;
  }

  function tryCancel(): Bool {
    return false;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var system = if (ent.$System.check(e)) {
      e;
    } else {
      null;
    };
    if (system != null) {
      // hasLineOfSight@9008
      if ($Game._inst.me.currentShip.hasLineOfSight(system, null)) {
        // canBeTargetedByFTL@5555
      }
      if (system.canBeTargetedByFTL($Game._inst.me)) {
      }
      return false;
    }
    // check@14
    var res = if (ent.$PlanetResource.check(e)) {
      e;
    } else {
      null;
    };
    if (res != null) {
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= res.index) {
      }
      if (res.planet.res.resources.count <= res.index) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + res.index + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.staticChunks.array.length <= reg19 >> 7) {
      }
      if (0 <= reg19 && 127) {
      }
      if (128 <= reg19 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg19) {
      }
      if (res.planet.res.resources.count <= reg19) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg19 + "; count: " + res.planet.res.resources.count)
      }
      if (res.planet.res.resources.dynamicChunks.array.length <= reg20 >> 7) {
      }
      if (0 <= reg20 && 127) {
      }
      if (128 <= reg20 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (res.planet.res.resourceInfs.length <= res.planet.res.resources.staticChunks.array.array[reg19 >> 7].data[reg19 && 127].guidIndex) {
      }
      // hasFlagInf@23592
      if (!hasFlagInf(res.planet.res.resourceInfs.array[res.planet.res.resources.staticChunks.array.array[reg19 >> 7].data[reg19 && 127].guidIndex], 6)) {
        if (res.planet.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= res.index) {
        }
        if (res.planet.res.resources.count <= res.index) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + res.index + "; count: " + res.planet.res.resources.count)
        }
        if (res.planet.res.resources.staticChunks.array.length <= reg44 >> 7) {
        }
        if (0 <= reg44 && 127) {
        }
        if (128 <= reg44 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (res.planet.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg44) {
        }
        if (res.planet.res.resources.count <= reg44) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg44 + "; count: " + res.planet.res.resources.count)
        }
        if (res.planet.res.resources.dynamicChunks.array.length <= reg45 >> 7) {
        }
        if (0 <= reg45 && 127) {
        }
        if (128 <= reg45 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (res.planet.res.resourceInfs.length <= res.planet.res.resources.staticChunks.array.array[reg44 >> 7].data[reg44 && 127].guidIndex) {
        }
        // hasFlagInf@23592
        return !hasFlagInf(res.planet.res.resourceInfs.array[res.planet.res.resources.staticChunks.array.array[reg44 >> 7].data[reg44 && 127].guidIndex], 7);
      }
      return false;
    }
    return true;
  }

  function setTarget(_: ent.Entity): Bool {
    if ($Game._inst.me.currentShip == null) {
      return false;
    }
    if (e == null) {
      this.selectedRes = null;
      // setToolTarget@8914
      $Game._inst.me.currentShip.setToolTarget(null);
    }
    // check@14
    var systemTarget = if (ent.$System.check(e)) {
      e;
    } else {
      null;
    };
    if (systemTarget != null) {
      // canBeTargetedByFTL@5555
      if (systemTarget.canBeTargetedByFTL($Game._inst.me)) {
        return true;
      }
    }
    // check@14
    if (ent.$PlanetResource.check(e)) {
    }
    this.selectedRes = null;
    if (this.selectedRes != null) {
      // canTarget@42556
      if (reg2.canTarget(this.selectedRes)) {
        while (this.fxs.length > 0) {
          if (this.fxs.length <= 0) {
          }
          0++;
          if (this.fxs.array[0].parent == this.selectedRes.obj) {
            break;
          }
        }
        if (!true) {
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["loop"] = true;
          // playFx@5432
          var fx = this.selectedRes.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_FresnelSelection.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
          // setParameter@6019
          fx.setParameter("selection", 0);
          // push@64
        }
        // setToolTarget@8914
        $Game._inst.me.currentShip.setToolTarget(TResource(this.selectedRes.planet.__uid, this.selectedRes.index, null, null, null));
        return true;
      }
    }
    return false;
  }

  function canTarget(_: ent.PlanetResource): Bool {
    // isAtRange@8181
    if (res.isAtRange(null, null)) {
      // isEmpty@8191
    }
    var result = if (!res.isEmpty()) {
      true;
    } else {
      false;
    };
    // isType@8195
    if (res.isType(5)) {
      if (result) {
        // isResourceKindScanned@11360
      }
      if (!$Game._inst.me.progress.isResourceKindScanned(res.<field86>())) {
      }
      return false;
    }
    return result;
  }

  function update(_: Float) {
    // update@13504
    reg2.update(dt);
    if (this.selectedRes != null) {
      var forward.x = $Game._inst.me.currentShip.rotateX;
      var forward.y = $Game._inst.me.currentShip.rotateY;
      var forward.z = $Game._inst.me.currentShip.rotateZ;
      var _this.x = this.selectedRes.x - $Game._inst.me.currentShip.x;
      var _this.y = this.selectedRes.y - $Game._inst.me.currentShip.y;
      var _this.z = this.selectedRes.z - $Game._inst.me.currentShip.z;
    } else {
      // math_sqrt@15808
    }
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    this.selectedRes = null;
    // setToolTarget@8914
    $Game._inst.me.currentShip.setToolTarget(null);
    while (this.fxs.length > 0) {
      reg31--;
      if (this.fxs.length <= reg31) {
      }
      // closure capture
      <construct0>().0 = dt;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@42559
      if ((fx: other, _: gfx.FxHandler) -> {
        if (reg1.fx == null) {
          return false;
        }
        // getParameter@6020
        var param = reg1.getParameter("selection");
        if (fx.1.selectedRes != null) {
          if (reg1.parent == fx.1.selectedRes.obj) {
          }
          // setParameter@6019
          reg1.setParameter("selection", param + fx.0 * fx.1.fxSpeed);
        } else {
          var val = param - fx.0 * fx.1.fxSpeed;
          // setParameter@6019
          reg1.setParameter("selection", val);
          // remove@6022
          reg1.remove(null);
          return true;
        }
        return false;
      }(this.fxs.array[reg31])) {
        // remove@74
      }
    }
  }

  function doRemove() {
    // doRemove@13501
    this.doRemove();
    while (this.fxs.length > 0) {
      reg4--;
      if (this.fxs.length <= reg4) {
      }
      // remove@6022
      this.fxs.array[reg4].remove(null);
      // remove@74
    }
  }
}

static function <none>(fx: other, _: gfx.FxHandler): Bool {
  if (reg1.fx == null) {
    return false;
  }
  // getParameter@6020
  var param = reg1.getParameter("selection");
  if (fx.1.selectedRes != null) {
    if (reg1.parent == fx.1.selectedRes.obj) {
    }
    // setParameter@6019
    reg1.setParameter("selection", param + fx.0 * fx.1.fxSpeed);
  } else {
    var val = param - fx.0 * fx.1.fxSpeed;
    // setParameter@6019
    reg1.setParameter("selection", val);
    // remove@6022
    reg1.remove(null);
    return true;
  }
  return false;
}

