// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Warehouse extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.Warehouse) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_storage@26329
    // getClass@15771
    if (getClass(this) == ent.b.$Warehouse) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.Warehouse) {
    // set_storage@26329
  }
}

class ent.b.Warehouse extends ent.b.BaseBuilding {
  var storage: st.Storage;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Warehouse) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
  }

  static function __constructor__(base: ent.b.Warehouse, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_storage@26329
    // getClass@15771
    if (getClass(this) == ent.b.$Warehouse) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Warehouse) {
    // set_storage@26329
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
      // closure : <none>@28344
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$WarehouseView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function getStorageConfig(): hl.types.ArrayObj {
    // alloc_array@333
    // getName@5656
    alloc_array([missing expr], 1)[0] = {allowInput: [unknown enum variant], allowOutput: [unknown enum variant], droneInput: [unknown enum variant], droneOutput: [unknown enum variant], name: this.getName(), s: this.storage};
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function getStorageAccess(): other {
    if (this.storage == null) {
    } else {
      if (this.storage. == null) {
        this.storage. = this.storage;
      }
    }
    return this.storage;
  }

  function getDroneRouteState(isRouteFrom: st.ItemBase, _: Bool): other {
    if (this.storage == null) {
      return [unknown enum variant];
    }
    if (isRouteFrom) {
      // consumableCount@7141
      if (this.storage.consumableCount(routeItem) == 0) {
        return [unknown enum variant];
      }
    } else {
      if (this.storage.<field48>(routeItem) <= 0) {
        return [unknown enum variant];
      }
    }
    return [unknown enum variant];
  }

  function allowAccess(_: st.Player): Bool {
    if (this.configFlags && 1 << 12 != 0) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      if (null != null) {
        // get_owner@17122
      }
      if (null != null) {
      }
      var jc = if (null != null) {
        null.nameRef.corpo;
      } else {
        null;
      };
      if (jc != null) {
        // isMember@6725
        if (jc.isMember(player)) {
          return true;
        }
      }
    }
    // allowAccess@5711
    return this.allowAccess(player);
  }

  function getCLID(): Int {
    return ent.b.$Warehouse.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@26336
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Warehouse.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (this.storage != null) {
      this.storage.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
    if (this.storage != null) {
      if (this.storage.__mark && -2147483648 != 0) {
        // set_storage@26329
      } else {
        this.storage.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@26337
    doUnserialize(__ctx, this);
  }

  function __net_mark_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.storage = v;
    return v;
  }

  function get_networkPropStorage(): Int {
    return 12;
  }

  function networkSetBitCond(_: Int) {
    if (b == 12) {
      // networkSetBit@5031
      this.networkSetBit(12);
    } else {
      // networkSetBitCond@5789
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      if (this.storage == null) {
      } else {
        if (this.storage. == null) {
          this.storage. = this.storage;
        }
      }
      ctx.input(this.storage);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // set_storage@26329
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 4096;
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
    if (12 > id) {
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 12) {
      return "storage";
    }
    return null;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

