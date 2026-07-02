// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$CargoLossWindow extends hl.Class {
  var ref: domkit.CompCargoLossWindow;

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.items = items;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    var item = new haxe.iterators.ArrayIterator@8845(items);
    while (item.hasNext()) {
      item = item.next();
      var itemView = new ui.comp.ItemView@4323(item.it, null, this.itemContainer);
      // addDelta@15887
      itemView.addDelta(-item.count);
    }
  }
}

class ui.win.CargoLossWindow extends ui.Window {
  var items: hl.types.ArrayObj;
  var itemContainer: h2d.Flow;
  static var ref: domkit.CompCargoLossWindow;

  static function __constructor__(items: ui.win.CargoLossWindow, _: hl.types.ArrayObj) {
    this.items = items;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    var item = new haxe.iterators.ArrayIterator@8845(items);
    while (item.hasNext()) {
      item = item.next();
      var itemView = new ui.comp.ItemView@4323(item.it, null, this.itemContainer);
      // addDelta@15887
      itemView.addDelta(-item.count);
    }
  }

  function init() {
    // init@10236
    this.init();
    this.itemContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("cargo-loss-window", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("cargo-loss-window", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "item-list gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gbiglist";
    new dynobj@10325()["id"] = "itemContainer";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemContainer = tmp.obj;
  }
}

