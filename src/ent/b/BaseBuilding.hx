// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.b.BaseBuilding>

class ent.b.$BaseBuilding extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    this.batchLock = 0;
    // alloc_array@333
    // <none>@334
    this.fxs = <none>(alloc_array([missing expr], 0));
    this.enabled = true;
    // __constructor__@5702
    __constructor__(this, base, kind, null);
    // getClass@15771
    if (getClass(this) == ent.b.$BaseBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.BaseBuilding) {
    // addBool@5126
    __ctx.addBool(__this.enabled);
    if (__this.fnds == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.fnds.length + 1);
      while (__this.fnds.length > 0) {
        if (__this.fnds.length <= 0) {
        }
        0++;
        if (__this.fnds.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addFloat@5124
        __ctx.addFloat(__this.fnds.array[0].dheight);
        // addInt@5121
        __ctx.addInt(__this.fnds.array[0].lat);
        // addInt@5121
        __ctx.addInt(__this.fnds.array[0].lon);
      }
    }
  }

  dynamic function doUnserialize(__this: ent.b.BaseBuilding) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_enabled@5784
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getInt@5133
        // getInt@5133
        e0 = {dheight: __ctx.input.getFloat(__ctx.inPos), lat: __ctx.getInt(), lon: __ctx.getInt()};
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    // set_fnds@5787
  }
}

class ent.b.$PowerStorage extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    this.chargeMode = [unknown enum variant];
    this.power = 0;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$PowerStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.PowerStorage) {
    // addFloat@5124
    __ctx.addFloat(__this.power);
  }

  dynamic function doUnserialize(__this: ent.b.PowerStorage) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_power@6596
  }
}

class ent.b.$Status extends hl.Enum {
  var Abandoned: other;
  var Idle: other;
  var NoPower: other;
  var NotConnected: other;
  var Offline: other;
  var OverBuildLimit: other;
  var Pending: other;
  var UnderConstruction: other;
  var Working: other;
  var WorkingSlow: other;

  dynamic function Custom(_: Int): other {
    return Custom(reg0, reg1);
  }
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.5.obj == null) {
    dt.5.underConstruction = false;
    return true;
  }
  if (dt.4.length <= 0) {
    // __expand@196
    dt.4.__expand(0);
  }
  dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + reg1 / $Const.ConstructionDuration;
  if (dt.4.length <= 0) {
  }
  // setParameter@6019
  dt.3.setParameter("Impression", dt.4.bytes[0 << 3]);
  if (dt.4.length <= 0) {
  }
  // setParam@8254
  dt.2.setParam("Progress", dt.4.bytes[0 << 3]);
  while (dt.5.obj.children(null, null).length > 0) {
    if (dt.5.obj.children(null, null).length <= 0) {
      var m = null;
    }
    m = dt.5.obj.children(null, null).array[0];
    0++;
    while (m.passes.shaders != m.passes.parentShaders) {
      var s = m.passes.shaders.s;
      // check@14
      if (hxsl.$DynamicShader.check(s)) {
        var dynShader = s;
      }
      dynShader = null;
      if (dynShader == null) {
        continue;
      }
      // setVariable@21659
      // setVariable@21659
      // setVariable@21659
      // setVariable@21659
    }
  }
  if (dt.4.length <= 0) {
  }
  var type = "Building";
  // hasTag@5654
  if (dt.5.hasTag("MainBaseBuilding")) {
    type = "Base";
  } else {
    // isOfType@387
    if (isOfType(dt.5, ent.b.$Pylon)) {
      type = "Pylon";
    }
  }
  // remove@6022
  dt.3.remove(null);
  // setParam@8254
  dt.2.setParam("Done", true);
  // setParam@8254
  dt.2.setParam("Type", type);
  // release@8228
  dt.2.release();
  dt.5.underConstruction = false;
  return true;
  return false;
}

static function <none>(_: ent.b.BaseBuilding) {
  // playMaterialPulse@5748
  reg0.playMaterialPulse("Emissiv_StateBuilding", null);
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.1.obj != null) {
  }
  if (dt.0 != dt.1.lastVisualState) {
    return true;
  }
  // getAnimSpeed@5408
  var speed = 0;
  speed = 1;
  speed = dt.1.getAnimSpeed() + reg1;
  // setAnimSpeed@5407
  dt.1.setAnimSpeed(speed);
  if (speed == 1) {
  }
  return false;
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.1.obj != null) {
  }
  if (dt.0 != dt.1.lastVisualState) {
    return true;
  }
  // getAnimSpeed@5408
  var speed = 0;
  speed = 1;
  speed = dt.1.getAnimSpeed() - 0.5 * reg1;
  // setAnimSpeed@5407
  dt.1.setAnimSpeed(speed);
  if (speed == 0) {
  }
  return false;
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.6.obj != null) {
    // getVisualState@5743
  }
  if (dt.6.getVisualState() != dt.6.lastVisualState) {
    return true;
  }
  if (dt.4.length <= 0) {
  }
  if (dt.4.length <= 0) {
    // __expand@196
    dt.4.__expand(0);
  }
  dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + reg1;
  if (dt.4.length <= 0) {
  }
  var t = dt.4.bytes[0 << 3] / dt.2;
  var segment = t * dt.1.length - 1;
  var i = segment;
  var k = segment - i;
  if (dt.1.length - 1 <= i) {
    if (dt.1.length <= dt.1.length - 1) {
    }
    if (dt.5.length <= 0) {
      // __expand@84
      dt.5.__expand(0);
    }
    dt.5.array[0] = dt.1.array[dt.1.length - 1];
  } else {
    if (dt.5.length <= 0) {
    }
    if (dt.1.length <= i) {
    }
    if (dt.1.length <= i + 1) {
    }
    dt.5.array[0].x = dt.1.array[i].x + k * dt.1.array[i + 1].x - dt.1.array[i].x;
    dt.5.array[0].y = dt.1.array[i].y + k * dt.1.array[i + 1].y - dt.1.array[i].y;
    dt.5.array[0].z = dt.1.array[i].z + k * dt.1.array[i + 1].z - dt.1.array[i].z;
    dt.5.array[0].w = dt.1.array[i].w + k * dt.1.array[i + 1].w - dt.1.array[i].w;
  }
  while (dt.6.obj.children(null, null).length > 0) {
    if (dt.6.obj.children(null, null).length <= 0) {
      var m = null;
    }
    m = dt.6.obj.children(null, null).array[0];
    0++;
    if (m.name != dt.0) {
      continue;
    }
    if (dt.5.length <= 0) {
    }
    m.mshader.color__ = dt.5.array[0];
  }
  if (dt.2 != null) {
    if (dt.4.length <= 0) {
    }
    if (dt.2 == dt.4.bytes[0 << 3]) {
      if (dt.3 != null) {
        dt.3();
      }
      return true;
    }
  }
  return false;
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.5.obj != null) {
    // getVisualState@5743
  }
  if (dt.5.getVisualState() != dt.5.lastVisualState) {
    return true;
  }
  if (dt.2.length <= 0) {
    // __expand@196
    dt.2.__expand(0);
  }
  dt.2.bytes[0 << 3] = dt.2.bytes[0 << 3] + dt.1 * reg1;
  if (dt.2.length <= 0) {
  }
  // math_sin@16701
  dt.3.x = dt.4.x + 0.2 + 0.6 * math_sin(dt.2.bytes[0 << 3]) * dt.6 - dt.4.x;
  dt.3.y = dt.4.y + 0.2 + 0.6 * math_sin(dt.2.bytes[0 << 3]) * dt.7 - dt.4.y;
  dt.3.z = dt.4.z + 0.2 + 0.6 * math_sin(dt.2.bytes[0 << 3]) * dt.8 - dt.4.z;
  dt.3.w = dt.4.w + 0.2 + 0.6 * math_sin(dt.2.bytes[0 << 3]) * dt.9 - dt.4.w;
  while (dt.5.obj.children(null, null).length > 0) {
    if (dt.5.obj.children(null, null).length <= 0) {
      var m = null;
    }
    m = dt.5.obj.children(null, null).array[0];
    0++;
    if (m.name != dt.0) {
      continue;
    }
    m.mshader.color__ = dt.3;
  }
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

