// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.SpaceBaseSharedData extends st.State {
  var pathways: hxbit.ArrayProxyData;
  static var __clid: Int;

  static function __constructor__(parent: st.SpaceBaseSharedData, _: ent.SpaceBase) {
    // __constructor__@5334
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == st.$SpaceBaseSharedData) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.SpaceBaseSharedData) {
    if (__this.pathways == null) {
    }
    if (__this.pathways.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.pathways.array.length + 1);
      while (__this.pathways.array.length > 0) {
        if (__this.pathways.array.length <= 0) {
        }
        0++;
        if (__this.pathways.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.pathways.array.array[0].holder != null) {
        }
        if (__this.pathways.array.array[0].system != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 || 2 + 1);
        // addBool@5126
        __ctx.addBool(__this.pathways.array.array[0].available);
        if (0 || 1 || 2 && 1 != 0) {
          if (__this.pathways.array.array[0].holder == null) {
          }
          if (__this.pathways.array.array[0].holder. == null) {
            __this.pathways.array.array[0].holder. = __this.pathways.array.array[0].holder;
          }
          __ctx.input(__this.pathways.array.array[0].holder);
        }
        if (0 || 1 || 2 && 2 != 0) {
          if (__this.pathways.array.array[0].system == null) {
          }
          if (__this.pathways.array.array[0].system. == null) {
            __this.pathways.array.array[0].system. = __this.pathways.array.array[0].system;
          }
          __ctx.input(__this.pathways.array.array[0].system);
        }
        // addFloat@5124
        __ctx.addFloat(__this.pathways.array.array[0].x);
        // addFloat@5124
        __ctx.addFloat(__this.pathways.array.array[0].y);
        // addFloat@5124
        __ctx.addFloat(__this.pathways.array.array[0].z);
      }
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.SpaceBaseSharedData) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        reg13++;
        __ctx.inPos = reg13;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        if (__ctx.getInt() && 1 != 0) {
        }
        if (__ctx.getInt() && 2 != 0) {
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(false, __ctx.usedStructs(ent.b.$PathwayHolder, ent.b.$PathwayHolder.__clid), __ctx.usedStructs(ent.$System, ent.$System.__clid), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
          }
          e0 = new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_pathways@17404
  }

  function hasTransaction(): Bool {
    return true;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    return this.parentState.(op, propId, client);
  }

  function get_spaceBase(): ent.SpaceBase {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    return null;
  }

  function addPathwayHolder(_: ent.b.PathwayHolder) {
    // checkPathwayHolder@17391
    if (!this.checkPathwayHolder(h)) {
      return;
    }
    // closure capture
    <construct0>().0 = h;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41828
    // transaction@5082
    this.transaction((_: other) -> {
      // getPathwayIndexFromHolder@17392
      var i = reg0.1.getPathwayIndexFromHolder(reg0.0);
      if (i != -1) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Holder already registered");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Holder already registered", false, new dynobj@10325(), null, null);
        return;
      }
      if (new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(false, reg0.0, null, 0, 0, 0) != null) {
        if (reg0.1.pathways == null) {
        } else {
          if (reg0.1.pathways. == null) {
          }
        }
      }
      // push@64
      if (reg0.1.pathways.obj != null) {
      }
    }, null);
  }

  function removePathwayHolder(onDone: ent.b.PathwayHolder, _: Function) {
    // checkPathwayHolder@17391
    if (!this.checkPathwayHolder(h)) {
      return;
    }
    // closure capture
    <construct0>().0 = h;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41829
    // transaction@5082
    this.transaction((_: other) -> {
      // getPathwayIndexFromHolder@17392
      var i = reg0.1.getPathwayIndexFromHolder(reg0.0);
      if (i == -1) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Unregistered holder");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Unregistered holder", false, new dynobj@10325(), null, null);
        return;
      }
      if (reg0.1.pathways.array.length <= reg0.1.pathways.array.length - 1) {
      }
      if (reg0.1.pathways.array.length <= i) {
      }
      if (reg0.1.pathways.array.array[i] != null) {
        // unbindHost@36116
        reg0.1.pathways.array.array[i].unbindHost();
      }
      if (reg0.1.pathways.array.array[reg0.1.pathways.array.length - 1] != null) {
        if (reg0.1.pathways == null) {
        } else {
          if (reg0.1.pathways. == null) {
            reg0.1.pathways. = reg0.1.pathways;
          }
        }
        // bindHost@36115
        reg0.1.pathways.array.array[reg0.1.pathways.array.length - 1].bindHost(reg0.1.pathways, 0);
      }
      if (reg0.1.pathways.array.length <= i) {
        // __expand@84
        reg0.1.pathways.array.__expand(i);
      }
      reg0.1.pathways.array.array[i] = reg0.1.pathways.array.array[reg0.1.pathways.array.length - 1];
      if (reg0.1.pathways.obj != null) {
      }
      if (reg0.1.pathways.obj != null) {
      }
      // pop@63
      if (reg0.1.pathways.array.pop() != null) {
        // unbindHost@36116
        reg0.1.pathways.array.pop().unbindHost();
      }
    }, onDone);
  }

  function getPathwayStatus(_: ent.b.PathwayHolder): other {
    // getPathwayIndexFromHolder@17392
    var i = this.getPathwayIndexFromHolder(h);
    if (i == -1) {
      return [unknown enum variant];
    }
    if (this.pathways.array.length <= i) {
    }
    if (this.pathways.array.array[i].system == null) {
      return [unknown enum variant];
    }
    if (this.pathways.array.length <= i) {
    }
    if (this.pathways.array.array[i].available) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function setPathwayHolderAvailable(b: ent.b.PathwayHolder, _: Bool) {
    // checkPathwayHolder@17391
    if (!this.checkPathwayHolder(h)) {
      return;
    }
    // closure capture
    <construct0>().0 = h;
    // closure capture
    <construct0>().1 = b;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41830
    // transaction@5082
    this.transaction((_: other) -> {
      // getPathwayIndexFromHolder@17392
      var pi = reg0.2.getPathwayIndexFromHolder(reg0.0);
      if (pi == -1) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Unregistered holder");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Unregistered holder", false, new dynobj@10325(), null, null);
        return;
      }
      var p = if (reg0.2.pathways.array.length <= pi) {
        null;
      } else {
        reg0.2.pathways.array.array[pi];
      };
      if (p.available == reg0.1) {
        return;
      }
      if (p.available != reg0.1) {
        if (p.obj != null) {
        }
      }
      p.available = reg0.1;
    }, null);
  }

  function playerDeployPathwayExit__impl(posOrient: ent.b.PathwayHolder, __return: other, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var success = <none>(alloc_array([missing expr], 1));
    // get@532
    var skill = $Data.skill.byId.get("DeployPathwayExit");
    // getCompatibleAttachments@20587
    var possibleAttachments = getCompatibleAttachments(skill, player);
    // closure capture
    <construct0>().0 = h;
    // closure capture
    <construct0>().1 = posOrient;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = player;
    // closure capture
    <construct0>().4 = possibleAttachments;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@41831
    // closure capture
    <construct0>().0 = player;
    // closure capture
    <construct0>().1 = success;
    // closure : <none>@41832
    // transaction@5082
    this.transaction((_: other) -> {
      // getPathwayIndexFromHolder@17392
      var pi = reg0.5.getPathwayIndexFromHolder(reg0.0);
      if (pi == -1) {
        reg0.2(false);
        return;
      }
      var p = if (reg0.5.pathways.array.length <= pi) {
        null;
      } else {
        reg0.5.pathways.array.array[pi];
      };
      if (!p.available) {
        reg0.2(false);
        return;
      }
      var ship = reg0.3.currentShip;
      if (ship == null) {
        reg0.2(false);
        return;
      }
      if (reg0.4.length > 0) {
        var ammoKind = if (reg0.4.length <= 0) {
          null;
        } else {
          reg0.4.array[0];
        };
        // hasAmmo@11291
        if (!reg0.3.storage.hasAmmo(ammoKind, 1)) {
          reg0.2(false);
          return;
        }
        if (ammoKind == null) {
        } else {
          // getCache@17608
        }
        // consume@7145
        reg0.3.storage.consume(getCache(ammoKind), 1);
      }
      if (ship.cinematicSystem != null) {
      }
      if (p.obj != null) {
      }
      p.system = ship.currentSystem;
      if (p.x != reg0.1.x) {
        if (p.obj != null) {
        }
      }
      p.x = reg0.1.x;
      if (p.y != reg0.1.y) {
        if (p.obj != null) {
        }
      }
      p.y = reg0.1.y;
      if (p.z != reg0.1.z) {
        if (p.obj != null) {
        }
      }
      p.z = reg0.1.z;
      reg0.2(true);
    }, (_: other) -> {
      if (reg0.1.length <= 0) {
      }
      if (reg0.1.array[0]) {
        if (reg0.0.currentShip != null) {
        }
        if (reg0.0.persona.cinematicSystem != null) {
        }
        // rpcSyncClientPathways@5589
        reg0.0.persona.currentSystem.rpcSyncClientPathways();
      }
    });
  }

  function removePathwayExit__impl(__return: ent.b.PathwayHolder, _: Function) {
    // closure capture
    <construct0>().0 = h;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41833
    // transaction@5082
    this.transaction((_: other) -> {
      // getPathwayIndexFromHolder@17392
      var pi = reg0.2.getPathwayIndexFromHolder(reg0.0);
      if (pi == -1) {
        reg0.1(false);
        return;
      }
      var p = if (reg0.2.pathways.array.length <= pi) {
        null;
      } else {
        reg0.2.pathways.array.array[pi];
      };
      if (p.obj != null) {
      }
      p.system = null;
      reg0.1(true);
    }, null);
  }

  function checkPathwayHolder(_: ent.b.PathwayHolder): Bool {
    // check@14
    if (ent.$SpaceBase.check(h.parentState)) {
    }
    // get_spaceBase@17384
    if (null != this.get_spaceBase()) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid base");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Invalid base", false, new dynobj@10325(), null, null);
      return false;
    }
    // isCurrentServer@5430
    if (!h.isCurrentServer()) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Only base of current server can modify pathway list");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Only base of current server can modify pathway list", false, new dynobj@10325(), null, null);
      return false;
    }
    return true;
  }

  function getPathwayIndexFromHolder(_: ent.b.PathwayHolder): Int {
    if (this.pathways == null) {
    }
    while (this.pathways.array.length > 0) {
      if (this.pathways.array.length <= 0) {
        var p = null;
      }
      p = this.pathways.array.array[0];
      var i = 0;
      i++;
      if (p.holder == h) {
        return i;
      }
    }
    return -1;
  }

  function getPathwayFromHolder(_: ent.b.PathwayHolder): other {
    // getPathwayIndexFromHolder@17392
    var i = this.getPathwayIndexFromHolder(h);
    if (i == -1) {
      return null;
    }
    if (this.pathways.array.length <= i) {
    }
    return this.pathways.array.array[i];
  }

  function getDeployedPathways(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    if (this.pathways == null) {
    }
    while (this.pathways.array.length > 0) {
      reg9++;
      if (this.pathways.array.length <= 0) {
        var p = null;
      }
      p = this.pathways.array.array[0];
      if (p.system != null) {
        // push@64
      }
    }
    return arr;
  }

  function getFreePathwayHolders(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var holders = <none>(alloc_array([missing expr], 0));
    if (this.pathways == null) {
    }
    while (this.pathways.array.length > 0) {
      reg9++;
      if (this.pathways.array.length <= 0) {
        var pw = null;
      }
      pw = this.pathways.array.array[0];
      if (pw.available) {
        if (pw.system == null) {
          // push@64
        }
      }
    }
    return holders;
  }

  function getCLID(): Int {
    return st.$SpaceBaseSharedData.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@17416
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = {name: "available", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[1] = {name: "holder", opt: false, type: PSerializable("ent.b.PathwayHolder")};
    alloc_array([missing expr], 6)[2] = {name: "system", opt: false, type: PSerializable("ent.System")};
    alloc_array([missing expr], 6)[3] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[4] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[5] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$SpaceBaseSharedData.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.pathways != null) {
      if (this.pathways == null) {
      }
      while (this.pathways.array.length > 0) {
        reg5++;
        if (this.pathways.array.length <= 0) {
          var __val = null;
        }
        __val = this.pathways.array.array[0];
        if (__val != null) {
          if (__val.holder != null) {
            // markReferences@5816
            __val.holder.markReferences(mark, from);
          }
          if (__val.system != null) {
            // markReferences@5561
            __val.system.markReferences(mark, from);
          }
        }
      }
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
    var __arr = this.pathways;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          if (__val.holder != null) {
            if (__val.holder.__mark && -2147483648 != 0) {
              if (__val.obj != null) {
              }
              __val.holder = null;
            }
            // clearReferences@5817
            __val.holder.clearReferences(mark);
          }
          if (__val.system != null) {
            if (__val.system.__mark && -2147483648 != 0) {
              if (__val.obj != null) {
              }
              __val.system = null;
            }
            // clearReferences@5562
            __val.system.clearReferences(mark);
          }
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@36115
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_pathways@17404
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@17417
    doUnserialize(__ctx, this);
  }

  function __net_mark_pathways(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.pathways != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 1;
      }
    }
    return v;
  }

  function set_pathways(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.pathways != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 1;
      }
    }
    this.pathways = v;
    return v;
  }

  function get_networkPropPathways(): Int {
    return 1;
  }

  function networkSetBitCond(_: Int) {
    if (b == 1) {
      // networkSetBit@5031
      this.networkSetBit(1);
    } else {
      // networkSetBitCond@5046
      this.networkSetBitCond(b);
    }
  }

  function playerDeployPathwayExit(posOrient: ent.b.PathwayHolder, onResult: other, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17383
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@17415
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
      // closure : <none>@41834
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>)) {
          continue;
        }
        if (h == null) {
        }
        if (h. == null) {
          h. = h;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(h);
        if (posOrient == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.qw);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.qx);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.qy);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.qz);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(posOrient.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41835
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // playerDeployPathwayExit__impl@17389
    this.playerDeployPathwayExit__impl(h, posOrient, onResult.array[0]);
  }

  function removePathwayExit(onResult: ent.b.PathwayHolder, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17383
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17415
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
      // closure : <none>@41836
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>)) {
          continue;
        }
        if (h == null) {
        }
        if (h. == null) {
          h. = h;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(h);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41837
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // removePathwayExit__impl@17390
    this.removePathwayExit__impl(h, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.pathways == null) {
      }
      if (this.pathways.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.pathways.array.length + 1);
        while (this.pathways.array.length > 0) {
          if (this.pathways.array.length <= 0) {
          }
          0++;
          if (this.pathways.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          if (this.pathways.array.array[0].holder != null) {
          }
          if (this.pathways.array.array[0].system != null) {
          }
          // addInt@5121
          ctx.addInt(0 || 1 || 2 + 1);
          // addBool@5126
          ctx.addBool(this.pathways.array.array[0].available);
          if (0 || 1 || 2 && 1 != 0) {
            if (this.pathways.array.array[0].holder == null) {
            }
            if (this.pathways.array.array[0].holder. == null) {
              this.pathways.array.array[0].holder. = this.pathways.array.array[0].holder;
            }
            ctx.input(this.pathways.array.array[0].holder);
          }
          if (0 || 1 || 2 && 2 != 0) {
            if (this.pathways.array.array[0].system == null) {
            }
            if (this.pathways.array.array[0].system. == null) {
              this.pathways.array.array[0].system. = this.pathways.array.array[0].system;
            }
            ctx.input(this.pathways.array.array[0].system);
          }
          // addFloat@5124
          ctx.addFloat(this.pathways.array.array[0].x);
          // addFloat@5124
          ctx.addFloat(this.pathways.array.array[0].y);
          // addFloat@5124
          ctx.addFloat(this.pathways.array.array[0].z);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg11++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            var e0 = null;
          }
          ctx.getInt()--;
          reg14++;
          ctx.inPos = reg14;
          // get@351
          if (ctx.input.get(ctx.inPos) != 0) {
          }
          if (ctx.getInt() && 1 != 0) {
          }
          if (ctx.getInt() && 2 != 0) {
          }
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          e0 = new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(false, ctx.usedStructs(ent.b.$PathwayHolder, ent.b.$PathwayHolder.__clid), ctx.usedStructs(ent.$System, ent.$System.__clid), ctx.input.getFloat(ctx.inPos), ctx.input.getFloat(ctx.inPos), ctx.input.getFloat(ctx.inPos));
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            }
            e0 = new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_pathways@17404
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 2;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@36115
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_pathways@17404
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
        var h = null;
        var posOrient = null;
        var __v = null;
        // getRef@5162
        h = __ctx.getRef(ent.b.$PathwayHolder, ent.b.$PathwayHolder.__clid);
        // getInt@5133
        var fbits = __ctx.getInt();
        var v0 = if (fbits == 0) {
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
            // networkAllow@17383
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        var __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41838
        var onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // playerDeployPathwayExit__impl@17389
        this.playerDeployPathwayExit__impl(h, v0, onResult);
      case 2:
        h = null;
        __v = null;
        // getRef@5162
        h = __ctx.getRef(ent.b.$PathwayHolder, ent.b.$PathwayHolder.__clid);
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
            // networkAllow@17383
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41839
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // removePathwayExit__impl@17390
        this.removePathwayExit__impl(h, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.b.PathwayHolder");
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PObj(<none>(alloc_array([missing expr], 7)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.b.PathwayHolder");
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
        return "pathways";
        return "playerDeployPathwayExit";
        return "removePathwayExit";
    }
  }
}

class st.$SpaceBaseSharedData extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: ent.SpaceBase) {
    // __constructor__@5334
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == st.$SpaceBaseSharedData) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.SpaceBaseSharedData) {
    if (__this.pathways == null) {
    }
    if (__this.pathways.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.pathways.array.length + 1);
      while (__this.pathways.array.length > 0) {
        if (__this.pathways.array.length <= 0) {
        }
        0++;
        if (__this.pathways.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.pathways.array.array[0].holder != null) {
        }
        if (__this.pathways.array.array[0].system != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 || 2 + 1);
        // addBool@5126
        __ctx.addBool(__this.pathways.array.array[0].available);
        if (0 || 1 || 2 && 1 != 0) {
          if (__this.pathways.array.array[0].holder == null) {
          }
          if (__this.pathways.array.array[0].holder. == null) {
            __this.pathways.array.array[0].holder. = __this.pathways.array.array[0].holder;
          }
          __ctx.input(__this.pathways.array.array[0].holder);
        }
        if (0 || 1 || 2 && 2 != 0) {
          if (__this.pathways.array.array[0].system == null) {
          }
          if (__this.pathways.array.array[0].system. == null) {
            __this.pathways.array.array[0].system. = __this.pathways.array.array[0].system;
          }
          __ctx.input(__this.pathways.array.array[0].system);
        }
        // addFloat@5124
        __ctx.addFloat(__this.pathways.array.array[0].x);
        // addFloat@5124
        __ctx.addFloat(__this.pathways.array.array[0].y);
        // addFloat@5124
        __ctx.addFloat(__this.pathways.array.array[0].z);
      }
    }
  }

  dynamic function doUnserialize(__this: st.SpaceBaseSharedData) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        reg13++;
        __ctx.inPos = reg13;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        if (__ctx.getInt() && 1 != 0) {
        }
        if (__ctx.getInt() && 2 != 0) {
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(false, __ctx.usedStructs(ent.b.$PathwayHolder, ent.b.$PathwayHolder.__clid), __ctx.usedStructs(ent.$System, ent.$System.__clid), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
          }
          e0 = new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_pathways@17404
  }
}

static function <none>(_: other) {
  // getPathwayIndexFromHolder@17392
  var i = reg0.1.getPathwayIndexFromHolder(reg0.0);
  if (i != -1) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Holder already registered");
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Holder already registered", false, new dynobj@10325(), null, null);
    return;
  }
  if (new hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259@30358(false, reg0.0, null, 0, 0, 0) != null) {
    if (reg0.1.pathways == null) {
    } else {
      if (reg0.1.pathways. == null) {
      }
    }
  }
  // push@64
  if (reg0.1.pathways.obj != null) {
  }
}

static function <none>(_: other) {
  // getPathwayIndexFromHolder@17392
  var i = reg0.1.getPathwayIndexFromHolder(reg0.0);
  if (i == -1) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Unregistered holder");
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Unregistered holder", false, new dynobj@10325(), null, null);
    return;
  }
  if (reg0.1.pathways.array.length <= reg0.1.pathways.array.length - 1) {
  }
  if (reg0.1.pathways.array.length <= i) {
  }
  if (reg0.1.pathways.array.array[i] != null) {
    // unbindHost@36116
    reg0.1.pathways.array.array[i].unbindHost();
  }
  if (reg0.1.pathways.array.array[reg0.1.pathways.array.length - 1] != null) {
    if (reg0.1.pathways == null) {
    } else {
      if (reg0.1.pathways. == null) {
        reg0.1.pathways. = reg0.1.pathways;
      }
    }
    // bindHost@36115
    reg0.1.pathways.array.array[reg0.1.pathways.array.length - 1].bindHost(reg0.1.pathways, 0);
  }
  if (reg0.1.pathways.array.length <= i) {
    // __expand@84
    reg0.1.pathways.array.__expand(i);
  }
  reg0.1.pathways.array.array[i] = reg0.1.pathways.array.array[reg0.1.pathways.array.length - 1];
  if (reg0.1.pathways.obj != null) {
  }
  if (reg0.1.pathways.obj != null) {
  }
  // pop@63
  if (reg0.1.pathways.array.pop() != null) {
    // unbindHost@36116
    reg0.1.pathways.array.pop().unbindHost();
  }
}

static function <none>(_: other) {
  // getPathwayIndexFromHolder@17392
  var pi = reg0.2.getPathwayIndexFromHolder(reg0.0);
  if (pi == -1) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Unregistered holder");
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Unregistered holder", false, new dynobj@10325(), null, null);
    return;
  }
  var p = if (reg0.2.pathways.array.length <= pi) {
    null;
  } else {
    reg0.2.pathways.array.array[pi];
  };
  if (p.available == reg0.1) {
    return;
  }
  if (p.available != reg0.1) {
    if (p.obj != null) {
    }
  }
  p.available = reg0.1;
}

static function <none>(_: other) {
  // getPathwayIndexFromHolder@17392
  var pi = reg0.5.getPathwayIndexFromHolder(reg0.0);
  if (pi == -1) {
    reg0.2(false);
    return;
  }
  var p = if (reg0.5.pathways.array.length <= pi) {
    null;
  } else {
    reg0.5.pathways.array.array[pi];
  };
  if (!p.available) {
    reg0.2(false);
    return;
  }
  var ship = reg0.3.currentShip;
  if (ship == null) {
    reg0.2(false);
    return;
  }
  if (reg0.4.length > 0) {
    var ammoKind = if (reg0.4.length <= 0) {
      null;
    } else {
      reg0.4.array[0];
    };
    // hasAmmo@11291
    if (!reg0.3.storage.hasAmmo(ammoKind, 1)) {
      reg0.2(false);
      return;
    }
    if (ammoKind == null) {
    } else {
      // getCache@17608
    }
    // consume@7145
    reg0.3.storage.consume(getCache(ammoKind), 1);
  }
  if (ship.cinematicSystem != null) {
  }
  if (p.obj != null) {
  }
  p.system = ship.currentSystem;
  if (p.x != reg0.1.x) {
    if (p.obj != null) {
    }
  }
  p.x = reg0.1.x;
  if (p.y != reg0.1.y) {
    if (p.obj != null) {
    }
  }
  p.y = reg0.1.y;
  if (p.z != reg0.1.z) {
    if (p.obj != null) {
    }
  }
  p.z = reg0.1.z;
  reg0.2(true);
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
  }
  if (reg0.1.array[0]) {
    if (reg0.0.currentShip != null) {
    }
    if (reg0.0.persona.cinematicSystem != null) {
    }
    // rpcSyncClientPathways@5589
    reg0.0.persona.currentSystem.rpcSyncClientPathways();
  }
}

static function <none>(_: other) {
  // getPathwayIndexFromHolder@17392
  var pi = reg0.2.getPathwayIndexFromHolder(reg0.0);
  if (pi == -1) {
    reg0.1(false);
    return;
  }
  var p = if (reg0.2.pathways.array.length <= pi) {
    null;
  } else {
    reg0.2.pathways.array.array[pi];
  };
  if (p.obj != null) {
  }
  p.system = null;
  reg0.1(true);
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

