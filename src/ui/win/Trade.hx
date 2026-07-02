// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$Trade extends hl.Class {
  var ref: domkit.CompTrade;

  dynamic function __constructor__(left: <none>, right: st.Storage, _: st.Storage) {
    this.pendingLeft = new logic.StorageExchange@12217(new st.Temporary@12344([unknown enum variant], null), null, null);
    this.pendingRight = new logic.StorageExchange@12217(new st.Temporary@12344([unknown enum variant], null), null, null);
    // __constructor__@19600
    __constructor__(this, title, left, right, null, null);
  }
}

class ui.win.Trade extends ui.win.Exchange {
  var pendingLeft: logic.StorageExchange;
  var pendingRight: logic.StorageExchange;
  var tradeCont: h2d.Flow;
  var content: h2d.Flow;
  var pendingRightComp: ui.comp.Storage;
  var pendingLeftComp: ui.comp.Storage;
  static var ref: domkit.CompTrade;

  static function __constructor__(title: ui.win.Trade, left: <none>, right: st.Storage, _: st.Storage) {
    this.pendingLeft = new logic.StorageExchange@12217(new st.Temporary@12344([unknown enum variant], null), null, null);
    this.pendingRight = new logic.StorageExchange@12217(new st.Temporary@12344([unknown enum variant], null), null, null);
    // __constructor__@19600
    __constructor__(this, title, left, right, null, null);
  }

  function getCenterTexts(): other {
    return {buy: $Texts.market_buy, sell: $Texts.market_sell, title: $Texts.market_trade};
  }

  function init() {
    // init@19602
    this.init();
    var texts = this.getCenterTexts();
    this.tradeCont = null;
    this.content = null;
    this.pendingRightComp = null;
    this.pendingLeftComp = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("trade", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("trade", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow middle";
    new dynobj@10325()["id"] = "tradeCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tradeCont = tmp.obj;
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
    new dynobj@10325()["class"] = "gwincontent";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist gscroll"});
    // alloc_array@333
    if (this.pendingRight == null) {
    } else {
      if (this.pendingRight. == null) {
        this.pendingRight. = this.pendingRight;
      }
    }
    alloc_array([missing expr], 1)[0] = this.pendingRight;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("storage", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "pendingRightComp"});
    this.pendingRightComp = tmp.obj;
    // set_small@15479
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist gscroll"});
    // alloc_array@333
    if (this.pendingLeft == null) {
    } else {
      if (this.pendingLeft. == null) {
        this.pendingLeft. = this.pendingLeft;
      }
    }
    alloc_array([missing expr], 1)[0] = this.pendingLeft;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("storage", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "pendingLeftComp"});
    this.pendingLeftComp = tmp.obj;
    // set_small@15479
    this.rightComp.autoRebuild = false;
    this.leftComp.autoRebuild = false;
    // addChildAt@8323
    this.windowContent.addChildAt(this.tradeCont, 1);
  }

  function clearExchange() {
    // clear@19630
    this.pendingLeft.clear();
    // clear@19630
    this.pendingRight.clear();
    // clearExchange@19606
    this.clearExchange();
  }

  function canExchange(count: st.ItemBase, source: Int, _: other): Bool {
    var isLeft = if (source == this.left) {
      true;
    } else {
      false;
    };
    if (isLeft) {
    }
    if (0 > count) {
      if (this.pendingLeft == null) {
      } else {
        if (this.pendingLeft. == null) {
          this.pendingLeft. = this.pendingLeft;
        }
      }
      source = this.pendingLeft;
    } else {
      if (!isLeft) {
        if (0 > count) {
          if (this.pendingRight == null) {
          } else {
            if (this.pendingRight. == null) {
              this.pendingRight. = this.pendingRight;
            }
          }
          source = this.pendingRight;
        }
      }
    }
    if (0 > count) {
    }
    return false;
  }

  function addPending(count: st.ItemBase, source: Int, _: other) {
    // closure : <none>@19794
    var transfer = (item: st.ItemBase, count: Int, from: other, to: other) -> {
      var c = from.consumableCount(item);
      if (count > c) {
        count = c;
      }
      if (count == 0) {
        return;
      }
    };
    var isLeft = if (source == this.left) {
      true;
    } else {
      false;
    };
    if (isLeft) {
      if (count > 0) {
        if (this.left == null) {
        } else {
          if (this.left. == null) {
            this.left. = this.left;
          }
        }
        if (this.pendingLeft == null) {
        } else {
          if (this.pendingLeft. == null) {
            this.pendingLeft. = this.pendingLeft;
          }
        }
        transfer(item, count, this.left, this.pendingLeft);
      } else {
        if (this.pendingLeft == null) {
        } else {
          if (this.pendingLeft. == null) {
            this.pendingLeft. = this.pendingLeft;
          }
        }
        if (this.left == null) {
        } else {
          if (this.left. == null) {
            this.left. = this.left;
          }
        }
        transfer(item, -count, this.pendingLeft, this.left);
      }
    } else {
      if (count > 0) {
        if (this.right == null) {
        } else {
          if (this.right. == null) {
            this.right. = this.right;
          }
        }
        if (this.pendingRight == null) {
        } else {
          if (this.pendingRight. == null) {
            this.pendingRight. = this.pendingRight;
          }
        }
        transfer(item, count, this.right, this.pendingRight);
      } else {
        if (this.pendingRight == null) {
        } else {
          if (this.pendingRight. == null) {
            this.pendingRight. = this.pendingRight;
          }
        }
        if (this.right == null) {
        } else {
          if (this.right. == null) {
            this.right. = this.right;
          }
        }
        transfer(item, -count, this.pendingRight, this.right);
      }
    }
  }

  function getPendings(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var pendings = <none>(alloc_array([missing expr], 0));
    var it = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (it.hasNext()) {
      it = it.next();
      // push@64
    }
    it = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (it.hasNext()) {
      it = it.next();
      // push@64
    }
    return pendings;
  }
}

static function <none>(item: st.ItemBase, count: Int, from: other, to: other) {
  var c = from.consumableCount(item);
  if (count > c) {
    count = c;
  }
  if (count == 0) {
    return;
  }
}

