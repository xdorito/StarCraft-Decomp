// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugItems extends hl.Class {
  var ref: domkit.CompDebugItems;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.debug.$DebugStorage extends hl.Class {
  var ref: domkit.CompDebugStorage;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@15881
    __constructor__(this, storage, parent);
  }
}

class ui.win.debug.DebugItems extends ui.Window {
  var leftFlow: h2d.Flow;
  var leftComp: ui.win.debug.DebugStorage;
  var rightFlow: h2d.Flow;
  var rightComp: ui.win.debug.DebugStorage;
  static var ref: domkit.CompDebugItems;

  static function __constructor__(_: ui.win.debug.DebugItems) {
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    var bypass = new logic.StorageBypassAccess@12690(true);
    // get_game@8357
    // getStorageAccess@6928
    var playerStorage = this.get_game().me.getStorageAccess();
    // init@10236
    this.init();
    this.leftFlow = null;
    this.leftComp = null;
    this.rightFlow = null;
    this.rightComp = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-items", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-items", null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hflow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "glist";
    new dynobj@10325()["id"] = "leftFlow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftFlow = tmp.obj;
    // alloc_array@333
    if (bypass == null) {
    } else {
      if (bypass. == null) {
        bypass. = bypass;
      }
    }
    alloc_array([missing expr], 1)[0] = bypass;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-storage", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "leftComp"});
    this.leftComp = tmp.obj;
    // set_textFilter@15478
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "glist";
    new dynobj@10325()["id"] = "rightFlow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightFlow = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = playerStorage;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-storage", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "rightComp"});
    this.rightComp = tmp.obj;
    if (this.leftComp.nameFilter != null) {
      // focus@12341
      this.leftComp.nameFilter.focus();
    }
  }
}

class ui.win.debug.DebugStorage extends ui.comp.Storage {
  static var ref: domkit.CompDebugStorage;

  static function __constructor__(storage: ui.win.debug.DebugStorage, parent: other, _: h2d.Object) {
    // __constructor__@15881
    __constructor__(this, storage, parent);
  }

  function init() {
    // init@15874
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-storage", null);
    }
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var item = new ui.win.ModifiableItem@12222(it.it, it.count, null, null);
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22289
    return item;
  }
}

static function <none>(b: other, _: Bool) {
  // get_game@8357
  // rebuildWindow@13705
  b.1.get_game().ui.rebuildWindow(ui.win.editor.$ShipEditor);
}

static function <none>(val: other, prev: Int, _: Int) {
  var count = prev - reg2;
  // get_game@8357
  // closure : <none>@22290
  // adminAddItem@7094
  val.1.get_game().me.adminAddItem(val.0.it, count, (b: other, _: Bool) -> {
    // get_game@8357
    // rebuildWindow@13705
    b.1.get_game().ui.rebuildWindow(ui.win.editor.$ShipEditor);
  });
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugStorage {
  return new ui.win.debug.DebugStorage@10499(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

