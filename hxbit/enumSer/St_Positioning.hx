// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.St_Positioning {

  static function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    return s;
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
    var conv = ctx.typeConvert.get("st.Positioning");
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
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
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
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          // addByte@5118
          ctx.addByte(6);
        case 6:
          // addByte@5118
          ctx.addByte(7);
        case 7:
          // addByte@5118
          ctx.addByte(8);
      }
    }
  }

  static function doMarkReferences(value: other, mark: Int, from: other) {}

  static function doClearReferences(__value: other, mark: Int): other {
    return __value;
  }
}

