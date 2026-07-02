// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$SystemInspector extends hl.Class {
  var ref: domkit.CompSystemInspector;

  dynamic function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("system-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("system-inspector", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = body;
    alloc_array([missing expr], 2)[1] = galaxyMap.currentMode;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("galaxy-body-detail", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
  }
}

class ui.win.menu.galaxy.$SolarSystemOverlay extends hl.Class {
  var ref: domkit.CompSolarSystemOverlay;

  dynamic function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    this.galaxyMap = galaxyMap;
    // __constructor__@8666
    __constructor__(reg4, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("solar-system-overlay", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("solar-system-overlay", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = body;
    alloc_array([missing expr], 2)[1] = galaxyMap.currentMode;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("galaxy-body-detail", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // check@14
    var system = if (ent.$System.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    while (galaxyMap.bodies.length > 0) {
      if (galaxyMap.bodies.length <= 0) {
        var b = null;
      }
      b = galaxyMap.bodies.array[0];
      0++;
      if (b.sp.<field45>() != system) {
        continue;
      }
      var interact = b.interact;
      // closure capture
      <construct0>().0 = galaxyMap;
      // closure capture
      <construct0>().1 = b;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@27160
      interact.onOver = (e: other, _: hxd.Event) -> {
        if (e.1.inspectable()) {
          // isInTransition@19076
          if (!e.0.isInTransition()) {
          }
        }
        if (e.0.currentMode.constructorIndex != 1) {
          return;
        }
        if (e.2.inspector != null) {
          // removeChild@8327
          e.2.removeChild(e.2.inspector);
        }
        e.2.inspector = new ui.win.menu.galaxy.SystemInspector@11768(e.1, e.0, e.2);
        // set_hoveredBody@19064
      };
      // closure capture
      <construct0>().0 = galaxyMap;
      // closure capture
      <construct0>().1 = b;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@27161
      interact.onOut = (e: other, _: hxd.Event) -> {
        // set_hoveredBody@19064
        if (e.1.inspectable()) {
          // isInTransition@19076
          if (!e.0.isInTransition()) {
            if (e.0.currentMode.constructorIndex == 1) {
            }
          }
        }
        if ($Main.PREFS.keepTips) {
          return;
        }
        // removeChild@8327
        e.2.removeChild(e.2.inspector);
      };
      // isOver@3997
      if (interact.isOver()) {
        interact.onOver(null);
      }
    }
  }
}

static function <none>(e: other, _: hxd.Event) {
  if (e.1.inspectable()) {
    // isInTransition@19076
    if (!e.0.isInTransition()) {
    }
  }
  if (e.0.currentMode.constructorIndex != 1) {
    return;
  }
  if (e.2.inspector != null) {
    // removeChild@8327
    e.2.removeChild(e.2.inspector);
  }
  e.2.inspector = new ui.win.menu.galaxy.SystemInspector@11768(e.1, e.0, e.2);
  // set_hoveredBody@19064
}

static function <none>(e: other, _: hxd.Event) {
  // set_hoveredBody@19064
  if (e.1.inspectable()) {
    // isInTransition@19076
    if (!e.0.isInTransition()) {
      if (e.0.currentMode.constructorIndex == 1) {
      }
    }
  }
  if ($Main.PREFS.keepTips) {
    return;
  }
  // removeChild@8327
  e.2.removeChild(e.2.inspector);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.SolarSystemOverlay {
  return new ui.win.menu.galaxy.SolarSystemOverlay@11767(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.SystemInspector {
  return new ui.win.menu.galaxy.SystemInspector@11768(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

