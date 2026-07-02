// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.$ChooseShipPopup extends hl.Class {
  var ref: domkit.CompChooseShipPopup;

  dynamic function __constructor__(onChoose: hl.types.ArrayObj, _: Function) {
    if (this.onClose == null) {
      // closure : onClose@20075
      this.onClose = this.onClose;
    }
    // alloc_array@333
    // <none>@334
    this.ships = <none>(alloc_array([missing expr], 0));
    this.onChoose = onChoose;
    this.ships = ships;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.editor.ChooseShipPopup extends ui.Window {
  var onChoose: Function;
  var ships: hl.types.ArrayObj;
  static var ref: domkit.CompChooseShipPopup;

  dynamic function onClose() {
    if (this.onChoose != null) {
      this.onChoose(null);
    }
  }

  static function __constructor__(ships: ui.win.editor.ChooseShipPopup, onChoose: hl.types.ArrayObj, _: Function) {
    if (this.onClose == null) {
      // closure : onClose@20075
      this.onClose = this.onClose;
    }
    // alloc_array@333
    // <none>@334
    this.ships = <none>(alloc_array([missing expr], 0));
    this.onChoose = onChoose;
    this.ships = ships;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("choose-ship-popup", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("choose-ship-popup", null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup load-ship-container"});
    while (this.ships.length > 0) {
      if (this.ships.length <= 0) {
        var s = null;
      }
      s = this.ships.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // getButtonStyle@20073
      var __attrib = reg1.getButtonStyle(s);
      // set_style@10281
      // initStyle@3802
      tmp.initStyle("style", __attrib);
      // closure capture
      <construct0>().0 = s;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@20077
      tmp.obj.onClick = (_: other) -> {
        // chooseShip@20074
        reg0.1.chooseShip(reg0.0);
      };
      // getName@8993
      // set_text@10293
    }
  }

  function getButtonStyle(_: ent.Ship): other {
    // isValid@9050
    if (ship.isValid()) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function chooseShip(_: ent.Ship) {
    this.onChoose(ship);
    this.onChoose = null;
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }
}

static function <none>(_: other) {
  // chooseShip@20074
  reg0.1.chooseShip(reg0.0);
}

