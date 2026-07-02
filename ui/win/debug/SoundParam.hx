// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.SoundParam extends ui.comp.BaseElement {
  static var ref: domkit.CompSoundParam;

  static function __constructor__(name: ui.win.debug.SoundParam, value: <none>, parent: <none>, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-param", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-param", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // applyStyle@3795
    this.dom.applyStyle(ui.$BaseUI.current.style);
  }
}

