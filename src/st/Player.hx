// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class st.Player>

class st.PlayerName extends st.State {
  var name: <none>;
  var corpo: st.Corpo;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.PlayerName) {
    // getString@5142
    // set_name@11590
    // set_corpo@11593
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.PlayerName) {
    // addString@5139
    __ctx.addString(__this.name);
    if (__this.corpo == null) {
    } else {
      if (__this.corpo. == null) {
        __this.corpo. = __this.corpo;
      }
    }
    __ctx.input(__this.corpo);
  }

  static function getKey(name: <none>): haxe.io.Bytes {
    // toString@10
    // toLowerCase@1
    // ofString@368
    return ofString(name.toString().toLowerCase(), null);
  }

  static function __constructor__(p: st.PlayerName, name: shiro.db.State, _: <none>) {
    // setName@11582
    this.setName(name);
    // __constructor__@5334
    __constructor__(this, p);
    // getClass@15771
    if (getClass(this) == st.$PlayerName) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function hasTransaction(): Bool {
    return true;
  }

  function setName(_: <none>) {
    // set_name@11590
    // getKey@11600
    // set_databaseKey@5026
  }

  function getCLID(): Int {
    return st.$PlayerName.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11601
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$PlayerName.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.corpo != null) {
      // markReferences@6775
      this.corpo.markReferences(mark, from);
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
    if (this.corpo != null) {
      if (this.corpo.__mark && -2147483648 != 0) {
        // set_corpo@11593
      } else {
        // clearReferences@6776
        this.corpo.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11602
    doUnserialize(__ctx, this);
  }

  function __net_mark_name(_: <none>): <none> {
    if (this.name != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_name(_: <none>): <none> {
    if (this.name != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.name = v;
    return v;
  }

  function get_networkPropName(): Int {
    return 1;
  }

  function __net_mark_corpo(_: st.Corpo): st.Corpo {
    if (this.corpo != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_corpo(_: st.Corpo): st.Corpo {
    if (this.corpo != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.corpo = v;
    return v;
  }

  function get_networkPropCorpo(): Int {
    return 2;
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
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addString@5139
      ctx.addString(this.name);
    }
    if (b1 && 4 != 0) {
      if (this.corpo == null) {
      } else {
        if (this.corpo. == null) {
          this.corpo. = this.corpo;
        }
      }
      ctx.input(this.corpo);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getString@5142
      // set_name@11590
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // set_corpo@11593
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 6;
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
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "name";
        return "corpo";
    }
  }
}

class st.PlayerStorage extends st.Storage {
  var player: st.Player;
  static var __clid: Int;

  static function __constructor__(parent: st.PlayerStorage, _: other) {
    // __constructor__@7191
    __constructor__(this, [unknown enum variant], parent);
    // getClass@15771
    if (getClass(this) == st.$PlayerStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function init() {
    // init@5065
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // onStorageUpdated@6970
      this.player.onStorageUpdated();
    }
  }

  function tryDiscover(_: st.ItemBase) {
    // isInEncyclopedia@6664
    if (it.isInEncyclopedia()) {
      // getKind@6667
      // discoverItem@11365
      this.player.progress.discoverItem(it.getKind(), null);
    }
    // check@14
    var bp = if (st.$ItemBlueprint.check(it)) {
      it;
    } else {
      null;
    };
    if (bp != null) {
      // discoverBlueprint@11366
      this.player.progress.discoverBlueprint(bp, null);
    }
  }

  function initData() {
    // initData@5064
    this.initData();
    // check@14
    if (st.$Player.check(this.parentState)) {
    }
    this.player = null;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // closure : tryDiscover@11287
      this.onItemStored = this.tryDiscover;
    }
  }

  function getCapacities(): other {
    // getCapacities@7136
    var cap = this.getCapacities();
    if (this.player.lastShip != null) {
    }
    var scap = if (null != null) {
      null.<field46>();
    } else {
      null;
    };
    if (scap == null) {
    }
    cap.max = scap.max;
    return cap;
  }

  function storableCount(_: st.ItemBase): Int {
    return 2147483647;
  }

  function hasAmmo(amount: <none>, _: Int): Bool {
    // hasCheat@6951
    if (this.player.hasCheat([unknown enum variant])) {
      return true;
    }
    if (ammo == null) {
      return false;
    }
    if (this. == null) {
      this. = this;
    }
    if (ammo == null) {
    } else {
      // getCache@17608
    }
    // contains@27573
    return contains(this, getCache(ammo), amount);
  }

  function set_content(_: hl.types.ArrayObj): hl.types.ArrayObj {
    // set_content@7139
    var c = this.set_content(v);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.player != null) {
        // onStorageUpdated@6970
        this.player.onStorageUpdated();
      }
    }
    return c;
  }

  function getMissingItems(_: haxe.ds.StringMap): haxe.ds.StringMap {
    var missing = null;
    if (ammo == null) {
    } else {
      if (ammo. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(ammo).hasNext()) {
      var item = new haxe.iterators.MapKeyValueIterator@12961(ammo).next().key;
      var qty = new haxe.iterators.MapKeyValueIterator@12961(ammo).next().value;
      if (item == null) {
      }
      // getCache@17608
      // consumableCount@7141
      var stored = this.consumableCount(getCache(item));
      if (qty > stored) {
        if (missing == null) {
          missing = new haxe.ds.StringMap@137();
        }
        // set@533
        missing.set(item, qty - stored);
      }
    }
    return missing;
  }

  function getCLID(): Int {
    return st.$PlayerStorage.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@7167
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@7168
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@7169
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@7156
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class st.$PlayerStorage extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: other) {
    // __constructor__@7191
    __constructor__(this, [unknown enum variant], parent);
    // getClass@15771
    if (getClass(this) == st.$PlayerStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$PlayerName extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.PlayerName) {
    // getString@5142
    // set_name@11590
    // set_corpo@11593
  }

  dynamic function doSerialize(__this: st.PlayerName) {
    // addString@5139
    __ctx.addString(__this.name);
    if (__this.corpo == null) {
    } else {
      if (__this.corpo. == null) {
        __this.corpo. = __this.corpo;
      }
    }
    __ctx.input(__this.corpo);
  }

  dynamic function getKey(): haxe.io.Bytes {
    // toString@10
    // toLowerCase@1
    // ofString@368
    return ofString(name.toString().toLowerCase(), null);
  }

  dynamic function __constructor__(name: shiro.db.State, _: <none>) {
    // setName@11582
    this.setName(name);
    // __constructor__@5334
    __constructor__(this, p);
    // getClass@15771
    if (getClass(this) == st.$PlayerName) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$Player extends hl.Class {
  var analyticsUpdateDelay: Float;
  var __clid: Int;

  dynamic function getTransferUID(): <none> {
    // fromPlatform@16247
    var int = fromPlatform(Internal(66));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = int;
    alloc_array([missing expr], 2)[1] = uid;
    // <none>@334
    // fromPlatform@16247
    return fromPlatform(MultiID(<none>(alloc_array([missing expr], 2))));
  }

  dynamic function doUnserialize(__this: st.Player) {
    // getString@5142
    var v0 = __ctx.getString();
    // set_uid@7005
    // set_nameRef@7008
    // getInt@5133
    // set_level@7011
    if (__ctx.visibilityGroups && 8 != 0) {
      // set_currentShip@7014
    } else {
      // set_currentShip@7014
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      // set_persona@7017
    } else {
      // set_persona@7017
    }
    // set_selfCorpo@7020
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_progress@7023
    } else {
      // set_progress@7023
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_bytes@14396
        // allocI32@53
        while (__ctx.getInt() > 0) {
          reg26++;
          // getInt@5133
          var e0 = __ctx.getInt();
          if (allocI32(alloc_bytes(0), 0).length <= 0) {
            // __expand@332
            allocI32(alloc_bytes(0), 0).__expand(0);
          }
          allocI32(alloc_bytes(0), 0).bytes[0 << 2] = e0;
        }
      }
      if (allocI32(alloc_bytes(0), 0) == null) {
      }
      // set_pinnedMissions@7026
    } else {
      // set_pinnedMissions@7026
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_bytes@14396
        // allocGUID@59
        while (__ctx.getInt() > 0) {
          reg26++;
          // getInt64@362
          __ctx.inPos = __ctx.inPos + 8;
          e0 = __ctx.input.getInt64(__ctx.inPos);
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
            // __expand@128
            allocGUID(alloc_bytes(0), 0).__expand(0);
          }
          allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_pinnedItems@7029
    } else {
      // set_pinnedItems@7029
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_bytes@14396
        // allocI64@58
        while (__ctx.getInt() > 0) {
          reg26++;
          // getInt64@362
          e0 = __ctx.input.getInt64(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 8;
          if (allocI64(alloc_bytes(0), 0).length <= 0) {
            // __expand@162
            allocI64(alloc_bytes(0), 0).__expand(0);
          }
          allocI64(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocI64(alloc_bytes(0), 0) == null) {
      }
      // set_pinnedCorpoContracts@7032
    } else {
      // set_pinnedCorpoContracts@7032
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_lastPlayTime@7035
    } else {
      // set_lastPlayTime@7035
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_lastConnectionTime@7038
    } else {
      // set_lastConnectionTime@7038
    }
    reg10++;
    __ctx.inPos = reg10;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_connected@6919
    if (!__ctx.forSave) {
      reg10++;
      __ctx.inPos = reg10;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_isAdmin@7043
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_storage@7046
    } else {
      // set_storage@7046
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_lastShip@7049
    } else {
      // set_lastShip@7049
    }
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_shipTrail@7052
    if (__ctx.visibilityGroups && 2 != 0) {
      // getInt@5133
      var fbits = __ctx.getInt();
      if (fbits == 0) {
        // set_currentShipEditing@7055
      } else {
        fbits--;
        var ship_ = null;
        var explorationSkills_ = null;
        var equipmentStates_ = null;
        var data_ = null;
        var combatSkills_ = null;
        if (fbits && 1 != 0) {
          // getInt@5133
          if (__ctx.getInt() == 0) {
          } else {
            __ctx.getInt()--;
            // alloc_array@333
            // <none>@334
            while (__ctx.getInt() > 0) {
              reg27++;
              reg29++;
              __ctx.inPos = reg29;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
                var e1 = null;
              }
              __ctx.inPos--;
              __ctx.inPos = __ctx.inPos;
              // doUnserialize@10226
              e1 = doUnserialize(__ctx);
              if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                // __expand@84
                <none>(alloc_array([missing expr], 0)).__expand(0);
              }
              <none>(alloc_array([missing expr], 0)).array[0] = e1;
            }
          }
          combatSkills_ = if (<none>(alloc_array([missing expr], 0)) == null) {
            null;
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
                // bindHost@6884
                <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
              }
            }
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          };
        }
        if (fbits && 2 != 0) {
          reg23++;
          __ctx.inPos = reg23;
          // get@351
          data_ = if (__ctx.input.get(__ctx.inPos) == 0) {
            null;
          } else {
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10809
            doUnserialize(__ctx);
          };
        }
        if (fbits && 4 != 0) {
          // getInt@5133
          if (__ctx.getInt() == 0) {
          } else {
            while (__ctx.getInt() > 0) {
              __ctx.getInt()--;
              // getInt@5133
              var k1 = __ctx.getInt();
              reg28++;
              __ctx.inPos = reg28;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
                v1 = null;
              }
              __ctx.inPos--;
              __ctx.inPos = __ctx.inPos;
              // doUnserialize@6700
              v1 = doUnserialize(__ctx);
              // set@2579
              new haxe.ds.IntMap@344().set(k1, v1);
            }
          }
          equipmentStates_ = if (new haxe.ds.IntMap@344() == null) {
            null;
          } else {
            if (new haxe.ds.IntMap@344() == null) {
            } else {
              if (new haxe.ds.IntMap@344(). == null) {
              }
            }
            // iterator@9445
            while (new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().hasNext()) {
              if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) == null) {
              }
              if (new hxbit.MapData@937(new haxe.ds.IntMap@344()). == null) {
                new hxbit.MapData@937(new haxe.ds.IntMap@344()). = new hxbit.MapData@937(new haxe.ds.IntMap@344());
              }
              // bindHost@10497
              new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().next().bindHost(new hxbit.MapData@937(new haxe.ds.IntMap@344()), 0);
            }
            new hxbit.MapData@937(new haxe.ds.IntMap@344());
          };
        }
        if (fbits && 8 != 0) {
          // getInt@5133
          if (__ctx.getInt() == 0) {
          } else {
            __ctx.getInt()--;
            // alloc_array@333
            // <none>@334
            while (__ctx.getInt() > 0) {
              reg27++;
              reg29++;
              __ctx.inPos = reg29;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
                e1 = null;
              }
              __ctx.inPos--;
              __ctx.inPos = __ctx.inPos;
              // doUnserialize@10226
              e1 = doUnserialize(__ctx);
              if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                // __expand@84
                <none>(alloc_array([missing expr], 0)).__expand(0);
              }
              <none>(alloc_array([missing expr], 0)).array[0] = e1;
            }
          }
          explorationSkills_ = if (<none>(alloc_array([missing expr], 0)) == null) {
            null;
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
                // bindHost@6884
                <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
              }
            }
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          };
        }
        if (fbits && 16 != 0) {
          ship_ = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__ctx.visibilityGroups && 2 == 0) {
      } else {
        __ctx.visibilityGroups && 2--;
        while (__ctx.visibilityGroups && 2 > 0) {
          reg26++;
          e0 = __ctx.inPos;
          if (null.length <= 0) {
          }
          null.bytes[0 << 2] = e0;
        }
      }
      if (null == null) {
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__ctx.visibilityGroups && 2 == 0) {
      } else {
        __ctx.visibilityGroups && 2--;
        while (__ctx.visibilityGroups && 2 > 0) {
          reg26++;
          if (null.length <= 0) {
          }
          null.bytes[0 << 3] = __ctx.input.getInt64(__ctx.inPos);
        }
      }
      if (null == null) {
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__ctx.visibilityGroups && 2 == 0) {
      } else {
        __ctx.visibilityGroups && 2--;
        while (__ctx.visibilityGroups && 2 > 0) {
          reg26++;
          e0 = __this.set_lastConnectionTime(__ctx.input.getFloat(__ctx.inPos));
          if (null.length <= 0) {
          }
          null.bytes[0 << 2] = e0;
        }
      }
      if (null == null) {
      }
    }
    reg10++;
    if (reg10 != 0) {
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__ctx.visibilityGroups && 2 == 0) {
      } else {
        __ctx.visibilityGroups && 2--;
        while (__ctx.visibilityGroups && 2 > 0) {
          reg26++;
          if (__ctx.inPos + 4 == 0) {
            e0 = null;
          }
          __ctx.inPos + 4--;
          e0 = new hxbit.ObjProxy_Ocount_Int_id_Int_planet_hxbit_UID@30304(0 << 2, 0, __ctx.input.getInt64(__ctx.inPos));
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      } else {
        while (null.length > 0) {
          if (null.length <= 0) {
          }
          0++;
          if (null.array[0] != null) {
            if (new hxbit.ArrayProxyData@935(null) == null) {
            }
            if (new hxbit.ArrayProxyData@935(null). == null) {
            }
          }
        }
      }
    }
  }

  dynamic function doSerialize(__this: st.Player) {
    // addString@5139
    __ctx.addString(__this.uid);
    if (__this.nameRef == null) {
    } else {
      if (__this.nameRef. == null) {
        __this.nameRef. = __this.nameRef;
      }
    }
    __ctx.input(__this.nameRef);
    // addInt@5121
    __ctx.addInt(__this.level);
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.currentShip == null) {
      } else {
        if (__this.currentShip. == null) {
          __this.currentShip. = __this.currentShip;
        }
      }
      __ctx.input(__this.currentShip);
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.persona == null) {
      } else {
        if (__this.persona. == null) {
          __this.persona. = __this.persona;
        }
      }
      __ctx.input(__this.persona);
    }
    if (__this.selfCorpo == null) {
    } else {
      if (__this.selfCorpo. == null) {
        __this.selfCorpo. = __this.selfCorpo;
      }
    }
    __ctx.input(__this.selfCorpo);
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.progress == null) {
      } else {
        if (__this.progress. == null) {
          __this.progress. = __this.progress;
        }
      }
      __ctx.input(__this.progress);
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.pinnedMissions == null) {
      }
      if (__this.pinnedMissions.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.pinnedMissions.array.length + 1);
        while (__this.pinnedMissions.array.length > 0) {
          if (__this.pinnedMissions.array.length <= 0) {
          }
          0++;
          // addInt@5121
          __ctx.addInt(__this.pinnedMissions.array.bytes[0 << 2]);
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.pinnedItems == null) {
      }
      if (__this.pinnedItems.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.pinnedItems.array.length + 1);
        while (__this.pinnedItems.array.length > 0) {
          if (__this.pinnedItems.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          __ctx.addInt64(__this.pinnedItems.array.bytes[0 << 3]);
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.pinnedCorpoContracts == null) {
      }
      if (__this.pinnedCorpoContracts.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.pinnedCorpoContracts.array.length + 1);
        while (__this.pinnedCorpoContracts.array.length > 0) {
          if (__this.pinnedCorpoContracts.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          __ctx.addInt64(__this.pinnedCorpoContracts.array.bytes[0 << 3]);
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // addFloat@5124
      __ctx.addFloat(__this.lastPlayTime);
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // addFloat@5124
      __ctx.addFloat(__this.lastConnectionTime);
    }
    // addBool@5126
    __ctx.addBool(__this.connected);
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.isAdmin);
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.storage == null) {
      } else {
        if (__this.storage. == null) {
          __this.storage. = __this.storage;
        }
      }
      __ctx.input(__this.storage);
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.lastShip == null) {
      } else {
        if (__this.lastShip. == null) {
          __this.lastShip. = __this.lastShip;
        }
      }
      __ctx.input(__this.lastShip);
    }
    // addInt64@5123
    __ctx.addInt64(__this.shipTrail);
    if (__ctx.visibilityGroups && 2 != 0) {
      var v = __this.currentShipEditing;
      if (v == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        var fbits = 0;
        if (v.combatSkills != null) {
          fbits = fbits || 1;
        }
        if (v.data != null) {
          fbits = fbits || 2;
        }
        if (v.equipmentStates != null) {
          fbits = fbits || 4;
        }
        if (v.explorationSkills != null) {
          fbits = fbits || 8;
        }
        if (v.ship != null) {
          fbits = fbits || 16;
        }
        // addInt@5121
        __ctx.addInt(fbits + 1);
        if (fbits && 1 != 0) {
          if (v.combatSkills == null) {
          }
          if (v.combatSkills.array == null) {
            // addByte@5118
            __ctx.addByte(0);
          } else {
            // addInt@5121
            __ctx.addInt(v.combatSkills.array.length + 1);
            while (v.combatSkills.array.length > 0) {
              if (v.combatSkills.array.length <= 0) {
              }
              0++;
              if (v.combatSkills.array.array[0] == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // serialize@10220
              v.combatSkills.array.array[0].serialize(__ctx);
            }
          }
        }
        if (fbits && 2 != 0) {
          v = v.data;
          if (v == null) {
            // addByte@5118
            __ctx.addByte(0);
          } else {
            // serialize@10793
            v.serialize(__ctx);
          }
        }
        if (fbits && 4 != 0) {
          if (v.equipmentStates == null) {
          }
          if (v.equipmentStates.map == null) {
            // addByte@5118
            __ctx.addByte(0);
          } else {
            // alloc_bytes@14396
            // allocI32@53
            // keys@2583
            while (v.equipmentStates.map.keys().hasNext()) {
              // push@302
            }
            // addInt@5121
            __ctx.addInt(reg15.length + 1);
            while (allocI32(alloc_bytes(0), 0).length > 0) {
              if (allocI32(alloc_bytes(0), 0).length <= 0) {
              }
              0++;
              // addInt@5121
              __ctx.addInt(allocI32(alloc_bytes(0), 0).bytes[0 << 2]);
              // get@2580
              if (v.equipmentStates.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]) == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // serialize@10735
              v.equipmentStates.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).serialize(__ctx);
            }
          }
        }
        if (fbits && 8 != 0) {
          if (v.explorationSkills == null) {
          }
          if (v.explorationSkills.array == null) {
            // addByte@5118
            __ctx.addByte(0);
          } else {
            // addInt@5121
            __ctx.addInt(v.explorationSkills.array.length + 1);
            while (v.explorationSkills.array.length > 0) {
              if (v.explorationSkills.array.length <= 0) {
              }
              0++;
              if (v.explorationSkills.array.array[0] == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // serialize@10220
              v.explorationSkills.array.array[0].serialize(__ctx);
            }
          }
        }
        if (fbits && 16 != 0) {
          if (v.ship == null) {
          } else {
            if (v.ship. == null) {
              v.ship. = v.ship;
            }
          }
          __ctx.input(v.ship);
        }
      }
    }
    // addInt@5121
    __ctx.addInt(__this.autoCraftBits);
    // addInt@5121
    __ctx.addInt(__this.transferCount);
    // addFloat@5124
    __ctx.addFloat(__this.lastTransferTime);
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.lastMinedResourceIds == null) {
      }
      if (__this.lastMinedResourceIds.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.lastMinedResourceIds.array.length + 1);
        while (__this.lastMinedResourceIds.array.length > 0) {
          if (__this.lastMinedResourceIds.array.length <= 0) {
          }
          0++;
          // addInt@5121
          __ctx.addInt(__this.lastMinedResourceIds.array.bytes[0 << 2]);
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.lastMinedResourcePlanets == null) {
      }
      if (__this.lastMinedResourcePlanets.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.lastMinedResourcePlanets.array.length + 1);
        while (__this.lastMinedResourcePlanets.array.length > 0) {
          if (__this.lastMinedResourcePlanets.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          __ctx.addInt64(__this.lastMinedResourcePlanets.array.bytes[0 << 3]);
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.lastMinedResourceTimes == null) {
      }
      if (__this.lastMinedResourceTimes.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.lastMinedResourceTimes.array.length + 1);
        while (__this.lastMinedResourceTimes.array.length > 0) {
          if (__this.lastMinedResourceTimes.array.length <= 0) {
          }
          0++;
          // addFloat@5124
          __ctx.addFloat(__this.lastMinedResourceTimes.array.bytes[0 << 2]);
        }
      }
    }
    // addBool@5126
    __ctx.addBool(__this.solo);
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.soloResources == null) {
      }
      if (__this.soloResources.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.soloResources.array.length + 1);
        while (__this.soloResources.array.length > 0) {
          if (__this.soloResources.array.length <= 0) {
          }
          0++;
          if (__this.soloResources.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // addInt@5121
          __ctx.addInt(0 + 1);
          // addInt@5121
          __ctx.addInt(__this.soloResources.array.array[0].count);
          // addInt@5121
          __ctx.addInt(__this.soloResources.array.array[0].id);
          // addInt64@5123
          __ctx.addInt64(__this.soloResources.array.array[0].planet);
        }
      }
    }
  }

  dynamic function __constructor__(name: <none>, _: <none>) {
    this.isDisconnecting = false;
    this.isRemoving = false;
    // alloc_array@333
    // <none>@334
    this.persistObjects = <none>(alloc_array([missing expr], 0));
    this.solo = false;
    this.autoCraftBits = 0;
    // set_uid@7005
    // ofString@368
    // set_databaseKey@5026
    // __constructor__@5334
    __constructor__(this, null);
    // set_nameRef@7008
    if (this. == null) {
    }
    // set_storage@7046
    // set_selfCorpo@7020
    // set_currentDebt@6818
    // set_progress@7023
    // getClass@15771
    if (getClass(this) == st.$Player) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

static function <none>(_: other) {
  reg0.1.isRemoving = false;
  if (reg0.0 != null) {
    // deleteUser@6716
  }
  if (reg0.1.persona != null) {
    // remove@5078
    reg0.1.persona.remove();
  }
  // remove@5078
  reg0.1.remove();
}

static function <none>(b: other, _: Bool) {
  if (b.2.length <= 0) {
  }
  b.2.array[0]();
}

static function <none>(_: other) {
  // pop@63
  var c = reg0.1.pop();
  if (c == null) {
    reg0.0();
    return;
  }
  // closure : <none>@41714
  // destroy@6764
  c.destroy((b: other, _: Bool) -> {
    if (b.2.length <= 0) {
    }
    b.2.array[0]();
  }, null);
}

static function <none>(_: other) {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = reg0.2;
  // <none>@334
  var corpos = <none>(alloc_array([missing expr], 1));
  if (reg0.1 != null) {
    if (reg0.1.members.array.length == 1) {
      if (reg0.1.members.array.length <= 0) {
      }
      if (reg0.1.members.array.array[0].player != reg0.3) {
        if (reg0.1.members.array.length <= 0) {
        }
      }
      if (reg0.1.members.array.array[0].player == null) {
        // push@64
      }
    }
  }
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = null;
  // <none>@334
  var next = <none>(alloc_array([missing expr], 1));
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = corpos;
  // closure capture
  <construct0>().2 = next;
  // closure : <none>@41713
  if (next.length <= 0) {
    // __expand@84
    next.__expand(0);
  }
  next.array[0] = (_: other) -> {
    // pop@63
    var c = reg0.1.pop();
    if (c == null) {
      reg0.0();
      return;
    }
    // closure : <none>@41714
    // destroy@6764
    c.destroy((b: other, _: Bool) -> {
      if (b.2.length <= 0) {
      }
      b.2.array[0]();
    }, null);
  };
  if (next.length <= 0) {
  }
  next.array[0]();
}

static function <none>(b: st.Player, _: ent.SpaceBase): Bool {
  if (reg1.abandonedTime <= 0) {
    // hasAccess@17156
    if (reg1.hasAccess(b)) {
      if (b.currentShip != null) {
      }
      // isInEffectiveRadius@17157
      return reg1.isInEffectiveRadius(new h3d.VectorImpl@664(b.persona.x, b.persona.y, b.persona.z));
    }
  }
  return false;
}

static function <none>(f: st.Player, _: Function) {
  // transaction@5082
  f.nameRef.corpo.transaction(reg1, null);
}

static function <none>(s: other, _: st.State) {
  if (reg1.<field31>()) {
    return;
  }
  var tmp = reg1;
  while (tmp != null) {
    if (tmp != s.2) {
    }
    if (s.1 != null) {
      if (tmp == s.1) {
        // push@64
        break;
      }
    }
    tmp = tmp.parentState;
  }
}

static function <none>(_: other) {
  // forceDisconnect@12708
  reg0.0.forceDisconnect(reg0.1, reg0.2);
}

static function <none>(_: other) {
  // setName@11582
  reg0.2.nameRef.setName(reg0.0);
  // syncMetadata@6973
  reg0.2.syncMetadata(null);
  reg0.1(true);
}

static function <none>(p: other, _: st.Player) {
  if (reg1 != null) {
    if (reg1 != p.2) {
      // notify@6924
      notify(p.2, "GenericMessage", "NameAlreadyTaken", null, null);
      p.1(false);
      return;
    }
  }
  // closure : <none>@41720
  // transaction@5082
  p.2.nameRef.transaction((_: other) -> {
    // setName@11582
    reg0.2.nameRef.setName(reg0.0);
    // syncMetadata@6973
    reg0.2.syncMetadata(null);
    reg0.1(true);
  }, null);
}

static function <none>(il: Function, _: hl.types.ArrayObj) {
  // copy@78
  while (reg1.copy().length > 0) {
    if (reg1.copy().length <= 0) {
      var i = null;
    }
    i = reg1.copy().array[0];
    0++;
    // isValid@21059
    if (!i.isValid()) {
      // cancel@21060
      i.cancel();
      // remove@74
    }
  }
  il(reg1);
}

static function <none>(_: other) {
  // cancel@21060
  reg0.1.cancel();
  reg0.0(true);
}

static function <none>(_: other) {
  if (reg0.2.nameRef.corpo != null) {
    reg0.0(false);
    return;
  }
  // newUser@6715
  reg0.1.newUser(reg0.2);
  reg0.0(true);
}

static function <none>(il: other, _: hl.types.ArrayObj) {
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var i = null;
    }
    i = reg1.array[0];
    0++;
    // isValid@21059
    if (i.isValid()) {
      if (i.corpo.__uid == il.0) {
        var c = i.corpo;
        if (!il.1) {
          // closure capture
          <construct0>().0 = il.2;
          // closure capture
          <construct0>().1 = i;
          // closure : <none>@41723
          // transaction@5082
          c.transaction((_: other) -> {
            // cancel@21060
            reg0.1.cancel();
            reg0.0(true);
          }, null);
          return;
        }
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            i = null;
          }
          i = reg1.array[0];
          0++;
          // cancel@21060
          i.cancel();
        }
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = c;
        alloc_array([missing expr], 2)[1] = il.3.nameRef;
        // <none>@334
        // closure capture
        <construct0>().0 = il.2;
        // closure capture
        <construct0>().1 = c;
        // closure capture
        <construct0>().2 = il.3;
        // closure : <none>@41724
        // transactions@5333
        transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
          if (reg0.2.nameRef.corpo != null) {
            reg0.0(false);
            return;
          }
          // newUser@6715
          reg0.1.newUser(reg0.2);
          reg0.0(true);
        }, null);
        return;
      }
    }
  }
  il.2(false);
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    // getNearestAvailableCapsule@6948
    var capsule = b.3.getNearestAvailableCapsule(b.2);
    if (capsule == null) {
      // drop@19971
      capsule = drop(b.3, b.2);
    }
    if (capsule.storage == null) {
    } else {
      if (capsule.storage. == null) {
        capsule.storage. = capsule.storage;
      }
    }
    // storeAll@22109
    b.1(true);
    return;
  }
  b.1(false);
}

static function <none>(s: other, _: Bool) {
  s.1.checkedAdmin = reg1;
  // set_isAdmin@7043
  s.0(reg1);
}

static function <none>(r: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type != 3) {
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type != 6) {
      return;
    }
  }
  var _this.x = reg1.s.x;
  var _this.y = reg1.s.y;
  var _this.z = reg1.s.z;
  // math_sqrt@15808
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // fromKind@1273
  // push@98
}

static function <none>(_: other) {
  // spend@6721
  var c = new st.Corpo@1139(0 * 100, null, reg0.3);
  // newUser@6715
  c.newUser(reg0.4);
  // set_customName@6786
  reg0.1(true);
}

static function <none>(c: other, _: st.Corpo) {
  if (reg1 != null) {
    c.1(false);
    return;
  }
  // alloc_array@333
  alloc_array([missing expr], 2)[0] = c.4.selfCorpo;
  alloc_array([missing expr], 2)[1] = c.4.nameRef;
  // <none>@334
  // closure : <none>@41729
  // transactions@5333
  transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
    // spend@6721
    var c = new st.Corpo@1139(0 * 100, null, reg0.3);
    // newUser@6715
    c.newUser(reg0.4);
    // set_customName@6786
    reg0.1(true);
  }, null);
}

static function <none>(b: Bool) {}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  // forceDisconnect@12708
  get_value(st.$State.CURRENT_MODE).0.forceDisconnect(reg0.3, null);
}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  // remove@74
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.2(false);
    return;
  }
  // closure : <none>@41754
  var onReady = (_: other) -> {
    reg0.2(true);
  };
  // isDebug@14255
  if ($Main.CNX.isDebug()) {
    b.3.isRemoving = true;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // forceDisconnect@12708
    get_value(st.$State.CURRENT_MODE).0.forceDisconnect(b.3, null);
    // asyncRemove@6908
    b.3.asyncRemove(onReady);
  } else {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // saveMeta@12715
    saveMeta(get_value(st.$State.CURRENT_MODE).0, b.3.uid, null, null, null);
    // getMetadata@6972
    var meta = b.3.getMetadata();
    new dynobj@10325()["solo"] = false;
    new dynobj@10325()["system"] = "Sys_Start";
    // get@532
    new dynobj@10325()["systemName"] = $Data.system.byId.get("Sys_Start").name;
    new dynobj@10325()["sector"] = "Sec_Tuto";
    new dynobj@10325()["name"] = meta.name;
    new dynobj@10325()["money"] = meta.money;
    new dynobj@10325()["level"] = meta.level;
    new dynobj@10325()["playTime"] = meta.playTime;
    new dynobj@10325()["corpoName"] = null;
    var startMeta = new dynobj@10325();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // encodeMetadata@14266
    // closure : <none>@41755
    // saveMeta@12715
    saveMeta(get_value(st.$State.CURRENT_MODE).0, b.3.uid, $Main.CNX.encodeMetadata(startMeta), (b: Bool) -> {
    }, {id: b.0, zone: b.1});
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // push@64
    // __add__@21
    // toString@427
    // __add__@21
    // ofString@368
    // set_databaseKey@5026
    // closure : <none>@41756
    // delay@2867
    // closure : <none>@41757
    // delay@2867
    onReady();
  }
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
  // getInt@5133
  if (reg1.getInt() == 0) {
    _v = null;
  } else {
    reg1.getInt()--;
    // alloc_array@333
    // <none>@334
    _v = <none>(alloc_array([missing expr], 0));
    while (reg1.getInt() > 0) {
      reg12++;
      // getRef@5162
      var e0 = reg1.getRef(st.$CorpoInvite, st.$CorpoInvite.__clid);
      if (_v.length <= 0) {
        // __expand@84
        _v.__expand(0);
      }
      _v.array[0] = e0;
    }
  }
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

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getString@5142
  _v = reg1.getString();
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getInt@5133
  _v = reg1.getInt();
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getInt@5133
  var fbits = reg1.getInt();
  _v = if (fbits == 0) {
    null;
  } else {
    fbits--;
    var res_ = null;
    var it_ = null;
    if (fbits && 1 != 0) {
      reg7++;
      reg1.inPos = reg7;
      // get@351
      var v1 = if (reg1.input.get(reg1.inPos) == 0) {
        null;
      } else {
        reg1.inPos--;
        reg1.inPos = reg1.inPos;
        // doUnserialize@6700
        doUnserialize(reg1);
      };
      it_ = v1;
    }
    if (fbits && 2 != 0) {
      // doUnserialize@36211
      var __e = doUnserialize(reg1);
      res_ = __e;
    }
    {it: it_, res: res_};
  };
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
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

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // doUnserialize@36249
  var __e = doUnserialize(reg1);
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(__e);
  }
  return true;
}

