// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$PowerStorageView extends hl.Class {
  var ref: domkit.CompPowerStorageView;

  dynamic function __constructor__(_: ent.b.PowerStorage) {
    this.powerStorage = ps;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.b.PowerStorageView extends ui.Window {
  var powerStorage: ent.b.PowerStorage;
  var powerVal: ui.comp.FmtText;
  static var ref: domkit.CompPowerStorageView;

  static function __constructor__(ps: ui.win.b.PowerStorageView, _: ent.b.PowerStorage) {
    this.powerStorage = ps;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // math_round@16697
    // ftos@618
    // __alloc__@16
    // __add__@21
    // getAttribute@5722
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // get@532
    // __add__@21
    // set_text@8414
  }

  function init() {
    // init@10236
    this.init();
    this.powerVal = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-storage-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-storage-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "center"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "powerVal"});
    this.powerVal = tmp.obj;
  }
}

