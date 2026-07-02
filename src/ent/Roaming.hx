// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.Roaming extends ent.UnitFps {
  var kind: <none>;
  var spawnPoint: hxbit.ObjProxy_Ox_Float_y_Float_z_Float;
  var handler: ent.UnitFps;
  var behavior: ent.roaming.Behavior;
  var standBody: other;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Roaming) {
    // getString@5142
    var v0 = __ctx.getString();
    // set_kind@13286
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_spawnPoint@13289
    } else {
      fbits--;
      // getFloat@358
      var x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // set_spawnPoint@13289
    }
    if (!__ctx.forSave) {
      // set_handler@13292
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Roaming) {
    // addString@5139
    __ctx.addString(__this.kind);
    var v = __this.spawnPoint;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    if (!__ctx.forSave) {
      if (__this.handler == null) {
      } else {
        if (__this.handler. == null) {
          __this.handler. = __this.handler;
        }
      }
      __ctx.input(__this.handler);
    }
  }

  static function __constructor__(kind: ent.Roaming, parentState: <none>, system: shiro.db.State, _: ent.System) {
    // set_kind@13286
    // __constructor__@10037
    __constructor__(this, parentState, system);
    // getClass@15771
    if (getClass(this) == ent.$Roaming) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_inf(): other {
    // get@532
    return $Data.roaming.byId.get(this.kind);
  }

  function getName(): <none> {
    // get_inf@13258
    return this.get_inf().name;
  }

  function clientAuthority(_: st.Player): Bool {
    if (player == null) {
      if (this.handler != null) {
      }
      return false;
    }
    if (player.persona == this.handler) {
    }
    return false;
  }

  function makeHud(): h2d.Object {
    return null;
  }

  function onAnimEvent(_: <none>) {
    // onAnimEvent@5441
    this.onAnimEvent(name);
    this.behavior.jobKind(name);
  }

  function initObject() {
    // initObject@8724
    this.initObject();
    var movementObj = this.obj.cullingCollider("movementCollide");
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    new dynobj@10325()["fullMesh"] = true;
    new dynobj@10325()["basicShapes"] = true;
    // objectToDynamic@5353
    this.standBody = get_value(st.$State.CURRENT_MODE).0.physics.objectToDynamic(movementObj, new dynobj@10325());
    if (movementObj != null) {
      if (movementObj.parent != null) {
        // removeChild@3915
        movementObj.parent.removeChild(movementObj);
      }
    }
  }

  function initPosOrient(_: other) {
    // set_spawnPoint@13289
    // _setPosOrient@8809
    this._setPosOrient(this.locationId, po);
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      if (this.hud != null) {
        this.hud.alpha = 0;
      }
      this.hud.alphaTarget = null;
    }
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op != 0) {
    }
    if (op == 2) {
      var p = client;
      // allowAccess@13267
      return this.allowAccess(p);
    }
    // networkAllow@5488
    return this.networkAllow(op, propId, client);
  }

  function allowAccess(_: st.Player): Bool {
    return true;
  }

  function initBehavior(_: ent.b.InstanceBuilding) {
    // create@13310
    this.behavior = create(this);
    this.behavior.building = building;
  }

  function isHostile(): Bool {
    if (this.behavior.target != null) {
    }
    return false;
  }

  function getModel(): hxd.res.Resource {
    // get_inf@13258
    // load@14468
    return load(this.get_inf().props.model);
  }

  function getAttribute(_: <none>): Float {
    // get_inf@13258
    while (this.get_inf().attributes.length > 0) {
      reg5++;
      if (this.get_inf().attributes.length <= 0) {
        var a = null;
      }
      a = this.get_inf().attributes.array[0];
      if (a.attribute == k) {
        return a.value;
      }
    }
    return 0;
  }

  function getMaxHealth(): Float {
    // getAttribute@13271
    return this.getAttribute("MaxHealth");
  }

  function getHitDamages(): Float {
    // getAttribute@13271
    return this.getAttribute("Damage");
  }

  function onTakeDamages__impl() {
    if (this.behavior != null) {
      // set_jobKind@13304
    }
  }

  function onDeath__impl() {
    if (this.behavior != null) {
      // set_jobKind@13304
    }
    // removeHud@5401
    this.removeHud();
  }

  function setHandler__impl(_: ent.UnitFps) {
    // set_handler@13292
  }

  function onKillEnd__impl() {
    // set_handler@13292
    // remove@5078
    this.remove();
  }

  function clientUpdate(_: Float) {
    // update@13308
    this.behavior.update(dt);
  }

  function getCLID(): Int {
    return ent.$Roaming.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@10013
    this.serialize(__ctx);
    // doSerialize@13312
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@10014
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    if (!true) {
      // push@64
      // push@64
    }
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$Roaming.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@10015
    this.markReferences(mark, from);
    if (this.handler != null) {
      this.handler.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@10016
    this.clearReferences(mark);
    if (this.handler != null) {
      if (this.handler.__mark && -2147483648 != 0) {
        // set_handler@13292
      } else {
        this.handler.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@10017
    this.unserialize(__ctx);
    // doUnserialize@13313
    doUnserialize(__ctx, this);
  }

  function __net_mark_kind(_: <none>): <none> {
    if (this.kind != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    return v;
  }

  function set_kind(_: <none>): <none> {
    if (this.kind != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    this.kind = v;
    return v;
  }

  function get_networkPropKind(): Int {
    return 20;
  }

  function __net_mark_spawnPoint(_: hxbit.ObjProxy_Ox_Float_y_Float_z_Float): hxbit.ObjProxy_Ox_Float_y_Float_z_Float {
    if (this.spawnPoint != v) {
      // networkSetBit@5031
      this.networkSetBit(21);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@11022
        v.bindHost(this, 21);
      }
    }
    return v;
  }

  function set_spawnPoint(_: hxbit.ObjProxy_Ox_Float_y_Float_z_Float): hxbit.ObjProxy_Ox_Float_y_Float_z_Float {
    if (this.spawnPoint != v) {
      // networkSetBit@5031
      this.networkSetBit(21);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@11022
        v.bindHost(this, 21);
      }
    }
    this.spawnPoint = v;
    return v;
  }

  function get_networkPropSpawnPoint(): Int {
    return 21;
  }

  function __net_mark_handler(_: ent.UnitFps): ent.UnitFps {
    if (this.handler != v) {
      // networkSetBit@5031
      this.networkSetBit(22);
    }
    return v;
  }

  function set_handler(_: ent.UnitFps): ent.UnitFps {
    if (this.handler != v) {
      // networkSetBit@5031
      this.networkSetBit(22);
    }
    this.handler = v;
    return v;
  }

  function get_networkPropHandler(): Int {
    return 22;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@10021
        this.networkSetBitCond(b);
      case 20:
        // networkSetBit@5031
        this.networkSetBit(20);
      case 21:
        // networkSetBit@5031
        this.networkSetBit(21);
      case 22:
        // networkSetBit@5031
        this.networkSetBit(22);
    }
  }

  function setHandler(_: ent.UnitFps) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@13266
      if (!this.networkAllow(1, 16, this.__host.self.ownerObject)) {
        // networkGetName@13303
        var fieldName = this.networkGetName(16, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 16);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 16, null)) {
          continue;
        }
        if (e == null) {
        }
        if (e. == null) {
          e. = e;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(e);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 16, null));
      }
      return;
    }
    // setHandler__impl@13276
    this.setHandler__impl(e);
  }

  function onKillEnd() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@13266
      if (!this.networkAllow(1, 17, this.__host.self.ownerObject)) {
        // networkGetName@13303
        var fieldName = this.networkGetName(17, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 17);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, null));
      }
      return;
    }
    // onKillEnd__impl@13277
    this.onKillEnd__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@10029
    this.networkFlush(ctx);
    if (b1 && 1048576 != 0) {
      // addString@5139
      ctx.addString(this.kind);
    }
    if (b1 && 2097152 != 0) {
      var v = this.spawnPoint;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        var fbits = 0;
        // addInt@5121
        ctx.addInt(fbits + 1);
        // addFloat@5124
        ctx.addFloat(v.x);
        // addFloat@5124
        ctx.addFloat(v.y);
        // addFloat@5124
        ctx.addFloat(v.z);
      }
    }
    if (b1 && 4194304 != 0) {
      if (this.handler == null) {
      } else {
        if (this.handler. == null) {
          this.handler. = this.handler;
        }
      }
      ctx.input(this.handler);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@10030
    this.networkSync(ctx);
    if (this.__bits1 && 1048576 != 0) {
      this.__host.isSyncingProperty = 20;
      // getString@5142
      var v0 = ctx.getString();
      // set_kind@13286
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2097152 != 0) {
      this.__host.isSyncingProperty = 21;
      // getInt@5133
      var fbits = ctx.getInt();
      if (fbits == 0) {
        // set_spawnPoint@13289
      } else {
        fbits--;
        // getFloat@358
        var x_ = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // getFloat@358
        var y_ = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // getFloat@358
        var z_ = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // set_spawnPoint@13289
      }
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4194304 != 0) {
      this.__host.isSyncingProperty = 22;
      // set_handler@13292
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@10031
    var mask = this.getVisibilityMask(groups) || 7340032;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 4194304 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@8817
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (16 > __id) {
      // networkRPC@10032
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var e = null;
        // getRef@5162
        e = __ctx.getRef(ent.$UnitFps, ent.$UnitFps.__clid);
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
            // networkAllow@13266
          }
        }
        if (!this.networkAllow(1, 16, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setHandler__impl@13276
        this.setHandler__impl(e);
      case 17:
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
            // networkAllow@13266
          }
        }
        if (!this.networkAllow(1, 17, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // onKillEnd__impl@13277
        this.onKillEnd__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@10033
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.UnitFps");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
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
    if (20 > id) {
      // networkGetName@10034
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "kind";
        return "spawnPoint";
        return "handler";
        return "setHandler";
        return "onKillEnd";
    }
  }
}

class ent.$Roaming extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.Roaming) {
    // getString@5142
    var v0 = __ctx.getString();
    // set_kind@13286
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_spawnPoint@13289
    } else {
      fbits--;
      // getFloat@358
      var x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // set_spawnPoint@13289
    }
    if (!__ctx.forSave) {
      // set_handler@13292
    }
  }

  dynamic function doSerialize(__this: ent.Roaming) {
    // addString@5139
    __ctx.addString(__this.kind);
    var v = __this.spawnPoint;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    if (!__ctx.forSave) {
      if (__this.handler == null) {
      } else {
        if (__this.handler. == null) {
          __this.handler. = __this.handler;
        }
      }
      __ctx.input(__this.handler);
    }
  }

  dynamic function __constructor__(parentState: <none>, system: shiro.db.State, _: ent.System) {
    // set_kind@13286
    // __constructor__@10037
    __constructor__(this, parentState, system);
    // getClass@15771
    if (getClass(this) == ent.$Roaming) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.$RoamingHud extends hl.Class {
  var ref: domkit.CompRoamingHud;

  dynamic function __constructor__(parent: ent.Roaming, _: h2d.Object) {
    this.roaming = r;
    // getName@13259
    // __constructor__@19691
    __constructor__(this, null, r.getName(), r, 0, parent);
    this.healthBar = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("roaming-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("roaming-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "health-bar small";
    new dynobj@10325()["id"] = "health-bar";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.healthBar = tmp.obj;
    this.maxDistance = 10;
    // getMaxHealth@13272
    // set_max@8688
    // set_value@8689
    this.showDistance = false;
  }
}

class ent.RoamingHud extends ui.comp.hud.SpaceObjectHud {
  var roaming: ent.Roaming;
  var healthBar: ui.comp.ProgressBar;
  static var ref: domkit.CompRoamingHud;

  static function __constructor__(r: ent.RoamingHud, parent: ent.Roaming, _: h2d.Object) {
    this.roaming = r;
    // getName@13259
    // __constructor__@19691
    __constructor__(this, null, r.getName(), r, 0, parent);
    this.healthBar = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("roaming-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("roaming-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "health-bar small";
    new dynobj@10325()["id"] = "health-bar";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.healthBar = tmp.obj;
    this.maxDistance = 10;
    // getMaxHealth@13272
    // set_max@8688
    // set_value@8689
    this.showDistance = false;
  }

  function checkVisibility(): Bool {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    // rawDistance@5420
    var rawDist = this.roaming.rawDistance(this.get_game().me.persona);
    var dist = rawDist - this.offset;
    return false;
  }

  function sync(_: h2d.RenderContext) {
    // sync@19703
    this.sync(ctx);
    // progressTo@8696
    this.healthBar.progressTo(this.healthBar.max - this.roaming.damages, 5, null);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ent.RoamingHud {
  return new ent.RoamingHud@18181(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

