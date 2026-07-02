// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$StoragePlayerAccess extends hl.Class {

  dynamic function isFiltering(it: st.ItemBase): Bool {
    if (filter == null) {
      return true;
    }
    switch (filter.constructorIndex) {
      case 0:
        return true;
        return false;
        var l = filter.0;
        // getKind@6667
        // contains@73
        return l.contains(it.getKind());
        var t = filter.0;
        // isType@6650
        return it.isType(t);
        var att = filter.0;
        // hasAttribute@6679
        return it.hasAttribute(att);
        t = filter.0;
        // hasTag@6651
        return it.hasTag(t);
        var b = filter.0;
        // getInfo@6670
        while (it.getInfo().props.compatibleBuildings.length > 0) {
          reg11++;
          if (it.getInfo().props.compatibleBuildings.length <= 0) {
          }
          if (it.getInfo().props.compatibleBuildings.array[0].building == b) {
            break;
          }
        }
        if (it.getInfo().props.compatibleBuildings.array[0] != null) {
        }
        return false;
    }
    return false;
  }

  dynamic function __constructor__(inputConfig: st.Storage, outputConfig: other, _: other) {
    this.storage = st;
    this.input = inputConfig;
    this.output = outputConfig;
  }
}

class logic.$ItemAllow extends hl.Enum {
  var All: other;
  var None: other;

  dynamic function Type(): other {
    return Type(reg0);
  }

  dynamic function Kind(): other {
    return Kind(reg0);
  }

  dynamic function Attribute(): other {
    return Attribute(reg0);
  }

  dynamic function CompatibleBuilding(): other {
    return CompatibleBuilding(reg0);
  }

  dynamic function Tag(): other {
    return Tag(reg0);
  }
}

class logic.StoragePlayerAccess {
  var storage: st.Storage;
  var input: other;
  var output: other;
  var : other;

  static function isFiltering(filter: other, it: st.ItemBase): Bool {
    if (filter == null) {
      return true;
    }
    switch (filter.constructorIndex) {
      case 0:
        return true;
        return false;
        var l = filter.0;
        // getKind@6667
        // contains@73
        return l.contains(it.getKind());
        var t = filter.0;
        // isType@6650
        return it.isType(t);
        var att = filter.0;
        // hasAttribute@6679
        return it.hasAttribute(att);
        t = filter.0;
        // hasTag@6651
        return it.hasTag(t);
        var b = filter.0;
        // getInfo@6670
        while (it.getInfo().props.compatibleBuildings.length > 0) {
          reg11++;
          if (it.getInfo().props.compatibleBuildings.length <= 0) {
          }
          if (it.getInfo().props.compatibleBuildings.array[0].building == b) {
            break;
          }
        }
        if (it.getInfo().props.compatibleBuildings.array[0] != null) {
        }
        return false;
    }
    return false;
  }

  static function __constructor__(st: logic.StoragePlayerAccess, inputConfig: st.Storage, outputConfig: other, _: other) {
    this.storage = st;
    this.input = inputConfig;
    this.output = outputConfig;
  }

  function getContent(): hl.types.ArrayObj {
    // getContent@7134
    return this.storage.getContent();
  }

  function clear() {
    // clear@7143
    this.storage.clear();
  }

  function store(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    // store@7144
    this.storage.store(i, count);
  }

  function storeAll(_: hl.types.ArrayObj) {
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      this.store(i.it, i.count);
    }
  }

  function tryConsume(count: st.ItemBase, _: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    // tryConsume@7146
    return this.storage.tryConsume(i, count);
  }

  function consume(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (!this.tryConsume(i, count)) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Failed to consume !!!");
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
      logError("spacecraft", getVersion(), "Failed to consume !!!", false, new dynobj@10325(), null, null);
    }
  }

  function consumeAll(_: hl.types.ArrayObj): Bool {
    if (this.storage == null) {
    } else {
      if (this.storage. == null) {
        this.storage. = this.storage;
      }
    }
    // containsAll@28021
    if (!containsAll(this.storage, items)) {
      return false;
    }
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // consume@19622
      this.consume(i.it, i.count);
    }
    return true;
  }

  function getCapacities(): other {
    return this.storage.<field46>();
  }

  function storableCount(_: st.ItemBase): Int {
    // isFiltering@19627
    if (!isFiltering(this.input, i)) {
      return 0;
    }
    return this.storage.<field48>(i);
  }

  function consumableCount(_: st.ItemBase): Int {
    // isFiltering@19627
    if (!isFiltering(this.output, i)) {
      return 0;
    }
    // consumableCount@7141
    return this.storage.consumableCount(i);
  }
}

