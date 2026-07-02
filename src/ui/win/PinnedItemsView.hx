// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.PinnedItemsView extends ui.Window {
  var currentPinned: hl.types.ArrayBytes_hl_GUID;
  var tempPinned: hl.types.ArrayObj;
  var pinsContainer: h2d.Flow;
  static var ref: domkit.CompPinnedItemsView;

  static function __constructor__(_: ui.win.PinnedItemsView) {
    // alloc_array@333
    // <none>@334
    this.tempPinned = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.pinsContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pinned-items-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pinned-items-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pins-container";
    new dynobj@10325()["id"] = "pins-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pinsContainer = tmp.obj;
    // refreshView@13759
    this.refreshView();
  }

  function notifyDelta(delta: <none>, _: Float) {
    var tmp = null;
    while (this.tempPinned.length > 0) {
      if (this.tempPinned.length <= 0) {
        var t = null;
      }
      t = this.tempPinned.array[0];
      0++;
      if (t.kind == kind) {
        tmp = t;
        break;
      }
    }
    if (tmp == null) {
      tmp = {delta: 0, kind: kind, until: 0};
      // push@64
    }
    var delay = if (kind == "Credits") {
      $Const.PinnedDeltaTimeDelayCredits;
    } else {
      $Const.PinnedDeltaTimeDelay;
    };
    tmp.delta = tmp.delta + delta;
    // get_game@8357
    tmp.until = this.get_game().state.time + delay;
    // refreshView@13759
    this.refreshView();
  }

  function getCurrentPinned(): hl.types.ArrayBytes_hl_GUID {
    // get_game@8357
    if (this.get_game().me.pinnedItems == null) {
    }
    // copy@112
    var arr = this.get_game().me.pinnedItems.array.copy();
    while (this.tempPinned.length > 0) {
      if (this.tempPinned.length <= 0) {
        var t = null;
      }
      t = this.tempPinned.array[0];
      0++;
      // get_game@8357
      // fromKind@1425
      // indexOf@110
      if (0 > arr.indexOf(fromKind(t.kind), null)) {
        // fromKind@1425
        // push@98
      }
    }
    return arr;
  }

  function needRefresh(): Bool {
    // getCurrentPinned@13757
    var next = this.getCurrentPinned();
    if (next.length != this.currentPinned.length) {
      return true;
    }
    while (next.length > 0) {
      if (next.length <= 0) {
        var v = 0;
      }
      v = next.bytes[0 << 3];
      var i = 0;
      i++;
      if (this.currentPinned.length <= i) {
      }
      if (v != this.currentPinned.bytes[i << 3]) {
        return true;
      }
    }
    return false;
  }

  function refreshView() {
    // removeChildren@8328
    this.pinsContainer.removeChildren();
    var deltas = new haxe.ds.StringMap@137();
    // copy@78
    while (this.tempPinned.copy().length > 0) {
      if (this.tempPinned.copy().length <= 0) {
        var t = null;
      }
      t = this.tempPinned.copy().array[0];
      0++;
      // get_game@8357
      // remove@74
      continue;
      // set@533
      deltas.set(t.kind, t.delta);
    }
    // getCurrentPinned@13757
    this.currentPinned = reg1.getCurrentPinned();
    if (this.currentPinned.length != 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("visible", false);
    while (this.currentPinned.length > 0) {
      if (this.currentPinned.length <= 0) {
        var iid = 0;
      }
      iid = this.currentPinned.bytes[0 << 3];
      0++;
      // get@1423
      if (get(iid) != null) {
      }
      if (null == null) {
        var item = null;
      }
      // getCache@17608
      item = getCache(null);
      // getKind@6667
      var kind = item.getKind();
      // getItemAmount@13760
      var itemView = new ui.comp.ItemView@4323(item, reg1.getItemAmount(kind), this.pinsContainer);
      // get@532
      var delta = deltas.get(kind);
      if (delta != null) {
        // addDelta@15887
        itemView.addDelta(delta);
      }
      // addClass@3794
      itemView.dom.addClass("pinned");
      // closure capture
      <construct0>().0 = kind;
      // closure capture
      <construct0>().1 = itemView;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@25816
      // registerBind@8360
      itemView.registerBind((_: other) -> {
        // getItemAmount@13760
        // set_count@15889
      });
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25817
      itemView.onRightClick = (_: other) -> {
        // get_game@8357
        // openEncyclopedia@13723
      };
    }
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

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // needRefresh@13758
    if (this.needRefresh()) {
      // refreshView@13759
      this.refreshView();
    }
  }
}

class ui.win.$PinnedItemsView extends hl.Class {
  var ref: domkit.CompPinnedItemsView;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.tempPinned = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }
}

static function <none>(_: other) {
  // getItemAmount@13760
  // set_count@15889
}

static function <none>(_: other) {
  // get_game@8357
  // openEncyclopedia@13723
}

