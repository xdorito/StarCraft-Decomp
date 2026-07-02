// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Recycler extends hl.Class {
  var possibleCrafts: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function get_possibleCrafts(): hl.types.ArrayObj {
    if (ent.b.$Recycler.possibleCrafts == null) {
      // getAllWorkshopCrafts@20633
      ent.b.$Recycler.possibleCrafts = getAllWorkshopCrafts("Workshop_Recycle");
    }
    return ent.b.$Recycler.possibleCrafts;
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@21551
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_inputStorage@21530
    // getClass@15771
    if (getClass(this) == ent.b.$Recycler) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Recycler extends ent.b.Factory {
  static var possibleCrafts: hl.types.ArrayObj;
  static var __clid: Int;

  static function get_possibleCrafts(): hl.types.ArrayObj {
    if (ent.b.$Recycler.possibleCrafts == null) {
      // getAllWorkshopCrafts@20633
      ent.b.$Recycler.possibleCrafts = getAllWorkshopCrafts("Workshop_Recycle");
    }
    return ent.b.$Recycler.possibleCrafts;
  }

  static function __constructor__(base: ent.b.Recycler, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@21551
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_inputStorage@21530
    // getClass@15771
    if (getClass(this) == ent.b.$Recycler) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function activate() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@28363
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$RecyclerView, null.<none>);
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
    // <none>@334
    var outputs = <none>(alloc_array([missing expr], 0));
    while (get_possibleCrafts().length > 0) {
      if (get_possibleCrafts().length <= 0) {
        var c = null;
      }
      c = get_possibleCrafts().array[0];
      0++;
      while (c.outputs.length > 0) {
        reg8++;
        if (c.outputs.length <= 0) {
          var o = null;
        }
        o = c.outputs.array[0];
        // push@64
      }
    }
    // alloc_array@333
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.inputStorage;
    new dynobj@10325()["allowInput"] = Type("Scrap");
    new dynobj@10325()["allowOutput"] = [unknown enum variant];
    alloc_array([missing expr], 2)[0] = new dynobj@10325();
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.outputStorage;
    new dynobj@10325()["allowInput"] = Kind(outputs);
    new dynobj@10325()["allowOutput"] = Kind(outputs);
    new dynobj@10325()["droneOutput"] = Kind(outputs);
    alloc_array([missing expr], 2)[1] = new dynobj@10325();
    // <none>@334
    return <none>(alloc_array([missing expr], 2));
  }

  function canWork(): Bool {
    // canWork@21504
    if (!this.canWork()) {
      return false;
    }
    if (this.currentCraft == 0) {
      // hasEnoughScrapsForAnyCraft@26258
      if (!this.hasEnoughScrapsForAnyCraft()) {
        return false;
      }
    }
    return true;
  }

  function isPending(): Bool {
    return false;
  }

  function isCraftSet(): Bool {
    return true;
  }

  function start() {
    // alloc_array@333
    // <none>@334
    var crafts = <none>(alloc_array([missing expr], 0));
    while (get_possibleCrafts().length > 0) {
      if (get_possibleCrafts().length <= 0) {
      }
      0++;
      // isInputStorageMissing@21513
      if (this.isInputStorageMissing(get_possibleCrafts().array[0])) {
      }
      if (true) {
        // push@64
      }
    }
    if (null == null) {
      // random@386
    } else {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    }
    var craft = if (crafts.length <= null.seed << 16 + null.seed2 && 1073741823 % crafts.length) {
      null;
    } else {
      crafts.array[null.seed << 16 + null.seed2 && 1073741823 % crafts.length];
    };
    if (craft != null) {
      // fromKind@1736
      // set_currentCraft@21495
      while (craft.inputs.length > 0) {
        reg10++;
        if (craft.inputs.length <= 0) {
          var i = null;
        }
        i = craft.inputs.array[0];
        if (i.item == null) {
        }
        // getCache@17608
        // consume@7145
        this.inputStorage.consume(getCache(i.item), i.qty);
      }
    }
  }

  function produce() {
    var oldCapacity = this.outputStorage.capacity;
    // set_capacity@7161
    // get@1734
    while (get(this.currentCraft).outputs.length > 0) {
      reg9++;
      if (get(this.currentCraft).outputs.length <= 0) {
        var o = null;
      }
      o = get(this.currentCraft).outputs.array[0];
      // math_round@16697
      var qty = o.qty + math_round(random() * o.max - o.qty);
      if (o.item == null) {
      }
      // getCache@17608
      // store@7144
      this.outputStorage.store(getCache(o.item), qty);
    }
    // set_capacity@7161
    // giveTechXP@21509
    this.giveTechXP();
    // set_currentCraft@21495
  }

  function hasEnoughScrapsForAnyCraft(): Bool {
    var missing = true;
    while (get_possibleCrafts().length > 0) {
      if (get_possibleCrafts().length <= 0) {
        var c = null;
      }
      c = get_possibleCrafts().array[0];
      0++;
      if (missing) {
        // isInputStorageMissing@21513
        if (this.isInputStorageMissing(c)) {
        }
      }
      missing = false;
      if (!missing) {
        break;
      }
    }
    return !missing;
  }

  function addScraps__impl() {
    // getPlayer@5073
    var p = this.getPlayer();
    var items = _hx_new();
    // storableWeight@7142
    var availableWeight = this.inputStorage.storableWeight();
    var i = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (i.hasNext()) {
      i = i.next();
      // isType@6650
      if (!i.it.isType("Scrap")) {
        continue;
      }
      // consumableCount@7141
      if (p.storage.consumableCount(i.it) > this.inputStorage.<field48>(i.it)) {
        var count = this.inputStorage.<field48>(i.it);
      }
      count = p.storage.consumableCount(i.it);
      // get_storage@6660
      availableWeight = availableWeight - count * i.it.get_storage();
      break;
      // add@20254
      add(items, i.it, count);
    }
    if (this.inputStorage == null) {
    } else {
      if (this.inputStorage. == null) {
        this.inputStorage. = this.inputStorage;
      }
    }
    // storeAll@22109
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // consumeAll@23667
  }

  function getCLID(): Int {
    return ent.b.$Recycler.__clid;
  }

  function addScraps() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 10, this.__host.self.ownerObject)) {
        // networkGetName@26268
        var fieldName = this.networkGetName(10, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 10);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, null));
      }
      return;
    }
    // addScraps__impl@26259
    this.addScraps__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@21543
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@21544
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@21545
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@21523
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (10 > __id) {
      // networkRPC@21546
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 10) {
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
      if (!this.networkAllow(1, 10, this.__host.get_rpcClient().ownerObject)) {
        return false;
      }
      // addScraps__impl@26259
      this.addScraps__impl();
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
    // getRPCSchema@21547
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
    if (19 > id) {
      // networkGetName@21548
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 29) {
      return "addScraps";
    }
    return null;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

