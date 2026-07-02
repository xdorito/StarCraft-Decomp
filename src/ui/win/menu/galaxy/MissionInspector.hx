// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$MissionInspector extends hl.Class {
  var ref: domkit.CompMissionInspector;

  dynamic function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    var missions = <none>(alloc_array([missing expr], 0));
    // check@14
    var system = if (ent.$System.check(gBody.sp)) {
      gBody.sp;
    } else {
      null;
    };
    missions = if (system != null) {
      // alloc_array@333
      // <none>@334
      while (galaxyMap.missions.length > 0) {
        if (galaxyMap.missions.length <= 0) {
        }
        0++;
        if (galaxyMap.missions.array[0].target.<field45>() == system) {
          // push@64
        }
      }
      <none>(alloc_array([missing expr], 0));
    } else {
      // alloc_array@333
      // <none>@334
      while (galaxyMap.missions.length > 0) {
        if (galaxyMap.missions.length <= 0) {
        }
        0++;
        if (galaxyMap.missions.array[0].target == gBody.sp) {
          // push@64
        }
      }
      <none>(alloc_array([missing expr], 0));
    };
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("mission-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("mission-inspector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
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
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (missions.length > 0) {
      if (missions.length <= 0) {
        var m = null;
      }
      m = missions.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.MissionInspector {
  return new ui.win.menu.galaxy.MissionInspector@11780(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

