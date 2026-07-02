// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.St_CorpoLogMessage {

  static function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "msg", opt: false, type: [unknown enum variant]};
    // <none>@334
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
        var uid = __value.0;
        var __changed = false;
        if (__changed) {
          return CompletedContract(uid);
        }
        return __value;
        uid = __value.0;
        __changed = false;
        if (__changed) {
          return FailedContract(uid);
        }
        return __value;
        var msg = __value.0;
        __changed = false;
        if (__changed) {
          return ChatMessage(msg);
        }
        return __value;
    }
  }

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          var _uid = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addInt64@5123
          ctx.addInt64(_uid);
        case 3:
          _uid = v.0;
          // addByte@5118
          ctx.addByte(4);
          // addInt64@5123
          ctx.addInt64(_uid);
        case 4:
          var _msg = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addString@5139
          ctx.addString(_msg);
      }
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
    var conv = ctx.typeConvert.get("st.CorpoLogMessage");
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
        return [unknown enum variant];
        return [unknown enum variant];
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        var v1 = ctx.input.getInt64(ctx.inPos);
        return CompletedContract(v1);
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        v1 = ctx.input.getInt64(ctx.inPos);
        return FailedContract(v1);
        // getString@5142
        var _msg = ctx.getString();
        return ChatMessage(_msg);
    }
  }

  static function doMarkReferences(value: other, mark: Int, from: other) {
    if (value != null) {
    }
  }
}

