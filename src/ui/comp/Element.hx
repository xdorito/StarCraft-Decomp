// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Element extends ui.comp.BaseElement {
  var enable: Bool;
  var pulsing: Bool;
  var tipPosition: other;
  var propagateOver: Bool;
  var disableOver: Bool;
  var overIfDisable: Bool;
  var soundEnable: Bool;
  var tipText: <none>;
  var draggable: Bool;
  var dragInfo: other;
  static var ref: domkit.CompElement;

  dynamic function onOver() {}

  dynamic function onRelease() {}

  dynamic function onClick() {}

  dynamic function onOut() {}

  dynamic function onStartDrag() {}

  dynamic function onPush() {}

  dynamic function onMove() {}

  dynamic function onStopDrag() {}

  dynamic function onRightClick() {}

  dynamic function getTipContent(): h2d.Object {
    if (this.tipText != null) {
      // text@13708
      return ui.$BaseUI.current.text(this.tipText, null);
    }
    return null;
  }

  dynamic function onUpdateDrag(globalPos: h2d.col.PointImpl, _: h2d.col.PointImpl) {}

  static function __constructor__(parent: ui.comp.Element, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@8647
      this.getTipContent = this.getTipContent;
    }
    if (this.onClick == null) {
      // closure : onClick@8651
      this.onClick = this.onClick;
    }
    if (this.onPush == null) {
      // closure : onPush@8652
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@8653
      this.onRelease = this.onRelease;
    }
    if (this.onRightClick == null) {
      // closure : onRightClick@8654
      this.onRightClick = this.onRightClick;
    }
    if (this.onOver == null) {
      // closure : onOver@8655
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@8656
      this.onOut = this.onOut;
    }
    if (this.onStartDrag == null) {
      // closure : onStartDrag@8657
      this.onStartDrag = this.onStartDrag;
    }
    if (this.onUpdateDrag == null) {
      // closure : onUpdateDrag@8658
      this.onUpdateDrag = this.onUpdateDrag;
    }
    if (this.onStopDrag == null) {
      // closure : onStopDrag@8659
      this.onStopDrag = this.onStopDrag;
    }
    if (this.onMove == null) {
      // closure : onMove@8660
      this.onMove = this.onMove;
    }
    this.dragInfo = null;
    this.draggable = false;
    this.soundEnable = true;
    this.overIfDisable = false;
    this.disableOver = false;
    this.propagateOver = false;
    this.tipPosition = [unknown enum variant];
    this.pulsing = false;
    this.enable = true;
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("element", null);
    }
    // set_enableInteractive@8338
    this.interactive.enableRightButton = true;
    // closure : <none>@18869
    this.interactive.onClick = this.<none>;
    // closure : <none>@18870
    this.interactive.onOver = this.<none>;
    // closure : <none>@18871
    this.interactive.onPush = this.<none>;
    // closure : <none>@18872
    this.interactive.onRelease = this.<none>;
    // closure : <none>@18873
    this.interactive.onOut = this.<none>;
    // closure : <none>@18874
    this.interactive.onCheck = this.<none>;
    this.interactive.onMove = this.<none>;
  }

  function isDragging(): Bool {
    if (this.dragInfo != null) {
    }
    return false;
  }

  function stopDrag() {
    if (this.dragInfo != null) {
      this.dragInfo = null;
      this.onStopDrag();
    }
  }

  function get_interact(): Bool {
    return this.enableInteractive;
  }

  function set_interact(_: Bool): Bool {
    // set_enableInteractive@8338
    return this.set_enableInteractive(b);
  }

  function playSfx(_: <none>) {
    if (this.soundEnable) {
      // playSfx@13683
    }
  }

  function getSoundParams(): haxe.ds.StringMap {
    // getWindow@8358
    var win = this.getWindow(null);
    if (win == null) {
    } else {
      // getClass@15771
      // getClassName@15770
      // split@7
      // pop@63
    }
    // set@533
    new haxe.ds.StringMap@137().set("WindowID", getClassName(getClass(win)).split(".").pop());
    return new haxe.ds.StringMap@137();
  }

  function set_draggable(_: Bool): Bool {
    if (!b) {
      // stopDrag@8640
      this.stopDrag();
    }
    this.draggable = b;
    return b;
  }

  function getRawTipContent(): h2d.Object {
    return this.getTipContent();
  }

  function set_tipText(_: <none>): <none> {
    if (this.tipText == t) {
      return t;
    }
    this.tipText = t;
    // refreshTip@8650
    this.refreshTip();
    return t;
  }

  function removeTip() {
    // removeTip@13696
    ui.$BaseUI.current.removeTip(this);
  }

  function refreshTip() {
    // removeTip@8649
    this.removeTip();
    if (this.interactive != null) {
      // isOver@3765
      if (this.interactive.isOver()) {
        this.interactive.onOver(null);
      }
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    if (this.pulsing) {
      // math_cos@16700
    }
    this.alpha = 0.5 + math_cos(ctx.time * 8) * 0.5;
    if (this.dragInfo != null) {
      var mousePos = new h2d.col.PointImpl@447(reg6, 0.5 + math_cos(ctx.time * 8) * 0.5);
      var delta = new h2d.col.PointImpl@447(mousePos.x - this.dragInfo.prevX, mousePos.y - this.dragInfo.prevY);
      this.onUpdateDrag(delta, mousePos);
      this.dragInfo.prevX = mousePos.x;
      this.dragInfo.prevY = mousePos.y;
    }
  }

  function set_pulsing(_: Bool): Bool {
    if (!b) {
      if (this.pulsing) {
        this.alpha = 1;
      }
    }
    this.pulsing = b;
    return b;
  }

  function set_enable(_: Bool): Bool {
    if (this.enable == b) {
      return b;
    }
    if (!b) {
      if (this.dom != null) {
        // set_active@3799
        if (!this.overIfDisable) {
          // set_hover@3798
        }
      }
    }
    if (this.dom != null) {
      // toggleClass@3797
      this.dom.toggleClass("disabled", !b);
    }
    this.enable = b;
    return b;
  }

  function addShaderRec(_: hxsl.Shader) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var addRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = addRec;
    // closure : <none>@18875
    if (addRec.length <= 0) {
      // __expand@84
      addRec.__expand(0);
    }
    addRec.array[0] = (o: other, _: h2d.Object) -> {
      // check@14
      var d = if (h2d.$Drawable.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (d != null) {
        // addShader@3336
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          var c = null;
        }
        c = reg1.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](c);
      }
    };
    if (addRec.length <= 0) {
    }
    addRec.array[0](this);
  }

  function removeShaderRec(_: hxsl.Shader) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var removeRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = removeRec;
    // closure : <none>@18876
    if (removeRec.length <= 0) {
      // __expand@84
      removeRec.__expand(0);
    }
    removeRec.array[0] = (o: other, _: h2d.Object) -> {
      // check@14
      var d = if (h2d.$Drawable.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (d != null) {
        // removeShader@3337
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          var c = null;
        }
        c = reg1.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](c);
      }
    };
    if (removeRec.length <= 0) {
    }
    removeRec.array[0](this);
  }
}

class ui.comp.$Element extends hl.Class {
  var ref: domkit.CompElement;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@8647
      this.getTipContent = this.getTipContent;
    }
    if (this.onClick == null) {
      // closure : onClick@8651
      this.onClick = this.onClick;
    }
    if (this.onPush == null) {
      // closure : onPush@8652
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@8653
      this.onRelease = this.onRelease;
    }
    if (this.onRightClick == null) {
      // closure : onRightClick@8654
      this.onRightClick = this.onRightClick;
    }
    if (this.onOver == null) {
      // closure : onOver@8655
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@8656
      this.onOut = this.onOut;
    }
    if (this.onStartDrag == null) {
      // closure : onStartDrag@8657
      this.onStartDrag = this.onStartDrag;
    }
    if (this.onUpdateDrag == null) {
      // closure : onUpdateDrag@8658
      this.onUpdateDrag = this.onUpdateDrag;
    }
    if (this.onStopDrag == null) {
      // closure : onStopDrag@8659
      this.onStopDrag = this.onStopDrag;
    }
    if (this.onMove == null) {
      // closure : onMove@8660
      this.onMove = this.onMove;
    }
    this.dragInfo = null;
    this.draggable = false;
    this.soundEnable = true;
    this.overIfDisable = false;
    this.disableOver = false;
    this.propagateOver = false;
    this.tipPosition = [unknown enum variant];
    this.pulsing = false;
    this.enable = true;
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("element", null);
    }
    // set_enableInteractive@8338
    this.interactive.enableRightButton = true;
    // closure : <none>@18869
    this.interactive.onClick = this.<none>;
    // closure : <none>@18870
    this.interactive.onOver = this.<none>;
    // closure : <none>@18871
    this.interactive.onPush = this.<none>;
    // closure : <none>@18872
    this.interactive.onRelease = this.<none>;
    // closure : <none>@18873
    this.interactive.onOut = this.<none>;
    // closure : <none>@18874
    this.interactive.onCheck = this.<none>;
    this.interactive.onMove = this.<none>;
  }
}

static function <none>(e: ui.comp.Element, _: hxd.Event) {
  if (reg1.button == 0) {
  }
  if (e.enable) {
    e.onClick();
  } else {
    if (reg1.button == 1) {
      if (e.enable) {
        e.onRightClick();
      }
    }
  }
}

static function <none>(e: ui.comp.Element, _: hxd.Event) {
  var tip = e.maxWidth();
  if (tip != null) {
    // setTip@13695
  }
  if (!e.enable) {
  }
  if (e.overIfDisable) {
    if (e.dom != null) {
      // set_hover@3798
    }
  }
  e.onOver();
}

static function <none>(e: ui.comp.Element, _: hxd.Event) {
  if (e.enable) {
  }
  if (reg1.button != 0) {
    return;
  }
  if (e.dom != null) {
    // set_active@3799
  }
  if (e.draggable) {
    // get_mouseX@3177
    var startDragPos.x = ui.$BaseUI.current.s2d.get_mouseX();
    // get_mouseY@3178
    var startDragPos.y = ui.$BaseUI.current.s2d.get_mouseY();
    e.dragInfo = {prevX: startDragPos.x, prevY: startDragPos.y, startX: startDragPos.x, startY: startDragPos.y};
    e.onStartDrag();
  }
  e.onPush();
}

static function <none>(e: ui.comp.Element, _: hxd.Event) {
  if (e.enable) {
  }
  if (reg1.button != 0) {
    return;
  }
  if (e.dom != null) {
    // set_active@3799
  }
  // stopDrag@8640
  e.stopDrag();
  e.onRelease();
}

static function <none>(_: ui.comp.Element, _: hxd.Event) {
  // removeTip@8649
  _.removeTip();
  if (!_.enable) {
  }
  if (_.overIfDisable) {
    if (_.dom != null) {
      // set_hover@3798
    }
  }
  _.onOut();
}

static function <none>(e: ui.comp.Element, _: hxd.Event) {
  if (e.disableOver) {
    reg1.cancel = true;
    return;
  }
  if (e.propagateOver) {
    reg1.propagate = true;
  }
  if (reg1.kind == [unknown enum variant]) {
    e.onMove();
  }
}

static function <none>(o: other, _: h2d.Object) {
  // check@14
  var d = if (h2d.$Drawable.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (d != null) {
    // addShader@3336
  }
  while (reg1.children.length > 0) {
    reg12++;
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    if (o.1.length <= 0) {
    }
    o.1.array[0](c);
  }
}

static function <none>(o: other, _: h2d.Object) {
  // check@14
  var d = if (h2d.$Drawable.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (d != null) {
    // removeShader@3337
  }
  while (reg1.children.length > 0) {
    reg12++;
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    if (o.1.length <= 0) {
    }
    o.1.array[0](c);
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Element {
  return new ui.comp.Element@1100(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Element, v: Bool) {}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Element, v: Bool) {
  // set_pulsing@8662
}

static function <none>(o: ui.comp.Element, v: other) {
  o.tipPosition = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: ui.comp.Element, v: Bool) {
  o.propagateOver = v;
}

static function <none>(o: ui.comp.Element, v: Bool) {
  o.disableOver = v;
}

static function <none>(o: ui.comp.Element, v: Bool) {
  o.overIfDisable = v;
}

static function <none>(o: ui.comp.Element, v: Bool) {
  o.soundEnable = v;
}

static function <none>(o: ui.comp.Element, v: Bool) {
  // set_interact@8642
}

