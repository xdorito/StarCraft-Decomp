// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.St_BeaconKind {

  static function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "iid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "res", opt: false, type: PArray([unknown enum variant])};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "r", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  static function doClearReferences(__value: other, mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var iid = __value.0;
        var __changed = false;
        if (__changed) {
          return BInstance(iid);
        }
        return __value;
        var res = __value.0;
        __changed = false;
        if (__changed) {
          return BDeposits(res);
        }
        return __value;
        var r = __value.0;
        __changed = false;
        if (__changed) {
          return BResourceDetected(r);
        }
        return __value;
    }
  }

  static function doMarkReferences(value: other, mark: Int, from: other) {
    if (value != null) {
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
    var conv = ctx.typeConvert.get("st.BeaconKind");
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
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        var v1 = ctx.input.getInt64(ctx.inPos);
        return BInstance(v1);
        // getInt@5133
        if (ctx.getInt() == 0) {
          var _res = null;
        } else {
          ctx.getInt()--;
          // alloc_bytes@14396
          // allocGUID@59
          _res = allocGUID(alloc_bytes(0), 0);
          while (ctx.getInt() > 0) {
            reg21++;
            // getInt64@362
            ctx.inPos = ctx.inPos + 8;
            var e0 = ctx.input.getInt64(ctx.inPos);
            if (_res.length <= 0) {
              // __expand@128
              _res.__expand(0);
            }
            _res.bytes[0 << 3] = e0;
          }
        }
        return BDeposits(_res);
        return [unknown enum variant];
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        v1 = ctx.input.getInt64(ctx.inPos);
        return BResourceDetected(v1);
        return [unknown enum variant];
    }
  }

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _iid = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addInt64@5123
          ctx.addInt64(_iid);
        case 1:
          var _res = v.0;
          // addByte@5118
          ctx.addByte(2);
          if (_res == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_res.length + 1);
            while (_res.length > 0) {
              if (_res.length <= 0) {
              }
              0++;
              // addInt64@5123
              ctx.addInt64(_res.bytes[0 << 3]);
            }
          }
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          var _r = v.0;
          // addByte@5118
          ctx.addByte(4);
          // addInt64@5123
          ctx.addInt64(_r);
        case 4:
          // addByte@5118
          ctx.addByte(5);
      }
    }
  }
}

