// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.PlayerInventoryItemView extends ui.comp.Element {
  var previewContent: h2d.Flow;
  var itemName: ui.comp.FmtText;
  var tfDesc: ui.comp.FmtText;
  var itemInfoCont: h2d.Flow;
  var itemInfo: ui.comp.ItemInfo;
  var buttons: h2d.Flow;
  var btLocate: ui.comp.Button;
  static var ref: domkit.CompPlayerInventoryItemView;

  static function __constructor__(item: ui.win.menu.PlayerInventoryItemView, parent: st.ItemBase, _: h2d.Object) {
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

