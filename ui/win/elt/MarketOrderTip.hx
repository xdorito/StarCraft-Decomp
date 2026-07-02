// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.MarketOrderTip extends ui.comp.tip.ItemTip {
  var order: st.MarketOrder;
  var soldFlow: h2d.Flow;
  static var ref: domkit.CompMarketOrderTip;

  static function __constructor__(it: ui.win.elt.MarketOrderTip, order: st.ItemBase, parent: st.MarketOrder, _: h2d.Object) {
    this.order = order;
    // __constructor__@19836
    __constructor__(this, it, parent);
    this.soldFlow = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("market-order-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("market-order-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "soldFlow"});
    this.soldFlow = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "seller"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = order.player;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // formatTime@20759
    // set_text@8414
    this.soldFlow.parent.y(this.soldFlow, 0);
  }
}

