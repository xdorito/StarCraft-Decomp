// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Layout extends ui.comp.BaseElement {
  var windows: h2d.Flow;
  var topWindows: h2d.Flow;
  var leftPanels: h2d.Flow;
  var rightPanels: h2d.Flow;
  var overlay: h2d.Flow;
  static var ref: domkit.CompLayout;

  static function __constructor__(parent: ui.comp.Layout, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.windows = null;
    this.topWindows = null;
    this.leftPanels = null;
    this.rightPanels = null;
    this.overlay = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("layout", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("layout", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "windows"});
    this.windows = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "topWindows"});
    this.topWindows = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "leftPanels"});
    this.leftPanels = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "rightPanels"});
    this.rightPanels = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "overlay"});
    this.overlay = tmp.obj;
  }
}

