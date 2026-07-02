// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Storage extends hl.Class {
  var ref: domkit.CompStorage;

  dynamic function __constructor__(p: other, _: h2d.Object) {
    this.enableAutoRebuildAfterSeconds = 0;
    this.showCounts = true;
    // alloc_array@333
    // <none>@334
    this.highlightList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.decorators = <none>(alloc_array([missing expr], 0));
    this.autoRebuild = true;
    this.highlightChanges = true;
    this.storage = storage;
    // __constructor__@15871
    __constructor__(this, storage.getContent(), p);
    // closure : <none>@22286
    if (this.<none> == null) {
    } else {
      // closure : <none>@21644
    }
    // addHideFilter@15514
    this.addHideFilter(this.<none>.<none>);
    this.rebuild();
  }
}

class ui.comp.$StorageCapacities extends hl.Class {
  var ref: domkit.CompStorageCapacities;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    this.storage = s;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.comp.$ItemCategories extends hl.Class {
  var ref: domkit.CompItemCategories;

  dynamic function __constructor__(p: hl.types.ArrayObj, _: h2d.Object) {
    if (cats == null) {
      // alloc_array@333
      // <none>@334
      cats = <none>(alloc_array([missing expr], 0));
    }
    // closure : makeButton@21587
    if (this.makeButton == null) {
    } else {
      // closure : <none>@24328
    }
    // __constructor__@15546
    __constructor__(this, cats, this.makeButton.<none>, p);
  }
}

class ui.comp.Storage extends ui.comp.ItemFilteredView {
  var highlightChanges: Bool;
  var storage: other;
  var hideEmpty: Bool;
  var autoRebuild: Bool;
  var decorators: hl.types.ArrayObj;
  var highlightList: hl.types.ArrayObj;
  var showCounts: Bool;
  var enableAutoRebuildAfterSeconds: Float;
  static var ref: domkit.CompStorage;

  static function __constructor__(storage: ui.comp.Storage, p: other, _: h2d.Object) {
    this.enableAutoRebuildAfterSeconds = 0;
    this.showCounts = true;
    // alloc_array@333
    // <none>@334
    this.highlightList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.decorators = <none>(alloc_array([missing expr], 0));
    this.autoRebuild = true;
    this.highlightChanges = true;
    this.storage = storage;
    // __constructor__@15871
    __constructor__(this, storage.getContent(), p);
    // closure : <none>@22286
    if (this.<none> == null) {
    } else {
      // closure : <none>@21644
    }
    // addHideFilter@15514
    this.addHideFilter(this.<none>.<none>);
    this.rebuild();
  }

  function hideCounts() {
    if (this.showCounts) {
      this.showCounts = false;
      while (this.elements.length > 0) {
        if (this.elements.length <= 0) {
          var e = null;
        }
        e = this.elements.array[0];
        0++;
        // check@14
        if (ui.comp.$ItemView.check(e)) {
          var iv = e;
        }
        iv = null;
        // set_count@15889
      }
    }
  }

  function rebuild() {
    this.items = this.storage.getContent();
    // rebuild@15483
    this.rebuild();
  }

  function init() {
    // init@15870
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("storage", null);
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      if (c.dom != null) {
        // hasClass@3791
      }
      if (null) {
        // addChild@3103
        this.header.addChild(c);
      }
    }
    // watchChanges@15875
    this.watchChanges();
  }

  function watchChanges() {
    // closure : <none>@22287
    var getChanged = this.<none>;
    // closure capture
    <construct0>().0 = getChanged;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22288
    // registerBind@8360
    this.registerBind((_: other) -> {
      if (!reg0.1.autoRebuild) {
        return;
      }
      var changed = reg0.0();
      if (changed.length > 0) {
        reg0.1.highlightList = changed;
        // rebuildKeepScroll@15486
        reg0.1.rebuildKeepScroll();
      }
    });
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    this.enableAutoRebuildAfterSeconds = this.enableAutoRebuildAfterSeconds - ctx.elapsedTime;
    this.enableAutoRebuildAfterSeconds = 0;
    this.autoRebuild = true;
  }

  function get_showCategories(): Bool {
    // get_showCategories@15481
    if (this.get_showCategories()) {
      // get_length@552
    }
    if (this.categories.categories.get_length() > 2) {
    }
    return false;
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var item = _tmp_item;
    if (this.showCounts) {
    }
    if (this.hideEmpty) {
      if (item.count == 0) {
        // set_visible@3102
      }
    }
    if (this.highlightChanges) {
      // getKind@6667
      // contains@73
      if (this.highlightList.contains(item.it.getKind())) {
        // transition@8364
        new ui.comp.ItemView@4323(item.it, null, null).transition("highlight");
      }
    }
    while (this.decorators.length > 0) {
      if (this.decorators.length <= 0) {
        var d = null;
      }
      d = this.decorators.array[0];
      0++;
      d(new ui.comp.ItemView@4323(item.it, null, null));
    }
    return new ui.comp.ItemView@4323(item.it, null, null);
  }

  function addItemDecorator(_: Function) {
    // push@64
  }

  function forEachItem(_: Function) {
    while (this.elements.length > 0) {
      if (this.elements.length <= 0) {
        var e = null;
      }
      e = this.elements.array[0];
      0++;
      // check@14
      if (ui.comp.$ItemView.check(e)) {
        var iv = e;
      }
      iv = null;
      if (iv != null) {
        f(iv);
      }
    }
  }
}

class ui.comp.StorageCapacities extends ui.comp.DynElement {
  var storage: other;
  static var ref: domkit.CompStorageCapacities;

  static function __constructor__(s: ui.comp.StorageCapacities, parent: other, _: h2d.Object) {
    this.storage = s;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    this.init();
    var capacities = this.storage.getCapacities();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("storage-capacities", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("storage-capacities", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "weight"});
    // fmt@504
    if (capacities.max != st.$Storage.INFINITE_CAPACITY) {
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    // __add__@21
    // get@532
    // __add__@21
    // set_text@8414
    // addClass@3794
    this.dom.addClass("overweight");
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.StorageCapacities {
  return new ui.comp.StorageCapacities@12468(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(it: ui.comp.Storage, _: st.ItemAmount): Bool {
  if (it.nameFilter != null) {
    if (it.nameFilter.text != "") {
      // toLowerCase@1
      // toLowerCase@1
      // indexOf@5
    }
  }
  if (reg1.it.<field6>().toLowerCase().indexOf(it.nameFilter.text.toLowerCase(), null) == -1) {
  }
  return false;
}

static function <none>(_: ui.comp.Storage): hl.types.ArrayObj {
  var changed = new haxe.ds.StringMap@137();
  var it = new haxe.iterators.ArrayIterator@8845(reg0.storage.getContent());
  while (it.hasNext()) {
    it = it.next();
    // getKind@6667
    // set@533
    changed.set(it.it.getKind(), {now: it.count, was: 0});
  }
  while (reg0.items.length > 0) {
    if (reg0.items.length <= 0) {
      it = null;
    }
    it = reg0.items.array[0];
    0++;
    // getKind@6667
    // get@532
    var e = changed.get(it.it.getKind());
    if (e == null) {
      // getKind@6667
      // set@533
      changed.set(it.it.getKind(), {now: 0, was: it.count});
    }
    e.was = it.count;
  }
  // alloc_array@333
  // <none>@334
  if (changed == null) {
  } else {
    if (changed. == null) {
    }
  }
  while (new haxe.iterators.MapKeyValueIterator@12961(changed).hasNext()) {
    var c = new haxe.iterators.MapKeyValueIterator@12961(changed).next().key;
    var v = new haxe.iterators.MapKeyValueIterator@12961(changed).next().value;
    if (v.was != v.now) {
      // push@64
    }
  }
  return <none>(alloc_array([missing expr], 0));
}

static function <none>(_: other) {
  if (!reg0.1.autoRebuild) {
    return;
  }
  var changed = reg0.0();
  if (changed.length > 0) {
    reg0.1.highlightList = changed;
    // rebuildKeepScroll@15486
    reg0.1.rebuildKeepScroll();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Storage {
  return new ui.comp.Storage@10498(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic): ui.comp.Button {
  return reg0(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemCategories {
  return new ui.comp.ItemCategories@13699(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

