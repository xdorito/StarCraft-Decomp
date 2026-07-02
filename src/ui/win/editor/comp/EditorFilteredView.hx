// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.EditorFilteredView extends ui.comp.FilteredView {
  var view: ui.win.editor.ShipEditor;
  static var ref: domkit.CompEditorFilteredView;

  dynamic function onItemRelease(_: other) {
    if (this.view.displayKind == [unknown enum variant]) {
      // stopDrag@15363
      this.view.stopDrag(null);
      // stopDrag@14898
      this.view.editor.stopDrag();
    }
  }

  dynamic function onItemOut(_: other) {
    // set_hoveredItem@15348
    switch (item.constructorIndex) {
      case 0:
        var it = item.0;
        if (this.view.displayKind == [unknown enum variant]) {
          // getPieces@14867
          // iterator@2584
          var p = this.view.editor.getPieces(null).iterator();
          while (p.hasNext()) {
            p = p.next();
            // onOut@14957
            p.onOut();
          }
        }
      case 1:
        var name = item.0;
        // get_decals@14821
        // iterator@2584
        var d = this.view.editor.get_decals().iterator();
        while (d.hasNext()) {
          d = d.next();
          // onOut@15082
          d.onOut();
        }
    }
  }

  dynamic function onRightSelect(_: other) {
    if (this.view.displayKind != [unknown enum variant]) {
      // click@15531
      this.click(itemAmount, true);
    }
  }

  dynamic function onItemOver(_: other) {
    switch (item.constructorIndex) {
      case 0:
        var it = item.0;
        // isDragging@14896
        if (this.view.editor.isDragging()) {
          return;
        }
        if (this.view.editor.editMode != [unknown enum variant]) {
          // set_hoveredItem@15348
        }
        if (this.view.displayKind == [unknown enum variant]) {
          // getPieces@14867
          // iterator@2584
          var p = this.view.editor.getPieces(null).iterator();
          while (p.hasNext()) {
            p = p.next();
            // getKind@6667
            // getKind@6667
            if (p.item.getKind() == it.it.getKind()) {
              // onOver@14956
              p.onOver();
            }
          }
        }
      case 1:
        var name = item.0;
    }
  }

  dynamic function onItemPush(_: other) {
    if (this.view.displayKind == [unknown enum variant]) {
      // getItem@15523
      item = this.getItem(item).it;
      if (item != null) {
        if (this.view.editor.onBeforePieceAdded(item)) {
          // dragItem@15361
          this.view.dragItem(item);
        }
      }
    }
  }

  dynamic function onSelect(_: other) {
    if (this.view.displayKind != [unknown enum variant]) {
      // click@15531
      this.click(itemAmount, false);
    }
  }

  static function __constructor__(win: ui.win.editor.comp.EditorFilteredView, items: ui.win.editor.ShipEditor, parent: hl.types.ArrayObj, _: h2d.Object) {
    if (this.onSelect == null) {
      // closure : onSelect@15525
      this.onSelect = this.onSelect;
    }
    if (this.onRightSelect == null) {
      // closure : onRightSelect@15526
      this.onRightSelect = this.onRightSelect;
    }
    if (this.onItemOver == null) {
      // closure : onItemOver@15527
      this.onItemOver = this.onItemOver;
    }
    if (this.onItemOut == null) {
      // closure : onItemOut@15528
      this.onItemOut = this.onItemOut;
    }
    if (this.onItemPush == null) {
      // closure : onItemPush@15529
      this.onItemPush = this.onItemPush;
    }
    if (this.onItemRelease == null) {
      // closure : onItemRelease@15530
      this.onItemRelease = this.onItemRelease;
    }
    this.view = win;
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@22795
    if ((_: other) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@22796
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: other) -> {
      return true;
    }.<none>);
    // closure : <none>@22797
    if (this.<none> == null) {
    } else {
      // closure : <none>@22796
    }
    // addHideFilter@15514
    this.addHideFilter(this.<none>.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function get_editor(): ui.input.editor.EditorController {
    return this.view.editor;
  }

  function setItems(_: hl.types.ArrayObj) {
    this.items = items;
    // rebuildCategories@15522
    this.rebuildCategories();
    // rebuildContent@15521
    this.rebuildContent();
    // applyStyle@8359
    this.applyStyle(this);
  }

  function rebuildContent() {
    this.keptScrollPosY = this.content.scrollPosY;
    // rebuildContent@15488
    this.rebuildContent();
  }

  function rebuildCategories() {
    // alloc_array@333
    // <none>@334
    while (this.customCategories.length > 0) {
      if (this.customCategories.length <= 0) {
      }
      0++;
      // push@64
    }
    // buildCategories@15498
    // concat@60
    // set_categories@15541
    // closure : sortCategory@15537
    // sort@564
    this.categories.categories.sort(this.sortCategory);
  }

  function getItem(_: other): st.ItemAmount {
    if (item.constructorIndex == 0) {
      var it = item.0;
      return it;
    }
    return null;
  }

  function getItemName(_: other): <none> {
    switch (item.constructorIndex) {
      case 0:
        var it = item.0;
        return it.it.<field6>();
        var name = item.0;
        return name;
    }
    return null;
  }

  function click(back: other, _: other) {
    if (item == null) {
      return;
    }
    switch (item.constructorIndex) {
      case 0:
        var it = item.0;
        // getItem@15523
        // getInfo@6670
        // get_type@1433
        // isToolPartType@14853
        var isModule = this.view.editor.isToolPartType(get_type(this.getItem(item).it.getInfo()));
        // alloc_array@333
        // <none>@334
        // getPieces@14867
        // iterator@2584
        var p = this.view.editor.getPieces(null).iterator();
        while (p.hasNext()) {
          p = p.next();
          if (isModule) {
            if (p.module != null) {
              // getKind@6667
            }
          }
          // getKind@6667
          // getItem@15523
          // getKind@6667
          if (p.item.getKind() == this.getItem(item).it.getKind()) {
            // push@64
          }
        }
        var list = <none>(alloc_array([missing expr], 0));
        // isDown@15802
        if (isDown(17)) {
          // newGroup@14844
          // set_selectedGroup@14827
          while (list.length > 0) {
            if (list.length <= 0) {
              p = null;
            }
            p = list.array[0];
            0++;
            // selectPiece@14829
            this.view.editor.selectPiece(p, true);
          }
        } else {
          if (list.length > 0) {
            var next = if (list.length <= 0) {
              null;
            } else {
              list.array[0];
            };
            while (list.length > 0) {
              var i = 0;
              i++;
              if (list.length <= i) {
              }
              // isSelected@14828
              if (this.view.editor.isSelected(list.array[i], null)) {
                if (back) {
                  if (i == 0) {
                    if (list.length <= list.length - 1) {
                    }
                  }
                  if (list.length <= i - 1) {
                  }
                  next = list.array[i - 1];
                }
                if (list.length <= i + 1 % list.length) {
                }
                next = list.array[i + 1 % list.length];
              }
            }
            // set_selectedDecal@14826
            // set_selectedGroup@14827
            // selectPiece@14829
            this.view.editor.selectPiece(next, null);
            // focusOnPiece@14903
            this.view.editor.focusOnPiece(next);
          }
        }
      case 1:
        var name = item.0;
    }
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var item = _tmp_item;
    var it = new ui.win.editor.comp.EditorItemView@14682(item, null);
    it.tipPosition = [unknown enum variant];
    // checkCusto@22803
    it.checkCusto(this.view.displayKind);
    return it;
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
    switch (item.constructorIndex) {
      case 0:
        var it = item.0;
        // get_type@1433
        // resolveCategory@21645
        return resolveCategory(get_type(it.it.inf), 3);
        // get@532
        return $Data.itemType.byId.get("Category_Decals");
    }
    return null;
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22806
    if ((item: other, _: other) -> {
      // getCategory@15535
      var type = item.1.getCategory(reg1);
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
      // closure : <none>@22796
    }
    return (item: other, _: other) -> {
      // getCategory@15535
      var type = item.1.getCategory(reg1);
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
      tmp = create("editor-filtered-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("editor-filtered-view", null);
    }
  }
}

class ui.win.editor.comp.$EditorFilteredView extends hl.Class {
  var ref: domkit.CompEditorFilteredView;

  dynamic function __constructor__(items: ui.win.editor.ShipEditor, parent: hl.types.ArrayObj, _: h2d.Object) {
    if (this.onSelect == null) {
      // closure : onSelect@15525
      this.onSelect = this.onSelect;
    }
    if (this.onRightSelect == null) {
      // closure : onRightSelect@15526
      this.onRightSelect = this.onRightSelect;
    }
    if (this.onItemOver == null) {
      // closure : onItemOver@15527
      this.onItemOver = this.onItemOver;
    }
    if (this.onItemOut == null) {
      // closure : onItemOut@15528
      this.onItemOut = this.onItemOut;
    }
    if (this.onItemPush == null) {
      // closure : onItemPush@15529
      this.onItemPush = this.onItemPush;
    }
    if (this.onItemRelease == null) {
      // closure : onItemRelease@15530
      this.onItemRelease = this.onItemRelease;
    }
    this.view = win;
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@22795
    if ((_: other) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@22796
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: other) -> {
      return true;
    }.<none>);
    // closure : <none>@22797
    if (this.<none> == null) {
    } else {
      // closure : <none>@22796
    }
    // addHideFilter@15514
    this.addHideFilter(this.<none>.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.editor.comp.$ItemElement extends hl.Enum {

  dynamic function Item(): other {
    return Item(reg0);
  }

  dynamic function Decal(_: Int): other {
    return Decal(reg0, reg1);
  }
}

class ui.win.editor.comp.$EditorItemView extends hl.Class {
  var ref: domkit.CompEditorItemView;

  dynamic function __constructor__(p: other, _: h2d.Object) {
    this.element = element;
    // __constructor__@8666
    __constructor__(this, p);
    this.qty = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("editor-item-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("editor-item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
    // get_isItem@22798
    if (this.get_isItem()) {
      // alloc_array@333
      // getItem@22799
      alloc_array([missing expr], 1)[0] = this.getItem();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    // get_isItem@22798
    if (!this.get_isItem()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // get_icon@22800
      // set_tile@10266
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_ename@22801
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "qty";
    new dynobj@10325()["id"] = "qty";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.qty = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_count@22802
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }
}

class ui.win.editor.comp.EditorItemView extends ui.comp.Element {
  var element: other;
  var qty: h2d.Flow;
  static var ref: domkit.CompEditorItemView;

  static function __constructor__(element: ui.win.editor.comp.EditorItemView, p: other, _: h2d.Object) {
    this.element = element;
    // __constructor__@8666
    __constructor__(this, p);
    this.qty = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("editor-item-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("editor-item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
    // get_isItem@22798
    if (this.get_isItem()) {
      // alloc_array@333
      // getItem@22799
      alloc_array([missing expr], 1)[0] = this.getItem();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    // get_isItem@22798
    if (!this.get_isItem()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // get_icon@22800
      // set_tile@10266
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_ename@22801
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "qty";
    new dynobj@10325()["id"] = "qty";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.qty = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_count@22802
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }

  function get_isItem(): Bool {
    if (this.element.constructorIndex == 0) {
    }
    return false;
  }

  function getItem(): st.ItemBase {
    if (this.element.constructorIndex == 0) {
      var it = this.element.0;
      return it.it;
    }
    return null;
  }

  function get_icon(): h2d.Tile {
    switch (this.element.constructorIndex) {
      case 0:
        var it = this.element.0;
        // getInfo@6670
        // getTile@13707
        return ui.$BaseUI.current.getTile(it.it.getInfo().icon);
        var name = this.element.0;
        // get@532
        // getTile@13707
        return ui.$BaseUI.current.getTile($Data.itemType.byId.get("Category_Decals").icon);
    }
    return null;
  }

  function get_ename(): <none> {
    switch (this.element.constructorIndex) {
      case 0:
        var it = this.element.0;
        return it.it.<field6>();
        var name = this.element.0;
        return name;
    }
    return null;
  }

  function get_count(): Int {
    switch (this.element.constructorIndex) {
      case 0:
        var it = this.element.0;
        return it.count;
        var name = this.element.0;
        var count = this.element.1;
        return count;
    }
    return 0;
  }

  function checkCusto(_: other) {
    if (displayKind != [unknown enum variant]) {
      // getItem@22799
      if (this.getItem() != null) {
      }
      if (null == "ShipDecorative") {
      }
    }
    // toggleClass@3797
    this.dom.toggleClass("custo", false);
  }
}

static function <none>(_: other): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(item: ui.win.editor.comp.EditorFilteredView, _: other): Bool {
  if (item.nameFilter != null) {
    if (item.nameFilter.text != "") {
      // getItemName@15524
      // toLowerCase@1
      // toLowerCase@1
      // indexOf@5
    }
  }
  if (item.getItemName(reg1).toLowerCase().indexOf(item.nameFilter.text.toLowerCase(), null) == -1) {
  }
  return false;
}

static function <none>(item: other, _: other): Bool {
  // getCategory@15535
  var type = item.1.getCategory(reg1);
  while (type != null) {
    if (type == item.0) {
      return true;
    }
    // get_parent@1599
    type = get_parent(type);
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.EditorFilteredView {
  return new ui.win.editor.comp.EditorFilteredView@2933(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.EditorItemView {
  return new ui.win.editor.comp.EditorItemView@14682(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

