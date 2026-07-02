// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.FluidView extends ui.comp.ItemView {
  var fullText: ui.comp.FmtText;
  static var ref: domkit.CompFluidView;

  static function __constructor__(it: ui.comp.FluidView, count: st.ItemBase, required: Int, parent: other, _: h2d.Object) {
    // __constructor__@15901
    __constructor__(this, it, count, parent);
    this.fullText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fluid-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fluid-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fullText"});
    this.fullText = tmp.obj;
    // set_text@8414
    if (required != null) {
      // set_max@15891
      // set_maxIsRequired@15892
    }
    // get@532
    // __add__@21
    // set_suffix@15896
    // addChildAt@8323
    this.props.addChildAt(this.fullText, 0);
  }
}

