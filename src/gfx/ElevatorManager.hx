// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class gfx.ElevatorManager>

class gfx.Ceiling {
  var upperCage: h3d.scene.Object;
  var ceiling: h3d.scene.Object;
  var initialState: Bool;

  static function __constructor__(elevator: gfx.Ceiling, _: h3d.scene.Object) {
    this.upperCage = elevator.cullingCollider("UpperCage");
    this.ceiling = elevator.cullingCollider("Ceiling");
    if (this.ceiling != null) {
      if (this.ceiling.flags && 2 != 0) {
      }
      this.initialState = false;
    }
  }

  function set(_: Bool) {
    if (this.ceiling != null) {
      if (enable) {
        this.ceiling.flags = this.ceiling.flags || 2;
      } else {
        this.ceiling.flags = this.ceiling.flags && 2 ^ -1;
      }
    }
    if (this.upperCage != null) {
      if (!enable) {
        this.upperCage.flags = this.upperCage.flags || 2;
      } else {
        this.upperCage.flags = this.upperCage.flags && 2 ^ -1;
      }
    }
  }

  function reset() {
    // set@13336
    this.set(this.initialState);
  }
}

class gfx.Door {
  var obj: h3d.scene.Object;
  var openPos: h3d.VectorImpl;
  var closePos: h3d.VectorImpl;
  var targetPos: h3d.VectorImpl;

  static function __constructor__(obj: gfx.Door, target: h3d.scene.Object, _: h3d.scene.Object) {
    this.obj = obj;
    // getRelPos@3920
    new h3d.VectorImpl@664(0, 0, 0).x = obj.getRelPos(obj.parent)._41;
    new h3d.VectorImpl@664(0, 0, 0).y = obj.getRelPos(obj.parent)._42;
    new h3d.VectorImpl@664(0, 0, 0).z = obj.getRelPos(obj.parent)._43;
    this.openPos = new h3d.VectorImpl@664(0, 0, 0);
    // getRelPos@3920
    new h3d.VectorImpl@664(0, 0, 0).x = target.getRelPos(target.parent)._41;
    new h3d.VectorImpl@664(0, 0, 0).y = target.getRelPos(target.parent)._42;
    new h3d.VectorImpl@664(0, 0, 0).z = target.getRelPos(target.parent)._43;
    this.closePos = new h3d.VectorImpl@664(0, 0, 0);
    this.targetPos = new h3d.VectorImpl@664(0, 0, 0);
  }

  function open(_: other) {
    if (immediate == null) {
    }
    // _open@13328
    this._open(true, false);
  }

  function close(_: other) {
    if (immediate == null) {
    }
    // _open@13328
    this._open(false, false);
  }

  function _open(immediate: Bool, _: other) {
    if (immediate == null) {
    }
    var t = if (b) {
      this.openPos;
    } else {
      this.closePos;
    };
    // isAtPosition@13329
    if (this.isAtPosition(t)) {
      return;
    }
    this.targetPos = t;
    if (false) {
      // setPosition@13330
      this.setPosition(this.targetPos);
    }
  }

  function isAtPosition(_: h3d.VectorImpl): Bool {
    if (this.obj.x == t.x) {
      if (this.obj.y == t.y) {
      }
    }
    if (this.obj.z == t.z) {
    }
    return false;
  }

  function setPosition(_: h3d.VectorImpl) {
    if (this.obj.x != t.x) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = t.x;
    if (this.obj.y != t.y) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = t.y;
    if (this.obj.z != t.z) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = t.z;
  }

  function getPosition(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.obj.x, this.obj.y, this.obj.z);
  }

  function get_isOpened(): Bool {
    if (this.targetPos == this.openPos) {
    }
    return false;
  }

  function get_isMoving(): Bool {
    // isAtPosition@13329
    return !this.isAtPosition(this.targetPos);
  }

  function update(_: Float) {
    // get_isMoving@13333
    if (!this.get_isMoving()) {
      return;
    }
    // getPosition@13331
    var pos = this.getPosition();
    var _this.x = this.targetPos.x - pos.x;
    var _this.y = this.targetPos.y - pos.y;
    var _this.z = this.targetPos.z - pos.z;
    // math_sqrt@15808
    var sc = $Const.ElevatorDoorSpeed / 60;
    sc = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0) * sc;
    _this.y = _this.y * 1 / math_sqrt(0) * sc;
    _this.z = _this.z * 1 / math_sqrt(0) * sc;
    // math_sqrt@15808
    // setPosition@13330
    this.setPosition(this.targetPos);
    // setPosition@13330
    this.setPosition(new h3d.VectorImpl@664(pos.x + _this.x, pos.y + _this.y, pos.z + _this.z));
  }
}

class gfx.$Door extends hl.Class {

  dynamic function __constructor__(target: h3d.scene.Object, _: h3d.scene.Object) {
    this.obj = obj;
    // getRelPos@3920
    new h3d.VectorImpl@664(0, 0, 0).x = obj.getRelPos(obj.parent)._41;
    new h3d.VectorImpl@664(0, 0, 0).y = obj.getRelPos(obj.parent)._42;
    new h3d.VectorImpl@664(0, 0, 0).z = obj.getRelPos(obj.parent)._43;
    this.openPos = new h3d.VectorImpl@664(0, 0, 0);
    // getRelPos@3920
    new h3d.VectorImpl@664(0, 0, 0).x = target.getRelPos(target.parent)._41;
    new h3d.VectorImpl@664(0, 0, 0).y = target.getRelPos(target.parent)._42;
    new h3d.VectorImpl@664(0, 0, 0).z = target.getRelPos(target.parent)._43;
    this.closePos = new h3d.VectorImpl@664(0, 0, 0);
    this.targetPos = new h3d.VectorImpl@664(0, 0, 0);
  }
}

class gfx.$Ceiling extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.upperCage = elevator.cullingCollider("UpperCage");
    this.ceiling = elevator.cullingCollider("Ceiling");
    if (this.ceiling != null) {
      if (this.ceiling.flags && 2 != 0) {
      }
      this.initialState = false;
    }
  }
}

class gfx.$ElevatorManager extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.sfxDone = false;
    this.state = [unknown enum variant];
    this.loop = {end: 0, height: 0, stop: false};
    this.acc = 0;
    this.speed = 0;
    this.maxSpeed = 0;
    this.elapsedTime = 0;
    this.side = 1;
    this.lifter = elevator.cullingCollider("ElevatorLifter");
    this.cage = elevator.cullingCollider("ElevatorCage");
    this.ceiling = new gfx.Ceiling@2333(elevator);
    this.gateCollider = elevator.cullingCollider("GateCollider");
    this.mainDoor = elevator.cullingCollider("TC_Elevator_DoubleDoor_Door");
    this.gate = new gfx.Door@2334(elevator.cullingCollider("MovableGate"), elevator.cullingCollider("gateTarget"));
    this.maxSpeed = $Const.ElevatorMaxSpeed;
    this.acc = $Const.ElevatorAccelerate;
    this.loop.end = elevator.cullingCollider("loopUp").z;
    this.loop.height = this.loop.end - elevator.cullingCollider("loopDown").z;
    // openGate@13319
    this.openGate(true, null);
  }
}

