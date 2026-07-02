// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$SpinBox extends hl.Class {
  var ref: domkit.CompSpinBox;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    if (this.onValueChanged == null) {
      // closure : onValueChanged@22059
      this.onValueChanged = this.onValueChanged;
    }
    this.integer = false;
    this.step = 1;
    this.maxValue = 100;
    this.minValue = 1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.input = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("spin-box", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("spin-box", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "text-input";
    new dynobj@10325()["id"] = "input";
    // createNew@3842
    var tmp3 = createNew("input", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.input = tmp3.obj;
    // closure : onInputChanged@22065
    tmp3.obj.onChange = this.onInputChanged;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Remove";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : onDecrement@22064
    tmp4.obj.onClick = this.onDecrement;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Add";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : onIncrement@22063
    tmp5.obj.onClick = this.onIncrement;
    // setValueNoSignal@22062
    this.setValueNoSignal(this._value);
  }
}

class ui.win.debug.$ListViewItem extends hl.Class {
  var ref: domkit.CompListViewItem;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.label = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("list-view-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("list-view-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp.obj;
  }
}

class ui.win.debug.$ListView extends hl.Class {
  var ref: domkit.CompListView;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onClickItem == null) {
      // closure : onClickItem@22068
      this.onClickItem = this.onClickItem;
    }
    this.selectedIndex = -1;
    this.selectedItem = null;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("list-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("list-view", null);
    }
  }
}

class ui.win.debug.$DebugLoot extends hl.Class {
  var ref: domkit.CompDebugLoot;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.cdbLoots = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.secondaryCheckboxes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.primaryCheckboxes = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.$ItemTypeNode extends hl.Class {

  dynamic function tryAdd(inf: other) {
    // findKind@22103
    if (findKind(trees, inf.id) != null) {
      return;
    }
    // addRec@22104
    var newNode = addRec(trees, inf);
    var i = trees.length;
    while (i > 0) {
      i--;
      if (trees.length <= i) {
        var root = null;
      }
      root = trees.array[i];
      if (root == newNode) {
        continue;
      }
      // get_parent@1599
      if (get_parent(root.inf) == null) {
        continue;
      }
      // get_parent@1599
      if (get_parent(root.inf).id == inf.id) {
        // pop@63
        if (trees.length <= i) {
          // __expand@84
          trees.__expand(i);
        }
        trees.array[i] = trees.pop();
        // push@64
      }
    }
  }

  dynamic function getTrees(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var trees = <none>(alloc_array([missing expr], 0));
    while (inTypeKinds.length > 0) {
      if (inTypeKinds.length <= 0) {
        var inTypeKind = null;
      }
      inTypeKind = inTypeKinds.array[0];
      0++;
      // get@532
      var inf = $Data.itemType.byId.get(inTypeKind);
      // tryAdd@22105
      tryAdd(trees, inf);
    }
    return trees;
  }

  dynamic function findKind(kind: <none>): ui.win.debug.ItemTypeNode {
    while (trees.length > 0) {
      if (trees.length <= 0) {
        var node = null;
      }
      node = trees.array[0];
      0++;
      if (node.inf.id == kind) {
        return node;
      }
      // findKind@22103
      var child = findKind(node.children, kind);
      if (child != null) {
        return child;
      }
    }
    return null;
  }

  dynamic function __constructor__(_: other) {
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    this.inf = inf;
  }

  dynamic function addRec(inf: other): ui.win.debug.ItemTypeNode {
    var newNode = new ui.win.debug.ItemTypeNode@4593(inf);
    // get_parent@1599
    if (get_parent(inf) != null) {
      // get_parent@1599
      // findKind@22103
      var parent = findKind(trees, get_parent(inf).id);
      if (parent != null) {
        // push@64
        return newNode;
      }
    }
    // push@64
    return newNode;
  }
}

class ui.win.debug.ItemTypeNode {
  var inf: other;
  var children: hl.types.ArrayObj;

  static function tryAdd(trees: hl.types.ArrayObj, inf: other) {
    // findKind@22103
    if (findKind(trees, inf.id) != null) {
      return;
    }
    // addRec@22104
    var newNode = addRec(trees, inf);
    var i = trees.length;
    while (i > 0) {
      i--;
      if (trees.length <= i) {
        var root = null;
      }
      root = trees.array[i];
      if (root == newNode) {
        continue;
      }
      // get_parent@1599
      if (get_parent(root.inf) == null) {
        continue;
      }
      // get_parent@1599
      if (get_parent(root.inf).id == inf.id) {
        // pop@63
        if (trees.length <= i) {
          // __expand@84
          trees.__expand(i);
        }
        trees.array[i] = trees.pop();
        // push@64
      }
    }
  }

  static function getTrees(inTypeKinds: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var trees = <none>(alloc_array([missing expr], 0));
    while (inTypeKinds.length > 0) {
      if (inTypeKinds.length <= 0) {
        var inTypeKind = null;
      }
      inTypeKind = inTypeKinds.array[0];
      0++;
      // get@532
      var inf = $Data.itemType.byId.get(inTypeKind);
      // tryAdd@22105
      tryAdd(trees, inf);
    }
    return trees;
  }

  static function findKind(trees: hl.types.ArrayObj, kind: <none>): ui.win.debug.ItemTypeNode {
    while (trees.length > 0) {
      if (trees.length <= 0) {
        var node = null;
      }
      node = trees.array[0];
      0++;
      if (node.inf.id == kind) {
        return node;
      }
      // findKind@22103
      var child = findKind(node.children, kind);
      if (child != null) {
        return child;
      }
    }
    return null;
  }

  static function __constructor__(inf: ui.win.debug.ItemTypeNode, _: other) {
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    this.inf = inf;
  }

  static function addRec(trees: hl.types.ArrayObj, inf: other): ui.win.debug.ItemTypeNode {
    var newNode = new ui.win.debug.ItemTypeNode@4593(inf);
    // get_parent@1599
    if (get_parent(inf) != null) {
      // get_parent@1599
      // findKind@22103
      var parent = findKind(trees, get_parent(inf).id);
      if (parent != null) {
        // push@64
        return newNode;
      }
    }
    // push@64
    return newNode;
  }

  function forEach(depth: Function, _: other) {
    depth = if (depth == null) {
      0;
    } else {
      depth;
    };
    f(this.inf, depth);
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      // forEach@22101
      child.forEach(f, depth + 1);
    }
  }
}

class ui.win.debug.DebugLoot extends ui.Window {
  var lootStorage: st.Storage;
  var primaryCheckboxes: hl.types.ArrayObj;
  var secondaryCheckboxes: hl.types.ArrayObj;
  var cdbLoots: hl.types.ArrayObj;
  var sector: other;
  var customTabButton: ui.comp.Button;
  var cdbTabButton: ui.comp.Button;
  var customTab: h2d.Flow;
  var sizeInput: ui.win.debug.SpinBox;
  var levelInput: ui.win.debug.SpinBox;
  var cdbTab: h2d.Flow;
  var cdbListView: ui.win.debug.ListView;
  var useSectorCheckbox: ui.comp.Checkbox;
  var seedInput: ui.win.debug.SpinBox;
  var resultInfo: ui.comp.FmtText;
  var errorInfo: ui.comp.FmtText;
  var storageComp: ui.comp.Storage;
  static var ref: domkit.CompDebugLoot;

  static function __constructor__(_: ui.win.debug.DebugLoot) {
    // alloc_array@333
    // <none>@334
    this.cdbLoots = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.secondaryCheckboxes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.primaryCheckboxes = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.lootStorage = new st.Temporary@12344([unknown enum variant], null);
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    this.sector = this.get_game().me.persona.currentSystem.sector.inf;
    if (this.sector.id == null) {
    }
    // __add__@21
    var sectorName = "" + this.sector.id;
    this.customTabButton = null;
    this.cdbTabButton = null;
    this.customTab = null;
    this.sizeInput = null;
    this.levelInput = null;
    this.cdbTab = null;
    this.cdbListView = null;
    this.useSectorCheckbox = null;
    this.seedInput = null;
    this.resultInfo = null;
    this.errorInfo = null;
    this.storageComp = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-loot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-loot", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "panels"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left-panel"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tab-bar"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Custom";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "customTabButton"});
    this.customTabButton = tmp.obj;
    var __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22078
    tmp.obj.onClick = (_: other) -> {
      // setTab@22054
      reg0.1.setTab(reg0.0);
    };
    // set_selected@10289
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "CDB";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "cdbTabButton"});
    this.cdbTabButton = tmp.obj;
    __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22079
    tmp.obj.onClick = (_: other) -> {
      // setTab@22054
      reg0.1.setTab(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tab-content";
    new dynobj@10325()["id"] = "customTab";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.customTab = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Size: ";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("spin-box", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "sizeInput"});
    this.sizeInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Level: ";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("spin-box", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "levelInput"});
    this.levelInput = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tab-content";
    new dynobj@10325()["id"] = "cdbTab";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.cdbTab = tmp.obj;
    __attrib = false;
    // set_visible@18257
    set_visible(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("visible", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "glist";
    new dynobj@10325()["id"] = "cdbListView";
    // createNew@3842
    tmp = createNew("list-view", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.cdbListView = tmp.obj;
    // alloc_array@333
    // __add__@21
    alloc_array([missing expr], 1)[0] = "Use sector " + sectorName;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "useSectorCheckbox"});
    this.useSectorCheckbox = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Seed: ";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("spin-box", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "seedInput"});
    this.seedInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Generate";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure : setRandomSeed@22055
    tmp.obj.onClick = this.setRandomSeed;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right-panel"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "resultInfo"});
    this.resultInfo = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "errorInfo"});
    this.errorInfo = tmp.obj;
    // alloc_array@333
    if (this.lootStorage == null) {
    } else {
      if (this.lootStorage. == null) {
        this.lootStorage. = this.lootStorage;
      }
    }
    alloc_array([missing expr], 1)[0] = this.lootStorage;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("storage", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "storageComp"});
    this.storageComp = tmp.obj;
    // setValueNoSignal@22062
    this.sizeInput.setValueNoSignal(3);
    this.sizeInput.minValue = 0;
    this.sizeInput.step = 0.1;
    // setValueNoSignal@22062
    this.levelInput.setValueNoSignal(5);
    this.levelInput.integer = true;
    this.seedInput.maxValue = 2147483647;
    this.seedInput.integer = true;
    // closure : <none>@22080
    this.sizeInput.onValueChanged = this.<none>;
    // closure : <none>@22081
    this.levelInput.onValueChanged = this.<none>;
    // closure : <none>@22082
    this.seedInput.onValueChanged = this.<none>;
    // closure : <none>@22083
    this.useSectorCheckbox.onChange = this.<none>;
    // createTypeCheckList@22056
    this.createTypeCheckList(logic.$Loot.allPrimaryItemTypes, "Primary Types", this.primaryCheckboxes);
    // createTypeCheckList@22056
    this.createTypeCheckList(logic.$Loot.allSecondaryItemTypes, "Secondary Types", this.secondaryCheckboxes);
    // set_enableModal@10234
    // set_enableClose@10232
    // closure : <none>@22098
    this.cdbListView.onClickItem = this.<none>;
    // generate@22058
    this.generate();
  }

  function refreshCdbLoots() {
    // resize@83
    this.cdbLoots.resize(0);
    while ($Data.loot.all.length > 0) {
      reg7++;
      if ($Data.loot.all.length <= 0) {
        var inf = null;
      }
      inf = $Data.loot.all.array[0];
      // push@64
    }
    // closure : <none>@22099
    if ((a: other, b: other) -> {
      if (b.id > a.id) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@22100
    }
    // sort@68
    this.cdbLoots.sort((a: other, b: other) -> {
      if (b.id > a.id) {
        return -1;
      }
      return 1;
    }.<none>);
    // alloc_array@333
    // <none>@334
    var names = <none>(alloc_array([missing expr], 0));
    while (this.cdbLoots.length > 0) {
      if (this.cdbLoots.length <= 0) {
        inf = null;
      }
      inf = this.cdbLoots.array[0];
      0++;
      // push@64
    }
    // setItems@22069
    this.cdbListView.setItems(names);
  }

  function setTab(_: other) {
    if (tab == [unknown enum variant]) {
    }
    if (tab == [unknown enum variant]) {
    }
    // set_selected@10289
    if (tab == [unknown enum variant]) {
    }
    if (tab == [unknown enum variant]) {
    }
    // set_selected@10289
    if (tab == [unknown enum variant]) {
      // refreshCdbLoots@22053
      this.refreshCdbLoots();
    }
    if (tab == [unknown enum variant]) {
      // generate@22058
      this.generate();
    }
  }

  function setRandomSeed() {
    // set_value@22061
  }

  function createTypeCheckList(title: hl.types.ArrayObj, reg: <none>, _: hl.types.ArrayObj) {
    var tmp = this.customTab.dom;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // getTrees@22102
    var nodes = getTrees(inTypes);
    while (nodes.length > 0) {
      if (nodes.length <= 0) {
        var node = null;
      }
      node = nodes.array[0];
      0++;
      // closure capture
      <construct0>().0 = reg;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22107
      // forEach@22101
      node.forEach((inf: other, depth: other, _: Int) -> {
        var cb = new ui.comp.Checkbox@2947(depth.name, true, inf.1.customTab);
        // closure : <none>@22108
        cb.onChange = (b: other, _: Bool) -> {
          // generate@22058
          b.1.generate();
        };
        if (reg2 > 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // addClass@3794
          cb.dom.addClass("depth-" + reg2);
        }
        // push@64
      }, null);
    }
  }

  function getCDBInf(): other {
    if (this.cdbTab.visible) {
      // getSelectedIndex@22070
      if (this.cdbListView.getSelectedIndex() != -1) {
        // getSelectedIndex@22070
        if (this.cdbLoots.length <= this.cdbListView.getSelectedIndex()) {
        }
        return this.cdbLoots.array[this.cdbListView.getSelectedIndex()];
      }
    }
    return null;
  }

  function generate() {
    // getCDBInf@22057
    var lootInf = this.getCDBInf();
    var loot = _hx_new();
    // set_text@8414
    // get_value@22060
    var seed = this.seedInput.get_value();
    if (lootInf != null) {
      try {
        if (this.useSectorCheckbox.checked) {
        }
        // getFromCDB@22085
        loot = getFromCDB(lootInf, seed, null);
      }
      // caught@2493
      var err = caught([missing expr]);
      if (true) {
        // get_message@2489
        // set_text@8414
      } else {
        throw [missing expr]
      }
      var level = lootInf.level;
    } else {
      // alloc_array@333
      // <none>@334
      var primaryItemTypes = <none>(alloc_array([missing expr], 0));
      while (this.primaryCheckboxes.length > 0) {
        if (this.primaryCheckboxes.length <= 0) {
          var cb = null;
        }
        cb = this.primaryCheckboxes.array[0];
        0++;
        if (cb.comp.checked) {
          // push@64
        }
      }
      // alloc_array@333
      // <none>@334
      var secondaryItemTypes = <none>(alloc_array([missing expr], 0));
      while (this.secondaryCheckboxes.length > 0) {
        if (this.secondaryCheckboxes.length <= 0) {
          cb = null;
        }
        cb = this.secondaryCheckboxes.array[0];
        0++;
        if (cb.comp.checked) {
          // push@64
        }
      }
      // get_value@22060
      level = this.levelInput.get_value();
      // get_value@22060
      // generate@22086
      loot = generate(primaryItemTypes, secondaryItemTypes, level, this.sizeInput.get_value(), false, false, false, seed, null);
    }
    // clear@7143
    this.lootStorage.clear();
    if (this.lootStorage == null) {
    } else {
      if (this.lootStorage. == null) {
        this.lootStorage. = this.lootStorage;
      }
    }
    // storeAll@22109
    this.storageComp.colWidth();
    var price = 0;
    var line = new haxe.iterators.ArrayIterator@8845(loot);
    while (line.hasNext()) {
      line = line.next();
      price = price + line.it.() * line.count;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // getRefPrice@22097
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
  }
}

class ui.win.debug.SpinBox extends ui.comp.Element {
  var _value: Float;
  var minValue: Float;
  var maxValue: Float;
  var step: Float;
  var integer: Bool;
  var input: h2d.TextInput;
  static var ref: domkit.CompSpinBox;

  dynamic function onValueChanged(_: Float) {}

  static function __constructor__(label: ui.win.debug.SpinBox, parent: <none>, _: h2d.Object) {
    if (this.onValueChanged == null) {
      // closure : onValueChanged@22059
      this.onValueChanged = this.onValueChanged;
    }
    this.integer = false;
    this.step = 1;
    this.maxValue = 100;
    this.minValue = 1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.input = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("spin-box", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("spin-box", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "text-input";
    new dynobj@10325()["id"] = "input";
    // createNew@3842
    var tmp3 = createNew("input", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.input = tmp3.obj;
    // closure : onInputChanged@22065
    tmp3.obj.onChange = this.onInputChanged;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Remove";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : onDecrement@22064
    tmp4.obj.onClick = this.onDecrement;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Add";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : onIncrement@22063
    tmp5.obj.onClick = this.onIncrement;
    // setValueNoSignal@22062
    this.setValueNoSignal(this._value);
  }

  function get_value(): Float {
    if (this.integer) {
      return this._value;
    }
    return this._value;
  }

  function set_value(_: Float): Float {
    if (this.integer) {
      v = v;
    }
    if (this._value == v) {
      return v;
    }
    this._value = v;
    // setValueNoSignal@22062
    this.setValueNoSignal(v);
    this.onValueChanged(v);
    return v;
  }

  function setValueNoSignal(_: Float) {
    this._value = v;
    if (this.integer) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@12331
    } else {
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@12331
    }
  }

  function onIncrement() {
    // get_value@22060
    // set_value@22061
  }

  function onDecrement() {
    // get_value@22060
    // set_value@22061
  }

  function onInputChanged() {
    if (this.integer) {
      // parseInt@389
      var v = parseInt(this.input.text);
      if (v == null) {
        return;
      }
      this._value = v;
    } else {
      // parseFloat@390
      v = parseFloat(this.input.text);
      // math_isnan@622
      if (math_isnan(v)) {
        return;
      }
      this._value = v;
    }
    // get_value@22060
    this.onValueChanged(this.get_value());
  }
}

class ui.win.debug.ListView extends ui.comp.Element {
  var selectedItem: ui.win.debug.ListViewItem;
  var selectedIndex: Int;
  static var ref: domkit.CompListView;

  dynamic function onClickItem(_: Int) {}

  static function __constructor__(parent: ui.win.debug.ListView, _: h2d.Object) {
    if (this.onClickItem == null) {
      // closure : onClickItem@22068
      this.onClickItem = this.onClickItem;
    }
    this.selectedIndex = -1;
    this.selectedItem = null;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("list-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("list-view", null);
    }
  }

  function setItems(_: hl.types.ArrayObj) {
    // removeChildren@8328
    reg2.removeChildren();
    this.selectedItem = null;
    this.selectedIndex = -1;
    while (items.length > 0) {
      if (items.length <= 0) {
        var item = null;
      }
      item = items.array[0];
      var i = 0;
      i++;
      var itemView = new ui.win.debug.ListViewItem@13969(reg2);
      // setData@22071
      itemView.setData(item);
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = itemView;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@24451
      itemView.onClick = (_: other) -> {
        if (reg0.2.selectedItem != null) {
          // setSelected@22072
          reg0.2.selectedItem.setSelected(false);
        }
        reg0.2.selectedItem = reg0.1;
        reg0.2.selectedIndex = reg0.0;
        // setSelected@22072
        reg0.1.setSelected(true);
        reg0.2.onClickItem(reg0.0);
      };
    }
  }

  function getSelectedIndex(): Int {
    return this.selectedIndex;
  }
}

class ui.win.debug.ListViewItem extends ui.comp.Element {
  var label: ui.comp.FmtText;
  static var ref: domkit.CompListViewItem;

  static function __constructor__(parent: ui.win.debug.ListViewItem, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.label = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("list-view-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("list-view-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp.obj;
  }

  function setData(_: <none>) {
    // set_text@8414
  }

  function setSelected(_: Bool) {
    // toggleClass@3797
    this.dom.toggleClass("selected", s);
  }
}

static function <none>(_: other) {
  // setTab@22054
  reg0.1.setTab(reg0.0);
}

static function <none>(_: other) {
  // setTab@22054
  reg0.1.setTab(reg0.0);
}

static function <none>(v: ui.win.debug.DebugLoot, _: Float) {
  // generate@22058
  v.generate();
}

static function <none>(v: ui.win.debug.DebugLoot, _: Float) {
  // generate@22058
  v.generate();
}

static function <none>(v: ui.win.debug.DebugLoot, _: Float) {
  // generate@22058
  v.generate();
}

static function <none>(v: ui.win.debug.DebugLoot, _: Bool) {
  // generate@22058
  v.generate();
}

static function <none>(i: ui.win.debug.DebugLoot, _: Int) {
  // generate@22058
  i.generate();
}

static function <none>(a: other, b: other): Int {
  if (b.id > a.id) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(b: other, _: Bool) {
  // generate@22058
  b.1.generate();
}

static function <none>(inf: other, depth: other, _: Int) {
  var cb = new ui.comp.Checkbox@2947(depth.name, true, inf.1.customTab);
  // closure : <none>@22108
  cb.onChange = (b: other, _: Bool) -> {
    // generate@22058
    b.1.generate();
  };
  if (reg2 > 0) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // addClass@3794
    cb.dom.addClass("depth-" + reg2);
  }
  // push@64
}

static function <none>(_: other) {
  if (reg0.2.selectedItem != null) {
    // setSelected@22072
    reg0.2.selectedItem.setSelected(false);
  }
  reg0.2.selectedItem = reg0.1;
  reg0.2.selectedIndex = reg0.0;
  // setSelected@22072
  reg0.1.setSelected(true);
  reg0.2.onClickItem(reg0.0);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.ListView {
  return new ui.win.debug.ListView@13968(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.ListViewItem {
  return new ui.win.debug.ListViewItem@13969(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.SpinBox {
  return new ui.win.debug.SpinBox@13967(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

