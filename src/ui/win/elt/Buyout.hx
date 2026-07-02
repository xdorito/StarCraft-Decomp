// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$Buyout extends hl.Class {
  var ref: domkit.CompBuyout;

  dynamic function __constructor__(_: ent.Element) {
    this.element = element;
    // getBuyPrices@9725
    this.sellPrices = element.getBuyPrices();
    var src = new st.CustomSource@12358($Texts.market_tradestation, null);
    if (src == null) {
    } else {
      if (src. == null) {
      }
    }
    // getBuyoutContent@9723
    var content = element.getBuyoutContent();
    if (content != null) {
      while (content.length > 0) {
        reg14++;
        if (content.length <= 0) {
          var s = null;
        }
        s = content.array[0];
        if (s.item == null) {
          var it = null;
        }
        // getCache@17608
        it = getCache(s.item);
        // canBuy@9724
        if (element.canBuy(s.item, null)) {
          // store@7144
          new st.Temporary@12344([unknown enum variant], src).store(it, 999);
        }
      }
    }
    // get_game@8357
    // __constructor__@19780
    __constructor__(this, $Texts.market_trade, this.get_game().me.storage, new st.Temporary@12344([unknown enum variant], src));
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
  }
}

class ui.win.elt.$BuyoutItem extends hl.Class {
  var ref: domkit.CompBuyoutItem;

  dynamic function __constructor__(it: other, count: st.ItemBase, showPending: other, parent: other, _: h2d.Object) {
    showPending = if (showPending == null) {
      false;
    } else {
      showPending;
    };
    if (this.getTipContent == null) {
      // closure : getTipContent@19824
      this.getTipContent = this.getTipContent;
    }
    // isSellable@6657
    this.unsellable = !it.isSellable();
    if (price == null) {
      price = it.();
    }
    new dynobj@10325()["unmutable"] = this.unsellable;
    if (showPending) {
    }
    new dynobj@10325()["qtyMode"] = [unknown enum variant];
    if (showPending) {
    }
    new dynobj@10325()["max"] = null;
    // __constructor__@19676
    __constructor__(this, it, count, new dynobj@10325(), parent);
    this.cost = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("buyout-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("buyout-item", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = price;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fixed-size-cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "cost"});
    this.cost = tmp.obj;
    // addChild@3103
    this.addChild(this.cost);
    // getInfo@6670
    if (it.getInfo().props.flags && 1 << 1 != 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("money", false);
  }
}

class ui.win.elt.Buyout extends ui.win.Trade {
  var element: ent.Element;
  var sellPrices: haxe.ds.StringMap;
  var middle: logic.StorageExchange;
  var balanceSection: h2d.Flow;
  var balance: ui.comp.Cost;
  var currentValue: ui.comp.FmtText;
  static var ref: domkit.CompBuyout;

  static function __constructor__(element: ui.win.elt.Buyout, _: ent.Element) {
    this.element = element;
    // getBuyPrices@9725
    this.sellPrices = element.getBuyPrices();
    var src = new st.CustomSource@12358($Texts.market_tradestation, null);
    if (src == null) {
    } else {
      if (src. == null) {
      }
    }
    // getBuyoutContent@9723
    var content = element.getBuyoutContent();
    if (content != null) {
      while (content.length > 0) {
        reg14++;
        if (content.length <= 0) {
          var s = null;
        }
        s = content.array[0];
        if (s.item == null) {
          var it = null;
        }
        // getCache@17608
        it = getCache(s.item);
        // canBuy@9724
        if (element.canBuy(s.item, null)) {
          // store@7144
          new st.Temporary@12344([unknown enum variant], src).store(it, 999);
        }
      }
    }
    // get_game@8357
    // __constructor__@19780
    __constructor__(this, $Texts.market_trade, this.get_game().me.storage, new st.Temporary@12344([unknown enum variant], src));
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
  }

  function getPendingStore(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // getPendings@19786
    while (reg1.getPendings().length > 0) {
      if (reg1.getPendings().length <= 0) {
      }
      0++;
      if (reg1.getPendings().array[0].from == [missing expr].me.storage) {
      }
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getCapTip(): ui.comp.tip.TitleTip {
    // get@532
    var cap = $Data.icon.byId.get("BuyoutCap");
    return new ui.comp.tip.TitleTip@2945([missing expr], cap.text, "", null);
  }

  function init() {
    // init@19782
    this.init();
    this.balanceSection = null;
    this.balance = null;
    this.currentValue = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("buyout", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("buyout", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "balanceSection"});
    this.balanceSection = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist balanceCont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {buy: "false", id: "balance"});
    this.balance = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "BuyoutCap";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "sellAmount"});
    // closure : getCapTip@19799
    tmp.obj.getTipContent = this.getCapTip;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "currentValue"});
    this.currentValue = tmp.obj;
    // addChild@3103
    this.rightWin.addChild(this.currentValue.parent);
    // closure : <none>@19819
    // addItemDecorator@15879
    this.pendingRightComp.addItemDecorator(this.<none>);
    // closure : <none>@19820
    // addItemDecorator@15879
    this.pendingLeftComp.addItemDecorator((view: ui.comp.ItemView) -> {
      // addCost@15888
      view.addCost(null);
    });
    // closure : <none>@19821
    // registerBind@8360
    this.registerBind(this.<none>);
    // addChild@3103
    this.content.addChild(this.balanceSection);
  }

  function createItem(it: st.Storage, count: st.ItemBase, _: Int): ui.win.ModifiableItem {
    if (st == this.right.storage) {
      return new ui.win.elt.BuyoutItem@12370([missing expr], it, count, true, null);
    }
    return new ui.win.elt.BuyoutItem@12370(null, it, count, null, null);
  }

  function onTransfer() {
    var countBuy = 0;
    var countSell = 0;
    // getPendingStore@19798
    var pendings = reg1.getPendingStore();
    while (pendings.length > 0) {
      if (pendings.length <= 0) {
        var c = null;
      }
      c = pendings.array[0];
      0++;
      if (c.count > 0) {
        countSell = countSell + c.count;
      }
      countBuy = countBuy - c.count;
    }
    // getTradePrice@9727
    var price = this.element.getTradePrice(pendings, null);
    if (countBuy > 0) {
    }
    var text = if (countSell == 0) {
      $Texts.market_confirmBuyoutBuy({count: countBuy, price: price.buy});
    } else {
      if (countSell > 0) {
      }
      if (countBuy == 0) {
        $Texts.market_confirmBuyoutSell({count: countSell, price: price.sell});
      } else {
        text = $Texts.market_confirmBuyoutTradeLoseCredits({count1: countSell, count2: countBuy, price: price.buy - price.sell});
        $Texts.market_confirmBuyoutTradeWinCredits({count1: countSell, count2: countBuy, price: price.sell - price.buy});
      };
    };
    // closure capture
    <construct0>().0 = countBuy;
    // closure capture
    <construct0>().1 = countSell;
    // closure capture
    <construct0>().2 = pendings;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@19831
  }
}

class ui.win.elt.BuyoutItem extends ui.win.ModifiableItem {
  var unsellable: Bool;
  var cost: ui.comp.FixedSizeCost;
  static var ref: domkit.CompBuyoutItem;

  dynamic function getTipContent(): h2d.Object {
    var tip = new ui.comp.tip.ItemTip@12389(this.it, null);
    if (this.unsellable) {
      var tmp = tip.dom;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unsellable"});
      // set_text@8414
    }
    return tip;
  }

  static function __constructor__(price: ui.win.elt.BuyoutItem, it: other, count: st.ItemBase, showPending: other, parent: other, _: h2d.Object) {
    showPending = if (showPending == null) {
      false;
    } else {
      showPending;
    };
    if (this.getTipContent == null) {
      // closure : getTipContent@19824
      this.getTipContent = this.getTipContent;
    }
    // isSellable@6657
    this.unsellable = !it.isSellable();
    if (price == null) {
      price = it.();
    }
    new dynobj@10325()["unmutable"] = this.unsellable;
    if (showPending) {
    }
    new dynobj@10325()["qtyMode"] = [unknown enum variant];
    if (showPending) {
    }
    new dynobj@10325()["max"] = null;
    // __constructor__@19676
    __constructor__(this, it, count, new dynobj@10325(), parent);
    this.cost = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("buyout-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("buyout-item", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = price;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fixed-size-cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "cost"});
    this.cost = tmp.obj;
    // addChild@3103
    this.addChild(this.cost);
    // getInfo@6670
    if (it.getInfo().props.flags && 1 << 1 != 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("money", false);
  }
}

static function <none>(view: ui.win.elt.Buyout, _: ui.comp.ItemView) {
  // getKind@6667
  // get@532
  var price = if (view.sellPrices.get(reg1.it.getKind()) != null) {
    view.sellPrices.get(reg1.it.getKind());
  } else {
    reg1.it.();
  };
  // addCost@15888
  reg1.addCost(price);
}

static function <none>(view: ui.comp.ItemView) {
  // addCost@15888
  view.addCost(null);
}

static function <none>(): h2d.Object {
  return null;
}

static function <none>(_: ui.win.elt.Buyout) {
  // getPendingStore@19798
  // getTradePrice@9727
  var price = reg0.element.getTradePrice(reg0.getPendingStore(), null);
  // set_text@10293
  // set_text@10293
  // set_text@10293
  // set_text@10293
  // set_cost@19803
  // get_game@8357
  var can = true;
  can = false;
  // toggleClass@3797
  reg0.balance.dom.toggleClass("bad", !can);
  // get_game@8357
  // getCurrentSoldValue@11341
  var credit = reg0.balance.cost + reg0.get_game().me.progress.getCurrentSoldValue();
  // get_game@8357
  // getMaxSoldValue@11343
  var maxCredit = reg0.get_game().me.progress.getMaxSoldValue();
  // formatCredits@19822
  // set_text@8414
  // closure : <none>@19823
  reg0.buttonTransfer.getTipContent = () -> {
    return null;
  };
  if (can) {
    // closure : getCapTip@19799
    reg0.buttonTransfer.getTipContent = reg0.getCapTip;
  }
  can = false;
  // toggleClass@3797
  reg0.currentValue.parent.dom.toggleClass("bad", false);
  // set_enable@8663
}

static function <none>(r: other, _: Bool) {
  if (reg1) {
    if (r.0 > 0) {
    }
    if (r.1 == 0) {
      // playSfx@13683
    } else {
      if (r.1 > 0) {
      }
      if (r.0 == 0) {
        // playSfx@13683
      } else {
        // playSfx@13683
      }
    }
    // clearExchange@19783
    r.3.clearExchange();
  }
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    return;
  }
  // closure : <none>@19832
  // playerBuyout@9765
  b.3.element.playerBuyout(b.2, (r: other, _: Bool) -> {
    if (reg1) {
      if (r.0 > 0) {
      }
      if (r.1 == 0) {
        // playSfx@13683
      } else {
        if (r.1 > 0) {
        }
        if (r.0 == 0) {
          // playSfx@13683
        } else {
          // playSfx@13683
        }
      }
      // clearExchange@19783
      r.3.clearExchange();
    }
  });
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.BuyoutItem {
  return new ui.win.elt.BuyoutItem@12370(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

