// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.SectorHud extends ui.comp.Element {
  var sectorName: ui.comp.FmtText;
  static var ref: domkit.CompSectorHud;

  static function __constructor__(sector: ui.win.menu.galaxy.SectorHud, disc: st.Sector, parent: Bool, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.sectorName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sector-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sector-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sector-name"});
    this.sectorName = tmp.obj;
    if (disc) {
      // getName@11646
    }
    // set_text@8414
  }
}

