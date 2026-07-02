// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$PathwayDestinationFilteredView extends hl.Class {
  var ref: domkit.CompPathwayDestinationFilteredView;

  dynamic function getDestinationDisplayName(): <none> {
    // check@14
    if (ent.$SpaceBase.check(d.parentState)) {
    }
    // getName@17154
    // __add__@21
    // __add__@21
    return null.getName() + " > " + d.holderName;
  }

  dynamic function getCategoryOrder(): Int {
    if (cat.id != null) {
      if (cat.id.length == 15) {
        // string_compare@2484
      }
    }
    if (string_compare(cat.id.bytes, "Destination_All", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 22) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_CorpoBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_OwnBases", cat.id.length) != 0) {
      return 0;
      return 0;
      return 2;
    }
    return 1;
  }

  dynamic function __constructor__(parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@25756
    if ((_: ent.b.PathwayHolder) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@25757
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("Destination_All"), (_: ent.b.PathwayHolder) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.$SelectPathwayHolderDialog extends hl.Class {
  var ref: domkit.CompSelectPathwayHolderDialog;

  dynamic function __constructor__() {
    if (this.onSelectItem == null) {
      // closure : onSelectItem@26791
      this.onSelectItem = this.onSelectItem;
    }
    this.title = $Texts.logistics_select_destination;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  dynamic function getHolders(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var holders = <none>(alloc_array([missing expr], 0));
    // getBases@6909
    while (player.getBases(null).length > 0) {
      if (player.getBases(null).length <= 0) {
        var sb = null;
      }
      sb = player.getBases(null).array[0];
      0++;
      // getFreePathwayHolders@17395
      // concat@60
      holders = holders.concat(sb.sharedData.getFreePathwayHolders());
    }
    return holders;
  }
}

class ui.win.PathwayDestinationFilteredView extends ui.comp.FilteredView {
  static var ref: domkit.CompPathwayDestinationFilteredView;

  static function getDestinationDisplayName(d: ent.b.PathwayHolder): <none> {
    // check@14
    if (ent.$SpaceBase.check(d.parentState)) {
    }
    // getName@17154
    // __add__@21
    // __add__@21
    return null.getName() + " > " + d.holderName;
  }

  static function getCategoryOrder(cat: other): Int {
    if (cat.id != null) {
      if (cat.id.length == 15) {
        // string_compare@2484
      }
    }
    if (string_compare(cat.id.bytes, "Destination_All", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 22) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_CorpoBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_OwnBases", cat.id.length) != 0) {
      return 0;
      return 0;
      return 2;
    }
    return 1;
  }

  static function __constructor__(items: ui.win.PathwayDestinationFilteredView, parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@25756
    if ((_: ent.b.PathwayHolder) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@25757
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("Destination_All"), (_: ent.b.PathwayHolder) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var item = _tmp_item;
    var label = new ui.comp.FmtText@1123(null);
    // getDestinationDisplayName@25745
    // set_text@8414
    var el = new ui.comp.Element@1100(null);
    // addChild@3103
    el.addChild(label);
    return el;
  }

  function buildFilterButton(_: Dynamic): ui.comp.Button {
    var cat = _tmp_cat;
    var tmp = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = cat.id;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // getCategoryName@25751
    // set_tipText@8648
    return tmp.obj;
  }

  function getCategory(_: Dynamic): Dynamic {
    var d = _tmp_d;
    // check@14
    var sb = if (ent.$SpaceBase.check(d.parentState)) {
      d.parentState;
    } else {
      null;
    };
    // get_owner@17122
    // get_game@8357
    if (sb.get_owner() == this.get_game().me.selfCorpo) {
    }
    // get@532
    return $Data.icon.byId.get("Destination_CorpoBases");
  }

  function getCategoryName(_: Dynamic): <none> {
    var cat = _tmp_cat;
    return cat.text;
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25758
    if ((item: other, _: ent.b.PathwayHolder) -> {
      // getCategory@25750
      if (item.0.id == item.1.getCategory(reg1).id) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@25757
    }
    return (item: other, _: ent.b.PathwayHolder) -> {
      // getCategory@25750
      if (item.0.id == item.1.getCategory(reg1).id) {
      }
      return false;
    }.<none>;
  }

  function sortCategory(_tmp_b: Dynamic, _: Dynamic): Int {
    var a = _tmp_a;
    var b = _tmp_b;
    // getCategoryOrder@25746
    var ao = getCategoryOrder(a);
    // getCategoryOrder@25746
    var bo = getCategoryOrder(b);
    return ao - bo;
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pathway-destination-filtered-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pathway-destination-filtered-view", null);
    }
  }
}

class ui.win.SelectPathwayHolderDialog extends ui.Window {
  var title: <none>;
  static var ref: domkit.CompSelectPathwayHolderDialog;

  dynamic function onSelectItem(_: ent.b.PathwayHolder) {}

  static function __constructor__(_: ui.win.SelectPathwayHolderDialog) {
    if (this.onSelectItem == null) {
      // closure : onSelectItem@26791
      this.onSelectItem = this.onSelectItem;
    }
    this.title = $Texts.logistics_select_destination;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  static function getHolders(player: st.Player): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var holders = <none>(alloc_array([missing expr], 0));
    // getBases@6909
    while (player.getBases(null).length > 0) {
      if (player.getBases(null).length <= 0) {
        var sb = null;
      }
      sb = player.getBases(null).array[0];
      0++;
      // getFreePathwayHolders@17395
      // concat@60
      holders = holders.concat(sb.sharedData.getFreePathwayHolders());
    }
    return holders;
  }

  function init() {
    // init@10236
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-pathway-holder-dialog", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-pathway-holder-dialog", null);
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
    var list = new ui.win.PathwayDestinationFilteredView@17227(<none>(alloc_array([missing expr], 0)), null);
    // set_selectable@15477
    // closure : <none>@26793
    if (this.<none> == null) {
    } else {
      // closure : <none>@26794
    }
    list.onSelect = this.<none>.<none>;
    this.dom.contentRoot.x(list);
  }
}

static function <none>(_: ent.b.PathwayHolder): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(item: other, _: ent.b.PathwayHolder): Bool {
  // getCategory@25750
  if (item.0.id == item.1.getCategory(reg1).id) {
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.PathwayDestinationFilteredView {
  return new ui.win.PathwayDestinationFilteredView@17227(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(item: ui.win.SelectPathwayHolderDialog, _: ent.b.PathwayHolder) {
  if (item != null) {
    if (item.parent != null) {
      item.parent.visible(item);
    }
  }
  item.onSelectItem(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

