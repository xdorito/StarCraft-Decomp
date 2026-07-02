// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Extractor extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.Extractor) {
    // addInt@5121
    __ctx.addInt(__this.resourceId);
    // addInt64@5123
    __ctx.addInt64(__this.resourceKind);
  }

  dynamic function doUnserialize(__this: ent.b.Extractor) {
    // getInt@5133
    // set_resourceId@23142
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_resourceKind@23145
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    this.resourceId = -1;
    // __constructor__@21493
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$Extractor) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Extractor extends ent.b.ProductionBuilding {
  var resourceId: Int;
  var resourceKind: other;
  var item: st.ItemBase;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Extractor) {
    // addInt@5121
    __ctx.addInt(__this.resourceId);
    // addInt64@5123
    __ctx.addInt64(__this.resourceKind);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Extractor) {
    // getInt@5133
    // set_resourceId@23142
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_resourceKind@23145
  }

  static function __constructor__(base: ent.b.Extractor, kind: ent.SpaceBase, _: <none>) {
    this.resourceId = -1;
    // __constructor__@21493
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$Extractor) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function patch(_: Function) {
    // patch@5077
    this.patch(afterInit);
    if (this.resourceKind == 0) {
      if (this.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= this.resourceId) {
      }
      if (this.planet.res.resources.count <= this.resourceId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + this.resourceId + "; count: " + this.planet.res.resources.count)
      }
      if (this.planet.res.resources.staticChunks.array.length <= reg12 >> 7) {
      }
      if (0 <= reg12 && 127) {
      }
      if (128 <= reg12 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (this.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg12) {
      }
      if (this.planet.res.resources.count <= reg12) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg12 + "; count: " + this.planet.res.resources.count)
      }
      if (this.planet.res.resources.dynamicChunks.array.length <= reg13 >> 7) {
      }
      if (0 <= reg13 && 127) {
      }
      if (128 <= reg13 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (this.planet.res.resourceInfs.length <= this.planet.res.resources.staticChunks.array.array[reg12 >> 7].data[reg12 && 127].guidIndex) {
      }
      // fromKind@1273
      // set_resourceKind@23145
    }
  }

  function get_item(): st.ItemBase {
    if (this.item == null) {
      // get@1271
      if (get(this.resourceKind).props.depositItem == null) {
      } else {
        // getCache@17608
      }
      this.item = getCache(get(this.resourceKind).props.depositItem);
    }
    return this.item;
  }

  function hasInteraction(): Bool {
    return true;
  }

  function activate() {
    // activate@5370
    this.activate();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@28284
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$ExtractorView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function getStorageAccess(): other {
    return null;
  }

  function setDeployInfo(_: other) {
    // setDeployInfo@5725
    this.setDeployInfo(info);
    // set_resourceId@23142
    if (info.planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= this.resourceId) {
    }
    if (info.planet.res.resources.count <= this.resourceId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + this.resourceId + "; count: " + info.planet.res.resources.count)
    }
    if (info.planet.res.resources.staticChunks.array.length <= reg11 >> 7) {
    }
    if (0 <= reg11 && 127) {
    }
    if (128 <= reg11 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (info.planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg11) {
    }
    if (info.planet.res.resources.count <= reg11) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg11 + "; count: " + info.planet.res.resources.count)
    }
    if (info.planet.res.resources.dynamicChunks.array.length <= reg12 >> 7) {
    }
    if (0 <= reg12 && 127) {
    }
    if (128 <= reg12 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (info.planet.res.resourceInfs.length <= info.planet.res.resources.staticChunks.array.array[reg11 >> 7].data[reg11 && 127].guidIndex) {
    }
    // fromKind@1273
    // set_resourceKind@23145
  }

  function clientIsExtracting(_: ent.PlanetResource): Bool {
    if (0 > this.resourceId) {
      return false;
    }
    // getClientResourceById@8050
    var where = this.planet.res.getClientResourceById(this.resourceId);
    if (where == res) {
    }
    return false;
  }

  function isExtracting(_: Int): Bool {
    if (this.resourceId == resId) {
    }
    return false;
  }

  function getItem(): st.ItemBase {
    // get_item@23123
    return this.get_item();
  }

  function isDeployed(): Bool {
    if (this.resourceId != -1) {
    }
    return false;
  }

  function getProduceTime(): Float {
    if (0 > this.resourceId) {
      // thrown@23
      throw thrown("Extractor is not deployed")
    }
    if (this.planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= this.resourceId) {
    }
    if (this.planet.res.resources.count <= this.resourceId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + this.resourceId + "; count: " + this.planet.res.resources.count)
    }
    if (this.planet.res.resources.staticChunks.array.length <= reg9 >> 7) {
    }
    if (0 <= reg9 && 127) {
    }
    if (128 <= reg9 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg9) {
    }
    if (this.planet.res.resources.count <= reg9) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg9 + "; count: " + this.planet.res.resources.count)
    }
    if (this.planet.res.resources.dynamicChunks.array.length <= reg10 >> 7) {
    }
    if (0 <= reg10 && 127) {
    }
    if (128 <= reg10 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.planet.res.resourceInfs.length <= this.planet.res.resources.staticChunks.array.array[reg9 >> 7].data[reg9 && 127].guidIndex) {
    }
    // getMiningTimeInf@23587
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    return getMiningTimeInf(this.planet.res.resourceInfs.array[this.planet.res.resources.staticChunks.array.array[reg9 >> 7].data[reg9 && 127].guidIndex]) * get_value(st.$State.CURRENT_MODE).0.state.globalProduceTimeFactor;
  }

  function canWork(): Bool {
    if (this.resourceId != -1) {
      // canWork@5754
    }
    if (this.canWork()) {
    }
    return false;
  }

  function getCLID(): Int {
    return ent.b.$Extractor.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@21472
    this.serialize(__ctx);
    // doSerialize@23152
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@21473
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Extractor.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@21474
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@21475
    this.clearReferences(mark);
  }

  function unserializeInit() {
    // unserializeInit@21476
    this.unserializeInit();
    // set_resourceId@23142
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@21477
    this.unserialize(__ctx);
    // doUnserialize@23153
    doUnserialize(__ctx, this);
  }

  function __net_mark_resourceId(_: Int): Int {
    if (this.resourceId != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function set_resourceId(_: Int): Int {
    if (this.resourceId != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.resourceId = v;
    return v;
  }

  function get_networkPropResourceId(): Int {
    return 15;
  }

  function __net_mark_resourceKind(_: other): other {
    if (this.resourceKind != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    return v;
  }

  function set_resourceKind(_: other): other {
    if (this.resourceKind != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    this.resourceKind = v;
    return v;
  }

  function get_networkPropResourceKind(): Int {
    return 16;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@21486
        this.networkSetBitCond(b);
      case 15:
        // networkSetBit@5031
        this.networkSetBit(15);
      case 16:
        // networkSetBit@5031
        this.networkSetBit(16);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@21487
    this.networkFlush(ctx);
    if (b1 && 32768 != 0) {
      // addInt@5121
      ctx.addInt(this.resourceId);
    }
    if (b1 && 65536 != 0) {
      // addInt64@5123
      ctx.addInt64(this.resourceKind);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@21488
    this.networkSync(ctx);
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getInt@5133
      // set_resourceId@23142
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_resourceKind@23145
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@21489
    var mask = this.getVisibilityMask(groups) || 98304;
    return mask;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (15 > id) {
      // networkGetName@21490
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "resourceId";
        return "resourceKind";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

