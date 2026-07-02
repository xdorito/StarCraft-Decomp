// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.GalaxyInspector extends ui.comp.Element {
  static var ref: domkit.CompGalaxyInspector;

  static function __constructor__(body: ui.win.menu.galaxy.GalaxyInspector, galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-inspector", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = body;
    alloc_array([missing expr], 2)[1] = galaxyMap.currentMode;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("galaxy-body-detail", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
  }
}

