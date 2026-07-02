// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$Marketplace extends hl.Class {
  var ref: domkit.CompMarketplace;

  dynamic function __constructor__(_: ent.Element) {
    this.mode = [unknown enum variant];
    this.element = element;
    this.taxPercent = $Const.MarketBuyTaxPercent;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.elt.Marketplace extends ui.Window {
  var mode: other;
  var element: ent.Element;
  var item: st.ItemBase;
  var stock: hl.types.ArrayObj;
  var taxPercent: Float;
  var market: st.Marketplace;
  var buyQty: ui.comp.Number;
  var buyTotPrice: ui.comp.Cost;
  var buyUnitPrice: ui.comp.FmtText;
  var sellQty: ui.comp.Number;
  var sellUnitPrice: ui.comp.Number;
  var avg: ui.comp.FmtText;
  var tax: ui.comp.FmtText;
  var noFeeMoney: h2d.Flow;
  var noStorage: h2d.Flow;
  var priceTooLow: h2d.Flow;
  var confirm: ui.comp.Button;
  static var ref: domkit.CompMarketplace;

  static function __constructor__(element: ui.win.elt.Marketplace, _: ent.Element) {
    this.mode = [unknown enum variant];
    this.element = element;
    this.taxPercent = $Const.MarketBuyTaxPercent;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // getStation@9729
    var station = this.element.getStation();
    if (this.market == null) {
      // set_visible@10235
      // closure : <none>@24609
      // loadMarketplace@9520
      station.loadMarketplace(null, this.<none>);
      return;
    }
    // init@10236
    this.init();
    // get_game@8357
    var storage = if (this.get_game().me.nameRef.corpo != null) {
      // getStorage@6714
      this.get_game().me.nameRef.corpo.getStorage(station);
    } else {
      null;
    };
    var orders = if (this.mode == [unknown enum variant]) {
      // getMyOrders@24599
      this.getMyOrders();
    } else {
      if (this.item == null) {
        // getCurrentOrders@24598
        this.getCurrentOrders();
      } else {
        // alloc_array@333
        // <none>@334
        // getOrders@9534
        // slice@67
        while (this.market.getOrders(this.item).slice(0, 50).length > 0) {
          if (this.market.getOrders(this.item).slice(0, 50).length <= 0) {
            var o = null;
          }
          o = this.market.getOrders(this.item).slice(0, 50).array[0];
          0++;
          // push@64
        }
        <none>(alloc_array([missing expr], 0));
      };
    };
    var minPrice = if (this.item == null) {
      0;
    } else {
      // getMinPrice@9540
      this.market.getMinPrice(this.item);
    };
    this.buyQty = null;
    this.buyTotPrice = null;
    this.buyUnitPrice = null;
    this.sellQty = null;
    this.sellUnitPrice = null;
    this.avg = null;
    this.tax = null;
    this.noFeeMoney = null;
    this.noStorage = null;
    this.priceTooLow = null;
    this.confirm = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("marketplace", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("marketplace", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@5656
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "offer"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tabs"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "MarketBuy";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    if (this.mode == [unknown enum variant]) {
    }
    // set_selected@10289
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24610
    tmp.obj.onClick = (_: other) -> {
      // setMode@24602
      reg0.1.setMode(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "MarketSell";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    if (this.mode == [unknown enum variant]) {
    }
    // set_selected@10289
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24611
    tmp.obj.onClick = (_: other) -> {
      // setMode@24602
      reg0.1.setMode(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "MarketOrders";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    if (this.mode == [unknown enum variant]) {
    }
    // set_selected@10289
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24612
    tmp.obj.onClick = (_: other) -> {
      // setMode@24602
      reg0.1.setMode(reg0.0);
    };
    if (this.mode != [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "config"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "select big"});
      // closure : selectItem@24606
      tmp.obj.onClick = this.selectItem;
      if (this.item == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
      if (this.item != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = this.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
      if (this.item != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Close";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "remove"});
        // closure capture
        <construct0>().0 = null;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24613
        tmp.obj.onClick = (_: other) -> {
          // setItem@24600
          reg0.1.setItem(reg0.0);
        };
      }
      if (this.mode == [unknown enum variant]) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt buy"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        new dynobj@10325()["class"] = "qty";
        new dynobj@10325()["id"] = "buyQty";
        // createNew@3842
        tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
        this.buyQty = tmp.obj;
        // closure : updatePrice@24607
        tmp.obj.onChange = this.updatePrice;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "totPrice"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = 0;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "buyTotPrice"});
        this.buyTotPrice = tmp.obj;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unitPrice"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "buyUnitPrice"});
        this.buyUnitPrice = tmp.obj;
      }
      if (this.mode == [unknown enum variant]) {
        if (storage != null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt sell"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
          // alloc_array@333
          // <none>@334
          // alloc@626
          new dynobj@10325()["class"] = "qty";
          new dynobj@10325()["id"] = "sellQty";
          // createNew@3842
          tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
          this.sellQty = tmp.obj;
          // closure : updatePrice@24607
          tmp.obj.onChange = this.updatePrice;
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "price"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
          // alloc_array@333
          // <none>@334
          // alloc@626
          new dynobj@10325()["class"] = "unitPrice";
          new dynobj@10325()["id"] = "sellUnitPrice";
          // createNew@3842
          tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
          this.sellUnitPrice = tmp.obj;
          tmp.obj.digits = 2;
          // closure : updatePrice@24607
          tmp.obj.onChange = this.updatePrice;
          // alloc_array@333
          if ("Credits" == null) {
          } else {
            // getCache@17608
          }
          alloc_array([missing expr], 1)[0] = getCache("Credits");
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "avg"});
          // set_tipText@8648
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "avg"});
          this.avg = tmp.obj;
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tax"});
          // set_tipText@8648
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tax"});
          this.tax = tmp.obj;
        }
      }
      if (this.mode == [unknown enum variant]) {
        if (storage == null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt cantsell"});
          // get_game@8357
          if (this.get_game().me.nameRef.corpo == null) {
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
            // set_text@8414
          }
          // get_game@8357
          if (this.get_game().me.nameRef.corpo != null) {
            if (storage == null) {
              // alloc_array@333
              // <none>@334
              // alloc@626
              // createNew@3842
              tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
              // alloc_array@333
              // <none>@334
              // alloc@626
              // createNew@3842
              tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
              // set_text@8414
            }
          }
        }
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "noFeeMoney error";
      new dynobj@10325()["id"] = "noFeeMoney";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.noFeeMoney = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "noStorage error";
      new dynobj@10325()["id"] = "noStorage";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.noStorage = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "priceTooLow error";
      new dynobj@10325()["id"] = "priceTooLow";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.priceTooLow = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      if (this.mode == [unknown enum variant]) {
      }
      alloc_array([missing expr], 1)[0] = "MarketConfirmSell";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "confirm"});
      this.confirm = tmp.obj;
      // closure : getConfirmText@24604
      tmp.obj.confirmTextFun = this.getConfirmText;
      // closure : onConfirm@24605
      tmp.obj.onClick = this.onConfirm;
    }
    if (orders != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "offered"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll items"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (orders.length == 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "no_order"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
      while (orders.length > 0) {
        if (orders.length <= 0) {
          o = null;
        }
        o = orders.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (o.o.corpo == null) {
        }
        // appendClasses@3805
        tmp.appendClasses(null, {global: false, it: true});
        // closure capture
        <construct0>().0 = o.item;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24614
        tmp.obj.onClick = (_: other) -> {
          // setItem@24600
          reg0.1.setItem(reg0.0);
        };
        if (o.o.corpo != null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "corp"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // getName@6712
          // set_text@8414
        }
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = o.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "price"});
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
        // set_text@8414
        if (this.mode == [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "delete"});
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "MarketDeleteOrder";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = o.o;
          // closure capture
          <construct0>().1 = o.item;
          // closure capture
          <construct0>().2 = this;
          // closure : <none>@24615
          tmp.obj.onClick = (_: other) -> {
            // deleteOrder@24603
            reg0.2.deleteOrder(reg0.0, reg0.1);
          };
        }
      }
    }
    // set_enableModal@10234
    // set_enableClose@10232
    // enumConstructor@16378
    // setClassKind@3806
    this.dom.setClassKind("mode", enumConstructor(this.mode));
    if (this.item != null) {
      // getIndex@9537
      var p = if (this.market.getIndex(this.item, null) != null) {
        // getPrice@24618
        this.market.getIndex(this.item, null).getPrice();
      } else {
        null;
      };
      if (this.sellUnitPrice != null) {
        if (p != null) {
        }
        if (p == 0) {
        }
        // set_valueFloat@19657
      }
    }
    // updatePrice@24607
    this.updatePrice();
  }

  function getCurrentOrders(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var orders = <none>(alloc_array([missing expr], 0));
    // getAllOrders@9535
    while (this.market.getAllOrders().length > 0) {
      if (this.market.getAllOrders().length <= 0) {
        var o = null;
      }
      o = this.market.getAllOrders().array[0];
      0++;
      var tot = 0;
      while (o.orders.length > 0) {
        if (o.orders.length <= 0) {
          o = null;
        }
        o = o.orders.array[0];
        0++;
        tot = tot + o.qty;
      }
      if (tot > 0) {
        if (o.orders.length <= 0) {
        }
        // getPrice@24618
      }
    }
    // closure : <none>@24629
    if ((o1: other, o2: other) -> {
      return o1.o.uid - o2.o.uid;
    } == null) {
    } else {
      // closure : <none>@24630
    }
    return orders;
  }

  function getMyOrders(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var orders = <none>(alloc_array([missing expr], 0));
    // getAllOrders@9535
    while (this.market.getAllOrders().length > 0) {
      if (this.market.getAllOrders().length <= 0) {
        var o = null;
      }
      o = this.market.getAllOrders().array[0];
      0++;
      while (o.orders.length > 0) {
        if (o.orders.length <= 0) {
          var oo = null;
        }
        oo = o.orders.array[0];
        0++;
        // get_game@8357
        if (oo.player == this.get_game().me) {
          // push@64
        }
      }
    }
    return orders;
  }

  function setItem(_: st.ItemBase) {
    this.item = it;
    // rebuild@10243
    this.rebuild();
    if (this.mode == [unknown enum variant]) {
      if (this.sellQty != null) {
        if (this.item == null) {
        } else {
          // get_game@8357
          // consumableCount@7141
        }
        // set_value@19660
      }
    }
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // getStation@9729
    // closure : <none>@24631
    // loadMarketplace@9520
    this.element.getStation().loadMarketplace(false, (_: st.Marketplace) -> {
    });
  }

  function setMode(_: other) {
    this.mode = m;
    // rebuild@10243
    this.rebuild();
  }

  function deleteOrder(item: other, _: st.ItemBase) {
    // closure : <none>@24632
    // deleteOrder@9559
    this.market.deleteOrder(o.uid, item, this.<none>);
  }

  function getConfirmText(): <none> {
    // get@532
    var text = $Data.icon.byId.get(this.confirm.icon).props.confirmText;
    // split@7
    // getKind@6667
    if (this.item.getKind() == null) {
    }
    // __add__@21
    // join@61
    text = text.split("::item::").join("" + this.item.getKind());
    // split@7
    // join@61
    text = text.split("::name::").join(this.item.<field6>());
    // split@7
    if (this.mode == [unknown enum variant]) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // join@61
    text = text.split("::count::").join("" + this.sellQty.value);
    // split@7
    if (this.mode == [unknown enum variant]) {
    } else {
      // get_valueFloat@19656
    }
    // ftos@618
    // __alloc__@16
    // __add__@21
    // join@61
    text = text.split("::price::").join("" + __alloc__(ftos(this.sellUnitPrice.get_valueFloat(), this.sellQty.value), this.sellQty.value));
    return text;
  }

  function onConfirm() {
    switch (this.mode.constructorIndex) {
      case 0:
        // math_round@16697
        // closure : <none>@24633
        // orderBuy@9560
        orderBuy(this.market, this.item, this.buyQty.value, math_round(this.buyTotPrice.cost * 100), this.<none>);
      case 1:
        // closure : <none>@24634
        // orderSell@9561
        orderSell(this.market, this.item, this.sellQty.value, this.sellUnitPrice.value, this.<none>);
      case 2:
    }
  }

  function selectItem() {
    if (this.mode == [unknown enum variant]) {
      var st = new st.Temporary@12344([unknown enum variant], null);
      // getCurrentOrders@24598
      while (this.getCurrentOrders().length > 0) {
        if (this.getCurrentOrders().length <= 0) {
          var o = null;
        }
        o = this.getCurrentOrders().array[0];
        0++;
        // store@7144
        st.store(o.item, o.o.qty);
      }
    } else {
      // get_game@8357
      st = this.get_game().me.storage;
    }
    // closure : setItem@24600
    if (this.mode == [unknown enum variant]) {
    }
    new dynobj@10325()["title"] = $Texts.market_select_sell_title;
    // closure : <none>@24635
    new dynobj@10325()["filter"] = (it: st.ItemBase) -> {
      // hasTypeFlag@6658
      return it.hasTypeFlag(13, null);
    };
    if (st == null) {
    } else {
      if (st. == null) {
      }
    }
    new dynobj@10325()["access"] = st;
  }

  function updatePrice() {
    var ok = true;
    if (this.priceTooLow != null) {
    }
    if (this.noFeeMoney != null) {
    }
    if (this.noStorage != null) {
    }
    switch (this.mode.constructorIndex) {
      case 0:
        ok = if (this.item == null) {
          // set_maxValue@19670
          // set_cost@19803
          // fromCharCode@15
          // set_text@8414
          false;
        } else {
          var count = this.buyQty.value;
          // getBuyPriceCents@9536
          var price = this.market.getBuyPriceCents(this.item, count) / 100;
          var tot = 0;
          // getOrders@9534
          while (this.market.getOrders(this.item).length > 0) {
            if (this.market.getOrders(this.item).length <= 0) {
              var o = null;
            }
            o = this.market.getOrders(this.item).array[0];
            0++;
            tot = tot + o.qty;
          }
          // set_maxValue@19670
          // set_cost@19803
          if (count == 0) {
          } else {
            // getBuyPriceCents@9536
          }
          // set_text@8414
          if (count != 0) {
          }
          if (price == 0) {
            ok = false;
          }
          // get_game@8357
          false;
        };
      case 1:
        // get_game@8357
        var storage = if (this.get_game().me.nameRef.corpo != null) {
          // getStation@9729
          // getStorage@6714
          this.get_game().me.nameRef.corpo.getStorage(this.element.getStation());
        } else {
          null;
        };
        if (storage == null) {
          ok = false;
        } else {
          if (this.sellQty.value != 0) {
            if (this.item != null) {
            }
          }
          if (this.sellUnitPrice.value == 0) {
            ok = false;
          }
          if (ok) {
            // get_valueFloat@19656
            // getMinPrice@9540
            ok = false;
          }
          var tax = if (this.item == null) {
            0;
          } else {
            // get_valueFloat@19656
            // calcSellTax@9532
            this.market.calcSellTax(this.item, this.sellQty.value, this.sellUnitPrice.get_valueFloat());
          };
          // set_text@8414
          if (this.item == null) {
          } else {
            // getIndex@9537
            if (this.market.getIndex(this.item, null) != null) {
              // getPrice@24618
            }
            if (null != null) {
            }
          }
          // set_text@8414
          if (this.item == null) {
          } else {
            // get_game@8357
            // consumableCount@7141
          }
          // set_maxValue@19670
          // get_game@8357
          ok = false;
          if (this.item != null) {
            // get_storage@6660
            // storableCount@7140
          }
          var noSt = if (this.sellQty.value > storage.storableCount(this.item)) {
            true;
          } else {
            false;
          };
          if (noSt) {
            ok = false;
          }
        }
      case 2:
    }
    if (this.confirm != null) {
      if (this.item != null) {
      }
      if (ok) {
      }
      // set_enable@8663
    }
  }
}

static function <none>(m: ui.win.elt.Marketplace, _: st.Marketplace) {
  m.market = reg1;
  // set_visible@10235
  // rebuild@10243
  m.rebuild();
}

static function <none>(_: other) {
  // setMode@24602
  reg0.1.setMode(reg0.0);
}

static function <none>(_: other) {
  // setMode@24602
  reg0.1.setMode(reg0.0);
}

static function <none>(_: other) {
  // setMode@24602
  reg0.1.setMode(reg0.0);
}

static function <none>(_: other) {
  // setItem@24600
  reg0.1.setItem(reg0.0);
}

static function <none>(_: other) {
  // setItem@24600
  reg0.1.setItem(reg0.0);
}

static function <none>(_: other) {
  // deleteOrder@24603
  reg0.2.deleteOrder(reg0.0, reg0.1);
}

static function <none>(o1: other, o2: other): Int {
  return o1.o.uid - o2.o.uid;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: st.Marketplace) {}

static function <none>(b: ui.win.elt.Marketplace, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

static function <none>(b: ui.win.elt.Marketplace, _: Bool) {
  if (reg1) {
  }
  // get_game@8357
  // message@13689
  var prev = b.buyQty.value;
  // rebuild@10243
  b.rebuild();
  if (!reg1) {
    if (b.buyQty != null) {
      // set_value@19660
    }
  }
}

static function <none>(b: ui.win.elt.Marketplace, _: Bool) {
  if (reg1) {
  }
  // get_game@8357
  // message@13689
  // rebuild@10243
  b.rebuild();
}

static function <none>(it: st.ItemBase): Bool {
  // hasTypeFlag@6658
  return it.hasTypeFlag(13, null);
}

