// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.FilteredView extends ui.comp.DynElement {
  var hideFilters: hl.types.ArrayObj;
  var disableFilters: hl.types.ArrayObj;
  var textFilter: Bool;
  var small: Bool;
  var items: hl.types.ArrayDyn;
  var elements: hl.types.ArrayObj;
  var currentSelection: Dynamic;
  var currentFilter: Dynamic;
  var lastFilterTxt: <none>;
  var lastHash: <none>;
  var customCategories: hl.types.ArrayObj;
  var showCategories: Bool;
  var keptScrollPosY: other;
  var categories: ui.comp.FilterCategories;
  var filterHeader: h2d.Flow;
  var nameFilter: h2d.TextInput;
  var header: h2d.Flow;
  var content: h2d.Flow;
  var empty: ui.comp.FmtText;
  static var ref: domkit.CompFilteredView;

  dynamic function onItemRelease(_: Dynamic) {}

  dynamic function onRightSelect(_: Dynamic) {}

  dynamic function onItemPush(_: Dynamic) {}

  dynamic function onSelect(_: Dynamic) {}

  dynamic function onReflowed() {}

  dynamic function onItemOut(_: Dynamic) {}

  dynamic function onCategoryChanged(_: Dynamic) {}

  dynamic function onItemOver(_: Dynamic) {}

  dynamic function compare(b: Dynamic, _: Dynamic): Int {
    return 0;
  }

  static function __constructor__(items: ui.comp.FilteredView, p: hl.types.ArrayDyn, _: h2d.Object) {
    if (this.compare == null) {
      // closure : compare@15487
      this.compare = this.compare;
    }
    if (this.onItemOver == null) {
      // closure : onItemOver@15505
      this.onItemOver = this.onItemOver;
    }
    if (this.onItemOut == null) {
      // closure : onItemOut@15506
      this.onItemOut = this.onItemOut;
    }
    if (this.onItemPush == null) {
      // closure : onItemPush@15507
      this.onItemPush = this.onItemPush;
    }
    if (this.onItemRelease == null) {
      // closure : onItemRelease@15508
      this.onItemRelease = this.onItemRelease;
    }
    if (this.onSelect == null) {
      // closure : onSelect@15509
      this.onSelect = this.onSelect;
    }
    if (this.onRightSelect == null) {
      // closure : onRightSelect@15510
      this.onRightSelect = this.onRightSelect;
    }
    if (this.onCategoryChanged == null) {
      // closure : onCategoryChanged@15511
      this.onCategoryChanged = this.onCategoryChanged;
    }
    if (this.onReflowed == null) {
      // closure : onReflowed@15512
      this.onReflowed = this.onReflowed;
    }
    this.keptScrollPosY = null;
    this.showCategories = true;
    // alloc_array@333
    // <none>@334
    this.customCategories = <none>(alloc_array([missing expr], 0));
    this.lastFilterTxt = null;
    this.currentFilter = null;
    // alloc_array@333
    // <none>@334
    this.disableFilters = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.hideFilters = <none>(alloc_array([missing expr], 0));
    this.items = items;
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    // __constructor__@15474
    __constructor__(this, p);
  }

  function get_isEmpty(): Bool {
    return this.empty.visible;
  }

  function get_selectable(): Bool {
    // hasClass@3791
    return this.dom.hasClass("selectable");
  }

  function set_selectable(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("selectable", b);
    return b;
  }

  function set_textFilter(_: Bool): Bool {
    this.textFilter = b;
    this.rebuild();
    return b;
  }

  function set_small(_: Bool): Bool {
    this.small = b;
    // toggleClass@3797
    this.dom.toggleClass("small", b);
    this.rebuild();
    return b;
  }

  function set_currentFilter(_: Dynamic): Dynamic {
    this.currentFilter = f;
    this.categories.current = f;
    // set_scrollPosY@8302
    this.rebuildContent();
    this.onCategoryChanged(f);
    return f;
  }

  function get_showCategories(): Bool {
    if (this.showCategories) {
      // get_length@552
      if (this.categories.categories.get_length() > 1) {
      }
    }
    if (!this.small) {
    }
    return false;
  }

  function set_showCategories(_: Bool): Bool {
    this.showCategories = b;
    // set_visible@3102
    return this.categories.set_visible(this.get_showCategories());
  }

  function rebuild() {
    this.currentFilter = this.categories.current;
    if (this.nameFilter != null) {
    }
    this.lastFilterTxt = null;
    // rebuild@15473
    this.rebuild();
  }

  function addCustomCategory(filter: Dynamic, _: Function) {
    while (this.customCategories.length > 0) {
      if (this.customCategories.length <= 0) {
      }
      0++;
      if (this.customCategories.array[0].cat == cat) {
        break;
      }
    }
    if (this.customCategories.array[0] != null) {
      return;
    }
    // push@64
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.customCategories.length > 0) {
      if (this.customCategories.length <= 0) {
      }
      0++;
      // push@559
    }
    // buildCategories@15498
    // concat@556
    // set_categories@15541
    // sort@564
    this.categories.categories.sort([missing expr]);
  }

  function getFilteredItems(): hl.types.ArrayDyn {
    // getFilterFunc@15500
    var filterFunc = reg1.getFilterFunc();
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.items.get_length() > 0) {
      // get_length@552
      0++;
      if (filterFunc(this.items.array(0))) {
        // isFiltered@15515
        if (!this.isFiltered(this.items.array(0))) {
          // push@559
        }
      }
    }
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  function rebuildKeepScroll() {
    var scrollPosY = this.content.scrollPosY;
    this.keptScrollPosY = scrollPosY;
    this.rebuild();
  }

  function rebuildContent() {
    // removeChildren@8328
    this.content.removeChildren();
    // buildCategories@15498
    var cats = reg1.buildCategories();
    // set_visible@3102
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    // getFilteredItems@15485
    var items = reg1.getFilteredItems();
    // sort@564
    items.sort(this.compare);
    if (!this.small) {
    }
    if (this.hideItemCategory()) {
      // get_length@552
      if (items.get_length() > 0) {
        var tmp = null;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (items.get_length() > 0) {
          // get_length@552
          var i = items.array(0);
          0++;
          // _buildItem@15490
          // addChild@3103
          tmp.obj.addChild(reg1._buildItem(i));
        }
        // addChild@3103
        this.content.addChild(tmp.obj);
        // set_visible@3102
      }
    } else {
      while (cats.get_length() > 0) {
        // get_length@552
        var c = cats.array(0);
        0++;
        // getSubCategories@15499
        var subCats = reg1.getSubCategories(c, items);
        while (subCats.get_length() > 0) {
          // get_length@552
          var sub = subCats.array(0);
          0++;
          // alloc_array@333
          // <none>@334
          // alloc@626
          while (items.get_length() > 0) {
            // get_length@552
            0++;
            if (this.verticalSpacing(items.array(0)) == sub) {
              // push@559
            }
          }
          items = alloc(<none>(alloc_array([missing expr], 0)), true);
          // get_length@552
          if (items.get_length() > 0) {
            tmp = null;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = this.getCategoryName(sub);
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("dropdown", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
            while (items.get_length() > 0) {
              // get_length@552
              i = items.array(0);
              0++;
              // _buildItem@15490
              // addChild@3103
              tmp.obj.addChild(reg1._buildItem(i));
            }
            // addChild@3103
            this.content.addChild(tmp.obj);
            // set_visible@3102
          }
        }
      }
    }
    if (this.currentSelection != null) {
      // getElement@15516
      var el = reg1.getElement(this.currentSelection);
      if (el != null) {
        // addClass@3794
        el.dom.addClass("selected");
      } else {
        this.currentSelection = null;
      }
    }
    // addChild@3103
    this.content.addChild(this.empty);
    // set_visible@3102
  }

  function init() {
    // init@15471
    reg1.init();
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.customCategories.length > 0) {
      if (this.customCategories.length <= 0) {
      }
      0++;
      // push@559
    }
    // buildCategories@15498
    // concat@556
    var filterCats = alloc(<none>(alloc_array([missing expr], 0)), true).concat(reg1.buildCategories());
    // sort@564
    filterCats.sort([missing expr]);
    this.categories = null;
    this.filterHeader = null;
    this.nameFilter = null;
    this.header = null;
    this.content = null;
    this.empty = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("filtered-view", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("filtered-view", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = filterCats;
    alloc_array([missing expr], 2)[1] = [missing expr];
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("filter-categories", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "categories"});
    this.categories = tmp.obj;
    tmp.obj.current = this.currentFilter;
    // closure : <none>@22273
    tmp.obj.onCategoryClicked = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "filter-header";
    new dynobj@10325()["id"] = "filter-header";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.filterHeader = tmp.obj;
    if (this.textFilter) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name-filter"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "TextFilter";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "name-filter"});
      this.nameFilter = tmp.obj;
      // closure : <none>@22274
      tmp.obj.onChange = this.<none>;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "header"});
    this.header = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "empty";
    new dynobj@10325()["id"] = "empty";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.empty = tmp.obj;
    // set_text@8414
    if (this.lastFilterTxt != null) {
      // set_text@12331
    }
    if (this.currentFilter != null) {
      // selectCategory@15543
      this.categories.selectCategory(this.currentFilter);
    }
    // closure : <none>@22275
    // delay@2867
    this.rebuildContent();
    // closure : <none>@22276
    this.onAfterReflow = this.<none>;
  }

  function _buildItem(_: Dynamic): ui.comp.Element {
    // isFiltered@15515
    if (reg2.isFiltered(item)) {
      return null;
    }
    var idx = -1;
    while (this.items.get_length() > 0) {
      // get_length@552
      var c = this.items.array(0);
      var ic = 0;
      ic++;
      if (c == item) {
        idx = ic;
        break;
      }
    }
    if (idx == -1) {
      // thrown@23
      throw thrown("assert")
    }
    var el = this.buildItem(item);
    // addClass@3794
    el.dom.addClass("item");
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22277
    el.onClick = (_: other) -> {
      // selectItem@15501
      reg0.1.selectItem(reg0.0);
    };
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22278
    el.onRightClick = (_: other) -> {
      // rightSelectItem@15502
      reg0.1.rightSelectItem(reg0.0);
    };
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22279
    el.onOver = (_: other) -> {
      reg0.1.onItemOver(reg0.0);
    };
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22280
    el.onOut = (_: other) -> {
      reg0.1.onItemOut(reg0.0);
    };
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22281
    el.onPush = (_: other) -> {
      reg0.1.onItemPush(reg0.0);
    };
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22282
    el.onRelease = (_: other) -> {
      reg0.1.onItemRelease(reg0.0);
    };
    while (this.disableFilters.length > 0) {
      if (this.disableFilters.length <= 0) {
        var f = null;
      }
      f = this.disableFilters.array[0];
      0++;
      var err = f(item);
      if (err == null) {
        continue;
      }
      if (err != "") {
        // set_tipText@8648
      }
    }
    if (this.elements.length <= idx) {
      // __expand@84
      this.elements.__expand(idx);
    }
    this.elements.array[idx] = el;
    return el;
  }

  function getCategory(_: Dynamic): Dynamic {
    // thrown@23
    throw thrown("not implemented")
  }

  function getCategoryFilter(_: Dynamic): Function {
    // thrown@23
    throw thrown("not implemented")
  }

  function getCategoryName(_: Dynamic): <none> {
    // thrown@23
    throw thrown("not implemented")
  }

  function sortCategory(b: Dynamic, _: Dynamic): Int {
    return -1;
  }

  function getSubCategory(_: Dynamic): Dynamic {
    return this.getCategory(item);
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    // thrown@23
    throw thrown("not implemented")
  }

  function buildFilterButton(_: Dynamic): ui.comp.Button {
    // thrown@23
    throw thrown("not implemented")
  }

  function buildCategories(): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var cats = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (this.items.get_length() > 0) {
      // get_length@552
      var it = this.items.array(0);
      0++;
      // isFiltered@15515
      if (this.isFiltered(it)) {
        continue;
      }
      var cat = this.getCategory(it);
      // contains@569
      if (!cats.contains(cat)) {
        // push@559
      }
    }
    // sort@564
    cats.sort([missing expr]);
    return cats;
  }

  function getSubCategories(items: Dynamic, _: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var subCats = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (items.get_length() > 0) {
      // get_length@552
      0++;
      if (this.paddingRight(items.array(0)) == cat) {
        // push@559
      }
    }
    items = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (items.get_length() > 0) {
      // get_length@552
      var i = items.array(0);
      0++;
      var sub = this.getSubCategory(i);
      if (sub != null) {
        // indexOf@571
        if (0 > subCats.indexOf(sub, null)) {
          // push@559
        }
      }
    }
    // sort@564
    subCats.sort([missing expr]);
    return subCats;
  }

  function getFilterFunc(): Function {
    while (this.customCategories.length > 0) {
      if (this.customCategories.length <= 0) {
      }
      0++;
      if (this.customCategories.array[0].cat == this.currentFilter) {
        break;
      }
    }
    var filter = if (this.customCategories.array[0] != null) {
      this.customCategories.array[0].filter;
    } else {
      null;
    };
    if (filter == null) {
      if (this.currentFilter != null) {
      } else {
        // closure : <none>@22283
      }
      filter = (_: Dynamic) -> {
        return true;
      };
    }
    return filter;
  }

  function selectItem(_: Dynamic) {
    // get_selectable@15476
    if (!this.get_selectable()) {
      return;
    }
    if (this.currentSelection != null) {
      // getElement@15516
      var el = this.getElement(this.currentSelection);
      if (el != null) {
        // removeClass@3796
        el.dom.removeClass("selected");
      }
    }
    this.currentSelection = item;
    // getElement@15516
    el = this.getElement(this.currentSelection);
    if (el != null) {
      // addClass@3794
      el.dom.addClass("selected");
    }
    this.onSelect(item);
  }

  function rightSelectItem(_: Dynamic) {
    // get_selectable@15476
    if (!this.get_selectable()) {
      return;
    }
    this.onRightSelect(item);
  }

  function hideItemCategory(): Bool {
    // getFilteredItems@15485
    var items = reg1.getFilteredItems();
    var count = 0;
    // buildCategories@15498
    while (reg1.buildCategories().get_length() > 0) {
      // get_length@552
      var c = reg1.buildCategories().array(0);
      0++;
      // getSubCategories@15499
      var subCats = reg1.getSubCategories(c, items);
      // get_length@552
      if (subCats.get_length() > 1) {
        return false;
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      items = alloc(<none>(alloc_array([missing expr], 0)), true);
      while (items.get_length() > 0) {
        // get_length@552
        0++;
        if (this.paddingRight(items.array(0)) == c) {
          // push@559
        }
      }
      // get_length@552
      if (items.get_length() > 0) {
        count++;
        if (count > 1) {
          return false;
        }
      }
    }
    return true;
  }

  function scrollToItem(_: Dynamic) {
    // getElement@15516
    var el = this.getElement(item);
    if (el != null) {
      var minY = 180;
      // syncPos@3119
      el.syncPos();
      // getBounds@3089
      // set_scrollPosY@8302
    }
  }

  function addDisableFilter(_: Function) {
    // push@64
  }

  function addHideFilter(_: Function) {
    // push@64
  }

  function isFiltered(_: Dynamic): Bool {
    while (this.hideFilters.length > 0) {
      if (this.hideFilters.length <= 0) {
        var f = null;
      }
      f = this.hideFilters.array[0];
      0++;
      if (f(item)) {
        return true;
      }
    }
    return false;
  }

  function getElement(_: Dynamic): ui.comp.Element {
    var idx = -1;
    while (this.items.get_length() > 0) {
      // get_length@552
      var it = this.items.array(0);
      var i = 0;
      i++;
      if (it == item) {
        idx = i;
        break;
      }
    }
    if (idx == -1) {
      return null;
    }
    if (this.elements.length <= idx) {
    }
    return this.elements.array[idx];
  }

  function nextItem(_: other) {
    if (reverse == null) {
    }
    if (this.currentSelection == null) {
      return;
    }
    // indexOf@571
    var idx = this.items.indexOf(this.currentSelection, null);
    if (idx == -1) {
      return;
    }
    if (false) {
    }
    // get_length@552
    idx = if (0 > idx + 1) {
      0;
    } else {
      if (idx + 1 > this.items.get_length() - 1) {
        this.items.get_length() - 1;
      } else {
        idx + 1;
      };
    };
    // selectItem@15501
    this.selectItem(this.items.array(idx));
  }
}

class ui.comp.FilterCategories extends ui.comp.DynElement {
  var right: Bool;
  var categories: hl.types.ArrayDyn;
  var btns: hl.types.ArrayObj;
  var maker: Function;
  var current: Dynamic;
  var inner: h2d.Flow;
  static var ref: domkit.CompFilterCategories;

  dynamic function onCategoryClicked(_: Dynamic) {}

  static function __constructor__(cats: ui.comp.FilterCategories, maker: hl.types.ArrayDyn, parent: Function, _: h2d.Object) {
    if (this.onCategoryClicked == null) {
      // closure : onCategoryClicked@15545
      this.onCategoryClicked = this.onCategoryClicked;
    }
    this.current = null;
    // alloc_array@333
    // <none>@334
    this.btns = <none>(alloc_array([missing expr], 0));
    if (cats != null) {
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
    }
    this.categories = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.maker = maker;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function set_right(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("right", r);
    this.right = r;
    return r;
  }

  function set_categories(_: hl.types.ArrayDyn): hl.types.ArrayDyn {
    this.categories = cats;
    // rebuild@15473
    this.rebuild();
    return cats;
  }

  function init() {
    // init@15471
    reg1.init();
    this.inner = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("filter-categories", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("filter-categories", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "inner"});
    this.inner = tmp.obj;
    // toggleClass@3797
    this.dom.toggleClass("right", this.right);
    var selectedFound = false;
    while (this.categories.get_length() > 0) {
      // get_length@552
      var t = this.categories.array(0);
      0++;
      if (t == this.current) {
        selectedFound = true;
        break;
      }
    }
    var changed = false;
    if (!selectedFound) {
      this.current = this.categories.array(0);
      changed = true;
    }
    // removeChildren@8328
    this.inner.removeChildren();
    // alloc_array@333
    // <none>@334
    this.btns = <none>(alloc_array([missing expr], 0));
    while (this.categories.get_length() > 0) {
      // get_length@552
      var c = this.categories.array(0);
      var i = 0;
      i++;
      var btn = this.maker(c);
      if (c == this.current) {
        // set_selected@10289
      }
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23277
      btn.onClick = (_: other) -> {
        // selectCategoryIndex@15544
        reg0.1.selectCategoryIndex(reg0.0);
      };
      // push@64
      // addChild@3103
      this.inner.addChild(btn);
    }
    if (changed) {
      this.onCategoryClicked(this.current);
    }
  }

  function selectCategory(_: Dynamic) {
    while (this.categories.get_length() > 0) {
      // get_length@552
      var c = this.categories.array(0);
      var i = 0;
      i++;
      if (cat == c) {
        // selectCategoryIndex@15544
        this.selectCategoryIndex(i);
        return;
      }
    }
  }

  function selectCategoryIndex(_: Int) {
    if (this.btns.length == 0) {
      return;
    }
    while (this.btns.length > 0) {
      if (this.btns.length <= 0) {
        var btn = null;
      }
      btn = this.btns.array[0];
      0++;
      // set_selected@10289
    }
    var cat = this.categories.array(idx);
    btn = if (this.btns.length <= idx) {
      null;
    } else {
      this.btns.array[idx];
    };
    // set_selected@10289
    this.current = cat;
    this.onCategoryClicked(cat);
  }
}

class ui.comp.$FilteredView extends hl.Class {
  var ref: domkit.CompFilteredView;

  dynamic function __constructor__(p: hl.types.ArrayDyn, _: h2d.Object) {
    if (this.compare == null) {
      // closure : compare@15487
      this.compare = this.compare;
    }
    if (this.onItemOver == null) {
      // closure : onItemOver@15505
      this.onItemOver = this.onItemOver;
    }
    if (this.onItemOut == null) {
      // closure : onItemOut@15506
      this.onItemOut = this.onItemOut;
    }
    if (this.onItemPush == null) {
      // closure : onItemPush@15507
      this.onItemPush = this.onItemPush;
    }
    if (this.onItemRelease == null) {
      // closure : onItemRelease@15508
      this.onItemRelease = this.onItemRelease;
    }
    if (this.onSelect == null) {
      // closure : onSelect@15509
      this.onSelect = this.onSelect;
    }
    if (this.onRightSelect == null) {
      // closure : onRightSelect@15510
      this.onRightSelect = this.onRightSelect;
    }
    if (this.onCategoryChanged == null) {
      // closure : onCategoryChanged@15511
      this.onCategoryChanged = this.onCategoryChanged;
    }
    if (this.onReflowed == null) {
      // closure : onReflowed@15512
      this.onReflowed = this.onReflowed;
    }
    this.keptScrollPosY = null;
    this.showCategories = true;
    // alloc_array@333
    // <none>@334
    this.customCategories = <none>(alloc_array([missing expr], 0));
    this.lastFilterTxt = null;
    this.currentFilter = null;
    // alloc_array@333
    // <none>@334
    this.disableFilters = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.hideFilters = <none>(alloc_array([missing expr], 0));
    this.items = items;
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    // __constructor__@15474
    __constructor__(this, p);
  }
}

class ui.comp.$FilterCategories extends hl.Class {
  var ref: domkit.CompFilterCategories;

  dynamic function __constructor__(maker: hl.types.ArrayDyn, parent: Function, _: h2d.Object) {
    if (this.onCategoryClicked == null) {
      // closure : onCategoryClicked@15545
      this.onCategoryClicked = this.onCategoryClicked;
    }
    this.current = null;
    // alloc_array@333
    // <none>@334
    this.btns = <none>(alloc_array([missing expr], 0));
    if (cats != null) {
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
    }
    this.categories = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.maker = maker;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.comp.$ItemFilteredView extends hl.Class {
  var ref: domkit.CompItemFilteredView;

  dynamic function __constructor__(parent: hl.types.ArrayObj, _: h2d.Object) {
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
}

static function <none>(c: ui.comp.FilteredView, _: Dynamic) {
  // set_currentFilter@15480
}

static function <none>(_: ui.comp.FilteredView) {
  reg0.paddingLeft();
}

static function <none>(_: ui.comp.FilteredView) {
  if (reg0.currentFilter == null) {
    // selectCategoryIndex@15544
    reg0.categories.selectCategoryIndex(0);
  }
}

static function <none>(_: ui.comp.FilteredView) {
  if (reg0.nameFilter != null) {
    // getSize@3090
    // set_maxWidth@8397
  }
  if (!reg0.small) {
    // math_round@16697
    // set_minHeight@8335
  }
  if (reg0.keptScrollPosY != null) {
    // set_scrollPosY@8302
    reg0.keptScrollPosY = null;
  }
  reg0.onReflowed();
}

static function <none>(_: other) {
  // selectItem@15501
  reg0.1.selectItem(reg0.0);
}

static function <none>(_: other) {
  // rightSelectItem@15502
  reg0.1.rightSelectItem(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onItemOver(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onItemOut(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onItemPush(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onItemRelease(reg0.0);
}

static function <none>(_: Dynamic): Bool {
  return true;
}

static function <none>(_: st.ItemAmount): Bool {
  return true;
}

static function <none>(item: other, _: st.ItemAmount): Bool {
  var type = item.1.paddingRight(reg1);
  while (type != null) {
    if (type == item.0) {
      return true;
    }
    // get_parent@1599
    type = get_parent(type);
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.FilteredView {
  return new ui.comp.FilteredView@2929(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemFilteredView {
  return new ui.comp.ItemFilteredView@10497(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // selectCategoryIndex@15544
  reg0.1.selectCategoryIndex(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.FilterCategories {
  return new ui.comp.FilterCategories@2931(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

