// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Logic_script_SystemStatus {

  static function doMarkReferences(value: other, mark: Int, from: other) {
    if (value != null) {
    }
  }

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _k = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addString@5139
          ctx.addString(_k);
        case 1:
          _k = v.0;
          // addByte@5118
          ctx.addByte(2);
          // addString@5139
          ctx.addString(_k);
        case 2:
          _k = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addString@5139
          ctx.addString(_k);
        case 3:
          _k = v.0;
          // addByte@5118
          ctx.addByte(4);
          // addString@5139
          ctx.addString(_k);
        case 4:
          var _uid = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addInt64@5123
          ctx.addInt64(_uid);
        case 5:
          // addByte@5118
          ctx.addByte(6);
        case 6:
          // addByte@5118
          ctx.addByte(7);
      }
    }
  }

  static function doClearReferences(__value: other, mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var k = __value.0;
        var __changed = false;
        if (__changed) {
          return HasDetected(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return HasResPinned(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return HasResAtRange(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return ResourceTarget(k);
        }
        return __value;
        var uid = __value.0;
        __changed = false;
        if (__changed) {
          return IsTargeting(uid);
        }
        return __value;
    }
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("logic.script.SystemStatus");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        // getString@5142
        var v0 = ctx.getString();
        return HasDetected(v0);
        // getString@5142
        v0 = ctx.getString();
        return HasResPinned(v0);
        // getString@5142
        v0 = ctx.getString();
        return HasResAtRange(v0);
        // getString@5142
        v0 = ctx.getString();
        return ResourceTarget(v0);
        // getInt64@362
        var _uid = ctx.input.getInt64(ctx.inPos);
        ctx.inPos = ctx.inPos + 8;
        return IsTargeting(_uid);
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  static function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }
}

