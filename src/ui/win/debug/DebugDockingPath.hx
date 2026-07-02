// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$ConstInput extends hl.Class {
  var ref: domkit.CompConstInput;

  dynamic function __constructor__(v: <none>, onChange: Float, parent: Function, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.value = v;
    this.onChange = onChange;
    this.textInput = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("const-input", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("const-input", null);
    }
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
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text-input"});
    this.textInput = tmp.obj;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@12331
    // closure : onTextChange@20679
    tmp.obj.onChange = this.onTextChange;
  }
}

class ui.win.debug.$DebugDockingPath extends hl.Class {
  var ref: domkit.CompDebugDockingPath;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.ConstInput extends ui.comp.BaseElement {
  var value: Float;
  var onChange: Function;
  var textInput: h2d.TextInput;
  static var ref: domkit.CompConstInput;

  static function __constructor__(id: ui.win.debug.ConstInput, v: <none>, onChange: Float, parent: Function, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.value = v;
    this.onChange = onChange;
    this.textInput = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("const-input", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("const-input", null);
    }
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
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text-input"});
    this.textInput = tmp.obj;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@12331
    // closure : onTextChange@20679
    tmp.obj.onChange = this.onTextChange;
  }

  function onTextChange() {
    if (this.textInput.text == "") {
      return;
    }
    // parseFloat@390
    var v = parseFloat(this.textInput.text);
    // math_isnan@622
    if (math_isnan(v)) {
      v = this.value;
    }
    if (v != this.value) {
      this.value = v;
      this.onChange(this.value);
    }
  }
}

class ui.win.debug.DebugDockingPath extends ui.Window {
  var access: other;
  var station: ent.b.Station;
  var initPoints: hl.types.ArrayObj;
  var points: hl.types.ArrayObj;
  static var ref: domkit.CompDebugDockingPath;

  static function __constructor__(_: ui.win.debug.DebugDockingPath) {
    // __constructor__@10257
    __constructor__(this);
  }

  function get_ship(): ent.Ship {
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
      return this.get_game().shipCtrl.ship;
    }
    return null;
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-docking-path", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-docking-path", null);
    }
    if (this.access != null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = "dock slot";
      alloc_array([missing expr], 3)[1] = this.access.slot;
      // closure : <none>@21787
      alloc_array([missing expr], 3)[2] = reg1.<none>;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("const-input", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    }
    if (this.points != null) {
    }
    if (null != null) {
    }
    while (0 > 0) {
      var i = 0;
      i++;
      if (this.points.length <= i) {
        var p = null;
      }
      p = this.points.array[i];
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "point"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (p.controlBack != null) {
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = "control back length";
        // math_sqrt@15808
        alloc_array([missing expr], 3)[1] = math_sqrt(p.controlBack.x * p.controlBack.x + p.controlBack.y * p.controlBack.y + p.controlBack.z * p.controlBack.z);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = reg23;
        // closure : <none>@21788
        alloc_array([missing expr], 3)[2] = (value: other, _: Float) -> {
          if (value.0.initPoints.length <= value.1) {
          }
          // math_sqrt@15808
          if (value.0.station.inf.props.stationDockingSpeedScale != null) {
          }
          if (value.0.points.length <= value.1) {
          }
          value.0.points.array[value.1].controlBack = new h3d.VectorImpl@664(value.0.initPoints.array[value.1].controlBack.x * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].controlBack.y * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].controlBack.z * 1 / math_sqrt(0) * reg1 * 1);
        };
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("const-input", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      }
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = "control length";
      // math_sqrt@15808
      alloc_array([missing expr], 3)[1] = math_sqrt(p.control.x * p.control.x + p.control.y * p.control.y + p.control.z * p.control.z);
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = reg23;
      // closure : <none>@21789
      alloc_array([missing expr], 3)[2] = (value: other, _: Float) -> {
        if (value.0.initPoints.length <= value.1) {
        }
        // math_sqrt@15808
        if (value.0.station.inf.props.stationDockingSpeedScale != null) {
        }
        if (value.0.points.length <= value.1) {
        }
        value.0.points.array[value.1].control = new h3d.VectorImpl@664(value.0.initPoints.array[value.1].control.x * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].control.y * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].control.z * 1 / math_sqrt(0) * reg1 * 1);
      };
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("const-input", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    }
  }

  function speedScale(): Float {
    if (this.station.inf.props.stationDockingSpeedScale != null) {
      return this.station.inf.props.stationDockingSpeedScale;
    }
    return 1;
  }

  function applyInitPoints() {
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    // getDockPathPoints@10564
    this.initPoints = this.station.docking.getDockPathPoints(null, this.access);
    // copy@78
    this.points = this.initPoints.copy();
  }

  function getShipPoint(_: h3d.VectorImpl): other {
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    var shipSpeed = 0.001;
    shipSpeed = null.maxSpeed * null.thrust / $Const.DISTANCE_TO_NANOPARSEC;
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    // math_sqrt@15808
    var shipDist = math_sqrt(null.x - toPos.x * null.x - toPos.x + null.y - toPos.y * null.y - toPos.y + null.z - toPos.z * null.z - toPos.z);
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    if (null.tiltX == 0) {
    }
    if (null.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)), new h3d.Quat@656(null.tiltX, null.tiltY, 0));
    }
    new dynobj@10325()["pos"] = new h3d.VectorImpl@664(null.x, null.y, null.z);
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(null.rotateX * shipDist / 2, null.rotateY * shipDist / 2, null.rotateZ * shipDist / 2);
    new dynobj@10325()["speed"] = shipSpeed;
    new dynobj@10325()["up"] = new h3d.VectorImpl@664(2 * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).x * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).z + new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).y * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).w, 2 * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).y * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).z - new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).x * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).w, 1 - 2 * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).x * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).x + new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).y * new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ)).y);
    return new dynobj@10325();
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    if (null == null) {
      return;
    }
    var reinit = false;
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    if (null.status.constructorIndex == 1) {
      var b = null.status.0;
      var access = null.status.1;
      // check@14
      var newStation = if (ent.b.$Station.check(b)) {
        b;
      } else {
        null;
      };
      if (newStation != this.station) {
        if (newStation != null) {
          reinit = true;
        }
      }
      if (this.access != access) {
        if (access != null) {
          reinit = true;
        }
      }
      this.station = newStation;
      this.access = access;
    }
    if (reinit) {
      // applyInitPoints@21782
      this.applyInitPoints();
      // rebuild@10243
      this.rebuild();
      return;
    }
    if (this.station != null) {
      // get_game@8357
      // isOfType@387
    }
    var visible = if (!isOfType(this.get_game().ctrl.currentInput, ui.input.$LockedInput)) {
      true;
    } else {
      false;
    };
    if (!visible) {
      return;
    }
    // getDockConfig@9471
    var entranceData = this.station.getDockConfig(this.access.room).entrance;
    // toMatrix@4363
    this.station.().toMatrix(null)._41 = this.station.x;
    this.station.().toMatrix(null)._42 = this.station.y;
    this.station.().toMatrix(null)._43 = this.station.z;
    var systemStartPos = new h3d.VectorImpl@664(entranceData.startPos.x * this.station.().toMatrix(null)._11 + entranceData.startPos.y * this.station.().toMatrix(null)._21 + entranceData.startPos.z * this.station.().toMatrix(null)._31 + this.station.().toMatrix(null)._41, entranceData.startPos.x * this.station.().toMatrix(null)._12 + entranceData.startPos.y * this.station.().toMatrix(null)._22 + entranceData.startPos.z * this.station.().toMatrix(null)._32 + this.station.().toMatrix(null)._42, entranceData.startPos.x * this.station.().toMatrix(null)._13 + entranceData.startPos.y * this.station.().toMatrix(null)._23 + entranceData.startPos.z * this.station.().toMatrix(null)._33 + this.station.().toMatrix(null)._43);
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    // math_sqrt@15808
    var shipDist = math_sqrt(null.x - systemStartPos.x * null.x - systemStartPos.x + null.y - systemStartPos.y * null.y - systemStartPos.y + null.z - systemStartPos.z * null.z - systemStartPos.z);
    // get_game@8357
    if (this.get_game().shipCtrl != null) {
    }
    // isDocked@9048
    if (!null.isDocked(null)) {
    }
    // toMatrix@4363
    this.station.().toMatrix(null)._41 = this.station.x;
    this.station.().toMatrix(null)._42 = this.station.y;
    this.station.().toMatrix(null)._43 = this.station.z;
    var systemExitPos = new h3d.VectorImpl@664(entranceData.exitPos.x * this.station.().toMatrix(null)._11 + entranceData.exitPos.y * this.station.().toMatrix(null)._21 + entranceData.exitPos.z * this.station.().toMatrix(null)._31 + this.station.().toMatrix(null)._41, entranceData.exitPos.x * this.station.().toMatrix(null)._12 + entranceData.exitPos.y * this.station.().toMatrix(null)._22 + entranceData.exitPos.z * this.station.().toMatrix(null)._32 + this.station.().toMatrix(null)._42, entranceData.exitPos.x * this.station.().toMatrix(null)._13 + entranceData.exitPos.y * this.station.().toMatrix(null)._23 + entranceData.exitPos.z * this.station.().toMatrix(null)._33 + this.station.().toMatrix(null)._43);
    // math_sqrt@15808
    var dir = new h3d.VectorImpl@664(systemStartPos.x - systemExitPos.x * 1 / math_sqrt(0), systemStartPos.y - systemExitPos.y * 1 / math_sqrt(0), systemStartPos.z - systemExitPos.z * 1 / math_sqrt(0));
    new dynobj@10325()["pos"] = systemExitPos;
    new dynobj@10325()["control"] = dir;
    new dynobj@10325()["speed"] = 0;
    if (this.points.length <= 0) {
      // __expand@84
      this.points.__expand(0);
    }
    this.points.array[0] = new dynobj@10325();
    // getShipPoint@21783
    if (this.points.length <= 0) {
      // __expand@84
      this.points.__expand(0);
    }
    this.points.array[0] = this.getShipPoint(systemStartPos);
    // formatPath@10563
  }

  function getPath(): lib.FlightPath {
    // getDockConfig@9471
    var entranceData = this.station.getDockConfig(this.access.room).entrance;
    // copy@78
    var arr = this.points.copy();
    // toMatrix@4363
    this.station.().toMatrix(null)._41 = this.station.x;
    this.station.().toMatrix(null)._42 = this.station.y;
    this.station.().toMatrix(null)._43 = this.station.z;
    // getShipPoint@21783
    if (arr.length <= 0) {
      // __expand@84
      arr.__expand(0);
    }
    arr.array[0] = this.getShipPoint(new h3d.VectorImpl@664(entranceData.startPos.x * this.station.().toMatrix(null)._11 + entranceData.startPos.y * this.station.().toMatrix(null)._21 + entranceData.startPos.z * this.station.().toMatrix(null)._31 + this.station.().toMatrix(null)._41, entranceData.startPos.x * this.station.().toMatrix(null)._12 + entranceData.startPos.y * this.station.().toMatrix(null)._22 + entranceData.startPos.z * this.station.().toMatrix(null)._32 + this.station.().toMatrix(null)._42, entranceData.startPos.x * this.station.().toMatrix(null)._13 + entranceData.startPos.y * this.station.().toMatrix(null)._23 + entranceData.startPos.z * this.station.().toMatrix(null)._33 + this.station.().toMatrix(null)._43));
    // formatPath@10563
    return this.station.docking.formatPath(arr);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.ConstInput {
  return new ui.win.debug.ConstInput@13017(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(value: ui.win.debug.DebugDockingPath, _: Float) {
  value.access.slot = reg1;
  // applyInitPoints@21782
  value.applyInitPoints();
}

static function <none>(value: other, _: Float) {
  if (value.0.initPoints.length <= value.1) {
  }
  // math_sqrt@15808
  if (value.0.station.inf.props.stationDockingSpeedScale != null) {
  }
  if (value.0.points.length <= value.1) {
  }
  value.0.points.array[value.1].controlBack = new h3d.VectorImpl@664(value.0.initPoints.array[value.1].controlBack.x * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].controlBack.y * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].controlBack.z * 1 / math_sqrt(0) * reg1 * 1);
}

static function <none>(value: other, _: Float) {
  if (value.0.initPoints.length <= value.1) {
  }
  // math_sqrt@15808
  if (value.0.station.inf.props.stationDockingSpeedScale != null) {
  }
  if (value.0.points.length <= value.1) {
  }
  value.0.points.array[value.1].control = new h3d.VectorImpl@664(value.0.initPoints.array[value.1].control.x * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].control.y * 1 / math_sqrt(0) * reg1 * 1, value.0.initPoints.array[value.1].control.z * 1 / math_sqrt(0) * reg1 * 1);
}

