// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$PlayerInventory extends hl.Class {
  var saveItem: st.ItemAmount;
  var ref: domkit.CompPlayerInventory;

  dynamic function __constructor__() {
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$ColumnHeader extends hl.Class {
  var ref: domkit.CompColumnHeader;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    this.kind = kind;
    // __constructor__@8666
    __constructor__(this, parent);
    this.arrow = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("column-header", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("column-header", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // getName@20536
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "arrow"});
    this.arrow = tmp.obj;
    if (kind == [unknown enum variant]) {
    }
    // addClass@3794
    this.dom.addClass("col-props");
    // get@532
    // getTile@13707
    // center@8465
    // set_tile@10266
  }
}

class ui.win.menu.$PlayerInventoryStorage extends hl.Class {
  var ref: domkit.CompPlayerInventoryStorage;

  dynamic function __constructor__(storage: ui.win.menu.PlayerInventory, parent: other, _: h2d.Object) {
    this.dropMode = false;
    // alloc_array@333
    // <none>@334
    this.columnHeaders = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    this.columns = <none>(alloc_array([missing expr], 3));
    this.view = win;
    // __constructor__@15881
    __constructor__(this, storage, parent);
  }
}

class ui.win.menu.$PlayerInventoryItemView extends hl.Class {
  var ref: domkit.CompPlayerInventoryItemView;

  dynamic function __constructor__(parent: st.ItemBase, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var texts.desc = $Texts.ui_description;
    var texts.specs = $Texts.ui_specs;
    var texts.recipes = $Texts.ui_recipes;
    // getDesc@6671
    var desc = item.getDesc();
    var props = item.<field3>([unknown enum variant]);
    this.previewContent = null;
    this.itemName = null;
    this.tfDesc = null;
    this.itemInfoCont = null;
    this.itemInfo = null;
    this.buttons = null;
    this.btLocate = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-inventory-item-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-inventory-item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "top";
    new dynobj@10325()["id"] = "preview-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.previewContent = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow bottom"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-name"});
    this.itemName = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "titleProps"});
    while (item.<field3>([unknown enum variant]).length > 0) {
      if (item.<field3>([unknown enum variant]).length <= 0) {
        var p = null;
      }
      p = item.<field3>([unknown enum variant]).array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(p.className, null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf-desc"});
    this.tfDesc = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "item-info-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemInfoCont = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "item-info"});
    this.itemInfo = tmp.obj;
    if (props.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist props"});
      while (props.length > 0) {
        if (props.length <= 0) {
          p = null;
        }
        p = props.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // __add__@21
        // appendClasses@3805
        tmp.appendClasses("prop " + p.className, null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
        // set_text@8414
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "buttons";
    new dynobj@10325()["id"] = "buttons";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buttons = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Locate";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-locate"});
    this.btLocate = tmp.obj;
    // check@14
    var bc = if (st.$ItemBeacon.check(item)) {
      item;
    } else {
      null;
    };
    if (bc != null) {
      if (bc.target != null) {
        // closure : <none>@25930
        this.btLocate.onClick = bc.<none>;
      }
    }
    if (this.itemInfoCont != null) {
      if (this.itemInfo != null) {
        // hasClass@3791
      }
    }
  }
}

class ui.win.menu.$PlayerInventoryStorageItem extends hl.Class {
  var ref: domkit.CompPlayerInventoryStorageItem;

  dynamic function __constructor__(it: ui.win.menu.PlayerInventoryStorage, count: st.ItemBase, parent: Int, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@25935
      this.getTipContent = this.getTipContent;
    }
    this.baseCount = count;
    this.st = st;
    // __constructor__@15901
    __constructor__(this, it, count, parent);
    var price = it.() * count;
    // get_storage@6660
    var weight = it.get_storage() * reg6;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // get@532
    // __add__@21
    var weightText = __alloc__(ftos(weight, count), count) + " " + $Data.attribute.byId.get("StorageUnits").unit;
    this.drop = null;
    this.txtStorage = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-inventory-storage-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-inventory-storage-item", null);
    }
    // isDroppable@6656
    if (it.isDroppable()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "drop";
      new dynobj@10325()["id"] = "drop";
      // createNew@3842
      tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.drop = tmp.obj;
      // set_maxValue@19670
      // closure : updateDrop@25934
      tmp.obj.onChange = this.updateDrop;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "storage"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-storage"});
    this.txtStorage = tmp.obj;
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = price;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fixed-size-cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "cost"});
    // isItem@6668
    if (it.isItem()) {
      // get_game@8357
      // getKind@6667
      // fromKind@1425
      // contains@108
      // set_pinned@15886
    }
  }
}

class ui.win.menu.ColumnHeader extends ui.comp.Element {
  var kind: other;
  var arrow: h2d.Bitmap;
  static var ref: domkit.CompColumnHeader;

  static function __constructor__(kind: ui.win.menu.ColumnHeader, parent: other, _: h2d.Object) {
    this.kind = kind;
    // __constructor__@8666
    __constructor__(this, parent);
    this.arrow = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("column-header", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("column-header", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // getName@20536
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "arrow"});
    this.arrow = tmp.obj;
    if (kind == [unknown enum variant]) {
    }
    // addClass@3794
    this.dom.addClass("col-props");
    // get@532
    // getTile@13707
    // center@8465
    // set_tile@10266
  }

  function getName(): <none> {
    var names = $Texts.ui_item_column_name;
    // allEnums@16382
    var all = allEnums(ui.win.menu.$ColumnKind);
    while (all.length > 0) {
      var i = 0;
      i++;
      if (all.length <= i) {
      }
      if (all.array[i] == this.kind) {
        if (names.length <= i) {
        }
        if (names.array[i] != null) {
          return names.array[i];
        }
        if (all.length <= i) {
        }
        // enumConstructor@16378
        return enumConstructor(all.array[i]);
      }
    }
    return "???";
  }

  function setArrowSide(_: other) {
    if (side != null) {
    }
    // set_visible@3102
    if (side != null) {
      this.arrow.posChanged = true;
      this.arrow.rotation = -1.5707963267948966 * side;
    }
  }
}

class ui.win.menu.PlayerInventory extends ui.win.menu.MenuWindow {
  var itemView: ui.win.menu.PlayerInventoryItemView;
  var catTitle: ui.comp.FmtText;
  var capacityInfo: ui.comp.FmtText;
  var storageCont: ui.win.menu.PlayerInventoryStorage;
  var itemCont: h2d.Flow;
  static var saveItem: st.ItemAmount;
  static var ref: domkit.CompPlayerInventory;

  static function __constructor__(_: ui.win.menu.PlayerInventory) {
    // __constructor__@15824
    __constructor__(this);
  }

  function init() {
    // get_game@8357
    // getStorageAccess@6928
    var playerStorage = this.get_game().me.getStorageAccess();
    // init@15827
    this.init();
    var texts.title = $Texts.ui_inventory;
    this.catTitle = null;
    this.capacityInfo = null;
    this.storageCont = null;
    this.itemCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-inventory", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-inventory", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cat-title"});
    this.catTitle = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "capacity-info"});
    this.capacityInfo = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = playerStorage;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-inventory-storage", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "storage-cont"});
    this.storageCont = tmp.obj;
    // set_selectable@15477
    // set_textFilter@15478
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "right";
    new dynobj@10325()["id"] = "item-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemCont = tmp.obj;
    // syncCategory@25905
    this.syncCategory();
    // get_game@8357
    // getStorageAccess@6928
    // formatStorageCapacity@20778
    // set_text@8414
    // closure : <none>@25924
    if (this.<none> == null) {
    } else {
      // closure : <none>@22847
    }
    this.storageCont.onSelect = this.<none>.<none>;
    // closure : <none>@25925
    if (this.<none> == null) {
    } else {
      // closure : <none>@22847
    }
    this.storageCont.onRightSelect = this.<none>.<none>;
    // closure : <none>@25926
    if (this.<none> == null) {
    } else {
      // closure : <none>@20219
    }
    this.storageCont.onCategoryChanged = this.<none>.<none>;
    if (ui.win.menu.$PlayerInventory.saveItem != null) {
      // get_game@8357
      // closure : <none>@25927
      // wait@10277
      this.get_game().globalEvents.wait(0, this.<none>);
    }
  }

  function syncCategory() {
    // getCategoryName@15865
    // set_text@8414
  }

  function selectItem(_: st.ItemAmount) {
    if (this.itemView != null) {
      if (this.itemView != null) {
        if (this.itemView.parent != null) {
          this.itemView.parent.visible(this.itemView);
        }
      }
    }
    this.itemView = new ui.win.menu.PlayerInventoryItemView@17654(itemAmount.it, this.itemCont);
    ui.win.menu.$PlayerInventory.saveItem = itemAmount;
  }
}

// <failed to decompile class ui.win.menu.PlayerInventoryStorage>

class ui.win.menu.PlayerInventoryStorageItem extends ui.comp.ItemView {
  var baseCount: Int;
  var st: ui.win.menu.PlayerInventoryStorage;
  var drop: ui.comp.Number;
  var txtStorage: ui.comp.FmtText;
  static var ref: domkit.CompPlayerInventoryStorageItem;

  dynamic function getTipContent(): h2d.Object {
    return null;
  }

  static function __constructor__(st: ui.win.menu.PlayerInventoryStorageItem, it: ui.win.menu.PlayerInventoryStorage, count: st.ItemBase, parent: Int, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@25935
      this.getTipContent = this.getTipContent;
    }
    this.baseCount = count;
    this.st = st;
    // __constructor__@15901
    __constructor__(this, it, count, parent);
    var price = it.() * count;
    // get_storage@6660
    var weight = it.get_storage() * reg6;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // get@532
    // __add__@21
    var weightText = __alloc__(ftos(weight, count), count) + " " + $Data.attribute.byId.get("StorageUnits").unit;
    this.drop = null;
    this.txtStorage = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-inventory-storage-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-inventory-storage-item", null);
    }
    // isDroppable@6656
    if (it.isDroppable()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "drop";
      new dynobj@10325()["id"] = "drop";
      // createNew@3842
      tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.drop = tmp.obj;
      // set_maxValue@19670
      // closure : updateDrop@25934
      tmp.obj.onChange = this.updateDrop;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "storage"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-storage"});
    this.txtStorage = tmp.obj;
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = price;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fixed-size-cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "cost"});
    // isItem@6668
    if (it.isItem()) {
      // get_game@8357
      // getKind@6667
      // fromKind@1425
      // contains@108
      // set_pinned@15886
    }
  }

  function updateDrop() {
    // set_count@15889
    // updateDrop@25908
    this.st.updateDrop();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ColumnHeader {
  return new ui.win.menu.ColumnHeader@12890(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(itemAmount: ui.win.menu.PlayerInventory, _: st.ItemAmount) {
  // selectItem@25906
  itemAmount.selectItem(reg1);
}

static function <none>(it: ui.win.menu.PlayerInventory, _: st.ItemAmount) {
  // check@14
  var bc = if (st.$ItemBeacon.check(reg1.it)) {
    reg1.it;
  } else {
    null;
  };
  if (bc != null) {
    // openGalaxyMap@13729
    $Game._inst.ui.openGalaxyMap(bc.target);
    return;
  }
  // isItem@6668
  if (reg1.it.isItem()) {
    // hasFlag@6655
    if (!reg1.it.hasFlag(2)) {
      // hasTypeFlag@6658
    }
  }
  if (reg1.it.hasTypeFlag(7, null)) {
    return;
  }
  // getElement@15516
  // check@14
  if (ui.comp.$ItemView.check(it.storageCont.getElement(reg1))) {
  }
  // togglePin@15900
  null.togglePin(null);
}

static function <none>(cat: ui.win.menu.PlayerInventory, _: other) {
  // syncCategory@25905
  cat.syncCategory();
}

static function <none>(_: ui.win.menu.PlayerInventory) {
  // selectItem@15501
  reg0.storageCont.selectItem(ui.win.menu.$PlayerInventory.saveItem);
}

static function <none>(_: st.ItemBeacon) {
  // openGalaxyMap@13729
  $Game._inst.ui.openGalaxyMap(reg0.target);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerInventoryItemView {
  return new ui.win.menu.PlayerInventoryItemView@17654(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other): <none> {
  if (reg0.0.length == 0) {
    return null;
  }
  // get@532
  // split@7
  // join@61
  // join@61
  return $Data.icon.byId.get(reg0.1.confirmDrop.icon).props.confirmText.split("::items::").join(reg0.0.join(" "));
}

static function <none>(b: ui.win.menu.PlayerInventoryStorage, _: Bool) {
  // removeClass@3796
  b.dom.removeClass("drop");
  // get_game@8357
  b.get_game().ui.huds.previewDropWeight = 0;
  // getWindow@8358
  if (b.getWindow(null) != null) {
    b.getWindow(null).lineHeight();
  }
  if (reg1) {
    // playSfx@8643
    b.playSfx("UI_DropItems");
  }
}

static function <none>(_: other) {
  // sortBy@25914
  reg0.1.sortBy(reg0.0);
}

// <failed to decompile function <none>@25940>

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerInventoryStorage {
  return new ui.win.menu.PlayerInventoryStorage@17655(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerInventoryStorageItem {
  return new ui.win.menu.PlayerInventoryStorageItem@17673(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

