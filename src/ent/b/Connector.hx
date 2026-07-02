// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Connector extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(to: ent.b.BaseBuilding, it: ent.b.BaseBuilding, _: st.ItemBase) {
    // set_item@6630
    // set_from@6633
    // set_to@6636
    if (from != null) {
      // check@14
      if (ent.$SpaceBase.check(from.parentState)) {
      }
    }
    // __constructor__@11783
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == ent.b.$Connector) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.Connector) {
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
    // set_item@6630
    // set_from@6633
    // set_to@6636
  }

  dynamic function doSerialize(__this: ent.b.Connector) {
    var v = __this.item;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    if (__this.from == null) {
    } else {
      if (__this.from. == null) {
        __this.from. = __this.from;
      }
    }
    __ctx.input(__this.from);
    if (__this.to == null) {
    } else {
      if (__this.to. == null) {
        __this.to. = __this.to;
      }
    }
    __ctx.input(__this.to);
  }
}

class ent.b.Connector extends ent.Entity {
  var inf: other;
  var item: st.ItemBase;
  var from: ent.b.BaseBuilding;
  var to: ent.b.BaseBuilding;
  var fromPos: h3d.VectorImpl;
  var toPos: h3d.VectorImpl;
  static var __clid: Int;

  static function __constructor__(from: ent.b.Connector, to: ent.b.BaseBuilding, it: ent.b.BaseBuilding, _: st.ItemBase) {
    // set_item@6630
    // set_from@6633
    // set_to@6636
    if (from != null) {
      // check@14
      if (ent.$SpaceBase.check(from.parentState)) {
      }
    }
    // __constructor__@11783
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == ent.b.$Connector) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Connector) {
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
    // set_item@6630
    // set_from@6633
    // set_to@6636
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Connector) {
    var v = __this.item;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    if (__this.from == null) {
    } else {
      if (__this.from. == null) {
        __this.from. = __this.from;
      }
    }
    __ctx.input(__this.from);
    if (__this.to == null) {
    } else {
      if (__this.to. == null) {
        __this.to. = __this.to;
      }
    }
    __ctx.input(__this.to);
  }

  function get_spaceBase(): ent.SpaceBase {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    return null;
  }

  function isConnecting(_: ent.b.BaseBuilding): Bool {
    if (this.from != b) {
    }
    if (this.to != b) {
    }
    return true;
  }

  function getOtherEnd(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    // isConnecting@6607
    if (!this.isConnecting(b)) {
      return null;
    }
    if (this.from == b) {
      return this.to;
    }
    return this.from;
  }

  function initData() {
    // getInfo@6670
    this.inf = this.item.getInfo();
    // initData@5064
    this.initData();
  }

  function getInteractiveCollider(): h3d.col.Collider {
    // math_sqrt@15808
    var fromToDir = new h3d.VectorImpl@664(this.toPos.x - this.fromPos.x * 1 / math_sqrt(0), this.toPos.y - this.fromPos.y * 1 / math_sqrt(0), this.toPos.z - this.fromPos.z * 1 / math_sqrt(0));
    // math_sqrt@15808
    var upPlanet = new h3d.VectorImpl@664(this.fromPos.x * 1 / math_sqrt(0), this.fromPos.y * 1 / math_sqrt(0), this.fromPos.z * 1 / math_sqrt(0));
    var b = new h3d.col.Bounds@672();
    var radius = $Const.ConnectorInteractiveRadius;
    var offsetFromPoint = $Const.ConnectorInteractiveOffsetFromPoint;
    var len = $Const.ConnectorInteractiveLength;
    b.xMin = offsetFromPoint;
    b.yMin = -radius;
    b.zMin = -radius;
    b.xMax = offsetFromPoint + len;
    b.yMax = radius;
    b.zMax = radius;
    // alloc_array@333
    // <none>@334
    var cols = <none>(alloc_array([missing expr], 0));
    // check@14
    if (ent.b.$Pylon.check(this.from)) {
    }
    if (null != null) {
      // lookAtX@28084
      var mat = lookAtX(fromToDir, upPlanet, null);
      mat._41 = this.fromPos.x;
      mat._42 = this.fromPos.y;
      mat._43 = this.fromPos.z;
      var o = new h3d.col.TransformCollider@20552(mat, b);
      // push@64
    }
    // check@14
    if (ent.b.$Pylon.check(this.to)) {
    }
    if (null != null) {
      // lookAtX@28084
      mat = lookAtX(new h3d.VectorImpl@664(fromToDir.x * -1, fromToDir.y * -1, fromToDir.z * -1), upPlanet, null);
      mat._41 = this.toPos.x;
      mat._42 = this.toPos.y;
      mat._43 = this.toPos.z;
      o = new h3d.col.TransformCollider@20552(mat, b);
      // push@64
    }
    var col = new h3d.col.GroupCollider@15213(cols);
    return col;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op == 1) {
      if (this.from.<field89>(client)) {
      }
      if (this.to.<field89>(client)) {
      }
      return false;
    }
    // networkAllow@5006
    return this.networkAllow(op, propId, client);
  }

  function getAttribute(_: <none>): Float {
    // get@20993
    var calc = get(attr);
    // getBaseAttribute@20668
    if (getBaseAttribute(this.inf, attr, null) != 0) {
      calc.tot = calc.tot + getBaseAttribute(this.inf, attr, null);
      calc.max = getBaseAttribute(this.inf, attr, null);
      calc.count++;
      calc.count = calc.count;
    }
    // get_value@20990
    return calc.get_value();
  }

  function initObject() {
    // initObject@5380
    this.initObject();
    if (this.from != null) {
      if (this.to != null) {
        // getClosestConnectionSlotPair@5727
        var pair = this.from.getClosestConnectionSlotPair(this.to, true);
        // drawTo@6622
        this.drawTo(pair.from.pos, pair.to.pos, this.from.planet);
        this.fromPos = new h3d.VectorImpl@664(pair.from.pos.x, pair.from.pos.y, pair.from.pos.z);
        this.toPos = new h3d.VectorImpl@664(pair.to.pos.x, pair.to.pos.y, pair.to.pos.z);
      }
    }
    if (this.setup == null) {
      // initPrefab@5375
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(5, null, null).length > 0) {
      if (this.setup.getSystemPositions(5, null, null).length <= 0) {
        var n = null;
      }
      n = this.setup.getSystemPositions(5, null, null).array[0];
      0++;
      // locatePrefab@5436
      var mesh = this.locatePrefab(n);
      if (mesh != null) {
        mesh.flags = mesh.flags && 2 ^ -1;
      }
    }
  }

  function isInWorld(): Bool {
    if (this.from != null) {
      if (this.to != null) {
        if (this.from.y()) {
        }
      }
    }
    if (this.to.y()) {
    }
    return false;
  }

  function getModel(): hxd.res.Resource {
    if (this.inf.props.building != null) {
    }
    var path = if (null != null) {
      null;
    } else {
      this.inf.visual.model;
    };
    if (path == null) {
      if (this.inf.id == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown(this.inf.id + " is missing model")
    }
    // load@14468
    return load(path);
  }

  function initCullingCollider(_: h3d.scene.Object) {}

  function getInteraction(): other {
    // getPlayer@5073
    var p = this.getPlayer();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.ctrl == get_value(st.$State.CURRENT_MODE).0.persoCtrl) {
      if (this.from.<field89>(p)) {
      }
    }
    if (!this.to.<field89>(p)) {
      return null;
    }
    if (this.inf.props.building != null) {
    }
    if (null != null) {
    }
    new dynobj@10325()["action"] = "ActUse";
    new dynobj@10325()["maxDistance"] = $Const.PersonaBaseBuildingInteractDistance;
    var interaction = new dynobj@10325();
    return interaction;
  }

  function activate() {
    // pickup@6639
    this.pickup();
  }

  function pickup__impl() {
    // getPlayer@5073
    var p = this.getPlayer();
    // getDismantleResult@6621
    var items = this.getDismantleResult();
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // storeAll@22109
    // remove@5078
    this.remove();
  }

  function onRemove() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // removeConnector@17166
      null.removeConnector(this);
    }
    // onRemove@5431
    this.onRemove();
  }

  function getDismantleResult(): hl.types.ArrayObj {
    // getDismantleResult@20641
    return getDismantleResult(this.inf);
  }

  function drawTo(end: h3d.VectorImpl, planet: h3d.VectorImpl, _: ent.Entity) {
    var up = new h3d.VectorImpl@664(0, 0, 1);
    if (planet != null) {
      var mid.x = start.x + end.x;
      var mid.y = start.y + end.y;
      var mid.z = start.z + end.z;
      mid.x = mid.x * 0.5;
      mid.y = mid.y * 0.5;
      mid.z = mid.z * 0.5;
    } else {
      // math_sqrt@15808
    }
    up = new h3d.VectorImpl@664(mid.x - planet.x * 1 / math_sqrt(0), mid.y - planet.y * 1 / math_sqrt(0), mid.z - planet.z * 1 / math_sqrt(0));
    // getAbsPos@3919
    up.x = up.x * this.obj.getAbsPos()._11 + up.y * this.obj.getAbsPos()._21 + up.z * this.obj.getAbsPos()._31 + this.obj.getAbsPos()._41;
    up.y = up.x * this.obj.getAbsPos()._12 + up.y * this.obj.getAbsPos()._22 + up.z * this.obj.getAbsPos()._32 + this.obj.getAbsPos()._42;
    up.z = up.x * this.obj.getAbsPos()._13 + up.y * this.obj.getAbsPos()._23 + up.z * this.obj.getAbsPos()._33 + this.obj.getAbsPos()._43;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getCell@4931
    var cell = get_value(st.$State.CURRENT_MODE).0.getCell(start.x, start.y, start.z);
    // closure : <none>@28254
    // findAll@3898
    while (this.obj.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.l3d.$SplineMeshSpawnerObject.check(o)) {
      }
      return null;
    }, null).length > 0) {
      if (this.obj.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$SplineMeshSpawnerObject.check(o)) {
        }
        return null;
      }, null).length <= 0) {
        var sm = null;
      }
      sm = this.obj.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$SplineMeshSpawnerObject.check(o)) {
        }
        return null;
      }, null).array[0];
      0++;
      // resize@83
      sm.spline.points.resize(0);
      // worldToRelative@12256
      var cellStart = cell.worldToRelative(start);
      var startPoint = new hrt.prefab.l3d.SplinePoint@6501(cellStart, up, null, null);
      var endPoint = new hrt.prefab.l3d.SplinePoint@6501([missing expr], up, null, null);
      // closure : <none>@28255
      while (null.length > 0) {
        if (null.length <= 0) {
          var mb = null;
        }
        mb = null.array[0];
        0++;
        while (mb.materials.length > 0) {
          if (mb.materials.length <= 0) {
            var mat = null;
          }
          mat = mb.materials.array[0];
          0++;
          var s = [missing expr];
          if (s != null) {
          }
          s = [missing expr];
          if (s != null) {
          }
          s = new shaders.WireShader@20567();
        }
      }
    }
  }

  function getCLID(): Int {
    return ent.b.$Connector.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5448
    this.serialize(__ctx);
    // doSerialize@6703
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5449
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Connector.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5450
    this.markReferences(mark, from);
    if (this.item != null) {
      this.item.<field19>(mark, from);
    }
    if (this.from != null) {
      this.from.__bits1(mark, from);
    }
    if (this.to != null) {
      this.to.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5451
    this.clearReferences(mark);
    if (this.item != null) {
      this.item.<field20>(mark);
    }
    if (this.from != null) {
      if (this.from.__mark && -2147483648 != 0) {
        // set_from@6633
      } else {
        this.from.__bits2(mark);
      }
    }
    if (this.to != null) {
      if (this.to.__mark && -2147483648 != 0) {
        // set_to@6636
      } else {
        this.to.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5453
    this.unserialize(__ctx);
    // doUnserialize@6704
    doUnserialize(__ctx, this);
  }

  function __net_mark_item(_: st.ItemBase): st.ItemBase {
    if (this.item != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set_item(_: st.ItemBase): st.ItemBase {
    if (this.item != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.item = v;
    return v;
  }

  function get_networkPropItem(): Int {
    return 5;
  }

  function __net_mark_from(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    if (this.from != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    return v;
  }

  function set_from(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    if (this.from != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    this.from = v;
    return v;
  }

  function get_networkPropFrom(): Int {
    return 6;
  }

  function __net_mark_to(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    if (this.to != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_to(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    if (this.to != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.to = v;
    return v;
  }

  function get_networkPropTo(): Int {
    return 7;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5462
        this.networkSetBitCond(b);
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

  function pickup() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6611
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@6645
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
    // pickup__impl@6619
    this.pickup__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5463
    this.networkFlush(ctx);
    if (b1 && 32 != 0) {
      var v = this.item;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      }
    }
    if (b1 && 64 != 0) {
      if (this.from == null) {
      } else {
        if (this.from. == null) {
          this.from. = this.from;
        }
      }
      ctx.input(this.from);
    }
    if (b1 && 128 != 0) {
      if (this.to == null) {
      } else {
        if (this.to. == null) {
          this.to. = this.to;
        }
      }
      ctx.input(this.to);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5464
    this.networkSync(ctx);
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      var v0 = if (ctx.input.get(ctx.inPos) == 0) {
        null;
      } else {
        ctx.inPos--;
        ctx.inPos = ctx.inPos;
        // doUnserialize@6700
        doUnserialize(ctx);
      };
      // set_item@6630
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // set_from@6633
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // set_to@6636
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5465
    var mask = this.getVisibilityMask(groups) || 224;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 1) {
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
          // networkAllow@6611
        }
      }
      if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
        return false;
      }
      // pickup__impl@6619
      this.pickup__impl();
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unknown RPC identifier " + __id)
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
    if (5 > id) {
      // networkGetName@5467
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "item";
        return "from";
        return "to";
        return "pickup";
    }
  }
}

static function <none>(o: h3d.scene.Object): hrt.prefab.l3d.SplineMeshSpawnerObject {
  // check@14
  if (hrt.prefab.l3d.$SplineMeshSpawnerObject.check(o)) {
  }
  return null;
}

static function <none>(o: h3d.scene.Object): h3d.scene.MeshBatch {
  // check@14
  if (h3d.scene.$MeshBatch.check(o)) {
  }
  return null;
}

