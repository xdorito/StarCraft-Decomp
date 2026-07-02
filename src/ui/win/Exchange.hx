// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$StorageExchange extends hl.Class {
  var ref: domkit.CompStorageExchange;

  dynamic function __constructor__(storage: ui.win.Exchange, parent: logic.StorageExchange, _: h2d.Object) {
    this.exchange = exchange;
    this.state = storage.storage;
    if (storage == null) {
    } else {
      if (storage. == null) {
        storage. = storage;
      }
    }
    // __constructor__@15881
    __constructor__(this, storage, parent);
  }
}

class ui.win.$Exchange extends hl.Class {
  var ref: domkit.CompExchange;

  dynamic function __constructor__(left: <none>, right: st.Storage, icoBtn: st.Storage, withTakeAll: <none>, _: other) {
    if (title != null) {
    }
    this.title = left.<field45>().getTitle();
    this.left = new logic.StorageExchange@12217(left, null, null);
    this.right = new logic.StorageExchange@12217(right, null, null);
    if (icoBtn == null) {
    }
    this.transferIcoBtn = icoBtn;
    this.withTakeAll = withTakeAll;
    // __constructor__@10257
    __constructor__(this);
    // set_enable@19601
    // set_enableClose@10232
    // set_enableModal@10234
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
  }
}

class ui.win.$ModifiableItem extends hl.Class {
  var ref: domkit.CompModifiableItem;

  dynamic function __constructor__(count: st.ItemBase, cp: other, parent: other, _: h2d.Object) {
    if (this.canSetValue == null) {
      // closure : canSetValue@19653
      this.canSetValue = this.canSetValue;
    }
    if (this.setValue == null) {
      // closure : setValue@19654
      this.setValue = this.setValue;
    }
    this.prev = count;
    if (cp != null) {
    }
    this.customProps = new dynobj@10325();
    if (this.customProps.min != null) {
    }
    this.customProps.min = 0;
    if (this.customProps.max != null) {
    }
    this.customProps.max = 2147483647;
    if (this.customProps.qtyMode == [unknown enum variant]) {
      count = this.customProps.max - count;
    }
    var zeros = if (count != null) {
      // math_log@624
      // math_log@624
      // math_floor@619
      if (3 > math_floor(math_log(count) / math_log(10) + 0.0000000001) + 1) {
      }
      math_floor(math_log(count) / math_log(10) + 0.0000000001) + 1;
    } else {
      3;
    };
    // __constructor__@15901
    __constructor__(this, it, count, parent);
    this.number = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("modifiable-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("modifiable-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "number"});
    this.number = tmp.obj;
    // set_value@19660
    // set_maxValue@19670
    // set_padZeros@19659
    // closure : onChange@19651
    tmp.obj.onChange = this.onChange;
    if (this.countText != null) {
      if (this.countText.parent != null) {
        this.countText.parent.visible(this.countText);
      }
    }
    this.refreshNumber();
    if (this.customProps.unmutable) {
      // set_enable@19649
    }
    // closure : <none>@19839
    // registerBind@8360
    this.registerBind(this.<none>);
  }
}

class ui.win.$BuildingExchange extends hl.Class {
  var ref: domkit.CompBuildingExchange;

  dynamic function __constructor__(idxConfig: ent.Building, _: other) {
    idxConfig = if (idxConfig == null) {
      -1;
    } else {
      idxConfig;
    };
    this.building = building;
    if (idxConfig == -1) {
      while (building.<field100>().length > 0) {
        if (building.<field100>().length <= 0) {
          var c = null;
        }
        c = building.<field100>().array[0];
        var k = 0;
        k++;
        if (c.allowInput == [unknown enum variant]) {
        }
        if (c.allowOutput != [unknown enum variant]) {
          idxConfig = k;
          break;
        }
      }
    }
    if (idxConfig == -1) {
      // thrown@23
      throw thrown("no configuration found")
    }
    var storageConfig = if (building.<field100>().length <= idxConfig) {
      null;
    } else {
      building.<field100>().array[idxConfig];
    };
    this.with = storageConfig.s;
    // get_game@8357
    // __constructor__@19600
    __constructor__(this, storageConfig.name, this.get_game().me.storage, this.with, null, null);
    this.right.input = storageConfig.allowInput;
    this.right.output = storageConfig.allowOutput;
  }
}

class ui.win.Exchange extends ui.Window {
  var title: <none>;
  var left: logic.StorageExchange;
  var right: logic.StorageExchange;
  var transferIcoBtn: <none>;
  var withTakeAll: Bool;
  var enable: Bool;
  var leftTitle: h2d.Flow;
  var leftWin: h2d.Flow;
  var leftComp: ui.win.StorageExchange;
  var rightTitle: h2d.Flow;
  var rightWin: h2d.Flow;
  var rightComp: ui.win.StorageExchange;
  var footer: h2d.Flow;
  var buttonTransfer: ui.comp.Button;
  var buttonTakeAll: ui.comp.Button;
  var buttonExit: ui.comp.Button;
  static var ref: domkit.CompExchange;

  static function __constructor__(title: ui.win.Exchange, left: <none>, right: st.Storage, icoBtn: st.Storage, withTakeAll: <none>, _: other) {
    if (title != null) {
    }
    this.title = left.<field45>().getTitle();
    this.left = new logic.StorageExchange@12217(left, null, null);
    this.right = new logic.StorageExchange@12217(right, null, null);
    if (icoBtn == null) {
    }
    this.transferIcoBtn = icoBtn;
    this.withTakeAll = withTakeAll;
    // __constructor__@10257
    __constructor__(this);
    // set_enable@19601
    // set_enableClose@10232
    // set_enableModal@10234
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
  }

  function set_enable(_: Bool): Bool {
    if (!b) {
      // set_active@3799
      // set_hover@3798
    }
    if (this.dom != null) {
      // toggleClass@3797
      this.dom.toggleClass("disabled", !b);
    }
    this.enable = b;
    return b;
  }

  function init() {
    // init@10236
    this.init();
    var subtitleLeft = this.left.storage.<field45>().getTitle();
    var subtitleRight = this.right.storage.<field45>().getTitle();
    this.leftTitle = null;
    this.leftWin = null;
    this.leftComp = null;
    this.rightTitle = null;
    this.rightWin = null;
    this.rightComp = null;
    this.footer = null;
    this.buttonTransfer = null;
    this.buttonTakeAll = null;
    this.buttonExit = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("exchange", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("exchange", null);
    }
    if (this.title != null) {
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
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow left"});
    if (subtitleLeft != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "gh2";
      new dynobj@10325()["id"] = "leftTitle";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.leftTitle = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwincontent";
    new dynobj@10325()["id"] = "leftWin";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftWin = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = this.left;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("storage-exchange", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "leftComp"});
    this.leftComp = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow right"});
    if (subtitleRight != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "gh2";
      new dynobj@10325()["id"] = "rightTitle";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.rightTitle = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwincontent";
    new dynobj@10325()["id"] = "rightWin";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightWin = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = this.right;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("storage-exchange", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "rightComp"});
    this.rightComp = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ggroup footer";
    new dynobj@10325()["id"] = "footer";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.footer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.transferIcoBtn;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "button-transfer"});
    this.buttonTransfer = tmp.obj;
    tmp.obj.onClick = [missing expr];
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TakeAll";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "button-take-all"});
    this.buttonTakeAll = tmp.obj;
    tmp.obj.onClick = [missing expr];
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Exit";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "button-exit"});
    this.buttonExit = tmp.obj;
    // closure : remove@3114
    tmp.obj.onClick = this.remove;
    if (this.withTakeAll != null) {
    }
    if (this.withTakeAll) {
    }
    // set_visible@3102
    // closure : <none>@19647
    // registerBind@8360
    this.registerBind(this.<none>);
  }

  function createItem(item: st.Storage, count: st.ItemBase, _: Int): ui.win.ModifiableItem {
    return new ui.win.ModifiableItem@12222(item, count, null, null);
  }

  function canExchange(count: st.ItemBase, source: Int, _: other): Bool {
    if (count > 0) {
      // consumableCount@19634
      if (count > this.left.consumableCount(item)) {
        return false;
      }
      // storableCount@19633
      if (count > this.right.storableCount(item)) {
        return false;
      }
    } else {
      count = -count;
      // storableCount@19633
      if (count > this.left.storableCount(item)) {
        return false;
      }
      // consumableCount@19634
      if (count > this.right.consumableCount(item)) {
        return false;
      }
    }
    return true;
  }

  function addPending(count: st.ItemBase, source: Int, _: other) {
    if (count > 0) {
      // consumableCount@19634
      var l = this.left.consumableCount(item);
      // storableCount@19633
      var r = this.right.storableCount(item);
      if (l > r) {
        l = r;
      }
      if (count > l) {
        count = l;
      }
      if (count == 0) {
        return;
      }
      // consume@19622
      this.left.consume(item, count);
      // store@19635
      this.right.store(item, reg8);
    } else {
      count = -reg9;
      // storableCount@19633
      l = this.left.storableCount(item);
      // consumableCount@19634
      r = this.right.consumableCount(item);
      if (l > r) {
        l = r;
      }
      if (count > l) {
        count = l;
      }
      if (count == 0) {
        return;
      }
      // store@19635
      this.left.store(item, count);
      // consume@19622
      this.right.consume(item, reg11);
    }
  }

  function clearExchange() {
    // clearExchange@19637
    this.left.clearExchange();
    // clearExchange@19637
    this.right.clearExchange();
    // rebuild@10243
    this.rebuild();
  }

  function other(_: st.Storage): logic.StorageExchange {
    if (this.left.storage == s) {
      return this.right;
    }
    if (this.right.storage == s) {
      return this.left;
    }
    return null;
  }

  function getPendings(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var pendings = <none>(alloc_array([missing expr], 0));
    // closure : <none>@19678
    var fillPending = pendings.<none>;
    var it = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (it.hasNext()) {
      it = it.next();
      fillPending(it.it, it.count, this.left.storage);
    }
    it = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (it.hasNext()) {
      it = it.next();
      fillPending(it.it, it.count, this.right.storage);
    }
    return pendings;
  }

  function onTransfer() {
    // thrown@23
    throw thrown("Not implemented")
  }

  function onTakeAll() {
    // thrown@23
    throw thrown("Not implemented")
  }
}

class ui.win.StorageExchange extends ui.comp.Storage {
  var state: st.Storage;
  var exchange: ui.win.Exchange;
  static var ref: domkit.CompStorageExchange;

  static function __constructor__(exchange: ui.win.StorageExchange, storage: ui.win.Exchange, parent: logic.StorageExchange, _: h2d.Object) {
    this.exchange = exchange;
    this.state = storage.storage;
    if (storage == null) {
    } else {
      if (storage. == null) {
        storage. = storage;
      }
    }
    // __constructor__@15881
    __constructor__(this, storage, parent);
  }

  function init() {
    // init@15874
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("storage-exchange", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("storage-exchange", null);
    }
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var item = this.exchange.paddingBottom(this.state, it.it, it.count);
    var canSetValue = item.canSetValue;
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = item;
    // closure capture
    <construct0>().2 = canSetValue;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@27388
    item.canSetValue = (val: other, _: Int) -> {
      if (val.2(reg1)) {
        if (val.1.customProps.qtyMode == [unknown enum variant]) {
        }
      }
      if (val.3.exchange.horizontalSpacing(val.0.it, -reg1 - val.1.number.value, val.3.storage)) {
      }
      return false;
    };
    var setValue = item.setValue;
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = setValue;
    // closure : <none>@27389
    item.setValue = (val: other, prev: Int, _: Int) -> {
      val.2(prev, reg2);
      var count = prev - reg2;
      if (count != 0) {
        val.1.exchange.verticalSpacing(val.0.it, -count, val.1.storage);
      }
    };
    return item;
  }

  function get_useBigList(): Bool {
    // hasClass@3791
    return this.dom.hasClass("gbiglist");
  }

  function set_useBigList(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("gbiglist", b);
    return b;
  }
}

class ui.win.ModifiableItem extends ui.comp.ItemView {
  var customProps: other;
  var showZero: Bool;
  var prev: Int;
  var number: ui.comp.Number;
  static var ref: domkit.CompModifiableItem;

  dynamic function setValue(prev: Int, _: Int) {}

  dynamic function canSetValue(_: Int): Bool {
    return true;
  }

  static function __constructor__(it: ui.win.ModifiableItem, count: st.ItemBase, cp: other, parent: other, _: h2d.Object) {
    if (this.canSetValue == null) {
      // closure : canSetValue@19653
      this.canSetValue = this.canSetValue;
    }
    if (this.setValue == null) {
      // closure : setValue@19654
      this.setValue = this.setValue;
    }
    this.prev = count;
    if (cp != null) {
    }
    this.customProps = new dynobj@10325();
    if (this.customProps.min != null) {
    }
    this.customProps.min = 0;
    if (this.customProps.max != null) {
    }
    this.customProps.max = 2147483647;
    if (this.customProps.qtyMode == [unknown enum variant]) {
      count = this.customProps.max - count;
    }
    var zeros = if (count != null) {
      // math_log@624
      // math_log@624
      // math_floor@619
      if (3 > math_floor(math_log(count) / math_log(10) + 0.0000000001) + 1) {
      }
      math_floor(math_log(count) / math_log(10) + 0.0000000001) + 1;
    } else {
      3;
    };
    // __constructor__@15901
    __constructor__(this, it, count, parent);
    this.number = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("modifiable-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("modifiable-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "number"});
    this.number = tmp.obj;
    // set_value@19660
    // set_maxValue@19670
    // set_padZeros@19659
    // closure : onChange@19651
    tmp.obj.onChange = this.onChange;
    if (this.countText != null) {
      if (this.countText.parent != null) {
        this.countText.parent.visible(this.countText);
      }
    }
    this.refreshNumber();
    if (this.customProps.unmutable) {
      // set_enable@19649
    }
    // closure : <none>@19839
    // registerBind@8360
    this.registerBind(this.<none>);
  }

  function get_value(): Int {
    if (this.customProps.qtyMode == [unknown enum variant]) {
      return this.customProps.max - this.number.value;
    }
    return this.number.value;
  }

  function set_enable(_: Bool): Bool {
    // set_enable@8663
    if (b) {
      if (this.customProps.unmutable != null) {
      }
    }
    if (this.customProps.unmutable != true) {
    }
    // set_enable@19655
    return b;
  }

  function refreshNumber() {
    if (this.customProps.qtyMode == [unknown enum variant]) {
      if (this.customProps.qtyMode == [unknown enum variant]) {
      }
    } else {
      if (this.customProps.qtyMode == [unknown enum variant]) {
      }
    }
    // isAllowed@19652
    this.number.enablePlus = this.isAllowed(this.number.value + 1);
    // update@19661
    this.number.update();
    if (this.customProps.qtyMode == [unknown enum variant]) {
      if (this.customProps.qtyMode == [unknown enum variant]) {
      }
    } else {
      if (this.customProps.qtyMode == [unknown enum variant]) {
      }
    }
    // isAllowed@19652
    this.number.enableMinus = this.isAllowed(this.number.value - 1);
    // update@19661
    this.number.update();
  }

  function onChange() {
    var count = this.number.value;
    if (this.customProps.qtyMode == [unknown enum variant]) {
      count = this.customProps.max - count;
    }
    var p = this.prev;
    this.prev = count;
    this.setValue(count, p);
  }

  function isAllowed(_: Int): Bool {
    if (this.customProps.unmutable) {
      return false;
    }
    if (this.customProps.min != null) {
      if (this.customProps.min != null) {
        if (this.customProps.min > val) {
          return false;
        }
      }
    }
    if (this.customProps.max != null) {
      if (this.customProps.max != null) {
        if (val > this.customProps.max) {
          return false;
        }
      }
    }
    return this.canSetValue(val);
  }
}

class ui.win.BuildingExchange extends ui.win.Exchange {
  var building: ent.Building;
  var with: st.Storage;
  static var ref: domkit.CompBuildingExchange;

  static function __constructor__(building: ui.win.BuildingExchange, idxConfig: ent.Building, _: other) {
    idxConfig = if (idxConfig == null) {
      -1;
    } else {
      idxConfig;
    };
    this.building = building;
    if (idxConfig == -1) {
      while (building.<field100>().length > 0) {
        if (building.<field100>().length <= 0) {
          var c = null;
        }
        c = building.<field100>().array[0];
        var k = 0;
        k++;
        if (c.allowInput == [unknown enum variant]) {
        }
        if (c.allowOutput != [unknown enum variant]) {
          idxConfig = k;
          break;
        }
      }
    }
    if (idxConfig == -1) {
      // thrown@23
      throw thrown("no configuration found")
    }
    var storageConfig = if (building.<field100>().length <= idxConfig) {
      null;
    } else {
      building.<field100>().array[idxConfig];
    };
    this.with = storageConfig.s;
    // get_game@8357
    // __constructor__@19600
    __constructor__(this, storageConfig.name, this.get_game().me.storage, this.with, null, null);
    this.right.input = storageConfig.allowInput;
    this.right.output = storageConfig.allowOutput;
  }

  function onTransfer() {
    // getPendings@19608
    // closure : <none>@19685
    // exchange@7166
    this.with.exchange(this.getPendings(), this.<none>);
  }

  function init() {
    // init@19602
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("building-exchange", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("building-exchange", null);
    }
  }
}

static function <none>(_: ui.win.Exchange) {
  if (reg0.enable) {
  }
  if (reg0.interactive().length > 0) {
  }
  // set_enable@8663
  if (reg0.enable) {
    // isEmpty@7135
  }
  if (!reg0.right.storage.isEmpty()) {
  }
  // set_enable@8663
  // isRemoved@7132
  if (!reg0.left.storage.isRemoved()) {
    // isRemoved@7132
  }
  if (reg0.right.storage.isRemoved()) {
    // tryClose@10240
  }
}

static function <none>(item: hl.types.ArrayObj, count: st.ItemBase, source: Int, _: st.Storage) {
  if (0 > source) {
    count = -source;
    while (item.length > 0) {
      if (item.length <= 0) {
        var p = null;
      }
      p = item.array[0];
      0++;
      if (p.it.inf(count)) {
      }
      if (p.from != null) {
        continue;
      }
      p.from = reg3;
      if (p.count > count) {
        // push@64
        p.count = p.count - count;
        return;
      }
      count = count - p.count;
      if (count == 0) {
        return;
      }
    }
    // push@64
  } else {
    while (item.length > 0) {
      if (item.length <= 0) {
        p = null;
      }
      p = item.array[0];
      0++;
      if (p.it.inf(count)) {
      }
      if (p.to != null) {
        continue;
      }
      p.to = reg3;
      if (p.count > count) {
        // push@64
        p.count = p.count - count;
        return;
      }
      count = count - p.count;
      if (count == 0) {
        return;
      }
    }
    // push@64
  }
}

static function <none>(b: ui.win.BuildingExchange, _: Bool) {
  // clearExchange@19606
  b.clearExchange();
  if (!reg1) {
    // get_game@8357
    // notify@6924
    notify(b.get_game().me, "GenericMessage", "OperationFailed", null, null);
  }
}

static function <none>(_: ui.win.ModifiableItem) {
  reg0.lineHeight();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ModifiableItem {
  return new ui.win.ModifiableItem@12222(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(val: other, _: Int): Bool {
  if (val.2(reg1)) {
    if (val.1.customProps.qtyMode == [unknown enum variant]) {
    }
  }
  if (val.3.exchange.horizontalSpacing(val.0.it, -reg1 - val.1.number.value, val.3.storage)) {
  }
  return false;
}

static function <none>(val: other, prev: Int, _: Int) {
  val.2(prev, reg2);
  var count = prev - reg2;
  if (count != 0) {
    val.1.exchange.verticalSpacing(val.0.it, -count, val.1.storage);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.StorageExchange {
  return new ui.win.StorageExchange@12218(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

