// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.Toast extends ui.comp.Element {
  var iconContainer: ui.comp.Element;
  var icon: h2d.Bitmap;
  var textContainer: ui.comp.Element;
  var tf: ui.comp.FmtText;
  var listPoi: ui.comp.Element;
  var poiIcons: hl.types.ArrayObj;
  var nightContainer: ui.comp.Element;
  var qtyContainer: ui.comp.Element;
  var highlightIconContainer: ui.comp.Element;
  var highlightIcon: h2d.Bitmap;
  static var ref: domkit.CompToast;

  static function __constructor__(text: ui.win.menu.galaxy.Toast, textColor: <none>, icon: other, highlightIcon: h2d.Tile, poiIcons: h2d.Tile, qty: hl.types.ArrayObj, max: other, nightOnly: other, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.iconContainer = null;
    this.icon = null;
    this.textContainer = null;
    this.tf = null;
    this.listPoi = null;
    // alloc_array@333
    // <none>@334
    this.poiIcons = <none>(alloc_array([missing expr], 0));
    this.nightContainer = null;
    this.qtyContainer = null;
    this.highlightIconContainer = null;
    this.highlightIcon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("toast", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("toast", null);
    }
    if (icon != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-container"});
      this.iconContainer = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
      this.icon = tmp.obj;
      // set_tile@10266
    }
    if (text != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text-container"});
      this.textContainer = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf"});
      this.tf = tmp.obj;
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "list-poi"});
    this.listPoi = tmp.obj;
    if (poiIcons != null) {
      while (poiIcons.length > 0) {
        if (poiIcons.length <= 0) {
          var p = null;
        }
        p = poiIcons.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = p;
        // <none>@334
        // alloc@626
        new dynobj@10325()["class"] = "poiIcon";
        new dynobj@10325()["id"] = "poiIcons";
        // createNew@3842
        tmp = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
        // push@64
      }
    }
    if (nightOnly != null) {
      if (nightOnly == true) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "night-container"});
        this.nightContainer = tmp.obj;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Night";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    if (qty != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "qty-container"});
      this.qtyContainer = tmp.obj;
      if (max == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (qty != null) {
          // math_ceil@621
        }
        // ftos@618
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
      if (max != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (qty == null) {
        } else {
          // string@388
        }
        // __add__@21
        // __add__@21
        if (max == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
    }
    if (highlightIcon != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "highlight-icon-container"});
      this.highlightIconContainer = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "highlight-icon"});
      this.highlightIcon = tmp.obj;
      // set_tile@10266
    }
    if (textColor != null) {
      this.tf.color.x = -16777216 || textColor >> 16 && 255 / 255;
      this.tf.color.y = -16777216 || textColor >> 8 && 255 / 255;
      this.tf.color.z = -16777216 || textColor && 255 / 255;
      this.tf.color.w = -16777216 || textColor >> 24 / 255;
    }
  }
}

