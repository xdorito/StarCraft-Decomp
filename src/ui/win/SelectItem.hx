// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.SelectItem extends ui.Window {
  var title: <none>;
  var itemFilter: Function;
  var access: other;
  var categories: hl.types.ArrayObj;
  var showCounts: Bool;
  var hideEmpty: Bool;
  var onSelectItem: Function;
  var customCountText: Function;
  var removedFrame: Int;
  static var ref: domkit.CompSelectItem;

  static function __constructor__(onSelectItem: ui.win.SelectItem, opt: Function, _: other) {
    this.hideEmpty = true;
    this.showCounts = true;
    if (opt != null) {
    }
    if (null != null) {
    }
    this.title = $Texts.ui_select_item;
    if (opt != null) {
    }
    this.itemFilter = null;
    if (opt != null) {
    }
    if (null != null) {
    } else {
      // get_game@8357
      // getStorageAccess@6928
    }
    this.access = this.get_game().me.getStorageAccess();
    if (opt != null) {
    }
    this.categories = null;
    if (opt != null) {
    }
    if (null != null) {
    }
    this.showCounts = true;
    if (opt != null) {
    }
    if (null != null) {
    }
    this.hideEmpty = true;
    this.onSelectItem = onSelectItem;
    if (opt != null) {
    }
    this.customCountText = null;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-item", null);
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
    // createStorageComp@15433
    var storage = this.createStorageComp();
    this.dom.contentRoot.x(storage);
    if (this.itemFilter != null) {
      // closure : <none>@26782
      if (this.<none> == null) {
      } else {
        // closure : <none>@21644
      }
      // addHideFilter@15514
      storage.addHideFilter(this.<none>.<none>);
    }
    storage.hideEmpty = this.hideEmpty;
    // closure : <none>@26783
    if (this.<none> == null) {
    } else {
      // closure : <none>@22847
    }
    storage.onSelect = this.<none>.<none>;
    // set_enableModal@10234
    // set_enableClose@10232
    storage.colWidth();
    if (this.customCountText != null) {
      // closure : <none>@26784
      // forEachItem@15880
      storage.forEachItem(this.<none>);
    }
  }

  function createStorageComp(): ui.comp.Storage {
    var comp = new ui.comp.Storage@10498(this.access, null);
    if (!this.showCounts) {
      // hideCounts@15872
      comp.hideCounts();
    }
    // set_selectable@15477
    if (this.categories == null) {
    }
    // set_small@15479
    if (this.categories != null) {
      if (this.categories.length > 0) {
        // addClass@3794
        this.dom.addClass("categories");
        while (this.categories.length > 0) {
          if (this.categories.length <= 0) {
            var c = null;
          }
          c = this.categories.array[0];
          0++;
          if (c.filter == null) {
          }
          // closure : <none>@21644
          // addCustomCategory@15484
          comp.addCustomCategory(c.cat, c.filter.<none>);
        }
        // closure : <none>@26785
        // delay@2867
      }
    }
    return comp;
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    this.removedFrame = hxd.$Timer.frameCount;
  }
}

class ui.win.$SelectItem extends hl.Class {
  var ref: domkit.CompSelectItem;

  dynamic function __constructor__(opt: Function, _: other) {
    this.hideEmpty = true;
    this.showCounts = true;
    if (opt != null) {
    }
    if (null != null) {
    }
    this.title = $Texts.ui_select_item;
    if (opt != null) {
    }
    this.itemFilter = null;
    if (opt != null) {
    }
    if (null != null) {
    } else {
      // get_game@8357
      // getStorageAccess@6928
    }
    this.access = this.get_game().me.getStorageAccess();
    if (opt != null) {
    }
    this.categories = null;
    if (opt != null) {
    }
    if (null != null) {
    }
    this.showCounts = true;
    if (opt != null) {
    }
    if (null != null) {
    }
    this.hideEmpty = true;
    this.onSelectItem = onSelectItem;
    if (opt != null) {
    }
    this.customCountText = null;
    // __constructor__@10257
    __constructor__(this);
  }
}

static function <none>(it: ui.win.SelectItem, _: st.ItemAmount): Bool {
  return !it.itemFilter(reg1.it);
}

static function <none>(it: ui.win.SelectItem, _: st.ItemAmount) {
  it.onSelectItem(reg1.it);
  if (it != null) {
    if (it.parent != null) {
      it.parent.visible(it);
    }
  }
}

static function <none>(iv: ui.win.SelectItem, _: ui.comp.ItemView) {
  // set_countStr@15895
}

static function <none>(_: ui.comp.Storage) {
  // selectCategoryIndex@15544
  reg0.categories.selectCategoryIndex(0);
}

