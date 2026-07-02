// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.$WatchData extends hl.Class {

  dynamic function compare(w2: shiro.debug.WatchData): Int {
    // dyn_compare@16406
    var r = dyn_compare(w1.logicName, w2.logicName);
    if (r == 0) {
      // dyn_compare@16406
      r = dyn_compare(w1.displayName, w2.displayName);
    }
    if (r == 0) {
      if (w1.category == null) {
      }
      if (w2.category != null) {
      } else {
        if (w1.category != null) {
        }
        if (w2.category == null) {
        } else {
          // dyn_compare@16406
        }
      }
      r = dyn_compare(w1.category, w2.category);
    }
    return r;
  }

  dynamic function __constructor__(displayName: <none>, category: <none>, _: <none>) {
    this.logicName = logicName;
    this.displayName = displayName;
    this.category = category;
  }
}

class shiro.debug.WatchData {
  var logicName: <none>;
  var displayName: <none>;
  var category: <none>;

  static function compare(w1: shiro.debug.WatchData, w2: shiro.debug.WatchData): Int {
    // dyn_compare@16406
    var r = dyn_compare(w1.logicName, w2.logicName);
    if (r == 0) {
      // dyn_compare@16406
      r = dyn_compare(w1.displayName, w2.displayName);
    }
    if (r == 0) {
      if (w1.category == null) {
      }
      if (w2.category != null) {
      } else {
        if (w1.category != null) {
        }
        if (w2.category == null) {
        } else {
          // dyn_compare@16406
        }
      }
      r = dyn_compare(w1.category, w2.category);
    }
    return r;
  }

  static function __constructor__(logicName: shiro.debug.WatchData, displayName: <none>, category: <none>, _: <none>) {
    this.logicName = logicName;
    this.displayName = displayName;
    this.category = category;
  }

  function getValue(): <none> {
    // eval@27529
    // format@27532
    return format(eval(this.logicName), null);
  }

  function load(_: shiro.debug.WatchData): Bool {
    // compare@9404
    var modified = if (compare(this, w) != 0) {
      true;
    } else {
      false;
    };
    this.displayName = w.displayName;
    this.category = w.category;
    return modified;
  }
}

class shiro.debug.$GenWatchData extends hl.Class {

  dynamic function __constructor__(displayName: <none>, category: <none>, _: <none>) {
    this.lastSetTime = 0;
    this.hasValue = false;
    // __constructor__@9405
    __constructor__(this, logicName, displayName, category);
  }
}

class shiro.debug.$GenWatchObj extends hl.Class {

  dynamic function __constructor__(displayName: <none>, category: <none>, _: <none>) {
    this.hasValues = false;
    // alloc_array@333
    // <none>@334
    this.values = <none>(alloc_array([missing expr], 0));
    this.timeout = 0;
    // __constructor__@9405
    __constructor__(this, logicName, displayName, category);
  }
}

class shiro.debug.GenWatchObj extends shiro.debug.WatchData {
  var enable: Bool;
  var timeout: Float;
  var values: hl.types.ArrayObj;
  var hasValues: Bool;

  static function __constructor__(logicName: shiro.debug.GenWatchObj, displayName: <none>, category: <none>, _: <none>) {
    this.hasValues = false;
    // alloc_array@333
    // <none>@334
    this.values = <none>(alloc_array([missing expr], 0));
    this.timeout = 0;
    // __constructor__@9405
    __constructor__(this, logicName, displayName, category);
  }

  function set(objId: Dynamic, _: <none>) {
    var index = -1;
    while (this.values.length > 0) {
      reg9++;
      if (this.values.length <= 0) {
      }
      if (this.values.array[0].objId == objId) {
        index = 0;
        break;
      }
    }
    if (0 <= index) {
      if (this.values.length <= index) {
      }
      // set@9411
      this.values.array[index].data.set(v);
    } else {
      var objIdStr = if (objId == null) {
        "";
      } else {
        // __add__@21
        ":" + objId;
      };
      if (this.displayName == null) {
      }
      // push@64
      // set@9411
      new shiro.debug.GenWatchData@19655(this.logicName, this.displayName, this.category).set(v);
    }
    this.hasValues = true;
  }

  function getValue(): <none> {
    if (!this.hasValues) {
      // thrown@23
      throw thrown("Unknown")
    }
    // alloc_array@333
    // <none>@334
    while (this.values.length > 0) {
      if (this.values.length <= 0) {
        var v = null;
      }
      v = this.values.array[0];
      var k = 0;
      k++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // getValue@9412
      // format@27532
      // __add__@21
      // push@64
    }
    // join@61
    return <none>(alloc_array([missing expr], 0)).join("
");
  }

  function getValuesCount(): Int {
    var expireTime = sys_time() - this.timeout;
    var vid = this.values.length;
    while (vid > 0) {
      reg5--;
      if (this.values.length <= reg5) {
        var v = null;
      }
      v = this.values.array[reg5];
      // remove@74
    }
    return this.values.length;
  }

  function getWatchData(_: Int): shiro.debug.GenWatchData {
    if (this.values.length <= index) {
    }
    return this.values.array[index].data;
  }

  function get_enable(): Bool {
    if (shiro.debug.$VarWatcher.activeView > 0) {
      if (shiro.debug.$VarWatcher.inEditMode <= 0) {
        // isCategoryEnabled@27495
      }
      if (isCategoryEnabled(this.category)) {
        // isCategoryExpanded@27496
        if (isCategoryExpanded(this.category)) {
          return true;
        }
      }
    }
    return false;
  }
}

class shiro.debug.$CategoryData extends hl.Class {

  dynamic function compareId(cid2: <none>): Int {
    if (cid1 == null) {
      if (cid2 != null) {
        return -1;
      }
    }
    if (cid1 != null) {
      if (cid2 == null) {
        return 1;
      }
    }
    // dyn_compare@16406
    return dyn_compare(cid1, cid2);
  }

  dynamic function compare(c2: shiro.debug.CategoryData): Int {
    if (c1.id == null) {
    }
    var r = if (c2.id != null) {
      -1;
    } else {
      if (c1.id != null) {
      }
      if (c2.id == null) {
        1;
      } else {
        // dyn_compare@16406
        dyn_compare(c1.id, c2.id);
      };
    };
    if (r == 0) {
      // dyn_compare@16406
      r = dyn_compare(c1.displayName, c2.displayName);
    }
    if (r == 0) {
      // dyn_compare@16406
      r = dyn_compare(c1.condition, c2.condition);
    }
    return r;
  }

  dynamic function __constructor__(displayName: <none>, condition: <none>, _: <none>) {
    this.id = id;
    this.displayName = displayName;
    this.condition = condition;
  }
}

class shiro.debug.CategoryData {
  var id: <none>;
  var displayName: <none>;
  var condition: <none>;

  static function compareId(cid1: <none>, cid2: <none>): Int {
    if (cid1 == null) {
      if (cid2 != null) {
        return -1;
      }
    }
    if (cid1 != null) {
      if (cid2 == null) {
        return 1;
      }
    }
    // dyn_compare@16406
    return dyn_compare(cid1, cid2);
  }

  static function compare(c1: shiro.debug.CategoryData, c2: shiro.debug.CategoryData): Int {
    if (c1.id == null) {
    }
    var r = if (c2.id != null) {
      -1;
    } else {
      if (c1.id != null) {
      }
      if (c2.id == null) {
        1;
      } else {
        // dyn_compare@16406
        dyn_compare(c1.id, c2.id);
      };
    };
    if (r == 0) {
      // dyn_compare@16406
      r = dyn_compare(c1.displayName, c2.displayName);
    }
    if (r == 0) {
      // dyn_compare@16406
      r = dyn_compare(c1.condition, c2.condition);
    }
    return r;
  }

  static function __constructor__(id: shiro.debug.CategoryData, displayName: <none>, condition: <none>, _: <none>) {
    this.id = id;
    this.displayName = displayName;
    this.condition = condition;
  }

  function isConditionValid(): Bool {
    if (this.condition == "false") {
      return false;
    }
    if (this.condition != null) {
      if (this.condition != "") {
      }
    }
    if (this.condition == "true") {
      return true;
    }
    try {
      // evalCondition@27528
      return evalCondition(this.condition);
    }
    if (true) {
      return false;
    }
    throw [missing expr]
  }

  function load(_: shiro.debug.CategoryData): Bool {
    // compare@12592
    var modified = if (compare(this, c) != 0) {
      true;
    } else {
      false;
    };
    this.displayName = c.displayName;
    this.condition = c.condition;
    return modified;
  }
}

class shiro.debug.$VarWatcherConfig extends hl.Class {

  dynamic function __constructor__() {
    // clear@27502
    this.clear();
    // alloc_array@333
    // <none>@334
    this.genWatches = <none>(alloc_array([missing expr], 0));
  }
}

// <failed to decompile class shiro.debug.$VarWatcher>

class shiro.debug.VarWatcherConfig {
  var categories: hl.types.ArrayObj;
  var categoriesChanged: Bool;
  var perCategories: hl.types.ArrayObj;
  var locCategories: hl.types.ArrayObj;
  var watches: hl.types.ArrayObj;
  var watchesChanged: Bool;
  var perWatches: hl.types.ArrayObj;
  var locWatches: hl.types.ArrayObj;
  var categoriesEnabled: hl.types.ArrayObj;
  var categoriesExpanded: hl.types.ArrayObj;
  var defaultCategory: shiro.debug.CategoryData;
  var genWatches: hl.types.ArrayObj;

  static function __constructor__(_: shiro.debug.VarWatcherConfig) {
    // clear@27502
    this.clear();
    // alloc_array@333
    // <none>@334
    this.genWatches = <none>(alloc_array([missing expr], 0));
  }

  function clear() {
    // alloc_array@333
    // <none>@334
    this.categories = <none>(alloc_array([missing expr], 0));
    this.categoriesChanged = true;
    // alloc_array@333
    // <none>@334
    this.perCategories = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.locCategories = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.watches = <none>(alloc_array([missing expr], 0));
    this.watchesChanged = true;
    // alloc_array@333
    // <none>@334
    this.perWatches = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.locWatches = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.categoriesEnabled = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.categoriesExpanded = <none>(alloc_array([missing expr], 0));
    this.defaultCategory = new shiro.debug.CategoryData@2127(null, "No category", null);
  }

  function get_categories(): hl.types.ArrayObj {
    if (this.categoriesChanged) {
      // copy@78
      this.categories = this.perCategories.copy();
      while (this.locCategories.length > 0) {
        if (this.locCategories.length <= 0) {
          var cat = null;
        }
        cat = this.locCategories.array[0];
        0++;
        var index = -1;
        while (this.categories.length > 0) {
          reg13++;
          if (this.categories.length <= 0) {
          }
          if (this.categories.array[0].id == cat.id) {
            index = 0;
            break;
          }
        }
        if (0 <= index) {
          if (this.categories.length <= index) {
            // __expand@84
            this.categories.__expand(index);
          }
          this.categories.array[index] = cat;
        }
        // push@64
      }
      var defaultIndex = -1;
      while (this.categories.length > 0) {
        reg11++;
        if (this.categories.length <= 0) {
        }
        if (this.categories.array[0].id == null) {
          defaultIndex = 0;
          break;
        }
      }
      if (0 > defaultIndex) {
        // push@64
      }
    }
    return this.categories;
  }

  function get_watches(): hl.types.ArrayObj {
    if (this.watchesChanged) {
      // copy@78
      this.watches = this.perWatches.copy();
      while (this.locWatches.length > 0) {
        if (this.locWatches.length <= 0) {
          var wat = null;
        }
        wat = this.locWatches.array[0];
        0++;
        var index = -1;
        while (this.watches.length > 0) {
          reg13++;
          if (this.watches.length <= 0) {
          }
          if (this.watches.array[0].logicName == wat.logicName) {
            index = 0;
            break;
          }
        }
        if (0 <= index) {
          if (this.watches.length <= index) {
            // __expand@84
            this.watches.__expand(index);
          }
          this.watches.array[index] = wat;
        }
        // push@64
      }
      while (this.genWatches.length > 0) {
        if (this.genWatches.length <= 0) {
          wat = null;
        }
        wat = this.genWatches.array[0];
        0++;
        // push@64
      }
    }
    return this.watches;
  }

  function addCategory(displayName: <none>, condition: <none>, origin: <none>, _: other): Bool {
    if (condition == "") {
      condition = null;
    }
    var cdata = new shiro.debug.CategoryData@2127(id, displayName, condition);
    if (origin.constructorIndex == 1) {
      var perIndex = -1;
      while (this.perCategories.length > 0) {
        reg15++;
        if (this.perCategories.length <= 0) {
        }
        // compare@12592
        if (compare(this.perCategories.array[0], cdata) == 0) {
          perIndex = 0;
          break;
        }
      }
      if (0 > perIndex) {
        // compare@12592
      }
      if (compare(this.defaultCategory, cdata) == 0) {
        // removeCategory@27506
        return this.removeCategory(id, [unknown enum variant]);
      }
    }
    switch (origin.constructorIndex) {
      case 0:
        var cats = this.perCategories;
      case 1:
        cats = this.locCategories;
    }
    var index = -1;
    while (cats.length > 0) {
      reg15++;
      if (cats.length <= 0) {
      }
      if (id == cats.array[0].id) {
        index = 0;
        break;
      }
    }
    if (0 <= index) {
      var cat = if (cats.length <= index) {
        null;
      } else {
        cats.array[index];
      };
      // load@12591
      return cat.load(cdata);
    }
    // push@64
    this.categoriesChanged = true;
    return true;
  }

  function removeCategory(origin: <none>, _: other): Bool {
    switch (origin.constructorIndex) {
      case 0:
        var cats = this.perCategories;
      case 1:
        cats = this.locCategories;
    }
    var index = -1;
    while (cats.length > 0) {
      reg8++;
      if (cats.length <= 0) {
      }
      if (id == cats.array[0].id) {
        index = 0;
        break;
      }
    }
    if (0 <= index) {
      if (cats.length <= index) {
      }
      // remove@74
      this.categoriesChanged = true;
      return true;
    }
    return false;
  }

  function toggleCategoryEnabled(b: <none>, _: Bool): Bool {
    // toggleExist@27535
    return toggleExist(this.categoriesEnabled, id, b);
  }

  function isCategoryEnabled(_: <none>): Bool {
    // contains@73
    return this.categoriesEnabled.contains(id);
  }

  function toggleCategoryExpanded(b: <none>, _: Bool): Bool {
    // toggleExist@27535
    return toggleExist(this.categoriesExpanded, id, b);
  }

  function isCategoryExpanded(_: <none>): Bool {
    // contains@73
    return this.categoriesExpanded.contains(id);
  }

  function addWatch(displayName: <none>, category: <none>, origin: <none>, _: other): Bool {
    if (category == "") {
      category = null;
    }
    var wdata = new shiro.debug.WatchData@1562(logicName, displayName, category);
    if (origin.constructorIndex == 1) {
      var perIndex = -1;
      while (this.perWatches.length > 0) {
        reg15++;
        if (this.perWatches.length <= 0) {
        }
        // compare@9404
        if (compare(this.perWatches.array[0], wdata) == 0) {
          perIndex = 0;
          break;
        }
      }
      if (0 <= perIndex) {
        // removeWatch@27512
        return this.removeWatch(logicName, [unknown enum variant]);
      }
    }
    switch (origin.constructorIndex) {
      case 0:
        var wats = this.perWatches;
      case 1:
        wats = this.locWatches;
    }
    var index = -1;
    while (wats.length > 0) {
      reg15++;
      if (wats.length <= 0) {
      }
      if (logicName == wats.array[0].logicName) {
        index = 0;
        break;
      }
    }
    if (0 <= index) {
      var wat = if (wats.length <= index) {
        null;
      } else {
        wats.array[index];
      };
      // load@9403
      return wat.load(wdata);
    }
    // push@64
    this.watchesChanged = true;
    return true;
  }

  function removeWatch(origin: <none>, _: other): Bool {
    switch (origin.constructorIndex) {
      case 0:
        var wats = this.perWatches;
      case 1:
        wats = this.locWatches;
    }
    var index = -1;
    while (wats.length > 0) {
      reg8++;
      if (wats.length <= 0) {
      }
      if (logicName == wats.array[0].logicName) {
        index = 0;
        break;
      }
    }
    if (0 <= index) {
      if (wats.length <= index) {
      }
      // remove@74
      this.watchesChanged = true;
      return true;
    }
    return false;
  }

  function addGenWatch(displayName: <none>, category: <none>, _: <none>): shiro.debug.GenWatchObj {
    var gen = new shiro.debug.GenWatchObj@1566(logicName, displayName, category);
    // push@64
    return gen;
  }

  function loadFromJson(origin: Dynamic, _: other) {
    if (jsonConfig["categories"] != null) {
      // isOfType@387
      if (isOfType(jsonConfig["categories"], hl.types.$ArrayBase)) {
        while (jsonConfig["categories"].get_length() > 0) {
          // get_length@552
          var c = jsonConfig["categories"].array(0);
          0++;
          // addCategory@27505
        }
      }
    }
    if (jsonConfig["watches"] != null) {
      // isOfType@387
      if (isOfType(jsonConfig["watches"], hl.types.$ArrayBase)) {
        while (jsonConfig["watches"].get_length() > 0) {
          // get_length@552
          var w = jsonConfig["watches"].array(0);
          0++;
          // addWatch@27511
        }
      }
    }
    if (origin.constructorIndex == 1) {
      if (jsonConfig["categoriesEnabled"] != null) {
        // isOfType@387
        if (isOfType(jsonConfig["categoriesEnabled"], hl.types.$ArrayBase)) {
          while (jsonConfig["categoriesEnabled"].get_length() > 0) {
            // get_length@552
            c = jsonConfig["categoriesEnabled"].array(0);
            0++;
            // toggleCategoryEnabled@27507
          }
        }
      }
      if (jsonConfig["categoriesExpanded"] != null) {
        // isOfType@387
        if (isOfType(jsonConfig["categoriesExpanded"], hl.types.$ArrayBase)) {
          while (jsonConfig["categoriesExpanded"].get_length() > 0) {
            // get_length@552
            c = jsonConfig["categoriesExpanded"].array(0);
            0++;
            // toggleCategoryExpanded@27509
          }
        }
      }
    }
  }

  function toJsonString(cfilter: other, wfilter: Function, _: Function): <none> {
    switch (origin.constructorIndex) {
      case 0:
        var cats = this.perCategories;
      case 1:
        cats = this.locCategories;
    }
    switch (origin.constructorIndex) {
      case 0:
        var wats = this.perWatches;
      case 1:
        wats = this.locWatches;
    }
    // closure : <none>@27536
    if ((w1: shiro.debug.WatchData, w2: shiro.debug.WatchData) -> {
      if (w1.category == null) {
        if (w2.category != null) {
          return -1;
        }
      }
      if (w1.category != null) {
        if (w2.category == null) {
          return 1;
        }
      }
      // dyn_compare@16406
      return dyn_compare(w1.category, w2.category);
    } == null) {
    } else {
      // closure : <none>@27537
    }
    // sort@24926
    sort(wats, (w1: shiro.debug.WatchData, w2: shiro.debug.WatchData) -> {
      if (w1.category == null) {
        if (w2.category != null) {
          return -1;
        }
      }
      if (w1.category != null) {
        if (w2.category == null) {
          return 1;
        }
      }
      // dyn_compare@16406
      return dyn_compare(w1.category, w2.category);
    }.<none>);
    var obj = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    // alloc@626
    var objcats = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (cats.length > 0) {
      if (cats.length <= 0) {
        var cat = null;
      }
      cat = cats.array[0];
      0++;
      if (cfilter != null) {
      }
      if (cfilter(cat)) {
        var c = {id: cat.id};
        if (cat.displayName != null) {
          if (cat.displayName != "") {
            // setField@15989
            setField(c, "displayName", cat.displayName);
          }
        }
        if (cat.condition != null) {
          if (cat.condition != "") {
            // setField@15989
            setField(c, "condition", cat.condition);
          }
        }
        // push@559
      }
    }
    // get_length@552
    if (objcats.get_length() > 0) {
      // setField@15989
      setField(obj, "categories", objcats);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    var objwats = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (wats.length > 0) {
      if (wats.length <= 0) {
        var wat = null;
      }
      wat = wats.array[0];
      0++;
      if (wfilter != null) {
      }
      if (wfilter(wat)) {
        var w = {logicName: wat.logicName};
        if (wat.displayName != null) {
          if (wat.displayName != "") {
            // setField@15989
            setField(w, "displayName", wat.displayName);
          }
        }
        if (wat.category != null) {
          // setField@15989
          setField(w, "category", wat.category);
        }
        // push@559
      }
    }
    // get_length@552
    if (objwats.get_length() > 0) {
      // setField@15989
      setField(obj, "watches", objwats);
    }
    if (origin.constructorIndex == 1) {
      if (this.categoriesEnabled.length > 0) {
        // setField@15989
        setField(obj, "categoriesEnabled", this.categoriesEnabled);
      }
      if (this.categoriesExpanded.length > 0) {
        // setField@15989
        setField(obj, "categoriesExpanded", this.categoriesExpanded);
      }
    }
    // print@16673
    return print(obj, null, "	");
  }
}

class shiro.debug.GenWatchData extends shiro.debug.WatchData {
  var value: Dynamic;
  var hasValue: Bool;
  var lastSetTime: Float;

  static function __constructor__(logicName: shiro.debug.GenWatchData, displayName: <none>, category: <none>, _: <none>) {
    this.lastSetTime = 0;
    this.hasValue = false;
    // __constructor__@9405
    __constructor__(this, logicName, displayName, category);
  }

  function set(_: Dynamic) {
    this.value = v;
    this.hasValue = true;
    this.lastSetTime = sys_time();
  }

  function getValue(): <none> {
    if (!this.hasValue) {
      // thrown@23
      throw thrown("Unknown")
    }
    // format@27532
    return format(this.value, null);
  }
}

// <failed to decompile class shiro.debug.VarWatcher>

static function <none>(w1: shiro.debug.WatchData, w2: shiro.debug.WatchData): Int {
  if (w1.category == null) {
    if (w2.category != null) {
      return -1;
    }
  }
  if (w1.category != null) {
    if (w2.category == null) {
      return 1;
    }
  }
  // dyn_compare@16406
  return dyn_compare(w1.category, w2.category);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

