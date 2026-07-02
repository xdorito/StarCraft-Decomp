// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$FluidTank extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(quantity: Int, fluid: other, _: <none>) {
    if (this.obj != null) {
    }
    this.capacity = capacity;
    if (quantity != null) {
    }
    if (this.obj != null) {
    }
    this.quantity = 0;
    // fromKind@1425
    if (this.obj != null) {
    }
    this.content = fromKind(fluid);
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.FluidTank");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$FluidTank.__variants.length <= clid) {
      null;
    } else {
      st.$FluidTank.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$FluidTank.__variants.length > 0) {
      if (st.$FluidTank.__variants.length <= 0) {
        var v = null;
      }
      v = st.$FluidTank.__variants.array[0];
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

  dynamic function transfer(qty: Int, from: st.FluidTank, to: st.FluidTank): Bool {
    if (fluid != null) {
      // fromKind@1425
      if (from.content == fromKind(fluid)) {
      }
    }
    if (to.content != 0) {
      // fromKind@1425
      if (to.content != fromKind(fluid)) {
        return false;
      }
    }
    var fromQty = from.quantity;
    var toRemain = to.capacity - to.quantity;
    if (toRemain > fromQty) {
      toRemain = fromQty;
    }
    if (qty > toRemain) {
      qty = toRemain;
    }
    if (qty == 0) {
      return true;
    }
    // consume@20103
    from.consume(qty);
    // store@20102
    to.store(fluid, qty);
    return true;
  }
}

class st.FluidTank extends st.dat.Struct {
  var content: other;
  var capacity: Int;
  var quantity: Int;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(capacity: st.FluidTank, quantity: Int, fluid: other, _: <none>) {
    if (this.obj != null) {
    }
    this.capacity = capacity;
    if (quantity != null) {
    }
    if (this.obj != null) {
    }
    this.quantity = 0;
    // fromKind@1425
    if (this.obj != null) {
    }
    this.content = fromKind(fluid);
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.FluidTank");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$FluidTank.__variants.length <= clid) {
      null;
    } else {
      st.$FluidTank.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$FluidTank.__variants.length > 0) {
      if (st.$FluidTank.__variants.length <= 0) {
        var v = null;
      }
      v = st.$FluidTank.__variants.array[0];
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

  static function transfer(fluid: <none>, qty: Int, from: st.FluidTank, to: st.FluidTank): Bool {
    if (fluid != null) {
      // fromKind@1425
      if (from.content == fromKind(fluid)) {
      }
    }
    if (to.content != 0) {
      // fromKind@1425
      if (to.content != fromKind(fluid)) {
        return false;
      }
    }
    var fromQty = from.quantity;
    var toRemain = to.capacity - to.quantity;
    if (toRemain > fromQty) {
      toRemain = fromQty;
    }
    if (qty > toRemain) {
      qty = toRemain;
    }
    if (qty == 0) {
      return true;
    }
    // consume@20103
    from.consume(qty);
    // store@20102
    to.store(fluid, qty);
    return true;
  }

  function get_isEmpty(): Bool {
    if (this.content == 0) {
    }
    return false;
  }

  function get_fill(): Float {
    return this.quantity / this.capacity;
  }

  function get_remaining(): Int {
    return this.capacity - this.quantity;
  }

  function isSame(_: st.FluidTank): Bool {
    if (this.content == other.content) {
      if (this.quantity == other.quantity) {
      }
    }
    if (this.capacity == other.capacity) {
    }
    return false;
  }

  function store(qty: <none>, _: Int) {
    if (qty <= 0) {
      return;
    }
    // fromKind@1425
    if (this.obj != null) {
    }
    this.content = fromKind(fluid);
    if (this.quantity + qty > this.capacity) {
    }
    if (this.obj != null) {
    }
    this.quantity = this.quantity + qty;
  }

  function consume(_: Int) {
    if (qty > 0) {
    }
    if (this.content == 0) {
      return;
    }
    if (this.obj != null) {
    }
    this.quantity = this.quantity - qty;
    if (this.quantity <= 0) {
      // clear@20104
      this.clear();
    }
  }

  function clear() {
    if (this.obj != null) {
    }
    this.content = 0;
    if (this.obj != null) {
    }
    this.quantity = 0;
  }

  function set_content(_: other): other {
    if (this.obj != null) {
    }
    this.content = v;
    return v;
  }

  function set_capacity(_: Int): Int {
    if (this.obj != null) {
    }
    this.capacity = v;
    return v;
  }

  function set_quantity(_: Int): Int {
    if (this.obj != null) {
    }
    this.quantity = v;
    return v;
  }

  function getCLID(): Int {
    return st.$FluidTank.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.FluidTank", true);
    // getCLID@20108
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt64@5123
    __ctx.addInt64(this.content);
    // addInt@5121
    __ctx.addInt(this.capacity);
    // addInt@5121
    __ctx.addInt(this.quantity);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.content = v1;
    // getInt@5133
    if (this.obj != null) {
    }
    this.capacity = __ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.quantity = __ctx.getInt();
  }
}

