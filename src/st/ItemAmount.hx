// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.ItemAmount {
  var it: st.ItemBase;
  var count: Int;
  var : other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ItemAmount");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$ItemAmount.__variants.length <= clid) {
      null;
    } else {
      st.$ItemAmount.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function __constructor__(it: st.ItemAmount, count: st.ItemBase, _: Int) {
    this.it = it;
    this.count = count;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$ItemAmount.__variants.length > 0) {
      if (st.$ItemAmount.__variants.length <= 0) {
        var v = null;
      }
      v = st.$ItemAmount.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  function clone(): st.ItemAmount {
    return new st.ItemAmount@2912(this.it, this.count);
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "{" + string(this.it) + " x" + this.count + "}";
  }

  function getCLID(): Int {
    return st.$ItemAmount.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.ItemAmount", true);
    // getCLID@7175
    // addByte@5118
    __ctx.addByte(this.getCLID());
    var v = this.it;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    // addInt@5121
    __ctx.addInt(this.count);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.it != null) {
      this.it.<field19>(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.it != null) {
      this.it.<field20>(mark);
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    this.it = v0;
    // getInt@5133
    this.count = __ctx.getInt();
  }

  function __string(): hl.Bytes {
    // toString@7174
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

