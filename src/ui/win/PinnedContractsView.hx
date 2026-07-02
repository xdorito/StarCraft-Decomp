// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.PinnedContractsView extends ui.Window {
  var currentPinned: hl.types.ArrayBytes_hl_I64;
  static var ref: domkit.CompPinnedContractsView;

  static function __constructor__(_: ui.win.PinnedContractsView) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pinned-contracts-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pinned-contracts-view", null);
    }
    // refreshView@13751
    this.refreshView();
  }

  function getCurrentPinnedIds(): hl.types.ArrayBytes_hl_I64 {
    // get_game@8357
    if (this.get_game().me.pinnedCorpoContracts == null) {
    }
    // copy@146
    return this.get_game().me.pinnedCorpoContracts.array.copy();
  }

  function needRefresh(): Bool {
    // getCurrentPinnedIds@13749
    var next = reg1.getCurrentPinnedIds();
    while (next.length > 0) {
      if (next.length <= 0) {
        var id = 0;
      }
      id = next.bytes[0 << 3];
      0++;
      // get_game@8357
      if (reg1.get_game().me.nameRef.corpo != null) {
        var contract = null;
        if (reg1.get_game().me.nameRef.corpo.activeContracts == null) {
        }
        while (reg1.get_game().me.nameRef.corpo.activeContracts.array.length > 0) {
          reg6++;
          if (reg1.get_game().me.nameRef.corpo.activeContracts.array.length <= 0) {
          }
          if (reg1.get_game().me.nameRef.corpo.activeContracts.array.array[0].uid == id) {
            contract = reg1.get_game().me.nameRef.corpo.activeContracts.array.array[0];
            break;
          }
        }
      }
      contract = null;
      if (contract == null) {
        // get_game@8357
        reg1.get_game().me.__host = null;
        // get_game@8357
        // remove@143
        if (this.get_game().me.pinnedCorpoContracts.array.remove(id)) {
          if (this.get_game().me.pinnedCorpoContracts.obj != null) {
          }
        }
        reg1.get_game().me.__host = reg1.get_game().me.__host;
        // get_game@8357
        // pinContract@7092
        reg1.get_game().me.pinContract(id, false, null);
      }
    }
    if (next.length != this.currentPinned.length) {
      return true;
    }
    while (next.length > 0) {
      if (next.length <= 0) {
        id = 0;
      }
      id = next.bytes[0 << 3];
      var i = 0;
      i++;
      if (this.currentPinned.length <= i) {
      }
      if (id != this.currentPinned.bytes[i << 3]) {
        return true;
      }
    }
    return false;
  }

  function refreshView() {
    // removeChildren@8328
    this.removeChildren();
    // getCurrentPinnedIds@13749
    this.currentPinned = this.getCurrentPinnedIds();
    if (this.currentPinned.length != 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("visible", false);
    while (this.currentPinned.length > 0) {
      if (this.currentPinned.length <= 0) {
        var id = 0;
      }
      id = this.currentPinned.bytes[0 << 3];
      0++;
      // get_game@8357
      if (this.get_game().me.nameRef.corpo != null) {
        var contract = null;
        if (this.get_game().me.nameRef.corpo.activeContracts == null) {
        }
        while (this.get_game().me.nameRef.corpo.activeContracts.array.length > 0) {
          reg9++;
          if (this.get_game().me.nameRef.corpo.activeContracts.array.length <= 0) {
          }
          if (this.get_game().me.nameRef.corpo.activeContracts.array.array[0].uid == id) {
            contract = this.get_game().me.nameRef.corpo.activeContracts.array.array[0];
            break;
          }
        }
      }
      contract = null;
      if (contract != null) {
      }
      // get_game@8357
      // pinContract@7092
      this.get_game().me.pinContract(id, false, null);
    }
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // needRefresh@13750
    if (this.needRefresh()) {
      // refreshView@13751
      this.refreshView();
    }
  }
}

class ui.win.$PinnedContractsView extends hl.Class {
  var ref: domkit.CompPinnedContractsView;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.$PinnedContract extends hl.Class {
  var ref: domkit.CompPinnedContract;

  dynamic function __constructor__(parent: st.CorpoContractStatus, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(reg3, parent);
    this.contractStatus = status;
    this.title = null;
    this.pinsContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pinned-contract", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pinned-contract", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pins-container";
    new dynobj@10325()["id"] = "pins-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pinsContainer = tmp.obj;
    // closure : <none>@25809
    this.title.onRightClick = reg3.<none>;
    // getItems@20719
    var items = this.contractStatus.contract.getItems();
    while (items.length > 0) {
      reg30++;
      if (items.length <= 0) {
        var it = null;
      }
      it = items.array[0];
      // getItemRemaining@25806
      var rem = reg3.getItemRemaining(it);
      if (rem == 0) {
        continue;
      }
      var kind = it.item;
      if (kind == null) {
        var item = null;
      }
      // getCache@17608
      item = getCache(kind);
      // getItemAmount@25807
      var itemView = new ui.comp.ItemView@4323(item, reg3.getItemAmount(kind), this.pinsContainer);
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = it;
      // closure capture
      <construct0>().2 = kind;
      // closure capture
      <construct0>().3 = itemView;
      // closure : <none>@25810
      // registerBind@8360
      itemView.registerBind((_: other) -> {
        // getItemAmount@25807
        // set_count@15889
        // getItemRemaining@25806
        var rem = reg0.0.getItemRemaining(reg0.1);
        // set_max@15891
        if (rem == 0) {
          if (reg0.3 != null) {
            if (reg0.3.parent != null) {
              reg0.3.parent.visible(reg0.3);
            }
          }
        }
      });
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = item;
      // closure : <none>@25811
      itemView.onRightClick = (_: other) -> {
        // get_game@8357
        // openEncyclopedia@13723
      };
    }
  }
}

class ui.win.PinnedContract extends ui.comp.Element {
  var contractStatus: st.CorpoContractStatus;
  var title: ui.comp.Element;
  var pinsContainer: h2d.Flow;
  static var ref: domkit.CompPinnedContract;

  static function __constructor__(status: ui.win.PinnedContract, parent: st.CorpoContractStatus, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(reg3, parent);
    this.contractStatus = status;
    this.title = null;
    this.pinsContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pinned-contract", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pinned-contract", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pins-container";
    new dynobj@10325()["id"] = "pins-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pinsContainer = tmp.obj;
    // closure : <none>@25809
    this.title.onRightClick = reg3.<none>;
    // getItems@20719
    var items = this.contractStatus.contract.getItems();
    while (items.length > 0) {
      reg30++;
      if (items.length <= 0) {
        var it = null;
      }
      it = items.array[0];
      // getItemRemaining@25806
      var rem = reg3.getItemRemaining(it);
      if (rem == 0) {
        continue;
      }
      var kind = it.item;
      if (kind == null) {
        var item = null;
      }
      // getCache@17608
      item = getCache(kind);
      // getItemAmount@25807
      var itemView = new ui.comp.ItemView@4323(item, reg3.getItemAmount(kind), this.pinsContainer);
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = it;
      // closure capture
      <construct0>().2 = kind;
      // closure capture
      <construct0>().3 = itemView;
      // closure : <none>@25810
      // registerBind@8360
      itemView.registerBind((_: other) -> {
        // getItemAmount@25807
        // set_count@15889
        // getItemRemaining@25806
        var rem = reg0.0.getItemRemaining(reg0.1);
        // set_max@15891
        if (rem == 0) {
          if (reg0.3 != null) {
            if (reg0.3.parent != null) {
              reg0.3.parent.visible(reg0.3);
            }
          }
        }
      });
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = item;
      // closure : <none>@25811
      itemView.onRightClick = (_: other) -> {
        // get_game@8357
        // openEncyclopedia@13723
      };
    }
  }

  function getItemRemaining(_: other): Int {
    // get_game@8357
    if (reg2.get_game().me.nameRef.corpo != null) {
      var activeStatus = null;
      if (reg2.get_game().me.nameRef.corpo.activeContracts == null) {
      }
      while (reg2.get_game().me.nameRef.corpo.activeContracts.array.length > 0) {
        reg12++;
        if (reg2.get_game().me.nameRef.corpo.activeContracts.array.length <= 0) {
        }
        if (reg2.get_game().me.nameRef.corpo.activeContracts.array.array[0].uid == this.contractStatus.uid) {
          activeStatus = reg2.get_game().me.nameRef.corpo.activeContracts.array.array[0];
          break;
        }
      }
    } else {
      activeStatus = null;
    }
    if (activeStatus != null) {
      // fromKind@1425
      // getCurrentCount@20692
    }
    var cur = if (null != null) {
      null;
    } else {
      0;
    };
    return it.qty - cur;
  }

  function getItemAmount(_: <none>): Float {
    if (kind == "Credits") {
      // get_game@8357
      return this.get_game().me.selfCorpo.__credits / 100 + this.get_game().me.selfCorpo.__credits % 100 / 100;
    }
    // get_game@8357
    // getStorageAccess@6928
    var storage = this.get_game().me.getStorageAccess();
    var content = storage.getContent();
    if (kind == null) {
    } else {
      // getCache@17608
    }
    // getCount@21682
    return getCount(content, getCache(kind));
  }
}

static function <none>(_: ui.win.PinnedContract) {
  // get_game@8357
  // openMenu@13728
}

static function <none>(_: other) {
  // getItemAmount@25807
  // set_count@15889
  // getItemRemaining@25806
  var rem = reg0.0.getItemRemaining(reg0.1);
  // set_max@15891
  if (rem == 0) {
    if (reg0.3 != null) {
      if (reg0.3.parent != null) {
        reg0.3.parent.visible(reg0.3);
      }
    }
  }
}

static function <none>(_: other) {
  // get_game@8357
  // openEncyclopedia@13723
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.PinnedContract {
  return new ui.win.PinnedContract@17318(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

