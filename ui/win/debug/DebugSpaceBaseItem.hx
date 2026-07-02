// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.DebugSpaceBaseItem extends ui.comp.Element {
  var spaceBase: ent.SpaceBase;
  static var ref: domkit.CompDebugSpaceBaseItem;

  static function __constructor__(spaceBase: ui.win.debug.DebugSpaceBaseItem, parent: ent.SpaceBase, _: h2d.Object) {
    this.spaceBase = spaceBase;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-space-base-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-space-base-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@17154
    // set_text@8414
  }
}

