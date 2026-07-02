// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugInterp extends hl.Class {

  dynamic function __constructor__(_: Dynamic) {
    // __constructor__@10000
    __constructor__(this);
    // fields@15986
    while (fields(vars).length > 0) {
      if (fields(vars).length <= 0) {
        var v = null;
      }
      v = fields(vars).array[0];
      0++;
      // field@15987
      // set@533
      this.variables.set(v, field(vars, v));
    }
  }
}

class ui.win.debug.DebugInterp extends hscript.Interp {

  static function __constructor__(vars: ui.win.debug.DebugInterp, _: Dynamic) {
    // __constructor__@10000
    __constructor__(this);
    // fields@15986
    while (fields(vars).length > 0) {
      if (fields(vars).length <= 0) {
        var v = null;
      }
      v = fields(vars).array[0];
      0++;
      // field@15987
      // set@533
      this.variables.set(v, field(vars, v));
    }
  }

  function resolve(_: <none>): Dynamic {
    // get@532
    var v = this.variables.get(id);
    if (v == null) {
      // exists@534
      if (!this.variables.exists(id)) {
        // resolveClass@16335
        v = resolveClass(id);
        if (v != null) {
          return v;
        }
        // resolveEnum@16336
        var e = resolveEnum(id);
        if (e != null) {
          return e;
        }
        throw [missing expr]
      }
    }
    return v;
  }
}

class ui.win.debug.$DebugEval extends hl.Class {
  var ref: domkit.CompDebugEval;

  dynamic function __constructor__() {
    this.historyPos = 0;
    // alloc_array@333
    // <none>@334
    this.history = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // getPointedEntity@21800
    this.pointedEntity = this.getPointedEntity();
    // get_game@8357
    // get_game@8357
    // get_game@8357
    this.interp = new ui.win.debug.DebugInterp@2178({game: this.get_game(), me: this.get_game().me, pointedEntity: this.pointedEntity, ship: this.get_game().me.currentShip});
  }
}

class ui.win.debug.DebugEval extends ui.Window {
  var interp: ui.win.debug.DebugInterp;
  var pointedEntity: ent.Entity;
  var history: hl.types.ArrayObj;
  var historyPos: Int;
  var serverCheckbox: ui.comp.Checkbox;
  var text: h2d.TextInput;
  var preview: ui.comp.FmtText;
  var gscroll: h2d.Flow;
  var log: ui.comp.FmtText;
  static var ref: domkit.CompDebugEval;

  static function __constructor__(_: ui.win.debug.DebugEval) {
    this.historyPos = 0;
    // alloc_array@333
    // <none>@334
    this.history = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // getPointedEntity@21800
    this.pointedEntity = this.getPointedEntity();
    // get_game@8357
    // get_game@8357
    // get_game@8357
    this.interp = new ui.win.debug.DebugInterp@2178({game: this.get_game(), me: this.get_game().me, pointedEntity: this.pointedEntity, ship: this.get_game().me.currentShip});
  }

  function init() {
    // init@10236
    this.init();
    this.serverCheckbox = null;
    this.text = null;
    this.preview = null;
    this.gscroll = null;
    this.log = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-eval", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-eval", null);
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
    alloc_array([missing expr], 1)[0] = "Server";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "serverCheckbox"});
    this.serverCheckbox = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
    // closure : onTextInputKeyDown@21795
    tmp.obj.onKeyDown = this.onTextInputKeyDown;
    // closure : onChange@21798
    tmp.obj.onChange = this.onChange;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "preview"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "preview"});
    this.preview = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll";
    new dynobj@10325()["id"] = "gscroll";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gscroll = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "log"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "log"});
    this.log = tmp.obj;
    // set_enableModal@10234
    // set_enableClose@10232
    // focus@12341
    this.text.focus();
  }

  function onTextInputKeyDown(_: hxd.Event) {
    switch (e.keyCode) {
      case 13:
        var cmd = this.text.text;
        // closure capture
        <construct0>().0 = e;
        // closure capture
        <construct0>().1 = this;
        // closure capture
        <construct0>().2 = cmd;
        // closure : <none>@21802
        // eval@21797
        this.eval(cmd, false, (v: other, isError: <none>, _: Bool) -> {
          // split@7
          while (isError.split("
").length > 0) {
            if (isError.split("
").length <= 0) {
              var l = null;
            }
            l = isError.split("
").array[0];
            0++;
            // htmlEscape@16268
            var str = htmlEscape(l, null);
            // isServer@21796
            if (v.1.isServer()) {
            }
            // __add__@21
            // htmlEscape@16268
            // __add__@21
            // __add__@21
            if (reg2) {
              // __add__@21
              // __add__@21
            }
            // __add__@21
            // __add__@21
            // __add__@21
            // set_text@8414
          }
          v.0.cancel = true;
          // closure : <none>@21803
          // delay@2867
        });
        // push@64
        this.historyPos = this.history.length;
      case 38:
        if (0 > this.historyPos - 1) {
        }
        this.historyPos = this.historyPos - 1;
        var s = if (this.history.length <= this.historyPos) {
          null;
        } else {
          this.history.array[this.historyPos];
        };
        if (s != null) {
          // set_text@12331
          this.text.cursorIndex = this.text.text.length;
        }
      case 40:
        if (this.historyPos + 1 > this.history.length) {
        }
        this.historyPos = this.historyPos + 1;
        s = if (this.history.length <= this.historyPos) {
          null;
        } else {
          this.history.array[this.historyPos];
        };
        if (s != null) {
          // set_text@12331
        } else {
          // set_text@12331
        }
        this.text.cursorIndex = this.text.text.length;
    }
  }

  function isServer(): Bool {
    return this.serverCheckbox.checked;
  }

  function eval(isPreview: <none>, onResult: Bool, _: Function) {
    if (onResult == null) {
      // closure : <none>@21804
      onResult = (a: <none>, b: Bool) -> {
      };
    }
    // isServer@21796
    if (this.isServer()) {
      var pe = if (this.pointedEntity.databaseFlags && 2 == 0) {
        this.pointedEntity;
      } else {
        null;
      };
      // get_game@8357
      // closure : <none>@21805
      // adminEval@12857
      adminEval(this.get_game().state, code, isPreview, pe, onResult.<none>);
    } else {
      var ret = "";
      try {
        // parseString@17967
        var e = new hscript.Parser@5530().parseString(code, null, null);
        // execute@9975
        // string@388
        ret = string(this.interp.execute(e));
      }
      // caught@2493
      var ex = caught(this.interp.execute(e)).__exceptionMessage();
      // string@388
      onResult(string(ex), true);
      onResult(ret, false);
    }
  }

  function onChange() {
    // closure : <none>@21806
    // eval@21797
    this.eval(this.text.text, true, this.<none>);
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // get_game@8357
    // adminEvalClose@12856
    this.get_game().state.adminEvalClose();
  }

  function getPointedEntity(): ent.Entity {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    var mePos.x = this.get_game().me.persona.x;
    var mePos.y = this.get_game().me.persona.y;
    var mePos.z = this.get_game().me.persona.z;
    // get_game@8357
    var meLookDir.x = 0;
    var meLookDir.y = 0;
    var meLookDir.z = 0;
    if (this.get_game().s3d.camera.directions == null) {
      this.get_game().s3d.camera.directions = new h3d.MatrixImpl@649();
    }
    if (this.get_game().s3d.camera.initFlag && 8 == 0) {
      // calcDirections@4116
      this.get_game().s3d.camera.calcDirections();
    }
    meLookDir.x = this.get_game().s3d.camera.directions._11;
    meLookDir.y = this.get_game().s3d.camera.directions._12;
    meLookDir.z = this.get_game().s3d.camera.directions._13;
    var ray = new h3d.col.Ray@1406();
    ray.px = mePos.x;
    ray.py = mePos.y;
    ray.pz = mePos.z;
    ray.lx = mePos.x + meLookDir.x - mePos.x;
    ray.ly = mePos.y + meLookDir.y - mePos.y;
    ray.lz = mePos.z + meLookDir.z - mePos.z;
    // normalize@7425
    ray.normalize();
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 1000000000000000000000000000000;
    0++;
    // allocF64@57
    var minD = allocF64(alloc_bytes(8), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var minE = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = minD;
    // closure capture
    <construct0>().1 = minE;
    // closure : <none>@21807
    // get_game@8357
    if ((cd: other, ce: Float, _: ent.Entity) -> {
      if (cd.0.length <= 0) {
      }
      if (cd.0.length <= 0) {
        // __expand@196
        cd.0.__expand(0);
      }
      cd.0.bytes[0 << 3] = ce;
      if (cd.1.length <= 0) {
        // __expand@84
        cd.1.__expand(0);
      }
      cd.1.array[0] = reg2;
      return true;
    } == null) {
    } else {
      // closure : <none>@21808
    }
    // rayIntersectionEx@5347
    var hitD = rayIntersectionEx(this.get_game().physics, ray, 100, null, (cd: other, ce: Float, _: ent.Entity) -> {
      if (cd.0.length <= 0) {
      }
      if (cd.0.length <= 0) {
        // __expand@196
        cd.0.__expand(0);
      }
      cd.0.bytes[0 << 3] = ce;
      if (cd.1.length <= 0) {
        // __expand@84
        cd.1.__expand(0);
      }
      cd.1.array[0] = reg2;
      return true;
    }.<none>);
    if (minE.length <= 0) {
    }
    return minE.array[0];
  }
}

static function <none>(_: other) {
  // set_text@12331
  // focus@12341
  reg0.1.text.focus();
  // get_textHeight@8395
  // set_scrollPosY@8302
}

static function <none>(v: other, isError: <none>, _: Bool) {
  // split@7
  while (isError.split("
").length > 0) {
    if (isError.split("
").length <= 0) {
      var l = null;
    }
    l = isError.split("
").array[0];
    0++;
    // htmlEscape@16268
    var str = htmlEscape(l, null);
    // isServer@21796
    if (v.1.isServer()) {
    }
    // __add__@21
    // htmlEscape@16268
    // __add__@21
    // __add__@21
    if (reg2) {
      // __add__@21
      // __add__@21
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // set_text@8414
  }
  v.0.cancel = true;
  // closure : <none>@21803
  // delay@2867
}

static function <none>(a: <none>, b: Bool) {}

static function <none>(r: Function, _: other) {
  r(reg1.v, reg1.isError);
}

static function <none>(v: ui.win.debug.DebugEval, isError: <none>, _: Bool) {
  // htmlEscape@16268
  // set_text@8414
  // toggleClass@3797
  v.preview.dom.toggleClass("error", reg2);
}

static function <none>(cd: other, ce: Float, _: ent.Entity): Bool {
  if (cd.0.length <= 0) {
  }
  if (cd.0.length <= 0) {
    // __expand@196
    cd.0.__expand(0);
  }
  cd.0.bytes[0 << 3] = ce;
  if (cd.1.length <= 0) {
    // __expand@84
    cd.1.__expand(0);
  }
  cd.1.array[0] = reg2;
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

