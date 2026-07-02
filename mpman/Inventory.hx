// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$DeepLoggingEngine extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.dataStruct = alloc(<none>(alloc_array([missing expr], 0)), true);
    // __add__@21
    // __add__@21
    // format@2503
    // __add__@21
    this.filename = "log/" + logName + "-" + format(now(), "%y-%m-%d");
  }

  dynamic function map2dyn(): Dynamic {
    var dyn = new dynobj@10325();
    if (obj == null) {
    } else {
      if (obj. == null) {
        obj. = obj;
      }
    }
    while (reg5.keys().hasNext()) {
      var k = reg5.keys().next();
      var v = obj.get(k);
      // setField@15989
      setField(dyn, k, v);
    }
    return dyn;
  }
}

class mpman.$FreeItemSetAccess extends hl.Class {

  dynamic function fromItemSet(): other {
    var isa = new mpman.FreeItemSetAccess@32430();
    // set_label@37634
    // set_qty@37636
    // set_quotaReset@37640
    // set_quotaCurrent@37638
    if (isa == null) {
    } else {
      if (isa. == null) {
        isa. = isa;
      }
    }
    return isa;
  }

  dynamic function __constructor__() {}
}

class mpman.$InventoryData extends hl.Class {

  dynamic function __constructor__() {
    this.versions = new haxe.ds.StringMap@137();
  }
}

class mpman.$InventoryQuery extends hl.Enum {
  var DEBUG_DELETE_QUOTA: other;
  var DEBUG_RESET: other;

  dynamic function TRADE(_: <none>, _: <none>, _: Int): other {
    return TRADE(reg0, reg1, reg2, reg3);
  }

  dynamic function DEBUG_TIMESHIFT(): other {
    return DEBUG_TIMESHIFT(reg0);
  }

  dynamic function CLAIM(_: <none>, _: <none>, _: Int): other {
    return CLAIM(reg0, reg1, reg2, reg3);
  }

  dynamic function DEBUG_CLAIM(_: <none>, _: Int): other {
    return DEBUG_CLAIM(reg0, reg1, reg2);
  }

  dynamic function DROP(_: <none>, _: <none>, _: Int): other {
    return DROP(reg0, reg1, reg2, reg3);
  }
}

class mpman.$Inventory extends hl.Class {

  dynamic function query2json(): Dynamic {
    switch (q.constructorIndex) {
      case 0:
        var timestamp = q.0;
        var dataVersion = q.1;
        var label = q.2;
        var qty = q.3;
        return {dataVersion: dataVersion, label: label, qty: qty, timestamp: timestamp, type: "claim"};
        timestamp = q.0;
        dataVersion = q.1;
        label = q.2;
        qty = q.3;
        return {dataVersion: dataVersion, label: label, qty: qty, timestamp: timestamp, type: "drop"};
        timestamp = q.0;
        dataVersion = q.1;
        label = q.2;
        qty = q.3;
        return {dataVersion: dataVersion, label: label, qty: qty, timestamp: timestamp, type: "trade"};
        return {type: "reset"};
        return {type: "delete_quota"};
        var shiftSec = q.0;
        return {shift: shiftSec, type: "timeshift"};
        dataVersion = q.0;
        label = q.1;
        qty = q.2;
        return {dataVersion: dataVersion, label: label, qty: qty, type: "debug_claim"};
    }
    return null;
  }

  dynamic function queryCodeToString(): <none> {
    switch (code) {
      case 0:
        return "SUCCESS";
        return "SUCCESS_OFFLINE";
        return "UNINITIALIZED";
        return "AUTH_MISSING";
        return "INVALID";
        return "TOO_MANY";
        return "NOT_ENOUGH";
        return "QUOTA_REACHED";
        return "INVALID_TIMESTAMP";
        return "INTERNAL";
        return "UNSYNCHRONIZED";
        return "ALREADY_USED";
        return "ALREADY_GOT";
        return "UNAVAILABLE";
        return "VERSION_MISMATCH";
    }
    return null;
  }

  dynamic function __constructor__(_: mpman.InventoryData) {
    this.dle = null;
    this.invalidateCache = false;
    this.checksum = "";
    this.timeshift = 0;
    this.inventory = new haxe.ds.StringMap@137();
    // closure : <none>@37681
    this.now = () -> {
      return sys_time();
    };
    this.quota = true;
    this.debug = false;
    this.data = data;
    this.invalidateCache = true;
    // recompute@37663
    this.recompute();
  }
}

class mpman.Inventory {
  var data: mpman.InventoryData;
  var debug: Bool;
  var quota: Bool;
  var now: Function;
  var inventory: haxe.ds.StringMap;
  var lastTs: Float;
  var timeshift: Float;
  var checksum: <none>;
  var invalidateCache: Bool;
  var dle: mpman.DeepLoggingEngine;

  static function query2json(q: other): Dynamic {
    switch (q.constructorIndex) {
      case 0:
        var timestamp = q.0;
        var dataVersion = q.1;
        var label = q.2;
        var qty = q.3;
        return {dataVersion: dataVersion, label: label, qty: qty, timestamp: timestamp, type: "claim"};
        timestamp = q.0;
        dataVersion = q.1;
        label = q.2;
        qty = q.3;
        return {dataVersion: dataVersion, label: label, qty: qty, timestamp: timestamp, type: "drop"};
        timestamp = q.0;
        dataVersion = q.1;
        label = q.2;
        qty = q.3;
        return {dataVersion: dataVersion, label: label, qty: qty, timestamp: timestamp, type: "trade"};
        return {type: "reset"};
        return {type: "delete_quota"};
        var shiftSec = q.0;
        return {shift: shiftSec, type: "timeshift"};
        dataVersion = q.0;
        label = q.1;
        qty = q.2;
        return {dataVersion: dataVersion, label: label, qty: qty, type: "debug_claim"};
    }
    return null;
  }

  static function queryCodeToString(code: Int): <none> {
    switch (code) {
      case 0:
        return "SUCCESS";
        return "SUCCESS_OFFLINE";
        return "UNINITIALIZED";
        return "AUTH_MISSING";
        return "INVALID";
        return "TOO_MANY";
        return "NOT_ENOUGH";
        return "QUOTA_REACHED";
        return "INVALID_TIMESTAMP";
        return "INTERNAL";
        return "UNSYNCHRONIZED";
        return "ALREADY_USED";
        return "ALREADY_GOT";
        return "UNAVAILABLE";
        return "VERSION_MISMATCH";
    }
    return null;
  }

  static function __constructor__(data: mpman.Inventory, _: mpman.InventoryData) {
    this.dle = null;
    this.invalidateCache = false;
    this.checksum = "";
    this.timeshift = 0;
    this.inventory = new haxe.ds.StringMap@137();
    // closure : <none>@37681
    this.now = () -> {
      return sys_time();
    };
    this.quota = true;
    this.debug = false;
    this.data = data;
    this.invalidateCache = true;
    // recompute@37663
    this.recompute();
  }

  function startDLE(_: <none>) {
    this.dle = new mpman.DeepLoggingEngine@7147(name);
  }

  function fromJson(_: <none>) {
    // doParse@16689
    var jsonObj = new haxe.format.JsonParser@10669(json).doParse();
    this.lastTs = jsonObj.lastTs;
    if (jsonObj.items != null) {
      while (jsonObj.items.get_length() > 0) {
        // get_length@552
        var i = jsonObj.items.array(0);
        0++;
        var item = this.fromItemSet(i);
        // set@533
        this.inventory.set(i["l"], item);
      }
    }
  }

  function getItem(_: <none>): other {
    // get@532
    var it = this.inventory.get(label);
    if (it == null) {
      return null;
    }
    return {label: it.get_label(), quantity: it.get_qty(), quota_count: it.get_quotaCurrent(), quota_reset_timestamp: it.get_quotaReset()};
  }

  function recompute() {
    if (!this.invalidateCache) {
      return;
    }
    this.invalidateCache = false;
    // alloc_array@333
    // <none>@334
    var items = <none>(alloc_array([missing expr], 0));
    if (this.inventory == null) {
    } else {
      if (this.inventory. == null) {
        this.inventory. = this.inventory;
      }
    }
    while (reg11.keys().hasNext()) {
      var k = reg11.keys().next();
      var v = this.inventory.get(k);
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      if (v.get_quotaCurrent() == null) {
      }
      // string@388
      // __add__@21
      if (v.get_quotaReset() == null) {
      }
      // string@388
      // __add__@21
      // push@64
    }
    // closure : <none>@37682
    if ((a: <none>, b: <none>) -> {
      if (b > a) {
        return -1;
      }
      if (a > b) {
        return 1;
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@22113
    }
    // sort@68
    items.sort((a: <none>, b: <none>) -> {
      if (b > a) {
        return -1;
      }
      if (a > b) {
        return 1;
      }
      return 0;
    }.<none>);
    // print@16673
    var inventoryJson = print({items: items}, null, null);
    // encode@403
    this.checksum = encode(inventoryJson);
  }

  function load(): mpman.Promise {
    // value@16134
    return value(true);
  }

  function save(): mpman.Promise {
    // value@16134
    return value(true);
  }

  function toJson(_: other): <none> {
    pretty = if (pretty == null) {
      false;
    } else {
      pretty;
    };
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
    if (pretty) {
    }
    // print@16673
    return print({items: <none>(alloc_array([missing expr], 0)), lastTs: this.lastTs}, null, null);
  }

  function getQuantity(_: <none>): Int {
    // exists@534
    if (!this.inventory.exists(itemLabel)) {
      return 0;
    }
    // get@532
    return this.inventory.get(itemLabel).get_qty();
  }

  function getNextReset(currentTs: Float, itemData: Float, _: other): other {
    if (itemData != null) {
    }
    if (itemData.quota == null) {
      return null;
    }
    if (itemData.quota.reset != null) {
      while (itemData.quota.reset.length > 0) {
        if (itemData.quota.reset.length <= 0) {
          var r = null;
        }
        r = itemData.quota.reset.array[0];
        0++;
        if (r.repeat == null) {
          var resetTs = r.timestamp;
        }
        resetTs = currentTs - r.timestamp / r.repeat * r.repeat + r.timestamp;
        return resetTs;
      }
    }
    return null;
  }

  function checkQuota(itemData: other, claimTs: other, claimQty: Float, throwOnError: Int, update: Bool, _: Bool): Int {
    if (itemData.quota == null) {
      if (throwOnError) {
        // thrown@23
        throw thrown(7)
      }
      return 0;
    }
    if (itemData.quota.nolimit) {
      return claimQty;
    }
    if (itemData.quota.startingTs != null) {
      if (itemData.quota.startingTs != null) {
      }
    }
    if (itemData.quota.startingTs <= claimTs) {
    }
    if (itemData.quota.endingTs != null) {
      if (itemData.quota.endingTs != null) {
        if (throwOnError) {
          // thrown@23
          throw thrown(7)
        }
        return 0;
      }
    }
    // getNextReset@37668
    var nextReset = this.getNextReset(item.get_quotaReset(), claimTs, itemData);
    var resetTs = item.get_quotaReset();
    var quotaCount = item.get_quotaCurrent();
    if (nextReset != null) {
      quotaCount = 0;
      if (update) {
      }
    }
    var qc = if (quotaCount == null) {
      0;
    } else {
      quotaCount;
    };
    if (itemData.quota.limit != null) {
      if (itemData.quota.limit <= qc) {
        if (throwOnError) {
          // thrown@23
          throw thrown(7)
        }
        return 0;
      }
    }
    if (itemData.quota.limit != null) {
      if (qc + claimQty > itemData.quota.limit) {
        claimQty = itemData.quota.limit - qc;
      }
    }
    if (update) {
    }
    return claimQty;
  }

  function checkTimestamp(dataVersion: Float, saveInventory: <none>, _: other): Float {
    saveInventory = if (saveInventory == null) {
      false;
    } else {
      saveInventory;
    };
    if (this.inventory == null) {
    } else {
      if (this.inventory. == null) {
        this.inventory. = this.inventory;
      }
    }
    while (reg9.keys().hasNext()) {
      var name = reg9.keys().next();
      var item = this.inventory.get(name);
      // getItem@37648
      var itemData = this.data.getItem(dataVersion, name);
      if (itemData != null) {
        // getNextReset@37668
        var nextReset = this.getNextReset(item.get_quotaReset(), timestamp, itemData);
        if (nextReset != null) {
        }
      }
    }
    var n = this.now();
    timestamp = n;
    this.lastTs = timestamp;
    if (saveInventory) {
    }
    return timestamp;
  }

  function resetTimestampCheck() {
    this.lastTs = 0;
  }

  function getItemForTrade(it: <none>, _: other): other {
    if (it.item != null) {
      // get@532
      var item = this.inventory.get(it.item);
      if (item != null) {
        if (it.qty <= item.get_qty()) {
          return item;
        }
      }
    }
    if (it.category != null) {
      // getCategory@37650
      while (this.data.getCategory(dataVersion, it.category).length > 0) {
        if (this.data.getCategory(dataVersion, it.category).length <= 0) {
          var itcat = null;
        }
        itcat = this.data.getCategory(dataVersion, it.category).array[0];
        0++;
        // get@532
        item = this.inventory.get(itcat.label);
        if (item != null) {
          if (it.qty <= item.get_qty()) {
            return item;
          }
        }
      }
    }
    return null;
  }

  function removeIfEmpty(item: Float, itemData: other, _: other) {
    if (item.get_qty() > 0) {
      return;
    }
    if (itemData.quota != null) {
      if (!itemData.quota.nolimit) {
        if (itemData.quota.endingTs != null) {
        }
        if (itemData.quota.endingTs != null) {
          return;
        }
      }
    }
    // remove@535
  }

  function reset() {
    this.inventory = new haxe.ds.StringMap@137();
    this.lastTs = 0;
  }

  function ensureGet(_: <none>): other {
    // get@532
    var item = this.inventory.get(label);
    if (item == null) {
      this.invalidateCache = true;
      item = this.newItemSet();
      // set@533
      this.inventory.set(label, item);
    }
    return item;
  }

  function newItemSet(): other {
    if (new mpman.FreeItemSetAccess@32430() == null) {
    } else {
      if (new mpman.FreeItemSetAccess@32430(). == null) {
        new mpman.FreeItemSetAccess@32430(). = new mpman.FreeItemSetAccess@32430();
      }
    }
    return new mpman.FreeItemSetAccess@32430();
  }

  function fromItemSet(_: other): other {
    // fromItemSet@37632
    return fromItemSet(itemSet);
  }

  function internalQuery(update: other, changelist: Bool, _: haxe.ds.StringMap): Bool {
    var begin = this.now();
    // closure capture
    <construct0>().0 = update;
    // closure capture
    <construct0>().1 = changelist;
    // closure capture
    <construct0>().2 = begin;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@37683
    var pushDle = (_: other) -> {
      // add@37630
      reg0.3.dle.add("meta", {begin: reg0.2, end: reg0.3.now(), update: reg0.0});
      if (reg0.1 != null) {
        // map2dyn@37628
        // add@37630
        reg0.3.dle.add("changelist", map2dyn(reg0.1));
      }
      // recompute@37663
      reg0.3.recompute();
      // map2dyn@37628
      // add@37630
      reg0.3.dle.add("inventory after", {checksum: reg0.3.checksum, inventory: map2dyn(reg0.3.inventory), lastTs: reg0.3.lastTs});
      // push@37631
      reg0.3.dle.push();
    };
    if (this.dle != null) {
      // map2dyn@37628
      // add@37630
      this.dle.add("inventory before", {checksum: this.checksum, inventory: map2dyn(this.inventory), lastTs: this.lastTs});
      // query2json@37653
      // add@37630
      this.dle.add("query", query2json(query));
      var version = null;
      switch (query.constructorIndex) {
        case 0:
          var dataVersion = query.1;
          version = dataVersion;
        case 1:
          dataVersion = query.1;
          version = dataVersion;
        case 2:
          dataVersion = query.1;
          version = dataVersion;
        case 6:
          dataVersion = query.0;
          version = dataVersion;
      }
      if (version != null) {
        // get@532
        if (this.data.versions.get(version) != null) {
          // get@532
          // add@37630
          this.dle.add("data set", this.data.versions.get(version));
        }
      }
    }
    var rst = false;
    try {
      switch (query.constructorIndex) {
        case 0:
          var timestamp = query.0;
          dataVersion = query.1;
          var label = query.2;
          var qty = query.3;
          timestamp = timestamp + this.timeshift;
          // getItem@37648
          var itemData = this.data.getItem(dataVersion, label);
          if (qty > 0) {
          }
          if (itemData == null) {
            // thrown@23
            throw thrown(4)
          }
          // get@532
          var item = this.inventory.get(label);
          if (item != null) {
            if (itemData.max <= item.get_qty()) {
              // thrown@23
              throw thrown(5)
            }
          }
          if (item == null) {
            item = this.newItemSet();
          }
          // checkTimestamp@37670
          timestamp = this.checkTimestamp(timestamp, dataVersion, null);
          if (this.quota) {
            // checkQuota@37669
            qty = checkQuota(this, item, itemData, timestamp, qty, true, false);
          }
          if (qty > 0) {
            if (update) {
              this.invalidateCache = true;
              if (this.quota) {
                // checkQuota@37669
              }
              if (item.get_qty() + qty > itemData.max) {
              }
              // set@533
              this.inventory.set(label, item);
              if (changelist != null) {
                // set@533
                changelist.set(item.get_label(), item.toItemSet());
              }
            }
          }
        case 1:
          timestamp = query.0;
          dataVersion = query.1;
          label = query.2;
          qty = query.3;
          timestamp = timestamp + this.timeshift;
          // getItem@37648
          itemData = this.data.getItem(dataVersion, label);
          if (qty > 0) {
          }
          if (itemData == null) {
            // thrown@23
            throw thrown(4)
          }
          // get@532
          item = this.inventory.get(label);
          if (item != null) {
          }
          if (0 > item.get_qty() - qty) {
            // thrown@23
            throw thrown(6)
          }
          // checkTimestamp@37670
          timestamp = this.checkTimestamp(timestamp, dataVersion, null);
          if (update) {
            this.invalidateCache = true;
            // removeIfEmpty@37673
            this.removeIfEmpty(timestamp, item, itemData);
            if (changelist != null) {
              // set@533
              changelist.set(item.get_label(), item.toItemSet());
            }
          }
        case 2:
          timestamp = query.0;
          dataVersion = query.1;
          label = query.2;
          qty = query.3;
          timestamp = timestamp + this.timeshift;
          // getTrade@37649
          var tradeData = this.data.getTrade(dataVersion, label);
          if (qty > 0) {
          }
          if (tradeData == null) {
            // thrown@23
            throw thrown(4)
          }
          // checkTimestamp@37670
          timestamp = this.checkTimestamp(timestamp, dataVersion, null);
          while (tradeData.from.length > 0) {
            if (tradeData.from.length <= 0) {
              var it = null;
            }
            it = tradeData.from.array[0];
            0++;
            // getItemForTrade@37672
            item = this.getItemForTrade(dataVersion, it);
            if (item == null) {
              // thrown@23
              throw thrown(6)
            }
            // getItem@37648
            itemData = this.data.getItem(dataVersion, item.get_label());
            if (itemData == null) {
              // thrown@23
              throw thrown(4)
            }
          }
          while (tradeData.to.length > 0) {
            if (tradeData.to.length <= 0) {
              it = null;
            }
            it = tradeData.to.array[0];
            0++;
            // get@532
            item = this.inventory.get(it.item);
            // getItem@37648
            itemData = this.data.getItem(dataVersion, it.item);
            if (itemData == null) {
              // thrown@23
              throw thrown(4)
            }
            if (tradeData.failOnMax) {
              if (item != null) {
                if (item.get_qty() + qty > itemData.max) {
                  // thrown@23
                  throw thrown(5)
                }
              }
            }
          }
          if (update) {
            this.invalidateCache = true;
            while (tradeData.from.length > 0) {
              if (tradeData.from.length <= 0) {
                it = null;
              }
              it = tradeData.from.array[0];
              0++;
              // getItemForTrade@37672
              item = this.getItemForTrade(dataVersion, it);
              // getItem@37648
              itemData = this.data.getItem(dataVersion, item.get_label());
              if (itemData == null) {
                // thrown@23
                throw thrown(4)
              }
              // removeIfEmpty@37673
              this.removeIfEmpty(timestamp, item, itemData);
              if (changelist != null) {
                // set@533
                changelist.set(item.get_label(), item.toItemSet());
              }
            }
            while (tradeData.to.length > 0) {
              if (tradeData.to.length <= 0) {
                it = null;
              }
              it = tradeData.to.array[0];
              0++;
              // ensureGet@37675
              item = this.ensureGet(it.item);
              if (changelist != null) {
                // set@533
                changelist.set(item.get_label(), item.toItemSet());
              }
            }
          }
        case 3:
          if (!this.debug) {
            // thrown@23
            throw thrown(4)
          }
          if (update) {
            this.invalidateCache = true;
            // reset@37674
            this.reset();
            if (changelist != null) {
              // clear@541
              changelist.clear();
            }
            if (this.dle != null) {
              // add@37630
              this.dle.add("reset", "true");
              pushDle();
            }
            return true;
          }
        case 4:
          if (!this.debug) {
            // thrown@23
            throw thrown(4)
          }
        case 5:
          var timeshiftSec = query.0;
          if (!this.debug) {
            // thrown@23
            throw thrown(4)
          }
          this.timeshift = timeshiftSec;
        case 6:
          dataVersion = query.0;
          label = query.1;
          qty = query.2;
          if (!this.debug) {
            // thrown@23
            throw thrown(4)
          }
          // getItem@37648
          itemData = this.data.getItem(dataVersion, label);
          if (qty > 0) {
          }
          if (itemData == null) {
            // thrown@23
            throw thrown(4)
          }
          // get@532
          item = this.inventory.get(label);
          if (item != null) {
            if (itemData.max <= item.get_qty()) {
              // thrown@23
              throw thrown(5)
            }
          }
          if (update) {
            if (item == null) {
              item = this.newItemSet();
            }
            if (qty > 0) {
              this.invalidateCache = true;
              if (item.get_qty() + qty > itemData.max) {
              }
              // set@533
              this.inventory.set(label, item);
              if (changelist != null) {
                // set@533
                changelist.set(item.get_label(), item.toItemSet());
              }
            }
          }
      }
      if (this.dle != null) {
        pushDle();
      }
      return false;
    }
    // caught@2493
    var e = caught(thrown(5)).__exceptionMessage();
    if (this.dle != null) {
      // string@388
      // __add__@21
      // add@37630
      this.dle.add("exception", "" + string(e));
      pushDle();
    }
    // thrown@23
    throw thrown(e)
  }

  function check(_: other): Int {
    try {
      // internalQuery@37678
      return 0;
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hl.BaseType)) {
      var e = caught([missing expr]).__exceptionMessage();
      return e;
    }
    throw [missing expr]
  }

  function query(_: hl.types.ArrayObj): mpman.Promise {
    var errorCode = 0;
    var changelist = new haxe.ds.StringMap@137();
    var rst = false;
    while (queries.length > 0) {
      if (queries.length <= 0) {
        var q = null;
      }
      q = queries.array[0];
      0++;
      try {
        // internalQuery@37678
        var r = this.internalQuery(q, true, changelist);
        if (!rst) {
          rst = r;
        }
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(queries.array[0]).__exceptionMessage(), hl.BaseType)) {
        var e = caught(queries.array[0]).__exceptionMessage();
        if (errorCode == 0) {
          errorCode = e;
        }
      }
      throw queries.array[0]
    }
    // recompute@37663
    this.recompute();
    // alloc_array@333
    // <none>@334
    if (changelist == null) {
    } else {
      if (changelist. == null) {
        changelist. = changelist;
      }
    }
    while (reg23.keys().hasNext()) {
      var k = reg23.keys().next();
      var v = changelist.get(k);
      // push@64
    }
    new dynobj@10325()["code"] = errorCode;
    new dynobj@10325()["reset"] = rst;
    new dynobj@10325()["changed"] = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["checksum"] = this.checksum;
    var result = new dynobj@10325();
    // value@16134
    return value(result);
  }
}

class mpman.InventoryData {
  var versions: haxe.ds.StringMap;

  static function __constructor__(_: mpman.InventoryData) {
    this.versions = new haxe.ds.StringMap@137();
  }

  function lastVersion(): <none> {
    var e = new EReg@256("\.", "g");
    var last = "";
    // keys@536
    var v = this.versions.keys();
    while (v.hasNext()) {
      v = v.next();
      if (last != null) {
        // replace@614
        // replace@614
      }
      if (e.replace(v, "") > e.replace(last, "")) {
        last = v;
      }
    }
    return last;
  }

  function fromJson(_: <none>) {
    // doParse@16689
    var jsonObj = new haxe.format.JsonParser@10669(json).doParse();
    while (jsonObj.versions.get_length() > 0) {
      // get_length@552
      var v = jsonObj.versions.array(0);
      0++;
      // load@37646
      this.load(v);
    }
  }

  function load(_: other) {
    while (data.trades.length > 0) {
      if (data.trades.length <= 0) {
        var t = null;
      }
      t = data.trades.array[0];
      0++;
      if (t.failOnMax == null) {
        t.failOnMax = true;
      }
      // set@533
      new haxe.ds.StringMap@137().set(t.label, t);
    }
    var version = {categories: new haxe.ds.StringMap@137(), items: new haxe.ds.StringMap@137(), trades: new haxe.ds.StringMap@137(), version: data.dataVersion};
    while (data.items.length > 0) {
      if (data.items.length <= 0) {
        var i = null;
      }
      i = data.items.array[0];
      0++;
      // set@533
      version.items.set(i.label, i);
      if (i.category != null) {
        // get@532
        var cat = version.categories.get(i.category);
        if (cat == null) {
          // alloc_array@333
          // <none>@334
          cat = <none>(alloc_array([missing expr], 0));
          // set@533
          version.categories.set(i.category, cat);
        }
        // push@64
      }
    }
    // set@533
    this.versions.set(data.dataVersion, version);
  }

  function clear() {
    this.versions = new haxe.ds.StringMap@137();
  }

  function getItem(label: <none>, _: <none>): other {
    // get@532
    var v = this.versions.get(version);
    if (v == null) {
      return null;
    }
    // get@532
    return v.items.get(label);
  }

  function getTrade(label: <none>, _: <none>): other {
    // get@532
    var v = this.versions.get(version);
    if (v == null) {
      return null;
    }
    // get@532
    return v.trades.get(label);
  }

  function getCategory(label: <none>, _: <none>): hl.types.ArrayObj {
    // get@532
    var v = this.versions.get(version);
    if (v == null) {
      return null;
    }
    // get@532
    return v.categories.get(label);
  }

  function toJson(_: other): <none> {
    pretty = if (pretty == null) {
      true;
    } else {
      pretty;
    };
    // alloc_array@333
    // <none>@334
    if (this.versions == null) {
    } else {
      if (this.versions. == null) {
        this.versions. = this.versions;
      }
    }
    while (reg10.keys().hasNext()) {
      var k = reg10.keys().next();
      var v = this.versions.get(k);
      // alloc_array@333
      // <none>@334
      if (v.items == null) {
      }
      if (v.items. == null) {
        v.items. = v.items;
      }
      while (reg23.keys().hasNext()) {
        var ki = reg23.keys().next();
        var vi = v.items.get(ki);
        // push@64
      }
      // alloc_array@333
      // <none>@334
      if (v.trades == null) {
      }
      if (v.trades. == null) {
        v.trades. = v.trades;
      }
      while (reg23.keys().hasNext()) {
        var kt = reg23.keys().next();
        var vt = v.trades.get(kt);
        // push@64
      }
      // push@64
    }
    if (pretty) {
    }
    // print@16673
    return print({versions: <none>(alloc_array([missing expr], 0))}, null, null);
  }
}

class mpman.DeepLoggingEngine {
  var dataStruct: hl.types.ArrayDyn;
  var filename: <none>;

  static function __constructor__(logName: mpman.DeepLoggingEngine, _: <none>) {
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.dataStruct = alloc(<none>(alloc_array([missing expr], 0)), true);
    // __add__@21
    // __add__@21
    // format@2503
    // __add__@21
    this.filename = "log/" + logName + "-" + format(now(), "%y-%m-%d");
  }

  static function map2dyn(obj: haxe.ds.StringMap): Dynamic {
    var dyn = new dynobj@10325();
    if (obj == null) {
    } else {
      if (obj. == null) {
        obj. = obj;
      }
    }
    while (reg5.keys().hasNext()) {
      var k = reg5.keys().next();
      var v = obj.get(k);
      // setField@15989
      setField(dyn, k, v);
    }
    return dyn;
  }

  function add(data: <none>, _: Dynamic) {
    // push@559
  }

  function push() {
    try {
      // exists@407
      if (!exists("log")) {
        // createDirectory@444
        createDirectory("log");
      }
      // append@16003
      var fo = append(this.filename, null);
      // print@16673
      // __add__@21
      // writeString@476
      fo.writeString(print(this.dataStruct, null, null) + "
", null);
      // close@482
      fo.close();
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // string@388
    // __add__@21
    mpman.$Api.logError("Can't write DLE data : " + string(e));
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.dataStruct = alloc(<none>(alloc_array([missing expr], 0)), true);
  }
}

class mpman.FreeItemSetAccess {
  var label: <none>;
  var qty: Int;
  var quotaCurrent: other;
  var quotaReset: other;
  var : other;

  static function fromItemSet(itemSet: other): other {
    var isa = new mpman.FreeItemSetAccess@32430();
    // set_label@37634
    // set_qty@37636
    // set_quotaReset@37640
    // set_quotaCurrent@37638
    if (isa == null) {
    } else {
      if (isa. == null) {
        isa. = isa;
      }
    }
    return isa;
  }

  static function __constructor__(_: mpman.FreeItemSetAccess) {}

  function get_label(): <none> {
    return this.label;
  }

  function set_label(_: <none>): <none> {
    this.label = label;
    return label;
  }

  function get_qty(): Int {
    return this.qty;
  }

  function set_qty(_: Int): Int {
    this.qty = qty;
    return qty;
  }

  function get_quotaCurrent(): other {
    return this.quotaCurrent;
  }

  function set_quotaCurrent(_: other): other {
    this.quotaCurrent = quota;
    return quota;
  }

  function get_quotaReset(): other {
    return this.quotaReset;
  }

  function set_quotaReset(_: other): other {
    this.quotaReset = reset;
    return reset;
  }

  function toItemSet(): other {
    // get_label@37633
    // get_qty@37635
    // get_quotaReset@37639
    // get_quotaCurrent@37637
    return {l: this.get_label(), q: this.get_qty(), q_c: this.get_quotaCurrent(), q_r: this.get_quotaReset()};
  }
}

static function <none>(): Float {
  return sys_time();
}

static function <none>(a: <none>, b: <none>): Int {
  if (b > a) {
    return -1;
  }
  if (a > b) {
    return 1;
  }
  return 0;
}

static function <none>(_: other) {
  // add@37630
  reg0.3.dle.add("meta", {begin: reg0.2, end: reg0.3.now(), update: reg0.0});
  if (reg0.1 != null) {
    // map2dyn@37628
    // add@37630
    reg0.3.dle.add("changelist", map2dyn(reg0.1));
  }
  // recompute@37663
  reg0.3.recompute();
  // map2dyn@37628
  // add@37630
  reg0.3.dle.add("inventory after", {checksum: reg0.3.checksum, inventory: map2dyn(reg0.3.inventory), lastTs: reg0.3.lastTs});
  // push@37631
  reg0.3.dle.push();
}

