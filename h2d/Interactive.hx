// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$Interactive extends hl.Class {

  dynamic function __constructor__(height: Float, parent: Float, shape: h2d.Object, _: h2d.col.Collider) {
    if (this.onOver == null) {
      // closure : onOver@3767
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@3768
      this.onOut = this.onOut;
    }
    if (this.onPush == null) {
      // closure : onPush@3769
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@3770
      this.onRelease = this.onRelease;
    }
    if (this.onReleaseOutside == null) {
      // closure : onReleaseOutside@3771
      this.onReleaseOutside = this.onReleaseOutside;
    }
    if (this.onClick == null) {
      // closure : onClick@3772
      this.onClick = this.onClick;
    }
    if (this.onMove == null) {
      // closure : onMove@3773
      this.onMove = this.onMove;
    }
    if (this.onWheel == null) {
      // closure : onWheel@3774
      this.onWheel = this.onWheel;
    }
    if (this.onFocus == null) {
      // closure : onFocus@3775
      this.onFocus = this.onFocus;
    }
    if (this.onFocusLost == null) {
      // closure : onFocusLost@3776
      this.onFocusLost = this.onFocusLost;
    }
    if (this.onKeyUp == null) {
      // closure : onKeyUp@3777
      this.onKeyUp = this.onKeyUp;
    }
    if (this.onKeyDown == null) {
      // closure : onKeyDown@3778
      this.onKeyDown = this.onKeyDown;
    }
    if (this.onCheck == null) {
      // closure : onCheck@3779
      this.onCheck = this.onCheck;
    }
    if (this.onTextInput == null) {
      // closure : onTextInput@3780
      this.onTextInput = this.onTextInput;
    }
    this.shapeY = 0;
    this.shapeX = 0;
    this.lastClickFrame = -1;
    this.mouseDownButton = -1;
    this.allowMultiClick = false;
    this.enableRightButton = false;
    this.propagateEvents = false;
    this.cancelEvents = false;
    this.cursor = [unknown enum variant];
    // __constructor__@3146
    __constructor__(this, parent);
    this.width = width;
    this.height = height;
    this.shape = shape;
  }
}

class h2d.Interactive extends h2d.Object {
  var width: Float;
  var height: Float;
  var cursor: other;
  var isEllipse: Bool;
  var cancelEvents: Bool;
  var propagateEvents: Bool;
  var enableRightButton: Bool;
  var allowMultiClick: Bool;
  var backgroundColor: other;
  var scene: h2d.Scene;
  var mouseDownButton: Int;
  var lastClickFrame: Int;
  var invDet: Float;
  var maskedBounds: h2d.col.Bounds;
  var shape: h2d.col.Collider;
  var shapeX: Float;
  var shapeY: Float;
  var : other;

  dynamic function onRelease(_: hxd.Event) {}

  dynamic function onClick(_: hxd.Event) {}

  dynamic function onOut(_: hxd.Event) {}

  dynamic function onWheel(_: hxd.Event) {}

  dynamic function onMove(_: hxd.Event) {}

  dynamic function onPush(_: hxd.Event) {}

  dynamic function onOver(_: hxd.Event) {}

  dynamic function onKeyUp(_: hxd.Event) {}

  dynamic function onCheck(_: hxd.Event) {}

  dynamic function onTextInput(_: hxd.Event) {}

  dynamic function onFocusLost(_: hxd.Event) {}

  dynamic function onFocus(_: hxd.Event) {}

  dynamic function onReleaseOutside(_: hxd.Event) {}

  dynamic function onKeyDown(_: hxd.Event) {}

  static function __constructor__(width: h2d.Interactive, height: Float, parent: Float, shape: h2d.Object, _: h2d.col.Collider) {
    if (this.onOver == null) {
      // closure : onOver@3767
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@3768
      this.onOut = this.onOut;
    }
    if (this.onPush == null) {
      // closure : onPush@3769
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@3770
      this.onRelease = this.onRelease;
    }
    if (this.onReleaseOutside == null) {
      // closure : onReleaseOutside@3771
      this.onReleaseOutside = this.onReleaseOutside;
    }
    if (this.onClick == null) {
      // closure : onClick@3772
      this.onClick = this.onClick;
    }
    if (this.onMove == null) {
      // closure : onMove@3773
      this.onMove = this.onMove;
    }
    if (this.onWheel == null) {
      // closure : onWheel@3774
      this.onWheel = this.onWheel;
    }
    if (this.onFocus == null) {
      // closure : onFocus@3775
      this.onFocus = this.onFocus;
    }
    if (this.onFocusLost == null) {
      // closure : onFocusLost@3776
      this.onFocusLost = this.onFocusLost;
    }
    if (this.onKeyUp == null) {
      // closure : onKeyUp@3777
      this.onKeyUp = this.onKeyUp;
    }
    if (this.onKeyDown == null) {
      // closure : onKeyDown@3778
      this.onKeyDown = this.onKeyDown;
    }
    if (this.onCheck == null) {
      // closure : onCheck@3779
      this.onCheck = this.onCheck;
    }
    if (this.onTextInput == null) {
      // closure : onTextInput@3780
      this.onTextInput = this.onTextInput;
    }
    this.shapeY = 0;
    this.shapeX = 0;
    this.lastClickFrame = -1;
    this.mouseDownButton = -1;
    this.allowMultiClick = false;
    this.enableRightButton = false;
    this.propagateEvents = false;
    this.cancelEvents = false;
    this.cursor = [unknown enum variant];
    // __constructor__@3146
    __constructor__(this, parent);
    this.width = width;
    this.height = height;
    this.shape = shape;
  }

  function onAdd() {
    // getScene@3101
    this.scene = this.getScene();
    if (this.scene != null) {
      // addEventTarget@3192
      this.scene.addEventTarget(this);
    }
    // onAdd@3107
    this.onAdd();
  }

  function draw(_: h2d.RenderContext) {
    // getCurrentRenderZone@3264
    this.maskedBounds = ctx.getCurrentRenderZone(this.maskedBounds);
    if (this.backgroundColor != null) {
      // fromColor@8485
      // emitTile@3121
      this.emitTile(ctx, fromColor(this.backgroundColor, this.width, this.height, this.backgroundColor >> 24 / 255));
    }
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    if (this.backgroundColor == null) {
    }
    if (forSize) {
      // addBounds@3097
      addBounds(this, relativeTo, out, 0, 0, this.width, this.height);
    }
  }

  function onHierarchyMoved(_: Bool) {
    // onHierarchyMoved@3106
    this.onHierarchyMoved(parentChanged);
    if (this.scene != null) {
      // removeEventTarget@3193
      this.scene.removeEventTarget(this, null);
      // getScene@3101
      this.scene = this.getScene();
      if (this.scene != null) {
        // addEventTarget@3192
        this.scene.addEventTarget(this);
      }
    }
  }

  function onRemove() {
    if (this.scene != null) {
      // removeEventTarget@3193
      this.scene.removeEventTarget(this, true);
      this.scene = null;
    }
    // onRemove@3108
    this.onRemove();
  }

  function checkBounds(_: hxd.Event): Bool {
    switch (e.kind.constructorIndex) {
      default:
        return true;
        // hasFocus@3766
        return !this.hasFocus();
        return false;
    }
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
    if (this.maskedBounds != null) {
      // checkBounds@3752
      if (this.checkBounds(e)) {
        var pt = new h2d.col.PointImpl@447(e.relX, e.relY);
        // localToGlobal@3099
        if (this.maskedBounds.xMin <= pt.x) {
          if (this.maskedBounds.yMin <= pt.y) {
            if (pt.x <= this.maskedBounds.xMax) {
            }
          }
        }
        e.cancel = true;
        return;
      }
    }
    if (this.shape == null) {
      if (this.isEllipse) {
        // checkBounds@3752
        if (this.checkBounds(e)) {
          var cx = this.width * 0.5;
          var cy = this.height * 0.5;
          var dx = e.relX - cx / cx;
          var dy = e.relY - cy / cy;
          e.cancel = true;
          return;
        }
      }
    }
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
        e.propagate = true;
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

  function calcAbsPos() {
    // calcAbsPos@3120
    this.calcAbsPos();
    this.invDet = 1 / this.matA * this.matD - this.matB * this.matC;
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

  function eventToLocal(_: hxd.Event) {
    var dx = e.relX - this.absX;
    var dy = e.relY - this.absY;
    e.relX = dx * this.matD - dy * this.matC * this.invDet;
    e.relY = -dx * this.matB + dy * this.matA * this.invDet;
  }

  function startCapture(onCancel: Function, touchId: Function, _: other) {
    // closure capture
    <construct0>().0 = callb;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24310
    // startCapture@3187
    this.scene.startCapture((event: other, _: hxd.Event) -> {
      var x = reg1.relX;
      var y = reg1.relY;
      // eventToLocal@3758
      event.1.eventToLocal(reg1);
      event.0(reg1);
      reg1.relX = x;
      reg1.relY = y;
    }, onCancel, touchId);
  }

  function stopCapture() {
    // stopCapture@3188
    this.scene.stopCapture();
  }

  function startDrag(onCancel: Function, _: Function) {
    // startCapture@3759
    this.startCapture(callb, onCancel, null);
  }

  function stopDrag() {
    // stopCapture@3760
    this.stopCapture();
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
    // hasFocus@3766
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

static function <none>(event: other, _: hxd.Event) {
  var x = reg1.relX;
  var y = reg1.relY;
  // eventToLocal@3758
  event.1.eventToLocal(reg1);
  event.0(reg1);
  reg1.relX = x;
  reg1.relY = y;
}

