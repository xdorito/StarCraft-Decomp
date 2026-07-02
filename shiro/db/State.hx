// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$State extends hl.Class {
  var __clid: Int;

  dynamic function transactions(call: Function, onDone: Function) {
    var needTrans = false;
    while (states.length > 0) {
      if (states.length <= 0) {
        var s = null;
      }
      s = states.array[0];
      0++;
      if (s.databaseFlags && 4 != 0) {
        if (s.databaseFlags && 8 == 0) {
          if (s.databaseFlags && 128 == 0) {
            needTrans = true;
            break;
          }
        }
      }
    }
    if (!needTrans) {
      while (states.length > 0) {
        if (states.length <= 0) {
          s = null;
        }
        s = states.array[0];
        0++;
        if (s.databaseFlags && 128 != 0) {
          s.databaseFlags = s.databaseFlags || 8;
        }
      }
      call();
      while (states.length > 0) {
        if (states.length <= 0) {
          s = null;
        }
        s = states.array[0];
        0++;
        if (s.databaseFlags && 128 != 0) {
          s.databaseFlags = s.databaseFlags && -9;
        }
      }
      if (onDone != null) {
        onDone();
      }
      return;
    }
    // startTransaction@13000
    get_current().db.startTransaction(states, call, onDone);
  }

  dynamic function doUnserialize(__this: shiro.db.State) {
    if (!__ctx.forSave) {
      // set_parentState@5027
    }
  }

  dynamic function doSerialize(__this: shiro.db.State) {
    if (!__ctx.forSave) {
      if (__this.parentState == null) {
      } else {
        if (__this.parentState. == null) {
          __this.parentState. = __this.parentState;
        }
      }
      __ctx.input(__this.parentState);
    }
  }

  dynamic function __constructor__() {
    // __constructor__@5020
    __constructor__(this);
    this.__uid = this.genUID();
  }
}

class shiro.db.State extends shiro.db._State.State0 {
  var parentState: shiro.db.State;
  var databaseObject: shiro.db.DataObject;
  var databaseKey: haxe.io.Bytes;
  var databaseFlags: Int;
  static var __clid: Int;

  static function transactions(states: hl.types.ArrayObj, call: Function, onDone: Function) {
    var needTrans = false;
    while (states.length > 0) {
      if (states.length <= 0) {
        var s = null;
      }
      s = states.array[0];
      0++;
      if (s.databaseFlags && 4 != 0) {
        if (s.databaseFlags && 8 == 0) {
          if (s.databaseFlags && 128 == 0) {
            needTrans = true;
            break;
          }
        }
      }
    }
    if (!needTrans) {
      while (states.length > 0) {
        if (states.length <= 0) {
          s = null;
        }
        s = states.array[0];
        0++;
        if (s.databaseFlags && 128 != 0) {
          s.databaseFlags = s.databaseFlags || 8;
        }
      }
      call();
      while (states.length > 0) {
        if (states.length <= 0) {
          s = null;
        }
        s = states.array[0];
        0++;
        if (s.databaseFlags && 128 != 0) {
          s.databaseFlags = s.databaseFlags && -9;
        }
      }
      if (onDone != null) {
        onDone();
      }
      return;
    }
    // startTransaction@13000
    get_current().db.startTransaction(states, call, onDone);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: shiro.db.State) {
    if (!__ctx.forSave) {
      // set_parentState@5027
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: shiro.db.State) {
    if (!__ctx.forSave) {
      if (__this.parentState == null) {
      } else {
        if (__this.parentState. == null) {
          __this.parentState. = __this.parentState;
        }
      }
      __ctx.input(__this.parentState);
    }
  }

  static function __constructor__(_: shiro.db.State) {
    // __constructor__@5020
    __constructor__(this);
    this.__uid = this.genUID();
  }

  function get_isReplicated(): Bool {
    if (this.databaseFlags && 2 == 0) {
    }
    return false;
  }

  function get_isPersistent(): Bool {
    if (this.databaseFlags && 1 == 0) {
    }
    return false;
  }

  function set_isReplicated(_: Bool): Bool {
    if (b) {
      this.databaseFlags = this.databaseFlags && -3;
    } else {
      this.databaseFlags = this.databaseFlags || 2;
    }
    return b;
  }

  function set_isPersistent(_: Bool): Bool {
    if (b) {
      this.databaseFlags = this.databaseFlags && -2;
    } else {
      this.databaseFlags = this.databaseFlags || 1;
    }
    return b;
  }

  function genUID(): other {
    throw null
  }

  function set_databaseKey(_: haxe.io.Bytes): haxe.io.Bytes {
    this.databaseKey = v;
    this.databaseFlags = this.databaseFlags || 512;
    return v;
  }

  function set_parentState(_: shiro.db.State): shiro.db.State {
    if (v == this.parentState) {
      return v;
    }
    if (v == this) {
      // thrown@23
      throw thrown("assert")
    }
    if (this.parentState != v) {
      // networkSetBit@5031
      this.networkSetBit(0);
    }
    this.parentState = v;
    if (this.databaseObject != null) {
      // updateParent@12988
      this.__host.db.updateParent(this);
    }
    return v;
  }

  function resetCurrentServer(_: other) {
    marked = if (marked == null) {
      false;
    } else {
      marked;
    };
    if (marked) {
      this.databaseFlags = this.databaseFlags || 1024;
    } else {
      this.databaseFlags = this.databaseFlags && -1025;
    }
  }

  function serverResetData() {}

  function checkWriteAccess() {
    if (this.__host != null) {
      if (!this.__host.syncingProperties) {
        if (this.databaseFlags && 1 == 0) {
          if (!this.__host.isAuth) {
            return;
          }
          if (this.databaseFlags && 4 != 0) {
            if (this.databaseFlags && 8 == 0) {
              if (this.databaseFlags && 128 == 0) {
                // thrown@23
                throw thrown("Can't modify a transaction object outside of transaction()")
              }
            }
          } else {
            var cur = if (this.databaseFlags && 1024 != 0) {
              true;
            } else {
              false;
            };
            if (cur) {
              return;
            }
            cur = this.isCurrentServer();
            if (cur) {
              this.databaseFlags = this.databaseFlags || 1024;
            } else {
              // thrown@23
              throw thrown("Can't modify an object which is not owned by current server")
            }
          }
        }
      }
    }
  }

  function networkSetBit(_: Int) {
    // checkWriteAccess@5030
    this.checkWriteAccess();
    // networkSetBit@4998
    this.networkSetBit(bit);
  }

  function setDataModified() {
    if (this.__host != null) {
    }
    if (!this.__host.isAuth) {
      return;
    }
    // checkWriteAccess@5030
    this.checkWriteAccess();
    // markModified@12955
    this.__host.db.markModified(this);
  }

  function getSearchClass(): hl.Class {
    // getClass@15771
    return getClass(this);
  }

  function isCurrentServer(): Bool {
    if (this.parentState == null) {
      if (this.databaseFlags && 1024 != 0) {
      }
      return false;
    }
    return this.parentState.<field22>();
  }

  function broadcastSync() {
    if (this.__host == null) {
      return;
    }
    if (!this.isCurrentServer()) {
      // thrown@23
      throw thrown("Can't broadcast an object which is not owned by current server")
    }
    this.databaseFlags = this.databaseFlags || 8192;
  }

  function transaction(onDone: Function, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    // transactions@5052
    transactions(<none>(alloc_array([missing expr], 1)), call, onDone);
  }

  function immediateTransaction(_: Function) {
    if (this.databaseFlags && 4 != 0) {
    }
    if (this.databaseFlags && 8 != 0) {
      call();
      return;
    }
    if (this.databaseFlags && 128 != 0) {
      this.databaseFlags = this.databaseFlags || 8;
      call();
      this.databaseFlags = this.databaseFlags && -9;
      return;
    }
    // immediateTransaction@13001
    this.__host.db.immediateTransaction(this, call);
  }

  function getCLID(): Int {
    return shiro.db.$State.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@4992
    this.serialize(__ctx);
    // doSerialize@5053
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@4993
    var schema = this.getSerializeSchema(true);
    if (!true) {
      // push@64
      // push@64
    }
    // isClassFinal@5224
    schema.isFinal = isClassFinal(shiro.db.$State.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@4994
    this.markReferences(mark, from);
    if (this.parentState != null) {
      this.parentState.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@4995
    this.clearReferences(mark);
    if (this.parentState != null) {
      if (this.parentState.__mark && -2147483648 != 0) {
        // set_parentState@5027
      } else {
        this.parentState.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@4997
    this.unserialize(__ctx);
    // doUnserialize@5054
    doUnserialize(__ctx, this);
  }

  function __net_mark_parentState(_: shiro.db.State): shiro.db.State {
    if (this.parentState != v) {
      // networkSetBit@5031
      this.networkSetBit(0);
    }
    return v;
  }

  function get_networkPropParentState(): Int {
    return 0;
  }

  function networkSetBitCond(_: Int) {
    if (b == 0) {
      // networkSetBit@5031
      this.networkSetBit(0);
    } else {
      // networkSetBitCond@5009
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5010
    this.networkFlush(ctx);
    if (b1 && 1 != 0) {
      if (this.parentState == null) {
      } else {
        if (this.parentState. == null) {
          this.parentState. = this.parentState;
        }
      }
      ctx.input(this.parentState);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5011
    this.networkSync(ctx);
    if (this.__bits1 && 1 != 0) {
      this.__host.isSyncingProperty = 0;
      // set_parentState@5027
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5012
    var mask = this.getVisibilityMask(groups) || 1;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 1 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@5013
    mask = mask || this.getNoSaveMask();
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
    if (0 > id) {
      // networkGetName@5017
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 0) {
      return "parentState";
    }
    return null;
  }
}

