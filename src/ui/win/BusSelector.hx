// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$BusSelector extends hl.Class {
  var ref: domkit.CompBusSelector;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.BusSelector extends ui.Window {
  var buttons: hl.types.ArrayObj;
  static var ref: domkit.CompBusSelector;

  static function __constructor__(_: ui.win.BusSelector) {
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    this.init();
    // get_game@8357
    // getService@12765
    var service = this.get_game().state.getService(st.service.$EnterLeave);
    // get_game@8357
    // getBusLocations@16997
    var locations = service.getBusLocations(this.get_game().me);
    // alloc_array@333
    // <none>@334
    this.buttons = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("bus-selector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("bus-selector", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "locations gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    while (locations.length > 0) {
      if (locations.length <= 0) {
        var l = null;
      }
      l = locations.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "location"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "buttons"});
      // push@64
      // set_text@10293
      // get_game@8357
      var __attrib = true;
      __attrib = false;
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      // closure capture
      <construct0>().0 = l.target;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@19756
      tmp.obj.onClick = (_: other) -> {
        // goto@19754
        reg0.1.goto(reg0.0);
      };
      // closure : <none>@19757
      tmp.obj.confirmTextFun = l.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = l.cost;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
  }

  function goto(_: ent.SpaceObject) {
    // get_game@8357
    // getService@12765
    // closure : <none>@19758
    // travelWithBus@17003
    this.get_game().state.getService(st.service.$EnterLeave).travelWithBus(target, this.<none>);
  }
}

static function <none>(_: other) {
  // goto@19754
  reg0.1.goto(reg0.0);
}

static function <none>(_: other): <none> {
  return $Texts.ui_bus_confirm({name: reg0.target.<field86>()});
}

static function <none>(success: ui.win.BusSelector, _: Bool) {
  if (!reg1) {
    // rebuild@10243
    success.rebuild();
    return;
  }
  if (success != null) {
    if (success.parent != null) {
      success.parent.visible(success);
    }
  }
  // get_game@8357
  // syncControllers@4971
  success.get_game().syncControllers(null);
}

