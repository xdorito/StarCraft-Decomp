// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.$ShipEditorStartupPopup extends hl.Class {
  var ref: domkit.CompShipEditorStartupPopup;

  dynamic function __constructor__(onChoose: ent.Building, _: Function) {
    if (this.onClose == null) {
      // closure : onClose@26828
      this.onClose = this.onClose;
    }
    this.building = building;
    this.onChoose = onChoose;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.editor.ShipEditorStartupPopup extends ui.Window {
  var building: ent.Building;
  var onChoose: Function;
  static var ref: domkit.CompShipEditorStartupPopup;

  dynamic function onClose() {
    if (this.onChoose != null) {
      this.onChoose(null);
    }
  }

  static function __constructor__(building: ui.win.editor.ShipEditorStartupPopup, onChoose: ent.Building, _: Function) {
    if (this.onClose == null) {
      // closure : onClose@26828
      this.onClose = this.onClose;
    }
    this.building = building;
    this.onChoose = onChoose;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function init() {
    // init@10236
    reg1.init();
    // alloc_array@333
    // <none>@334
    var ships = <none>(alloc_array([missing expr], 0));
    var st = this.building.<field93>();
    // get_game@8357
    // closure capture
    <construct0>().0 = st;
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@26830
    if ((s: other, _: ent.Ship) -> {
      if (reg1.status.constructorIndex == 1) {
        var b = reg1.status.0;
        if (b == s.0) {
          // get_owner@8835
          // get_game@8357
        }
        if (reg1.get_owner() == s.1.get_game().me.selfCorpo) {
        }
        return false;
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@20203
    }
    // getEntities@4954
    while (reg1.get_game().getEntities(ent.$Ship, (s: other, _: ent.Ship) -> {
      if (reg1.status.constructorIndex == 1) {
        var b = reg1.status.0;
        if (b == s.0) {
          // get_owner@8835
          // get_game@8357
        }
        if (reg1.get_owner() == s.1.get_game().me.selfCorpo) {
        }
        return false;
      }
      return false;
    }.<none>, true).length > 0) {
      if (reg1.get_game().getEntities(ent.$Ship, (s: other, _: ent.Ship) -> {
        if (reg1.status.constructorIndex == 1) {
          var b = reg1.status.0;
          if (b == s.0) {
            // get_owner@8835
            // get_game@8357
          }
          if (reg1.get_owner() == s.1.get_game().me.selfCorpo) {
          }
          return false;
        }
        return false;
      }.<none>, true).length <= 0) {
        var s = null;
      }
      s = reg1.get_game().getEntities(ent.$Ship, (s: other, _: ent.Ship) -> {
        if (reg1.status.constructorIndex == 1) {
          var b = reg1.status.0;
          if (b == s.0) {
            // get_owner@8835
            // get_game@8357
          }
          if (reg1.get_owner() == s.1.get_game().me.selfCorpo) {
          }
          return false;
        }
        return false;
      }.<none>, true).array[0];
      0++;
      // push@64
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-editor-startup-popup", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-editor-startup-popup", null);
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
    while (ships.length > 0) {
      if (ships.length <= 0) {
        s = null;
      }
      s = ships.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "LoadShip";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // getButtonStyle@26826
      var __attrib = reg1.getButtonStyle(s);
      // set_style@10281
      // initStyle@3802
      tmp.initStyle("style", __attrib);
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = s;
      // closure : <none>@26831
      tmp.obj.onClick = (_: other) -> {
        // chooseShip@26827
        reg0.0.chooseShip(reg0.1);
      };
      // getName@8993
      // set_text@10293
    }
    if (ships.length == 1) {
      if (ships.length <= 0) {
      }
      // chooseShip@26827
      reg1.chooseShip(ships.array[0]);
    }
  }

  function getButtonStyle(_: ent.Ship): other {
    // getDockingAccess@9056
    if (ship.getDockingAccess() != null) {
    }
    if (null != null) {
      if (null == 63) {
        return [unknown enum variant];
      }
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

static function <none>(s: other, _: ent.Ship): Bool {
  if (reg1.status.constructorIndex == 1) {
    var b = reg1.status.0;
    if (b == s.0) {
      // get_owner@8835
      // get_game@8357
    }
    if (reg1.get_owner() == s.1.get_game().me.selfCorpo) {
    }
    return false;
  }
  return false;
}

static function <none>(_: other) {
  // chooseShip@26827
  reg0.0.chooseShip(reg0.1);
}

