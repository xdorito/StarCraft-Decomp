// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$StateExchange extends hl.Class {
  var ref: domkit.CompStateExchange;

  dynamic function __constructor__(index: st.State, withTakeAll: other, _: other) {
    index = if (index == null) {
      0;
    } else {
      index;
    };
    this.closeWhenEmpty = false;
    // getStorageConfig@27318
    var config = getStorageConfig(st, index);
    if (config == null) {
      // thrown@23
      throw thrown("can't find an exchange target")
    }
    this.storage = config.s;
    // get_game@8357
    // __constructor__@19600
    __constructor__(this, config.name, this.get_game().me.storage, this.storage, null, withTakeAll);
    this.right.input = config.allowInput;
    this.right.output = config.allowOutput;
    // set_visible@3102
  }

  dynamic function getStorageConfig(idx: Int): other {
    // isOfType@387
    if (isOfType(s, ent.$Building)) {
      var b = s;
      var cfg = b.<field100>();
      if (cfg != null) {
      }
      if (cfg.length <= idx) {
        // string@388
        // __add__@21
        if (idx > 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
        }
        // __add__@21
        // thrown@23
        throw thrown(string(b) + " has no storage" + "")
      }
      if (cfg.length <= reg6) {
      }
      return cfg.array[reg6];
    }
    // isOfType@387
    if (isOfType(s, ent.$Ship)) {
      // getName@8993
      new dynobj@10325()["name"] = s.getName();
      new dynobj@10325()["s"] = s.storage;
      new dynobj@10325()["allowInput"] = [unknown enum variant];
      new dynobj@10325()["allowOutput"] = [unknown enum variant];
      return new dynobj@10325();
    }
    // isOfType@387
    if (isOfType(s, st.$Storage)) {
      new dynobj@10325()["name"] = $Texts.ui_storage;
      new dynobj@10325()["s"] = s;
      new dynobj@10325()["allowInput"] = [unknown enum variant];
      new dynobj@10325()["allowOutput"] = [unknown enum variant];
      return new dynobj@10325();
    }
    // isOfType@387
    if (isOfType(s, ent.$Chest)) {
      var element = s;
      if (element.storage != null) {
        new dynobj@10325()["name"] = $Texts.ui_chest;
        new dynobj@10325()["s"] = element.storage;
        new dynobj@10325()["allowInput"] = [unknown enum variant];
        new dynobj@10325()["allowOutput"] = [unknown enum variant];
        return new dynobj@10325();
      }
    }
    return null;
  }
}

class ui.win.StateExchange extends ui.win.Exchange {
  var storage: st.Storage;
  var closeWhenEmpty: Bool;
  static var ref: domkit.CompStateExchange;

  static function __constructor__(st: ui.win.StateExchange, index: st.State, withTakeAll: other, _: other) {
    index = if (index == null) {
      0;
    } else {
      index;
    };
    this.closeWhenEmpty = false;
    // getStorageConfig@27318
    var config = getStorageConfig(st, index);
    if (config == null) {
      // thrown@23
      throw thrown("can't find an exchange target")
    }
    this.storage = config.s;
    // get_game@8357
    // __constructor__@19600
    __constructor__(this, config.name, this.get_game().me.storage, this.storage, null, withTakeAll);
    this.right.input = config.allowInput;
    this.right.output = config.allowOutput;
    // set_visible@3102
  }

  static function getStorageConfig(s: st.State, idx: Int): other {
    // isOfType@387
    if (isOfType(s, ent.$Building)) {
      var b = s;
      var cfg = b.<field100>();
      if (cfg != null) {
      }
      if (cfg.length <= idx) {
        // string@388
        // __add__@21
        if (idx > 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
        }
        // __add__@21
        // thrown@23
        throw thrown(string(b) + " has no storage" + "")
      }
      if (cfg.length <= reg6) {
      }
      return cfg.array[reg6];
    }
    // isOfType@387
    if (isOfType(s, ent.$Ship)) {
      // getName@8993
      new dynobj@10325()["name"] = s.getName();
      new dynobj@10325()["s"] = s.storage;
      new dynobj@10325()["allowInput"] = [unknown enum variant];
      new dynobj@10325()["allowOutput"] = [unknown enum variant];
      return new dynobj@10325();
    }
    // isOfType@387
    if (isOfType(s, st.$Storage)) {
      new dynobj@10325()["name"] = $Texts.ui_storage;
      new dynobj@10325()["s"] = s;
      new dynobj@10325()["allowInput"] = [unknown enum variant];
      new dynobj@10325()["allowOutput"] = [unknown enum variant];
      return new dynobj@10325();
    }
    // isOfType@387
    if (isOfType(s, ent.$Chest)) {
      var element = s;
      if (element.storage != null) {
        new dynobj@10325()["name"] = $Texts.ui_chest;
        new dynobj@10325()["s"] = element.storage;
        new dynobj@10325()["allowInput"] = [unknown enum variant];
        new dynobj@10325()["allowOutput"] = [unknown enum variant];
        return new dynobj@10325();
      }
    }
    return null;
  }

  function onRemove() {
    // getPendings@19608
    if (this.getPendings().length > 0) {
      // onTransfer@27357
      this.onTransfer();
    }
    // onRemove@10245
    this.onRemove();
  }

  function onTransfer() {
    // getPendings@19608
    // closure : <none>@27361
    // exchange@7166
    this.storage.exchange(this.getPendings(), this.<none>);
  }

  function onTakeAll() {
    var src = this.storage;
    var dst = this.leftComp.state;
    // alloc_array@333
    // <none>@334
    var ex = <none>(alloc_array([missing expr], 0));
    var row = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (row.hasNext()) {
      row = row.next();
      // push@64
    }
    // closure : <none>@27362
    // exchange@7166
    this.storage.exchange(ex, this.<none>);
  }

  function init() {
    // init@19602
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("state-exchange", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("state-exchange", null);
    }
  }
}

static function <none>(b: ui.win.StateExchange, _: Bool) {
  // clearExchange@19606
  b.clearExchange();
  if (reg1) {
    // isEmpty@7135
    if (b.storage.isEmpty()) {
      if (b.closeWhenEmpty) {
        // tryClose@10240
      }
    }
  } else {
    // get_game@8357
    // notify@6924
    notify(b.get_game().me, "GenericMessage", "OperationFailed", null, null);
  }
}

static function <none>(b: ui.win.StateExchange, _: Bool) {
  // clearExchange@19606
  b.clearExchange();
  if (reg1) {
    if (b.closeWhenEmpty) {
      // tryClose@10240
    }
  } else {
    // get_game@8357
    // notify@6924
    notify(b.get_game().me, "GenericMessage", "OperationFailed", null, null);
  }
}

