// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$SegmentHud extends hl.Class {
  var ref: domkit.CompSegmentHud;

  dynamic function __constructor__(ui: other, _: ui.BaseUI) {
    // __constructor__@11063
    __constructor__(this, seg.gfx, ui);
    var ship = $Game._inst.me.lastShip;
    // getTravelCost@9101
    var cost = ship.getTravelCost(seg.from, seg.to);
    this.ico = null;
    this.toasts = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("segment-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("segment-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    if (cost != -1) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cost"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "FTOil";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "ico"});
      this.ico = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "toasts";
    new dynobj@10325()["id"] = "toasts";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.toasts = tmp.obj;
    if (this.ico != null) {
      this.ico.tipType = [unknown enum variant];
    }
    // getAttributes@5547
    // getAttributes@5547
    // concat@60
    var attribs = seg.from.getAttributes(seg.to).concat(seg.to.getAttributes(seg.from));
    while (attribs.length > 0) {
      if (attribs.length <= 0) {
      }
      var i = 0;
      i++;
      var attr = attribs.array[0];
      while (reg38.length - 1 > i + 1) {
        var j = i + 1;
        j++;
        if (reg38.length <= j) {
        }
        if (attr.id == reg38.array[j].id) {
          // splice@69
        }
      }
      if (attr.props.flags && 1 << 0 != 0) {
        continue;
      }
      if (attr.icon != null) {
      }
    }
    if (this.toasts.children.length > 0) {
    }
    this.firstFrame = false;
    this.alpha = 0;
    this.alphaTarget = 1;
  }
}

class ui.win.menu.galaxy.$SegmentInspector extends hl.Class {
  var ref: domkit.CompSegmentInspector;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.attributesCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("segment-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("segment-inspector", null);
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
    new dynobj@10325()["class"] = "attributes-cont";
    new dynobj@10325()["id"] = "attributes-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.attributesCont = tmp.obj;
    // getAttributes@5547
    // getAttributes@5547
    // concat@60
    var attribs = seg.from.getAttributes(seg.to).concat(seg.to.getAttributes(seg.from));
    while (attribs.length > 0) {
      if (attribs.length <= 0) {
      }
      var i = 0;
      i++;
      var attr = attribs.array[0];
      while (reg26.length - 1 > i + 1) {
        var j = i + 1;
        j++;
        if (reg26.length <= j) {
        }
        if (attr.id == reg26.array[j].id) {
          // splice@69
        }
      }
      if (attr.props.flags && 1 << 0 != 0) {
        continue;
      }
      if (attr.icon != null) {
      }
      if (attr.props.desc != null) {
        var t = new ui.comp.FmtText@1123(this.attributesCont);
      }
    }
    if (this.attributesCont.children.length == 0) {
    }
  }
}

class ui.win.menu.galaxy.$GalaxyInspector extends hl.Class {
  var ref: domkit.CompGalaxyInspector;

  dynamic function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-inspector", null);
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

class ui.win.menu.galaxy.$GalaxyOverlay extends hl.Class {
  var ref: domkit.CompGalaxyOverlay;

  dynamic function __constructor__(parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    this.galaxyMap = galaxyMap;
    // __constructor__@8666
    __constructor__(reg3, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-overlay", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-overlay", null);
    }
    while (galaxyMap.bodies.length > 0) {
      if (galaxyMap.bodies.length <= 0) {
        var b = null;
      }
      b = galaxyMap.bodies.array[0];
      0++;
      // check@14
      if (ui.win.menu.galaxy.$GalaxyStar.check(b)) {
        var star = b;
      }
      star = null;
      if (star == null) {
        continue;
      }
      // closure capture
      <construct0>().0 = galaxyMap;
      // closure capture
      <construct0>().1 = b;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@24146
      b.interact.onOver = (e: other, _: hxd.Event) -> {
        if (e.1.inspectable()) {
          // isInTransition@19076
          if (!e.0.isInTransition()) {
          }
        }
        if (e.0.currentMode.constructorIndex != 0) {
          return;
        }
        if (e.2.inspector != null) {
          // removeChild@8327
          e.2.removeChild(e.2.inspector);
        }
        if (e.2.segInspector != null) {
          // removeChild@8327
          e.2.removeChild(e.2.segInspector);
        }
        e.2.inspector = new ui.win.menu.galaxy.GalaxyInspector@11770(e.1, e.0, e.2);
        // set_hoveredBody@19064
      };
      // closure capture
      <construct0>().0 = galaxyMap;
      // closure capture
      <construct0>().1 = b;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@24147
      b.interact.onOut = (e: other, _: hxd.Event) -> {
        // set_hoveredBody@19064
        if (e.1.inspectable()) {
          // isInTransition@19076
          if (!e.0.isInTransition()) {
            if (e.0.currentMode.constructorIndex == 0) {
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
      if (b.interact.isOver()) {
        b.interact.onOver(null);
      }
    }
  }
}

class ui.win.menu.galaxy.GalaxyOverlay extends ui.comp.Element {
  var galaxyMap: ui.win.menu.galaxy.Galaxy;
  var inspector: ui.win.menu.galaxy.GalaxyInspector;
  var segInspector: ui.win.menu.galaxy.SegmentInspector;
  var segHud: ui.win.menu.galaxy.SegmentHud;
  static var ref: domkit.CompGalaxyOverlay;

  static function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyOverlay, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    this.galaxyMap = galaxyMap;
    // __constructor__@8666
    __constructor__(reg3, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-overlay", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-overlay", null);
    }
    while (galaxyMap.bodies.length > 0) {
      if (galaxyMap.bodies.length <= 0) {
        var b = null;
      }
      b = galaxyMap.bodies.array[0];
      0++;
      // check@14
      if (ui.win.menu.galaxy.$GalaxyStar.check(b)) {
        var star = b;
      }
      star = null;
      if (star == null) {
        continue;
      }
      // closure capture
      <construct0>().0 = galaxyMap;
      // closure capture
      <construct0>().1 = b;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@24146
      b.interact.onOver = (e: other, _: hxd.Event) -> {
        if (e.1.inspectable()) {
          // isInTransition@19076
          if (!e.0.isInTransition()) {
          }
        }
        if (e.0.currentMode.constructorIndex != 0) {
          return;
        }
        if (e.2.inspector != null) {
          // removeChild@8327
          e.2.removeChild(e.2.inspector);
        }
        if (e.2.segInspector != null) {
          // removeChild@8327
          e.2.removeChild(e.2.segInspector);
        }
        e.2.inspector = new ui.win.menu.galaxy.GalaxyInspector@11770(e.1, e.0, e.2);
        // set_hoveredBody@19064
      };
      // closure capture
      <construct0>().0 = galaxyMap;
      // closure capture
      <construct0>().1 = b;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@24147
      b.interact.onOut = (e: other, _: hxd.Event) -> {
        // set_hoveredBody@19064
        if (e.1.inspectable()) {
          // isInTransition@19076
          if (!e.0.isInTransition()) {
            if (e.0.currentMode.constructorIndex == 0) {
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
      if (b.interact.isOver()) {
        b.interact.onOver(null);
      }
    }
  }

  function showSegmentInspector(_: other) {
    // isInTransition@19076
    if (!this.galaxyMap.isInTransition()) {
    }
    if (this.galaxyMap.currentMode.constructorIndex != 0) {
      return;
    }
    if (this.inspector != null) {
      // removeChild@8327
      this.removeChild(this.inspector);
    }
    if (this.segInspector != null) {
      // removeChild@8327
      this.removeChild(this.segInspector);
    }
    if ($Main.PREFS.keepTips) {
      if (this.segHud != null) {
        if (this.segHud != null) {
          if (this.segHud.parent != null) {
            this.segHud.parent.visible(this.segHud);
          }
        }
      }
    }
    this.segInspector = new ui.win.menu.galaxy.SegmentInspector@11771(seg, this);
    this.segHud = new ui.win.menu.galaxy.SegmentHud@11772(seg, this.galaxyMap.innerUi);
  }

  function hideSegmentInspector() {
    // isInTransition@19076
    if (!this.galaxyMap.isInTransition()) {
      if (this.galaxyMap.currentMode.constructorIndex == 0) {
      }
    }
    if ($Main.PREFS.keepTips) {
      return;
    }
    // removeChild@8327
    this.removeChild(this.segInspector);
    this.segInspector = null;
    if (this.segHud != null) {
      this.segHud.alphaTarget = 0;
    }
    this.segHud = null;
  }
}

class ui.win.menu.galaxy.SegmentHud extends ui.comp.Hud {
  var ico: ui.comp.Icon;
  var toasts: h2d.Flow;
  static var ref: domkit.CompSegmentHud;

  static function __constructor__(seg: ui.win.menu.galaxy.SegmentHud, ui: other, _: ui.BaseUI) {
    // __constructor__@11063
    __constructor__(this, seg.gfx, ui);
    var ship = $Game._inst.me.lastShip;
    // getTravelCost@9101
    var cost = ship.getTravelCost(seg.from, seg.to);
    this.ico = null;
    this.toasts = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("segment-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("segment-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    if (cost != -1) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cost"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "FTOil";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "ico"});
      this.ico = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "toasts";
    new dynobj@10325()["id"] = "toasts";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.toasts = tmp.obj;
    if (this.ico != null) {
      this.ico.tipType = [unknown enum variant];
    }
    // getAttributes@5547
    // getAttributes@5547
    // concat@60
    var attribs = seg.from.getAttributes(seg.to).concat(seg.to.getAttributes(seg.from));
    while (attribs.length > 0) {
      if (attribs.length <= 0) {
      }
      var i = 0;
      i++;
      var attr = attribs.array[0];
      while (reg38.length - 1 > i + 1) {
        var j = i + 1;
        j++;
        if (reg38.length <= j) {
        }
        if (attr.id == reg38.array[j].id) {
          // splice@69
        }
      }
      if (attr.props.flags && 1 << 0 != 0) {
        continue;
      }
      if (attr.icon != null) {
      }
    }
    if (this.toasts.children.length > 0) {
    }
    this.firstFrame = false;
    this.alpha = 0;
    this.alphaTarget = 1;
  }

  function get_fadeInSpeed(): Float {
    return 8;
  }

  function get_fadeOutSpeed(): Float {
    return 5;
  }

  function sync(_: h2d.RenderContext) {
    // sync@11061
    this.sync(ctx);
    if (this.alphaTarget == 0) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyInspector {
  return new ui.win.menu.galaxy.GalaxyInspector@11770(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(e: other, _: hxd.Event) {
  if (e.1.inspectable()) {
    // isInTransition@19076
    if (!e.0.isInTransition()) {
    }
  }
  if (e.0.currentMode.constructorIndex != 0) {
    return;
  }
  if (e.2.inspector != null) {
    // removeChild@8327
    e.2.removeChild(e.2.inspector);
  }
  if (e.2.segInspector != null) {
    // removeChild@8327
    e.2.removeChild(e.2.segInspector);
  }
  e.2.inspector = new ui.win.menu.galaxy.GalaxyInspector@11770(e.1, e.0, e.2);
  // set_hoveredBody@19064
}

static function <none>(e: other, _: hxd.Event) {
  // set_hoveredBody@19064
  if (e.1.inspectable()) {
    // isInTransition@19076
    if (!e.0.isInTransition()) {
      if (e.0.currentMode.constructorIndex == 0) {
      }
    }
  }
  if ($Main.PREFS.keepTips) {
    return;
  }
  // removeChild@8327
  e.2.removeChild(e.2.inspector);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyOverlay {
  return new ui.win.menu.galaxy.GalaxyOverlay@11769(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.SegmentInspector {
  return new ui.win.menu.galaxy.SegmentInspector@11771(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

