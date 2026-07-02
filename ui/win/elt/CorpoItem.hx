// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.CorpoItem extends ui.win.ModifiableItem {
  var market: st.Marketplace;
  var sellOrderLabel: ui.comp.FmtText;
  static var ref: domkit.CompCorpoItem;

  static function __constructor__(market: ui.win.elt.CorpoItem, it: st.Marketplace, count: st.ItemBase, cp: other, parent: other, _: h2d.Object) {
    this.market = market;
    // __constructor__@19676
    __constructor__(this, it, count, cp, parent);
    this.sellOrderLabel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sell-order-label";
    new dynobj@10325()["id"] = "sell-order-label";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sellOrderLabel = tmp.obj;
    // set_text@8414
    // check@14
    var ito = if (st.$ItemOrder.check(it)) {
      it;
    } else {
      null;
    };
    if (ito != null) {
      // set_enable@19649
      // addChildAt@8323
      this.props.addChildAt(this.sellOrderLabel, 0);
      var itemTip = this.getTipContent;
      // closure capture
      <construct0>().0 = market;
      // closure capture
      <construct0>().1 = ito;
      // closure capture
      <construct0>().2 = itemTip;
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@21107
      var getTipContent = (_: other) -> {
        if (reg0.0 == null) {
          return reg0.2();
        }
        if (!reg0.3.showTip) {
          return null;
        }
        if (!reg0.3.known) {
          return null;
        }
        if (reg0.0 != null) {
        }
        return new ui.win.elt.MarketOrderTip@13416(reg0.1, null, null);
      };
      this.getTipContent = getTipContent;
    } else {
      if (this.sellOrderLabel != null) {
        if (this.sellOrderLabel.parent != null) {
          this.sellOrderLabel.parent.visible(this.sellOrderLabel);
        }
      }
    }
  }
}

