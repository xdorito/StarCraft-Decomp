// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$CorpoItem extends hl.Class {
  var ref: domkit.CompCorpoItem;

  dynamic function __constructor__(it: st.Marketplace, count: st.ItemBase, cp: other, parent: other, _: h2d.Object) {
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

class ui.win.elt.$MarketOrderTip extends hl.Class {
  var ref: domkit.CompMarketOrderTip;

  dynamic function __constructor__(order: st.ItemBase, parent: st.MarketOrder, _: h2d.Object) {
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

class ui.win.elt.$CorpoStorage extends hl.Class {
  var ref: domkit.CompCorpoStorage;

  dynamic function __constructor__(_: st.CorpoStorage) {
    this.store = store;
    // get_game@8357
    // __constructor__@19780
    __constructor__(this, $Texts.market_store, this.get_game().me.storage, store);
    // hasOrder@20823
    if (store.hasOrder()) {
      // set_visible@10235
      // check@14
      if (ent.b.$Station.check(store.parentState)) {
      }
      // closure : <none>@21404
      // loadMarketplace@9520
      null.loadMarketplace(null, this.<none>);
    }
  }
}

class ui.win.elt.CorpoStorage extends ui.win.Trade {
  var store: st.CorpoStorage;
  var marketplace: st.Marketplace;
  var capacityInfo: ui.comp.FmtText;
  static var ref: domkit.CompCorpoStorage;

  static function __constructor__(store: ui.win.elt.CorpoStorage, _: st.CorpoStorage) {
    this.store = store;
    // get_game@8357
    // __constructor__@19780
    __constructor__(this, $Texts.market_store, this.get_game().me.storage, store);
    // hasOrder@20823
    if (store.hasOrder()) {
      // set_visible@10235
      // check@14
      if (ent.b.$Station.check(store.parentState)) {
      }
      // closure : <none>@21404
      // loadMarketplace@9520
      null.loadMarketplace(null, this.<none>);
    }
  }

  function init() {
    if (!this.visible) {
      return;
    }
    // init@19782
    this.init();
    this.capacityInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-storage", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "capacity-info";
    new dynobj@10325()["id"] = "capacity-info";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.capacityInfo = tmp.obj;
    if (this.store == null) {
    } else {
      if (this.store. == null) {
        this.store. = this.store;
      }
    }
    // formatStorageCapacity@20778
    // set_text@8414
    // addChild@3103
    this.rightTitle.addChild(this.capacityInfo);
    var superCompare = this.rightComp.compare;
    // closure : <none>@21405
    if (superCompare.<none> == null) {
    } else {
      // closure : <none>@21406
    }
    this.rightComp.compare = superCompare.<none>.<none>;
    // rebuildContent@15488
    this.rightComp.rebuildContent();
  }

  function getCenterTexts(): other {
    return {buy: $Texts.market_store_out, sell: $Texts.market_store_in, title: $Texts.market_store};
  }

  function onTransfer() {
    // getPendings@19786
    // closure : <none>@21407
    // exchange@7166
    this.store.exchange(this.getPendings(), this.<none>);
  }

  function createItem(item: st.Storage, count: st.ItemBase, _: Int): ui.win.ModifiableItem {
    return new ui.win.elt.CorpoItem@13415(this.marketplace, item, count, null, null);
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // check@14
    if (ent.b.$Station.check(this.store.parentState)) {
    }
    // closure : <none>@21408
    // loadMarketplace@9520
    null.loadMarketplace(false, (_: st.Marketplace) -> {
    });
  }
}

static function <none>(_: other): h2d.Object {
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
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.CorpoItem {
  return new ui.win.elt.CorpoItem@13415(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(m: ui.win.elt.CorpoStorage, _: st.Marketplace) {
  m.marketplace = reg1;
  // set_visible@10235
  // rebuild@10243
  m.rebuild();
}

static function <none>(a: Function, b: st.ItemAmount, _: st.ItemAmount): Int {
  // isOfType@387
  var ao = isOfType(b.it, st.$ItemOrder);
  // isOfType@387
  var bo = isOfType(reg2.it, st.$ItemOrder);
  if (ao) {
    if (!bo) {
      return 1;
    }
  }
  if (!ao) {
    if (bo) {
      return -1;
    }
  }
  return a(b, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(b: ui.win.elt.CorpoStorage, _: Bool) {
  if (reg1) {
    // clearExchange@19783
    b.clearExchange();
  }
}

static function <none>(_: st.Marketplace) {}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.MarketOrderTip {
  return new ui.win.elt.MarketOrderTip@13416(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

