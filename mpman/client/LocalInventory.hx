// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.client.$ProtectedItemSetAccess extends hl.Class {

  dynamic function __constructor__() {
    this._qty = new shiro.mem.ProtectedInt@7140(0);
    this._label = new shiro.mem.ProtectedString@3245("");
  }

  dynamic function fromItemSet(): mpman.client.ProtectedItemSetAccess {
    var isa = new mpman.client.ProtectedItemSetAccess@7139();
    // set_label@37763
    // set_qty@37765
    // set_quotaReset@37769
    // set_quotaCurrent@37767
    return isa;
  }
}

class mpman.client.ProtectedItemSetAccess {
  var _label: shiro.mem.ProtectedString;
  var _qty: shiro.mem.ProtectedInt;
  var _quotaCurrent: shiro.mem.ProtectedInt;
  var _quotaReset: shiro.mem.ProtectedFloat;
  var : other;

  static function __constructor__(_: mpman.client.ProtectedItemSetAccess) {
    this._qty = new shiro.mem.ProtectedInt@7140(0);
    this._label = new shiro.mem.ProtectedString@3245("");
  }

  static function fromItemSet(itemSet: other): mpman.client.ProtectedItemSetAccess {
    var isa = new mpman.client.ProtectedItemSetAccess@7139();
    // set_label@37763
    // set_qty@37765
    // set_quotaReset@37769
    // set_quotaCurrent@37767
    return isa;
  }

  function get_label(): <none> {
    // get_value@405
    return this._label.get_value();
  }

  function set_label(_: <none>): <none> {
    // set_value@404
    return this._label.set_value(label);
  }

  function get_qty(): Int {
    // get_value@37775
    return this._qty.get_value();
  }

  function set_qty(_: Int): Int {
    // set_value@37774
    return this._qty.set_value(qty);
  }

  function get_quotaCurrent(): other {
    if (this._quotaCurrent != null) {
      // get_value@37775
      return this._quotaCurrent.get_value();
    }
    return null;
  }

  function set_quotaCurrent(_: other): other {
    if (quota != null) {
      this._quotaCurrent = new shiro.mem.ProtectedInt@7140(quota);
      // get_value@37775
      return this._quotaCurrent.get_value();
    }
    this._quotaCurrent = null;
    return null;
  }

  function get_quotaReset(): other {
    if (this._quotaReset != null) {
      // get_value@37772
      return this._quotaReset.get_value();
    }
    return null;
  }

  function set_quotaReset(_: other): other {
    if (reset != null) {
      this._quotaReset = new shiro.mem.ProtectedFloat@7142(reset);
      // get_value@37772
      return this._quotaReset.get_value();
    }
    this._quotaReset = null;
    return null;
  }

  function toItemSet(): other {
    // get_label@37762
    // get_qty@37764
    // get_quotaReset@37768
    // get_quotaCurrent@37766
    return {l: this.get_label(), q: this.get_qty(), q_c: this.get_quotaCurrent(), q_r: this.get_quotaReset()};
  }
}

class mpman.client.$LocalInventory extends hl.Class {
  var inv: mpman.client.LocalInventory;

  dynamic function initialize(doSync: other): mpman.Promise {
    doSync = if (doSync == null) {
      true;
    } else {
      doSync;
    };
    mpman.$Api.log("Initialize local inventory");
    var invData = new mpman.InventoryData@7146();
    // load@37646
    invData.load(dataSet);
    mpman.client.$LocalInventory.inv = new mpman.client.LocalInventory@7148(invData);
    mpman.client.$LocalInventory.inv.onlineSync = doSync;
    var p = new mpman.Promise@3220();
    // load@37784
    // closure : <none>@37792
    if ((f: Bool) -> {
      if (mpman.client.$LocalInventory.inv.pendingQueries.length > 0) {
        // synchronize@37787
        return mpman.client.$LocalInventory.inv.synchronize(true);
      }
      // resynchronize@37788
      return mpman.client.$LocalInventory.inv.resynchronize();
    } == null) {
    } else {
      // closure : <none>@37793
    }
    // then@16126
    // closure : <none>@37794
    if (p.<none> == null) {
    } else {
      // closure : <none>@37795
    }
    // handle@16124
    // closure : <none>@37796
    // handleError@16125
    return p;
  }

  dynamic function __constructor__(_: mpman.InventoryData) {
    this.resynchronizeOnFail = true;
    // alloc_array@333
    // <none>@334
    this.pendingQueries = <none>(alloc_array([missing expr], 0));
    this.initialized = false;
    // __constructor__@37659
    __constructor__(this, invData);
  }

  dynamic function get(): mpman.client.LocalInventory {
    return mpman.client.$LocalInventory.inv;
  }
}

class mpman.client.LocalInventory extends mpman.Inventory {
  var onlineSync: Bool;
  var lastOnlineVersion: <none>;
  var initialized: Bool;
  var pendingQueries: hl.types.ArrayObj;
  var resynchronizeOnFail: Bool;
  static var inv: mpman.client.LocalInventory;

  static function initialize(dataSet: other, doSync: other): mpman.Promise {
    doSync = if (doSync == null) {
      true;
    } else {
      doSync;
    };
    mpman.$Api.log("Initialize local inventory");
    var invData = new mpman.InventoryData@7146();
    // load@37646
    invData.load(dataSet);
    mpman.client.$LocalInventory.inv = new mpman.client.LocalInventory@7148(invData);
    mpman.client.$LocalInventory.inv.onlineSync = doSync;
    var p = new mpman.Promise@3220();
    // load@37784
    // closure : <none>@37792
    if ((f: Bool) -> {
      if (mpman.client.$LocalInventory.inv.pendingQueries.length > 0) {
        // synchronize@37787
        return mpman.client.$LocalInventory.inv.synchronize(true);
      }
      // resynchronize@37788
      return mpman.client.$LocalInventory.inv.resynchronize();
    } == null) {
    } else {
      // closure : <none>@37793
    }
    // then@16126
    // closure : <none>@37794
    if (p.<none> == null) {
    } else {
      // closure : <none>@37795
    }
    // handle@16124
    // closure : <none>@37796
    // handleError@16125
    return p;
  }

  static function __constructor__(invData: mpman.client.LocalInventory, _: mpman.InventoryData) {
    this.resynchronizeOnFail = true;
    // alloc_array@333
    // <none>@334
    this.pendingQueries = <none>(alloc_array([missing expr], 0));
    this.initialized = false;
    // __constructor__@37659
    __constructor__(this, invData);
  }

  static function get(): mpman.client.LocalInventory {
    return mpman.client.$LocalInventory.inv;
  }

  function newItemSet(): other {
    if (new mpman.client.ProtectedItemSetAccess@7139() == null) {
    } else {
      if (new mpman.client.ProtectedItemSetAccess@7139(). == null) {
        new mpman.client.ProtectedItemSetAccess@7139(). = new mpman.client.ProtectedItemSetAccess@7139();
      }
    }
    return new mpman.client.ProtectedItemSetAccess@7139();
  }

  function fromItemSet(_: other): other {
    // fromItemSet@37761
    if (fromItemSet(itemSet) == null) {
    } else {
      if (fromItemSet(itemSet). == null) {
        fromItemSet(itemSet). = fromItemSet(itemSet);
      }
    }
    return fromItemSet(itemSet);
  }

  function load(): mpman.Promise {
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    // getUserData@16319
    var invData = getUserData("$INV", {inventory: <none>(alloc_array([missing expr], 0)), lastTs: 0, pendingQueries: <none>(alloc_array([missing expr], 0))});
    this.pendingQueries = invData.pendingQueries;
    this.lastTs = invData.lastTs;
    while (invData.inventory.length > 0) {
      if (invData.inventory.length <= 0) {
        var itemSet = null;
      }
      itemSet = invData.inventory.array[0];
      0++;
      if (itemSet.l != null) {
        // fromItemSet@37783
        // set@533
        this.inventory.set(itemSet.l, this.fromItemSet(itemSet));
      }
    }
    this.invalidateCache = true;
    // recompute@37663
    this.recompute();
    // value@16134
    return value(true);
  }

  function save(): mpman.Promise {
    // alloc_array@333
    // <none>@334
    if (this.inventory == null) {
    } else {
      if (this.inventory. == null) {
        this.inventory. = this.inventory;
      }
    }
    while (reg10.keys().hasNext()) {
      var k = reg10.keys().next();
      var v = this.inventory.get(k);
      // push@64
    }
    var data = {inventory: <none>(alloc_array([missing expr], 0)), lastTs: this.lastTs, pendingQueries: this.pendingQueries};
    // setUserData@16320
    setUserData("$INV", data);
    // value@16134
    return value(true);
  }

  function importCommandResult(count: other, _: other): mpman.Promise {
    count = if (count == null) {
      0;
    } else {
      count;
    };
    try {
      if (result.reset) {
        // reset@37674
        this.reset();
      }
      if (count > 0) {
        // splice@69
      }
      if (result.changed != null) {
        while (result.changed.length > 0) {
          if (result.changed.length <= 0) {
            var itemSet = null;
          }
          itemSet = result.changed.array[0];
          0++;
          // lastVersion@37644
          // getItem@37648
          var data = this.data.getItem(this.data.lastVersion(), itemSet.l);
          if (data == null) {
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Item data for " + itemSet.l + " not found")
          }
          // fromItemSet@37783
          var isa = this.fromItemSet(itemSet);
          // set@533
          this.inventory.set(isa.get_label(), isa);
          // removeIfEmpty@37673
          this.removeIfEmpty(sys_time(), isa, data);
        }
        this.invalidateCache = true;
      }
      if (result.lastVersion != null) {
        this.lastOnlineVersion = result.lastVersion;
      }
      // recompute@37663
      this.recompute();
      if (result.checksum != null) {
        if (this.checksum != result.checksum) {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          mpman.$Api.logError("Inventory desynchronization. Trying to resynchronize (server need " + result.checksum + " but client had " + this.checksum + ")");
          if (this.resynchronizeOnFail) {
            // resynchronize@37788
            return this.resynchronize();
          }
          // value@16134
          return value(result);
        }
      }
      // __add__@21
      mpman.$Api.log("Synchronized inventory with success using " + this.checksum);
      // save@37785
    }
    // caught@2493
    var e = caught(thrown("Item data for " + itemSet.l + " not found")).__exceptionMessage();
    // string@388
    // __add__@21
    mpman.$Api.logError("Failed on synchronize inventory : " + string(e["toString"]()));
    if (this.resynchronizeOnFail) {
      // resynchronize@37788
      return this.resynchronize();
    }
    new dynobj@10325()["code"] = 10;
    // value@16134
    return value(new dynobj@10325());
    // value@16134
    return value(result);
  }

  function synchronize(_: other): mpman.Promise {
    syncData = if (syncData == null) {
      false;
    } else {
      syncData;
    };
    if (this.onlineSync) {
      if (getUser().id != "N") {
      }
    }
    if (!get().uid()) {
      new dynobj@10325()["code"] = 1;
      // value@16134
      return value(new dynobj@10325());
    }
    if (this.pendingQueries.length == 0) {
      new dynobj@10325()["code"] = 0;
      // value@16134
      return value(new dynobj@10325());
    }
    var count = this.pendingQueries.length;
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.pendingQueries.length > 0) {
      if (this.pendingQueries.length <= 0) {
        var q = null;
      }
      q = this.pendingQueries.array[0];
      0++;
      // query2json@37653
      // push@559
    }
    var params = {queries: alloc(<none>(alloc_array([missing expr], 0)), true)};
    if (syncData) {
      // setField@15989
      setField(params, "syncData", syncData);
    }
    var api = get();
    // closure capture
    <construct0>().0 = count;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37797
    if ((f: other, _: other) -> {
      if (reg1.code != 3) {
      }
      if (reg1.code == 9) {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("Inventory query error : " + reg1.code);
        mpman.$Api.log("Switch back to local inventory");
        f.1.onlineSync = false;
        reg1.code = 1;
        // value@16134
        return value(reg1);
      }
      // importCommandResult@37786
      return f.1.importCommandResult(reg1, f.0);
    } == null) {
    } else {
      // closure : <none>@37798
    }
    // then@16126
    return api.sid("inventory/query", params).then((f: other, _: other) -> {
      if (reg1.code != 3) {
      }
      if (reg1.code == 9) {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("Inventory query error : " + reg1.code);
        mpman.$Api.log("Switch back to local inventory");
        f.1.onlineSync = false;
        reg1.code = 1;
        // value@16134
        return value(reg1);
      }
      // importCommandResult@37786
      return f.1.importCommandResult(reg1, f.0);
    }.<none>);
  }

  function resynchronize(): mpman.Promise {
    var api = get();
    // closure : <none>@37799
    if (this.<none> == null) {
    } else {
      // closure : <none>@37798
    }
    // then@16126
    return api.sid("inventory/get", {checksum: this.checksum, timestamp: sys_time()}).then(this.<none>.<none>);
  }

  function localQuery(_: hl.types.ArrayObj): mpman.Promise {
    // query@37680
    return this.query(queries);
  }

  function isOnline(): Bool {
    if (this.onlineSync) {
      if (getUser().id != "N") {
      }
    }
    if (get().uid()) {
    }
    return false;
  }

  function query(_: hl.types.ArrayObj): mpman.Promise {
    if (!this.initialized) {
      new dynobj@10325()["code"] = 2;
      // value@16134
      return value(new dynobj@10325());
    }
    while (queries.length > 0) {
      if (queries.length <= 0) {
        var q = null;
      }
      q = queries.array[0];
      0++;
      // push@64
    }
    var promise = new mpman.Promise@3220();
    if (this.onlineSync) {
      if (getUser().id != "N") {
      }
    }
    if (get().uid()) {
      // closure capture
      <construct0>().0 = queries;
      // closure capture
      <construct0>().1 = promise;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@37800
      var error = (f: other, _: <none>) -> {
        // localQuery@37789
        // closure : <none>@37801
        if ((f: other, _: other) -> {
          // onResult@16131
        } == null) {
        } else {
          // closure : <none>@37795
        }
        // handle@16124
        // closure : <none>@37802
        // handleError@16125
        return f.2.localQuery(f.0).handle((f: other, _: other) -> {
          // onResult@16131
        }.<none>).handleError((f: other, _: Dynamic) -> {
          new dynobj@10325()["code"] = 9;
          // onResult@16131
        });
      };
      // synchronize@37787
      // closure capture
      <construct0>().0 = promise;
      // closure capture
      <construct0>().1 = error;
      // closure : <none>@37803
      if ((f: other, _: other) -> {
        switch (reg1.code) {
          default:
            // itos@24
            // __alloc__@16
            // __add__@21
          case 0:
            // onResult@16131
        }
      } == null) {
      } else {
        // closure : <none>@37795
      }
      // handle@16124
      // closure : <none>@37804
      // handleError@16125
    } else {
      // localQuery@37789
      // closure : <none>@37805
      if (promise.<none> == null) {
      } else {
        // closure : <none>@37795
      }
      // handle@16124
      // closure : <none>@37806
      // handleError@16125
    }
    return promise;
  }
}

static function <none>(f: Bool): mpman.Promise {
  if (mpman.client.$LocalInventory.inv.pendingQueries.length > 0) {
    // synchronize@37787
    return mpman.client.$LocalInventory.inv.synchronize(true);
  }
  // resynchronize@37788
  return mpman.client.$LocalInventory.inv.resynchronize();
}

static function <none>(_: Function, _: Dynamic): mpman.Promise {
  return reg0(reg1);
}

static function <none>(f: mpman.Promise, _: other) {
  mpman.client.$LocalInventory.inv.initialized = true;
  // queryCodeToString@37652
  // __add__@21
  // __add__@21
  mpman.$Api.log("Initialized inventory. (" + queryCodeToString(reg1.code) + ")");
  // onResult@16131
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(e: mpman.Promise, _: Dynamic) {
  mpman.client.$LocalInventory.inv.initialized = true;
  mpman.client.$LocalInventory.inv.onlineSync = false;
  // string@388
  // __add__@21
  mpman.$Api.logError("Failed to initialize inventory. Switch back to offline inventory " + string(reg1));
  new dynobj@10325()["code"] = 1;
  // onResult@16131
}

static function <none>(f: other, _: other): mpman.Promise {
  if (reg1.code != 3) {
  }
  if (reg1.code == 9) {
    // itos@24
    // __alloc__@16
    // __add__@21
    mpman.$Api.logError("Inventory query error : " + reg1.code);
    mpman.$Api.log("Switch back to local inventory");
    f.1.onlineSync = false;
    reg1.code = 1;
    // value@16134
    return value(reg1);
  }
  // importCommandResult@37786
  return f.1.importCommandResult(reg1, f.0);
}

static function <none>(_: Function, _: Dynamic): mpman.Promise {
  return reg0(reg1);
}

static function <none>(f: mpman.client.LocalInventory, _: other): mpman.Promise {
  if (reg1.code == 10) {
    var oldChecksum = f.checksum;
    f.inventory = new haxe.ds.StringMap@137();
    while (reg1.changed.length > 0) {
      if (reg1.changed.length <= 0) {
        var item = null;
      }
      item = reg1.changed.array[0];
      0++;
      // fromItemSet@37632
      // set@533
      f.inventory.set(item.l, fromItemSet(item));
    }
    f.invalidateCache = true;
    // recompute@37663
    f.recompute();
    // save@37785
    reg1.code = 0;
    if (f.checksum != reg1.checksum) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      mpman.$Api.log("Inventory resynchronization with " + reg1.checksum + " failed (had " + oldChecksum + ", has " + f.checksum + ") : " + f.checksum);
    } else {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.log("Inventory resynchronization with " + reg1.checksum + " success (had " + oldChecksum + "). Reason: " + reg1.code);
    }
  } else {
    if (reg1.code != 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.logError("Can't resynchronize inventory : " + reg1.code);
      mpman.$Api.log("Switch back to local inventory");
      f.onlineSync = false;
      reg1.code = 1;
    } else {
      // __add__@21
      mpman.$Api.log("Resynchronize with success using " + f.checksum);
    }
  }
  if (reg1.lastVersion != null) {
    f.lastOnlineVersion = reg1.lastVersion;
  }
  // value@16134
  return value(reg1);
}

static function <none>(f: other, _: other) {
  // onResult@16131
}

static function <none>(f: other, _: Dynamic) {
  new dynobj@10325()["code"] = 9;
  // onResult@16131
}

static function <none>(f: other, _: <none>): mpman.Promise {
  // localQuery@37789
  // closure : <none>@37801
  if ((f: other, _: other) -> {
    // onResult@16131
  } == null) {
  } else {
    // closure : <none>@37795
  }
  // handle@16124
  // closure : <none>@37802
  // handleError@16125
  return f.2.localQuery(f.0).handle((f: other, _: other) -> {
    // onResult@16131
  }.<none>).handleError((f: other, _: Dynamic) -> {
    new dynobj@10325()["code"] = 9;
    // onResult@16131
  });
}

static function <none>(f: other, _: other) {
  switch (reg1.code) {
    default:
      // itos@24
      // __alloc__@16
      // __add__@21
    case 0:
      // onResult@16131
  }
}

static function <none>(f: Function, _: Dynamic) {
  // string@388
  // __add__@21
}

static function <none>(f: mpman.Promise, _: other) {
  // onResult@16131
}

static function <none>(f: mpman.Promise, _: Dynamic) {
  new dynobj@10325()["code"] = 9;
  // onResult@16131
}

