// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$Interactive extends hl.Class {

  dynamic function setupDebugMaterial() {
    var materials = debugObj.children(null, null);
    while (materials.length > 0) {
      if (materials.length <= 0) {
        var m = null;
      }
      m = materials.array[0];
      0++;
      var engine = h3d.$Engine.CURRENT;
      if (engine.driver.shaderCache([unknown enum variant])) {
        // set_wireframe@3504
      }
      // set_castShadows@4571
      m.mshader.color__.w = 0.7;
    }
  }

  dynamic function __constructor__(parent: h3d.col.Collider, _: h3d.scene.Object) {
    if (this.onOver == null) {
      // closure : onOver@3999
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@4000
      this.onOut = this.onOut;
    }
    if (this.onPush == null) {
      // closure : onPush@4001
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@4002
      this.onRelease = this.onRelease;
    }
    if (this.onReleaseOutside == null) {
      // closure : onReleaseOutside@4003
      this.onReleaseOutside = this.onReleaseOutside;
    }
    if (this.onClick == null) {
      // closure : onClick@4004
      this.onClick = this.onClick;
    }
    if (this.onMove == null) {
      // closure : onMove@4005
      this.onMove = this.onMove;
    }
    if (this.onWheel == null) {
      // closure : onWheel@4006
      this.onWheel = this.onWheel;
    }
    if (this.onFocus == null) {
      // closure : onFocus@4007
      this.onFocus = this.onFocus;
    }
    if (this.onFocusLost == null) {
      // closure : onFocusLost@4008
      this.onFocusLost = this.onFocusLost;
    }
    if (this.onKeyUp == null) {
      // closure : onKeyUp@4009
      this.onKeyUp = this.onKeyUp;
    }
    if (this.onKeyDown == null) {
      // closure : onKeyDown@4010
      this.onKeyDown = this.onKeyDown;
    }
    if (this.onCheck == null) {
      // closure : onCheck@4011
      this.onCheck = this.onCheck;
    }
    if (this.onTextInput == null) {
      // closure : onTextInput@4012
      this.onTextInput = this.onTextInput;
    }
    this.hitPoint = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.lastClickFrame = -1;
    this.mouseDownButton = -1;
    this.emittedLastFrame = false;
    this.isAbsoluteShape = false;
    this.allowMultiClick = false;
    this.enableRightButton = false;
    this.propagateEvents = false;
    this.cancelEvents = false;
    this.shape = shape;
  }
}

class h3d.scene.Interactive extends h3d.scene.Object {
  var debugObj: h3d.scene.Object;
  var shape: h3d.col.Collider;
  var preciseShape: h3d.col.Collider;
  var priority: Int;
  var cursor: other;
  var cancelEvents: Bool;
  var propagateEvents: Bool;
  var enableRightButton: Bool;
  var allowMultiClick: Bool;
  var bestMatch: Bool;
  var isAbsoluteShape: Bool;
  var emittedLastFrame: Bool;
  var scene: h3d.scene.Scene;
  var mouseDownButton: Int;
  var lastClickFrame: Int;
  var hitPoint: h3d.Vector4Impl;
  var : other;

  dynamic function onFocus(_: hxd.Event) {}

  dynamic function onCheck(_: hxd.Event) {}

  dynamic function onOver(_: hxd.Event) {}

  dynamic function onMove(_: hxd.Event) {}

  dynamic function onRelease(_: hxd.Event) {}

  dynamic function onOut(_: hxd.Event) {}

  dynamic function onWheel(_: hxd.Event) {}

  dynamic function onFocusLost(_: hxd.Event) {}

  dynamic function onReleaseOutside(_: hxd.Event) {}

  dynamic function onKeyDown(_: hxd.Event) {}

  dynamic function onTextInput(_: hxd.Event) {}

  dynamic function onPush(_: hxd.Event) {}

  dynamic function onKeyUp(_: hxd.Event) {}

  dynamic function onClick(_: hxd.Event) {}

  static function setupDebugMaterial(debugObj: h3d.scene.Object) {
    var materials = debugObj.children(null, null);
    while (materials.length > 0) {
      if (materials.length <= 0) {
        var m = null;
      }
      m = materials.array[0];
      0++;
      var engine = h3d.$Engine.CURRENT;
      if (engine.driver.shaderCache([unknown enum variant])) {
        // set_wireframe@3504
      }
      // set_castShadows@4571
      m.mshader.color__.w = 0.7;
    }
  }

  static function __constructor__(shape: h3d.scene.Interactive, parent: h3d.col.Collider, _: h3d.scene.Object) {
    if (this.onOver == null) {
      // closure : onOver@3999
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@4000
      this.onOut = this.onOut;
    }
    if (this.onPush == null) {
      // closure : onPush@4001
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@4002
      this.onRelease = this.onRelease;
    }
    if (this.onReleaseOutside == null) {
      // closure : onReleaseOutside@4003
      this.onReleaseOutside = this.onReleaseOutside;
    }
    if (this.onClick == null) {
      // closure : onClick@4004
      this.onClick = this.onClick;
    }
    if (this.onMove == null) {
      // closure : onMove@4005
      this.onMove = this.onMove;
    }
    if (this.onWheel == null) {
      // closure : onWheel@4006
      this.onWheel = this.onWheel;
    }
    if (this.onFocus == null) {
      // closure : onFocus@4007
      this.onFocus = this.onFocus;
    }
    if (this.onFocusLost == null) {
      // closure : onFocusLost@4008
      this.onFocusLost = this.onFocusLost;
    }
    if (this.onKeyUp == null) {
      // closure : onKeyUp@4009
      this.onKeyUp = this.onKeyUp;
    }
    if (this.onKeyDown == null) {
      // closure : onKeyDown@4010
      this.onKeyDown = this.onKeyDown;
    }
    if (this.onCheck == null) {
      // closure : onCheck@4011
      this.onCheck = this.onCheck;
    }
    if (this.onTextInput == null) {
      // closure : onTextInput@4012
      this.onTextInput = this.onTextInput;
    }
    this.hitPoint = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.lastClickFrame = -1;
    this.mouseDownButton = -1;
    this.emittedLastFrame = false;
    this.isAbsoluteShape = false;
    this.allowMultiClick = false;
    this.enableRightButton = false;
    this.propagateEvents = false;
    this.cancelEvents = false;
    this.shape = shape;
  }

  function getPoint(bestMatch: h3d.col.Ray, _: Bool): h3d.VectorImpl {
    var rold.px = ray.px;
    var rold.py = ray.py;
    var rold.pz = ray.pz;
    var rold.lx = ray.lx;
    var rold.ly = ray.ly;
    var rold.lz = ray.lz;
    // getInvPos@3902
    ray.px = ray.px * this.getInvPos()._11 + ray.py * this.getInvPos()._21 + ray.pz * this.getInvPos()._31 + this.getInvPos()._41;
    ray.py = ray.px * this.getInvPos()._12 + ray.py * this.getInvPos()._22 + ray.pz * this.getInvPos()._32 + this.getInvPos()._42;
    ray.pz = ray.px * this.getInvPos()._13 + ray.py * this.getInvPos()._23 + ray.pz * this.getInvPos()._33 + this.getInvPos()._43;
    ray.lx = ray.lx * this.getInvPos()._11 + ray.ly * this.getInvPos()._21 + ray.lz * this.getInvPos()._31;
    ray.ly = ray.lx * this.getInvPos()._12 + ray.ly * this.getInvPos()._22 + ray.lz * this.getInvPos()._32;
    ray.lz = ray.lx * this.getInvPos()._13 + ray.ly * this.getInvPos()._23 + ray.lz * this.getInvPos()._33;
    // normalize@7425
    ray.normalize();
    var d = this.shape.<field0>(ray, bestMatch);
    ray.px = rold.px;
    ray.py = rold.py;
    ray.pz = rold.pz;
    ray.lx = rold.lx;
    ray.ly = rold.ly;
    ray.lz = rold.lz;
    return null;
    var pt = new h3d.VectorImpl@664(ray.px + d * ray.lx, ray.py + d * ray.ly, ray.pz + d * ray.lz);
    // getAbsPos@3919
    pt.x = pt.x * this.getAbsPos()._11 + pt.y * this.getAbsPos()._21 + pt.z * this.getAbsPos()._31 + this.getAbsPos()._41;
    pt.y = pt.x * this.getAbsPos()._12 + pt.y * this.getAbsPos()._22 + pt.z * this.getAbsPos()._32 + this.getAbsPos()._42;
    pt.z = pt.x * this.getAbsPos()._13 + pt.y * this.getAbsPos()._23 + pt.z * this.getAbsPos()._33 + this.getAbsPos()._43;
    ray.px = rold.px;
    ray.py = rold.py;
    ray.pz = rold.pz;
    ray.lx = rold.lx;
    ray.ly = rold.ly;
    ray.lz = rold.lz;
    return pt;
  }

  function get_showDebug(): Bool {
    if (this.debugObj != null) {
    }
    return false;
  }

  function set_showDebug(_: Bool): Bool {
    if (!val) {
      if (this.debugObj != null) {
        if (this.debugObj != null) {
          if (this.debugObj.parent != null) {
            // removeChild@3915
            this.debugObj.parent.removeChild(this.debugObj);
          }
        }
      }
      this.debugObj = null;
      return false;
    }
    if (this.debugObj != null) {
      return true;
    }
    this.debugObj = this.shape.<field6>();
    if (this.debugObj != null) {
      h3d.scene.$Interactive.setupDebugMaterial(this.debugObj);
      if (this.debugObj.flags && 2048 != 0) {
      }
      if (this.isAbsoluteShape != false) {
        if (true) {
          this.debugObj.flags = this.debugObj.flags || 1;
        } else {
          this.debugObj.flags = this.debugObj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.debugObj.flags && 131072 != 0) {
            this.debugObj.flags = this.debugObj.flags || 262144;
          }
        }
      }
      if (this.isAbsoluteShape) {
        this.debugObj.flags = this.debugObj.flags || 2048;
      } else {
        this.debugObj.flags = this.debugObj.flags && 2048 ^ -1;
      }
      // addChild@3909
      this.addChild(this.debugObj);
    }
    if (this.debugObj != null) {
    }
    return false;
  }

  function onAdd() {
    // getScene@3918
    this.scene = this.getScene();
    if (this.scene != null) {
      // addEventTarget@3974
      this.scene.addEventTarget(this);
    }
    // onAdd@3913
    this.onAdd();
  }

  function onRemove() {
    if (this.scene != null) {
      // removeEventTarget@3975
      this.scene.removeEventTarget(this);
      this.scene = null;
    }
    // onRemove@3914
    this.onRemove();
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    this.emittedLastFrame = false;
  }

  function emit(_: h3d.scene.RenderContext) {
    // emit@3934
    this.emit(ctx);
    this.emittedLastFrame = true;
  }

  function preventClick() {
    this.mouseDownButton = -1;
  }

  function getInteractiveScene(): other {
    if (this.scene == null) {
    } else {
      if (this.scene. == null) {
        this.scene. = this.scene;
      }
    }
    return this.scene;
  }

  function handleEvent(_: hxd.Event) {
    if (this.propagateEvents) {
      e.propagate = true;
    }
    if (this.cancelEvents) {
      e.cancel = true;
    }
    switch (e.kind.constructorIndex) {
      case 0:
        if (!this.enableRightButton) {
        }
        if (e.button == 0) {
          this.mouseDownButton = e.button;
          this.onPush(e);
          if (e.cancel) {
            this.mouseDownButton = -1;
          }
        }
      case 1:
        if (!this.enableRightButton) {
        }
        if (e.button == 0) {
          this.onRelease(e);
          var frame = hxd.$Timer.frameCount;
          if (this.mouseDownButton == e.button) {
            if (this.lastClickFrame == frame) {
            }
            if (this.allowMultiClick) {
              this.onClick(e);
              this.lastClickFrame = frame;
            }
          }
        }
        this.mouseDownButton = -1;
      case 2:
        this.onMove(e);
      case 3:
        this.onOver(e);
      case 4:
        this.onOut(e);
      case 5:
        this.onWheel(e);
      case 6:
        this.onFocus(e);
      case 7:
        this.onFocusLost(e);
      case 8:
        this.onKeyDown(e);
      case 9:
        this.onKeyUp(e);
      case 10:
        if (!this.enableRightButton) {
        }
        if (e.button == 0) {
          this.onRelease(e);
          if (this.mouseDownButton == e.button) {
            this.onReleaseOutside(e);
          }
        }
        this.mouseDownButton = -1;
      case 11:
        this.onTextInput(e);
      case 12:
        this.onCheck(e);
    }
  }

  function set_cursor(_: other): other {
    this.cursor = c;
    if (this.scene != null) {
      if (this.scene.events != null) {
        if (this. == null) {
          this. = this;
        }
        // updateCursor@3075
        this.scene.events.updateCursor(this);
      }
    }
    return c;
  }

  function focus() {
    if (this.scene != null) {
    }
    if (this.scene.events == null) {
      return;
    }
    if (this. == null) {
      this. = this;
    }
    // focus@3065
    this.scene.events.focus(this);
  }

  function blur() {
    // hasFocus@3998
    if (this.hasFocus()) {
      // blur@3066
      this.scene.events.blur();
    }
  }

  function isOver(): Bool {
    if (this.scene != null) {
      if (this.scene.events != null) {
        // indexOf@75
      }
    }
    if (this.scene.events.overList.indexOf(this, null) != -1) {
    }
    return false;
  }

  function hasFocus(): Bool {
    if (this.scene != null) {
      if (this.scene.events != null) {
      }
    }
    if (this.scene.events.currentFocus == this) {
    }
    return false;
  }
}

