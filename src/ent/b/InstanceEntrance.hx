// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.InstanceEntrance extends ent.Building {
  var instanceType: other;
  var entrance: ent.Element;
  static var __clid: Int;

  static function __constructor__(planet: ent.b.InstanceEntrance, kind: ent.Planet, _: other) {
    // set_instanceType@9659
    // __constructor__@5702
    __constructor__(this, planet, "InstanceEntrance", null);
    // getClass@15771
    if (getClass(this) == ent.b.$InstanceEntrance) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.InstanceEntrance) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_instanceType@9659
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.InstanceEntrance) {
    // addInt64@5123
    __ctx.addInt64(__this.instanceType);
  }

  function useBatcher(): Bool {
    return true;
  }

  function allowAccess(_: st.Player): Bool {
    return true;
  }

  function getName(): <none> {
    // get@809
    return get(this.instanceType).name;
  }

  function getIcon(): other {
    // get@809
    if (get(this.instanceType).icon != null) {
      return get(this.instanceType).icon;
    }
    // get@532
    return $Data.resource.byId.get("BaliseInstance").icon;
  }

  function initInteractive() {}

  function getRotation(): h3d.Quat {
    if (this.planet == null) {
      if (this.inf.id == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Planet not available to calculate rotation of " + this.inf.id)
    }
    // getRotation@5630
    return this.getRotation();
  }

  function enterInstance__impl(_: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // get_system@5483
    var seed = this.instanceType ^ p.__uid ^ this.get_system().__uid;
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getService@12765
    // get@809
    if (get(this.instanceType) != null) {
    }
    // enterInstance@16989
    get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$EnterLeave).enterInstance(Entrance(this, seed), null, opt);
    return true;
  }

  function init() {
    // init@5635
    reg1.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (reg1.setup == null) {
        // initPrefab@5375
      }
      while (reg1.setup.elements.length > 0) {
        if (reg1.setup.elements.length <= 0) {
        }
        0++;
        if (reg1.setup.elements.array[0].prefab.props.props.action == "ActEnter") {
          // getElement@5639
          this.entrance = this.getElement(reg1.setup.elements.array[0].prefab.props.id);
          break;
        }
      }
    }
  }

  function getModel(): hxd.res.Resource {
    // get@809
    var inst = get(this.instanceType);
    if (inst.props.entrance != null) {
      // load@14468
      return load(inst.props.entrance);
    }
    // loadCache@11798
    return get_loader().loadCache("prefabs/buildings/InstanceEntrances/Default/Default.prefab", hrt.prefab.$Resource);
  }

  function getCLID(): Int {
    return ent.b.$InstanceEntrance.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5673
    this.serialize(__ctx);
    // doSerialize@10549
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5674
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$InstanceEntrance.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5675
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5676
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5678
    this.unserialize(__ctx);
    // doUnserialize@10550
    doUnserialize(__ctx, this);
  }

  function __net_mark_instanceType(_: other): other {
    if (this.instanceType != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function set_instanceType(_: other): other {
    if (this.instanceType != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    this.instanceType = v;
    return v;
  }

  function get_networkPropInstanceType(): Int {
    return 10;
  }

  function networkSetBitCond(_: Int) {
    if (b == 10) {
      // networkSetBit@5031
      this.networkSetBit(10);
    } else {
      // networkSetBitCond@5686
      this.networkSetBitCond(b);
    }
  }

  function enterInstance(onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@9668
        var fieldName = this.networkGetName(4, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 4);
      // closure : <none>@28334
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>)) {
          continue;
        }
        if (opt == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (opt.relElevatorPos != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 + 1);
        if (0 || 1 && 1 != 0) {
          if (opt.relElevatorPos == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qw);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qz);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.z);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    // enterInstance__impl@9649
    var _v = this.enterInstance__impl(opt);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5690
    this.networkFlush(ctx);
    if (b1 && 1024 != 0) {
      // addInt64@5123
      ctx.addInt64(this.instanceType);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5691
    this.networkSync(ctx);
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_instanceType@9659
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5692
    var mask = this.getVisibilityMask(groups) || 1024;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (4 > __id) {
      // networkRPC@5693
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 4) {
      var opt = null;
      // getInt@5133
      var fbits = __ctx.getInt();
      opt = if (fbits == 0) {
        null;
      } else {
        fbits--;
        var relElevatorPos_ = null;
        if (fbits && 1 != 0) {
          // getInt@5133
          fbits = __ctx.getInt();
          var v1 = if (fbits == 0) {
            null;
          } else {
            fbits--;
            // getFloat@358
            var qw_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            var qx_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            var qy_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            var qz_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            var x_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            var y_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            var z_ = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos = __ctx.inPos + 4;
            {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
          };
          relElevatorPos_ = v1;
        }
        {relElevatorPos: relElevatorPos_};
      };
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
          // networkAllow@5488
        }
      }
      if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
        return false;
      }
      // enterInstance__impl@9649
      var result = this.enterInstance__impl(opt);
      // beginRPCResult@5295
      __clientResult.beginRPCResult();
      // addBool@5126
      __ctx.addBool(result);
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
    // getRPCSchema@5694
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {name: "relElevatorPos", opt: false, type: PObj(<none>(alloc_array([missing expr], 7)))};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 1)));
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
    if (10 > id) {
      // networkGetName@5695
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "instanceType";
        return "enterInstance";
    }
  }
}

class ent.b.$InstanceEntrance extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.Planet, _: other) {
    // set_instanceType@9659
    // __constructor__@5702
    __constructor__(this, planet, "InstanceEntrance", null);
    // getClass@15771
    if (getClass(this) == ent.b.$InstanceEntrance) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.InstanceEntrance) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_instanceType@9659
  }

  dynamic function doSerialize(__this: ent.b.InstanceEntrance) {
    // addInt64@5123
    __ctx.addInt64(__this.instanceType);
  }
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

