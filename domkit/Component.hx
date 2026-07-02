// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.Component {
  var id: Int;
  var name: <none>;
  var make: Function;
  var parent: domkit.Component;
  var propsHandler: hl.types.ArrayObj;
  var classValue: hl.Class;
  static var RUNTIME_REMAP: haxe.ds.StringMap;
  static var COMPONENTS: haxe.ds.StringMap;

  static function __constructor__(name: domkit.Component, make: <none>, parent: Function, _: domkit.Component) {
    this.id = -1;
    this.name = name;
    this.make = make;
    this.parent = parent;
    if (parent == null) {
      // alloc_array@333
      // <none>@334
    }
    this.propsHandler = parent.propsHandler;
    // set@533
    domkit.$Component.COMPONENTS.set(name, this);
  }

  static function resolveRemaps(name: <none>): <none> {
    // get@532
    var newName = domkit.$Component.RUNTIME_REMAP.get(name);
    if (newName != null) {
      return newName;
    }
    return name;
  }

  static function get(name: <none>, opt: other): domkit.Component {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // resolveRemaps@3836
    name = resolveRemaps(name);
    // get@532
    var c = domkit.$Component.COMPONENTS.get(name);
    if (c == null) {
      if (!opt) {
        // __add__@21
        // thrown@23
        throw thrown("Unknown component " + name)
      }
    }
    return c;
  }

  function getHandler(_: domkit.Property): domkit.PropertyHandler {
    if (this.propsHandler.length <= p.id) {
    }
    return this.propsHandler.array[p.id];
  }

  function isOfType(_: domkit.Component): Bool {
    var me = this;
    while (true) {
      if (me == c) {
        return true;
      }
      me = me.parent;
      if (me == null) {
        return false;
      }
    }
    return false;
  }

  function addHandler(parser: <none>, def: Function, applyType: Dynamic, transition: Function, _: Function): domkit.PropertyHandler {
    var ph = new domkit.PropertyHandler@11127(parser, def, applyType);
    if (this.parent != null) {
      if (this.propsHandler == this.parent.propsHandler) {
        // copy@78
        this.propsHandler = this.propsHandler.copy();
      }
    }
    ph.transition = transition;
    // get@3829
    if (this.propsHandler.length <= get(p, null).id) {
      // __expand@84
      this.propsHandler.__expand(get(p, null).id);
    }
    this.propsHandler.array[get(p, null).id] = ph;
    return ph;
  }
}

class domkit.$PropertyHandler extends hl.Class {

  dynamic function __constructor__(def: Function, applyType: Dynamic, _: Function) {
    this.parser = parser;
    this.defaultValue = def;
    this.apply = applyType;
  }
}

class domkit.$Component extends hl.Class {
  var RUNTIME_REMAP: haxe.ds.StringMap;
  var COMPONENTS: haxe.ds.StringMap;

  dynamic function __constructor__(make: <none>, parent: Function, _: domkit.Component) {
    this.id = -1;
    this.name = name;
    this.make = make;
    this.parent = parent;
    if (parent == null) {
      // alloc_array@333
      // <none>@334
    }
    this.propsHandler = parent.propsHandler;
    // set@533
    domkit.$Component.COMPONENTS.set(name, this);
  }

  dynamic function resolveRemaps(): <none> {
    // get@532
    var newName = domkit.$Component.RUNTIME_REMAP.get(name);
    if (newName != null) {
      return newName;
    }
    return name;
  }

  dynamic function get(opt: other): domkit.Component {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // resolveRemaps@3836
    name = resolveRemaps(name);
    // get@532
    var c = domkit.$Component.COMPONENTS.get(name);
    if (c == null) {
      if (!opt) {
        // __add__@21
        // thrown@23
        throw thrown("Unknown component " + name)
      }
    }
    return c;
  }
}

class ui.comp.ItemFilteredView extends ui.comp.FilteredView {
  static var ref: domkit.CompItemFilteredView;

  static function __constructor__(items: ui.comp.ItemFilteredView, parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@22284
    if ((_: st.ItemAmount) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@21644
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: st.ItemAmount) -> {
      return true;
    }.<none>);
    this.rebuild();
  }

  function buildFilterButton(_: Dynamic): ui.comp.Button {
    var cat = _tmp_cat;
    var tmp = null;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = null;
    alloc_array([missing expr], 3)[1] = null;
    // getTile@13707
    alloc_array([missing expr], 3)[2] = ui.$BaseUI.current.getTile(cat.icon);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // set_tipText@8648
    return tmp.obj;
  }

  function getCategoryName(_: Dynamic): <none> {
    var cat = _tmp_cat;
    return cat.name;
  }

  function getCategory(_: Dynamic): Dynamic {
    var item = _tmp_item;
    // get_type@1433
    // resolveCategory@21645
    return resolveCategory(get_type(item.it.inf), null);
  }

  function getSubCategory(_: Dynamic): Dynamic {
    var item = _tmp_item;
    var cat = this.getCategory(item);
    // get_type@1433
    var type = get_type(item.it.inf);
    while (type != null) {
      if (type.props.flags && 1 << 1 != 0) {
        return type;
      }
      // get_parent@1599
      type = get_parent(type);
    }
    return cat;
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22285
    if ((item: other, _: st.ItemAmount) -> {
      var type = item.1.paddingRight(reg1);
      while (type != null) {
        if (type == item.0) {
          return true;
        }
        // get_parent@1599
        type = get_parent(type);
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@21644
    }
    return (item: other, _: st.ItemAmount) -> {
      var type = item.1.paddingRight(reg1);
      while (type != null) {
        if (type == item.0) {
          return true;
        }
        // get_parent@1599
        type = get_parent(type);
      }
      return false;
    }.<none>;
  }

  function sortCategory(_tmp_b: Dynamic, _: Dynamic): Int {
    var a = _tmp_a;
    var b = _tmp_b;
    if (a.props.categoryIndex == null) {
      return 1;
    }
    if (b.props.categoryIndex == null) {
      return -1;
    }
    return a.props.categoryIndex - b.props.categoryIndex;
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-filtered-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-filtered-view", null);
    }
  }
}

class ui.comp.ItemCategories extends ui.comp.FilterCategories {
  static var ref: domkit.CompItemCategories;

  static function __constructor__(cats: ui.comp.ItemCategories, p: hl.types.ArrayObj, _: h2d.Object) {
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

  function makeButton(_: other): ui.comp.Button {
    var tmp = null;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = null;
    alloc_array([missing expr], 3)[1] = null;
    // getTile@13707
    alloc_array([missing expr], 3)[2] = ui.$BaseUI.current.getTile(cat.icon);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // set_tipText@8648
    return tmp.obj;
  }

  function init() {
    // init@15542
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-categories", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-categories", null);
    }
  }
}

class ui.win.b.TransmitterList extends ui.comp.FilteredView {
  static var ref: domkit.CompTransmitterList;

  static function __constructor__(items: ui.win.b.TransmitterList, parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@27484
    if ((_: ent.b.PowerTransmitter) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@27485
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("Destination_All"), (_: ent.b.PowerTransmitter) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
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
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_Stations", cat.id.length) != 0) {
      return 0;
      return 0;
      return 2;
      return 1;
    }
    return 3;
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var item = _tmp_item;
    var tmp = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // __add__@21
    // check@14
    if (ent.$SpaceBase.check(item.parentState)) {
    }
    // getName@17154
    // __add__@21
    // __add__@21
    // getName@5656
    // __add__@21
    // set_text@8414
    return tmp.obj;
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
    // set_tipText@8648
    return tmp.obj;
  }

  function getCategory(_: Dynamic): Dynamic {
    var b = _tmp_b;
    // check@14
    var sb = if (ent.$SpaceBase.check(b.parentState)) {
      b.parentState;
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

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27486
    if ((item: other, _: ent.b.PowerTransmitter) -> {
      // getCategory@26809
      if (item.0.id == item.1.getCategory(reg1).id) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@27485
    }
    return (item: other, _: ent.b.PowerTransmitter) -> {
      // getCategory@26809
      if (item.0.id == item.1.getCategory(reg1).id) {
      }
      return false;
    }.<none>;
  }

  function sortCategory(_tmp_b: Dynamic, _: Dynamic): Int {
    var a = _tmp_a;
    var b = _tmp_b;
    // getCategoryOrder@26813
    var ao = getCategoryOrder(a);
    // getCategoryOrder@26813
    var bo = getCategoryOrder(b);
    return ao - bo;
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("transmitter-list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("transmitter-list", null);
    }
  }
}

