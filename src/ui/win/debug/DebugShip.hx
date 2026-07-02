// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugShip extends hl.Class {
  var ref: domkit.CompDebugShip;

  dynamic function __constructor__(_: ent.Ship) {
    this.ship = ship;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
  }
}

class ui.win.debug.DebugShip extends ui.Window {
  var ship: ent.Ship;
  static var ref: domkit.CompDebugShip;

  static function __constructor__(ship: ui.win.debug.DebugShip, _: ent.Ship) {
    this.ship = ship;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
  }

  function toggleLight(b: h3d.scene.pbr.Light, _: Bool) {
    if (b) {
    }
    light.power = 0;
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-ship", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-ship", null);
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
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lights"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    while (this.ship.lights.lights.length > 0) {
      if (this.ship.lights.lights.length <= 0) {
        var l = null;
      }
      l = this.ship.lights.lights.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = l.name;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_checked@15378
      // closure capture
      <construct0>().0 = l;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22237
      tmp.obj.onChange = (b: other, _: Bool) -> {
        // toggleLight@22234
        b.1.toggleLight(b.0, reg1);
      };
    }
  }
}

static function <none>(b: other, _: Bool) {
  // toggleLight@22234
  b.1.toggleLight(b.0, reg1);
}

