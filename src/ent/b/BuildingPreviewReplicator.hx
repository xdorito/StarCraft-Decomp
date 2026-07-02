// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$BuildingPreviewReplicator extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.BuildingPreviewReplicator) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_iid@17339
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_x@17328
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_y@17329
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_z@17330
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotation@17331
    // set_persona@17350
    // set_base@17353
  }

  dynamic function doSerialize(__this: ent.b.BuildingPreviewReplicator) {
    // addInt64@5123
    __ctx.addInt64(__this.iid);
    // addFloat@5124
    __ctx.addFloat(__this.x);
    // addFloat@5124
    __ctx.addFloat(__this.y);
    // addFloat@5124
    __ctx.addFloat(__this.z);
    // addFloat@5124
    __ctx.addFloat(__this.rotation);
    if (__this.persona == null) {
    } else {
      if (__this.persona. == null) {
        __this.persona. = __this.persona;
      }
    }
    __ctx.input(__this.persona);
    if (__this.base == null) {
    } else {
      if (__this.base. == null) {
        __this.base. = __this.base;
      }
    }
    __ctx.input(__this.base);
  }

  dynamic function __constructor__(persona: ent.SpaceBase, _: ent.Persona) {
    this.databaseFlags = this.databaseFlags && -3;
    this.databaseFlags = this.databaseFlags || 1;
    // set_base@17353
    // set_persona@17350
    // __constructor__@5334
    __constructor__(this, persona);
    // getClass@15771
    if (getClass(this) == ent.b.$BuildingPreviewReplicator) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.BuildingPreviewReplicator extends st.State {
  var iid: other;
  var x: Float;
  var y: Float;
  var z: Float;
  var rotation: Float;
  var persona: ent.Persona;
  var base: ent.SpaceBase;
  var preview: ent.b.BuildingPreview;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.BuildingPreviewReplicator) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_iid@17339
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_x@17328
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_y@17329
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_z@17330
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotation@17331
    // set_persona@17350
    // set_base@17353
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.BuildingPreviewReplicator) {
    // addInt64@5123
    __ctx.addInt64(__this.iid);
    // addFloat@5124
    __ctx.addFloat(__this.x);
    // addFloat@5124
    __ctx.addFloat(__this.y);
    // addFloat@5124
    __ctx.addFloat(__this.z);
    // addFloat@5124
    __ctx.addFloat(__this.rotation);
    if (__this.persona == null) {
    } else {
      if (__this.persona. == null) {
        __this.persona. = __this.persona;
      }
    }
    __ctx.input(__this.persona);
    if (__this.base == null) {
    } else {
      if (__this.base. == null) {
        __this.base. = __this.base;
      }
    }
    __ctx.input(__this.base);
  }

  static function __constructor__(base: ent.b.BuildingPreviewReplicator, persona: ent.SpaceBase, _: ent.Persona) {
    this.databaseFlags = this.databaseFlags && -3;
    this.databaseFlags = this.databaseFlags || 1;
    // set_base@17353
    // set_persona@17350
    // __constructor__@5334
    __constructor__(this, persona);
    // getClass@15771
    if (getClass(this) == ent.b.$BuildingPreviewReplicator) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function init() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // clientUpdate@17323
      this.clientUpdate();
    }
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode != 1) {
    }
    if (mode == 2) {
      if (client == this.persona.player) {
      }
      return false;
    }
    return false;
  }

  function shouldShow(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.persona.player == get_value(st.$State.CURRENT_MODE).0.me) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var mePersona = get_value(st.$State.CURRENT_MODE).0.me.persona;
    if (mePersona == null) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    var _this.x = mePersona.x;
    var _this.y = mePersona.y;
    var _this.z = mePersona.z;
    var pos.x = this.x;
    var pos.y = this.y;
    var pos.z = this.z;
    var d = pos.x - _this.x * pos.x - _this.x + pos.y - _this.y * pos.y - _this.y + pos.z - _this.z * pos.z - _this.z;
    var maxViewDistance = 1000;
    var maxViewDistanceSq = maxViewDistance * maxViewDistance;
    return false;
  }

  function clientUpdate() {
    if (this.preview == null) {
      // shouldShow@17322
      if (this.shouldShow()) {
        // getCurrentPlanet@10092
        // get@1423
        if (get(this.iid) != null) {
        }
        this.preview = new ent.b.BuildingPreview@3512(this.base, this.persona.getCurrentPlanet(), null, null);
        // set_y@5418
        // set_z@5419
        // set_rotation@5616
      }
    } else {
      // shouldShow@17322
      if (this.shouldShow()) {
        this.preview.fnds();
      } else {
        // remove@5078
        this.preview.remove();
        this.preview = null;
      }
    }
  }

  function rpcRemove__impl() {
    // remove@5078
    this.remove();
  }

  function onRemove() {
    // onRemove@5075
    this.onRemove();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // remove@74
      if (this.persona.buildingPreviews.array.remove(this)) {
        if (this.persona.buildingPreviews.obj != null) {
        }
      }
    }
    if (this.preview != null) {
      // remove@5078
      this.preview.remove();
    }
  }

  function updateFromPreview(_: ent.b.BuildingPreview) {
    // rpcUpdate@17357
    rpcUpdate(this, preview.x, preview.y, preview.z, preview.rotation);
  }

  function rpcUpdate__impl(y: Float, z: Float, rot: Float, _: Float) {
    // set_x@17328
    // set_y@17329
    // set_z@17330
    // set_rotation@17331
  }

  function set_x(_: Float): Float {
    if (this.x == v) {
      return v;
    }
    if (this.x != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.x = v;
    if (this.preview != null) {
      // set_x@5417
    }
    return v;
  }

  function set_y(_: Float): Float {
    if (this.y == v) {
      return v;
    }
    if (this.y != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.y = v;
    if (this.preview != null) {
      // set_y@5418
    }
    return v;
  }

  function set_z(_: Float): Float {
    if (this.z == v) {
      return v;
    }
    if (this.z != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    this.z = v;
    if (this.preview != null) {
      // set_z@5419
    }
    return v;
  }

  function set_rotation(_: Float): Float {
    if (this.rotation == v) {
      return v;
    }
    if (this.rotation != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.rotation = v;
    if (this.preview != null) {
      // set_rotation@5616
    }
    return v;
  }

  function getCLID(): Int {
    return ent.b.$BuildingPreviewReplicator.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@17364
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$BuildingPreviewReplicator.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.persona != null) {
      // markReferences@10148
      this.persona.markReferences(mark, from);
    }
    if (this.base != null) {
      // markReferences@17197
      this.base.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    if (this.persona != null) {
      if (this.persona.__mark && -2147483648 != 0) {
        // set_persona@17350
      } else {
        // clearReferences@10149
        this.persona.clearReferences(mark);
      }
    }
    if (this.base != null) {
      if (this.base.__mark && -2147483648 != 0) {
        // set_base@17353
      } else {
        // clearReferences@17198
        this.base.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@17365
    doUnserialize(__ctx, this);
  }

  function __net_mark_iid(_: other): other {
    if (this.iid != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_iid(_: other): other {
    if (this.iid != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.iid = v;
    return v;
  }

  function get_networkPropIid(): Int {
    return 1;
  }

  function __net_mark_x(_: Float): Float {
    if (this.x != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function get_networkPropX(): Int {
    return 2;
  }

  function __net_mark_y(_: Float): Float {
    if (this.y != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function get_networkPropY(): Int {
    return 3;
  }

  function __net_mark_z(_: Float): Float {
    if (this.z != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    return v;
  }

  function get_networkPropZ(): Int {
    return 4;
  }

  function __net_mark_rotation(_: Float): Float {
    if (this.rotation != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function get_networkPropRotation(): Int {
    return 5;
  }

  function __net_mark_persona(_: ent.Persona): ent.Persona {
    if (this.persona != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    return v;
  }

  function set_persona(_: ent.Persona): ent.Persona {
    if (this.persona != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    this.persona = v;
    return v;
  }

  function get_networkPropPersona(): Int {
    return 6;
  }

  function __net_mark_base(_: ent.SpaceBase): ent.SpaceBase {
    if (this.base != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_base(_: ent.SpaceBase): ent.SpaceBase {
    if (this.base != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.base = v;
    return v;
  }

  function get_networkPropBase(): Int {
    return 7;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
      case 6:
        // networkSetBit@5031
        this.networkSetBit(6);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
    }
  }

  function rpcRemove() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17321
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@17363
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // rpcRemove__impl@17324
    this.rpcRemove__impl();
  }

  function rpcUpdate(y: Float, z: Float, rot: Float, _: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17321
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17363
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(z);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(rot);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      return;
    }
    // rpcUpdate__impl@17327
    rpcUpdate__impl(this, x, y, z, rot);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addInt64@5123
      ctx.addInt64(this.iid);
    }
    if (b1 && 4 != 0) {
      // addFloat@5124
      ctx.addFloat(this.x);
    }
    if (b1 && 8 != 0) {
      // addFloat@5124
      ctx.addFloat(this.y);
    }
    if (b1 && 16 != 0) {
      // addFloat@5124
      ctx.addFloat(this.z);
    }
    if (b1 && 32 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotation);
    }
    if (b1 && 64 != 0) {
      if (this.persona == null) {
      } else {
        if (this.persona. == null) {
          this.persona. = this.persona;
        }
      }
      ctx.input(this.persona);
    }
    if (b1 && 128 != 0) {
      if (this.base == null) {
      } else {
        if (this.base. == null) {
          this.base. = this.base;
        }
      }
      ctx.input(this.base);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_iid@17339
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_x@17328
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_y@17329
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_z@17330
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotation@17331
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // set_persona@17350
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // set_base@17353
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 254;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@17321
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcRemove__impl@17324
        this.rpcRemove__impl();
      case 2:
        var x = null;
        var y = null;
        var z = null;
        var rot = null;
        // getFloat@358
        x = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        y = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        z = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        rot = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@17321
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcUpdate__impl@17327
        rpcUpdate__impl(this, x, y, z, rot);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "iid";
        return "x";
        return "y";
        return "z";
        return "rotation";
        return "persona";
        return "base";
        return "rpcRemove";
        return "rpcUpdate";
    }
  }
}

