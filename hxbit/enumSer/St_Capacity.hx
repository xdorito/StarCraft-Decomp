// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.St_Capacity {

  static function doClearReferences(__value: other, mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var v = __value.0;
        var __changed = false;
        if (__changed) {
          return Value(v);
        }
        return __value;
        var const = __value.0;
        __changed = false;
        if (__changed) {
          return Constant(const);
        }
        return __value;
        var attr = __value.0;
        __changed = false;
        if (__changed) {
          return Attribute(attr);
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
    var conv = ctx.typeConvert.get("st.Capacity");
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
        // getInt@5133
        var _v = ctx.getInt();
        return Value(_v);
        // getString@5142
        var v0 = ctx.getString();
        return Constant(v0);
        // getString@5142
        v0 = ctx.getString();
        return Attribute(v0);
        return [unknown enum variant];
    }
  }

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
          var _v = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addInt@5121
          ctx.addInt(_v);
        case 1:
          var _const = v.0;
          // addByte@5118
          ctx.addByte(2);
          // addString@5139
          ctx.addString(_const);
        case 2:
          var _attr = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addString@5139
          ctx.addString(_attr);
        case 3:
          // addByte@5118
          ctx.addByte(4);
      }
    }
  }

  static function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "const", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "attr", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }
}

