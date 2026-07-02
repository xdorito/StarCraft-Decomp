// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$Generic extends hl.Class {
  var ref: domkit.CompGeneric;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.Generic extends ui.Window {
  static var ref: domkit.CompGeneric;

  static function __constructor__(_: ui.win.Generic) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {count: 166, kind: "IronOre"};
    alloc_array([missing expr], 4)[1] = {count: 55, kind: "CopperOre"};
    alloc_array([missing expr], 4)[2] = {count: null, kind: "IronIngot"};
    alloc_array([missing expr], 4)[3] = {count: null, kind: "HullMK1_001"};
    // <none>@334
    var items = <none>(alloc_array([missing expr], 4));
    // closure : <none>@24232
    var toItem = (i: <none>) -> {
      if (i == null) {
      } else {
        // getCache@17608
      }
      return getCache(i);
    };
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("generic", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("generic", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist gscroll"});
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = toItem("IronOre");
    alloc_array([missing expr], 2)[1] = 0;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "PowerUsage";
    alloc_array([missing expr], 2)[1] = 100;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "MaxSpeed";
    alloc_array([missing expr], 2)[1] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "spacing"});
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
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_value@8689
    // set_preview@8690
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sm"});
    // set_value@8689
    // set_preview@8690
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@12331
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_minValue@19671
    // set_maxValue@19670
    // set_value@19660
    // set_padZeros@19659
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup actions"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Ok";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Close";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    var __attrib = false;
    // initStyle@3802
    tmp.initStyle("enable", __attrib);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Close";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "ic"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Selected";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // set_selected@10289
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "NotSelected";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // set_selected@10289
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow subwin"});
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tabs"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Ok";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // set_selected@10289
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Cancel";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "big"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = toItem("IronOre");
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll items"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Item Category";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("dropdown", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // alloc_array@333
      if (i.kind == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(i.kind);
      alloc_array([missing expr], 2)[1] = i.count;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Item Category";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("dropdown", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "collapsed"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (items.length > 0) {
      if (items.length <= 0) {
        i = null;
      }
      i = items.array[0];
      0++;
      // alloc_array@333
      if (i.kind == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(i.kind);
      alloc_array([missing expr], 2)[1] = i.count;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Item Category";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("dropdown", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (items.length > 0) {
      if (items.length <= 0) {
        i = null;
      }
      i = items.array[0];
      0++;
      // alloc_array@333
      if (i.kind == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(i.kind);
      alloc_array([missing expr], 2)[1] = i.count;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
  }
}

static function <none>(i: <none>): st.ItemBase {
  if (i == null) {
  } else {
    // getCache@17608
  }
  return getCache(i);
}

