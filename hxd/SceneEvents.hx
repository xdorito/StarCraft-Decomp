// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$SceneEvents extends hl.Class {

  dynamic function __constructor__(_: hxd.Window) {
    this.defaultCursor = [unknown enum variant];
    this.mouseCheckMove = true;
    this.enablePhysicalMouse = true;
    this.isOut = false;
    this.onOver = new hxd.Event@329([unknown enum variant], null, null);
    this.onOut = new hxd.Event@329([unknown enum variant], null, null);
    this.checkPos = new hxd.Event@329([unknown enum variant], null, null);
    this.focusLost = new hxd.Event@329([unknown enum variant], null, null);
    this.lastTouch = 0;
    this.mouseY = -1;
    this.mouseX = -1;
    this.overIndex = -1;
    // alloc_array@333
    // <none>@334
    this.scenes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingEvents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pushList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.overList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.overCandidates = <none>(alloc_array([missing expr], 0));
    if (window == null) {
      window = getInstance();
    }
    this.window = window;
    // closure : onEvent@3078
    // addEventTarget@2960
    window.addEventTarget(this.onEvent);
  }
}

class hxd.SceneEvents {
  var window: hxd.Window;
  var scenes: hl.types.ArrayObj;
  var overList: hl.types.ArrayObj;
  var overCandidates: hl.types.ArrayObj;
  var overIndex: Int;
  var currentFocus: other;
  var pendingEvents: hl.types.ArrayObj;
  var pushList: hl.types.ArrayObj;
  var currentDrag: other;
  var mouseX: Float;
  var mouseY: Float;
  var lastTouch: Int;
  var focusLost: hxd.Event;
  var checkPos: hxd.Event;
  var onOut: hxd.Event;
  var onOver: hxd.Event;
  var isOut: Bool;
  var enablePhysicalMouse: Bool;
  var mouseCheckMove: Bool;
  var defaultCursor: other;

  static function __constructor__(window: hxd.SceneEvents, _: hxd.Window) {
    this.defaultCursor = [unknown enum variant];
    this.mouseCheckMove = true;
    this.enablePhysicalMouse = true;
    this.isOut = false;
    this.onOver = new hxd.Event@329([unknown enum variant], null, null);
    this.onOut = new hxd.Event@329([unknown enum variant], null, null);
    this.checkPos = new hxd.Event@329([unknown enum variant], null, null);
    this.focusLost = new hxd.Event@329([unknown enum variant], null, null);
    this.lastTouch = 0;
    this.mouseY = -1;
    this.mouseX = -1;
    this.overIndex = -1;
    // alloc_array@333
    // <none>@334
    this.scenes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingEvents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pushList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.overList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.overCandidates = <none>(alloc_array([missing expr], 0));
    if (window == null) {
      window = getInstance();
    }
    this.window = window;
    // closure : onEvent@3078
    // addEventTarget@2960
    window.addEventTarget(this.onEvent);
  }

  function setMousePos(yPos: Float, _: Float) {
    this.mouseX = xPos;
    this.mouseY = yPos;
  }

  function onRemove(_: other) {
    if (i == this.currentFocus) {
      this.currentFocus = null;
    }
    if (0 <= this.overIndex) {
      // indexOf@75
      var index = this.overList.indexOf(i, null);
      if (0 <= index) {
        // remove@74
        if (this.overIndex > index) {
          this.overIndex--;
          this.overIndex = this.overIndex;
        }
      }
    } else {
      // remove@74
      // selectCursor@3077
      this.selectCursor();
    }
    // remove@74
  }

  function addScene(index: other, _: other) {
    if (index == null) {
      // push@64
    } else {
      // insert@72
      this.scenes.insert(index, s);
    }
  }

  function removeScene(_: other) {
    // remove@74
    if (this.scenes.remove(s)) {
    }
  }

  function dispose() {
    // closure : onEvent@3078
    // removeEventTarget@2961
    this.window.removeEventTarget(this.onEvent);
  }

  function focus(_: other) {
    if (this.currentFocus == i) {
      return;
    }
    if (i == null) {
      // blur@3066
      this.blur();
      return;
    }
    if (this.currentFocus != null) {
      // blur@3066
      this.blur();
      if (this.currentFocus != null) {
        return;
      }
    }
    var e = new hxd.Event@329([unknown enum variant], null, null);
    if (!e.cancel) {
      this.currentFocus = i;
    }
  }

  function blur() {
    if (this.currentFocus == null) {
      return;
    }
    this.focusLost.cancel = false;
    if (!this.focusLost.cancel) {
      this.currentFocus = null;
    }
  }

  function checkFocus() {
    if (this.currentFocus == null) {
      return;
    }
    var s = this.currentFocus.getInteractiveScene();
    if (s == null) {
      this.currentFocus = null;
      return;
    }
    if (!s.isInteractiveVisible(this.currentFocus)) {
      // blur@3066
      this.blur();
    }
  }

  function emitEvent(_: hxd.Event) {
    var oldX = event.relX;
    var oldY = event.relY;
    var overCandidateCount = 0;
    var handled = false;
    var checkOver = false;
    var fillOver = false;
    var checkPush = false;
    var cancelFocus = false;
    var updateCursor = false;
    this.overIndex = 0;
    switch (event.kind.constructorIndex) {
      case 0:
        cancelFocus = true;
        checkPush = true;
      case 1:
        checkPush = true;
      case 5:
        if (this.currentFocus != null) {
          event.relY = 0;
          event.relX = 0;
          event.relX = oldX;
          event.relY = oldY;
          if (!event.propagate) {
            if (!event.cancel) {
              return;
            }
          }
          event.propagate = false;
          event.cancel = false;
        }
      case 2:
        checkOver = true;
        fillOver = true;
    }
    while (this.scenes.length > 0) {
      if (this.scenes.length <= 0) {
        var s = null;
      }
      s = this.scenes.array[0];
      0++;
      var last = null;
      while (true) {
        var i = s.handleEvent(event, last);
        if (i == null) {
          event.relX = oldX;
          event.relY = oldY;
          break;
        }
        if (checkOver) {
          if (fillOver) {
            // indexOf@75
            var idx = this.overList.indexOf(i, null);
            if (idx == -1) {
              if (this.overCandidates.length == overCandidateCount) {
                if (this.overCandidates.length <= overCandidateCount) {
                  // __expand@84
                  this.overCandidates.__expand(overCandidateCount);
                }
                this.overCandidates.array[overCandidateCount] = {i: i, s: s, x: event.relX, y: event.relY, z: event.relZ};
              }
              if (this.overCandidates.length <= overCandidateCount) {
                var info = null;
              }
              info = this.overCandidates.array[overCandidateCount];
              info.i = i;
              info.s = s;
              info.x = event.relX;
              info.y = event.relY;
              info.z = event.relZ;
              overCandidateCount++;
              reg29++;
              this.overIndex = reg29;
              // insert@72
              this.overList.insert(this.overIndex, i);
              updateCursor = true;
            }
            if (this.overIndex > idx) {
              while (this.overIndex > idx) {
                if (this.overList.length <= idx + 1) {
                }
                if (this.overList.length <= idx) {
                  // __expand@84
                  this.overList.__expand(idx);
                }
                this.overList.array[idx] = this.overList.array[idx + 1];
                idx++;
              }
              if (this.overList.length <= this.overIndex) {
                // __expand@84
                this.overList.__expand(this.overIndex);
              }
              this.overList.array[this.overIndex] = i;
              updateCursor = true;
            }
            if (idx > this.overIndex) {
              while (idx > this.overIndex) {
                if (this.overList.length <= idx - 1) {
                }
                if (this.overList.length <= idx) {
                  // __expand@84
                  this.overList.__expand(idx);
                }
                this.overList.array[idx] = this.overList.array[idx - 1];
                idx--;
              }
              if (this.overList.length <= this.overIndex) {
                // __expand@84
                this.overList.__expand(this.overIndex);
              }
              this.overList.array[this.overIndex] = i;
              updateCursor = true;
            }
            this.overIndex++;
            this.overIndex = this.overIndex;
            fillOver = event.propagate;
          }
        }
        if (checkPush) {
          if (event.kind == [unknown enum variant]) {
            // push@64
          }
          // remove@74
        }
        if (cancelFocus) {
          if (i == this.currentFocus) {
            cancelFocus = false;
          }
        }
        event.relX = oldX;
        event.relY = oldY;
        if (!event.propagate) {
          handled = true;
          break;
        }
        last = i;
        event.propagate = false;
      }
      if (handled) {
        break;
      }
    }
    if (cancelFocus) {
      if (this.currentFocus != null) {
        // blur@3066
        this.blur();
      }
    }
    if (checkOver) {
      if (this.overList.length > this.overIndex) {
        while (this.overList.length > this.overIndex) {
          // pop@63
          var e = this.overList.pop();
        }
        updateCursor = true;
      }
      if (overCandidateCount != 0) {
        i = 0;
        var ev = this.onOver;
        while (overCandidateCount > reg21) {
          reg21++;
          if (this.overCandidates.length <= i) {
            info = null;
          }
          info = this.overCandidates.array[i];
          ev.relX = info.x;
          ev.relY = info.y;
          ev.relZ = info.z;
          if (info.s.isInteractiveVisible(info.i)) {
          }
          // remove@74
          info.i = null;
          info.s = null;
        }
      }
    }
    this.overIndex = -1;
    if (updateCursor) {
      // selectCursor@3077
      this.selectCursor();
    }
    if (!handled) {
      if (event != this.checkPos) {
        if (event.kind == [unknown enum variant]) {
          // push@64
        } else {
          if (event.kind == [unknown enum variant]) {
            // remove@74
          }
        }
        // dispatchListeners@3079
        this.dispatchListeners(event);
      }
    }
    if (event.kind == [unknown enum variant]) {
      if (this.pushList.length > 0) {
        while (this.pushList.length > 0) {
          if (this.pushList.length <= 0) {
            i = null;
          }
          i = this.pushList.array[0];
          0++;
          if (i == null) {
            event.kind = [unknown enum variant];
            // dispatchListeners@3079
            this.dispatchListeners(event);
            event.kind = [unknown enum variant];
          }
          s = i.getInteractiveScene();
          if (s == null) {
            continue;
          }
          event.kind = [unknown enum variant];
          event.kind = [unknown enum variant];
          event.relX = oldX;
          event.relY = oldY;
        }
        this.pushList = new hl.types.ArrayObj@45();
      }
    }
  }

  function checkEvents() {
    var old = this.pendingEvents;
    var checkMoved = !this.mouseCheckMove;
    var checkFocused = if (this.currentFocus == null) {
      true;
    } else {
      false;
    };
    if (old.length > 0) {
      // alloc_array@333
      // <none>@334
      this.pendingEvents = <none>(alloc_array([missing expr], 0));
      while (old.length > 0) {
        if (old.length <= 0) {
          var e = null;
        }
        e = old.array[0];
        0++;
        var ox = e.relX;
        var oy = e.relY;
        switch (e.kind.constructorIndex) {
          case 0:
            this.mouseX = e.relX;
            this.mouseY = e.relY;
            this.lastTouch = e.touchId;
          case 2:
            checkMoved = true;
            this.mouseX = e.relX;
            this.mouseY = e.relY;
            this.lastTouch = e.touchId;
          case 3:
            this.isOut = false;
            // selectCursor@3077
            this.selectCursor();
            continue;
            this.isOut = true;
            if (this.overList.length > 0) {
              var i = this.overList.length - 1;
              while (0 <= i) {
                this.onOut.cancel = false;
                if (this.overList.length <= i) {
                }
                if (this.overList.length <= i) {
                }
                // remove@74
                i--;
              }
              // selectCursor@3077
              this.selectCursor();
            }
            continue;
            if (!checkFocused) {
              checkFocused = true;
              // checkFocus@3067
              this.checkFocus();
            }
        }
        if (this.currentDrag != null) {
          if (this.currentDrag.ref != null) {
          }
          if (this.currentDrag.ref != null) {
            if (this.currentDrag.ref == e.touchId) {
              e.propagate = true;
              e.cancel = false;
              this.currentDrag.f(e);
              e.relX = ox;
              e.relY = oy;
              if (!e.propagate) {
                continue;
              }
              e.propagate = false;
            }
          }
        }
        // emitEvent@3068
        this.emitEvent(e);
      }
    }
    if (!checkFocused) {
      // checkFocus@3067
      this.checkFocus();
    }
    if (!checkMoved) {
      if (!this.isOut) {
        if (this.currentDrag == null) {
          this.checkPos.relX = this.mouseX;
          this.checkPos.relY = this.mouseY;
          this.checkPos.touchId = this.lastTouch;
          this.checkPos.cancel = false;
          this.checkPos.propagate = false;
          // emitEvent@3068
          this.emitEvent(this.checkPos);
        }
      }
    }
  }

  function startCapture(onCancel: Function, touchId: Function, _: other) {
    if (this.currentDrag != null) {
      if (this.currentDrag.onCancel != null) {
        this.currentDrag.onCancel();
      }
    }
    this.currentDrag = {f: f, onCancel: onCancel, ref: touchId};
    // captureMouseEvents@2969
    this.window.captureMouseEvents(true);
  }

  function stopCapture() {
    if (this.currentDrag != null) {
      if (this.currentDrag.onCancel != null) {
        this.currentDrag.onCancel();
      }
    }
    this.currentDrag = null;
    // captureMouseEvents@2969
    this.window.captureMouseEvents(false);
  }

  function startDrag(onCancel: Function, refEvent: Function, _: hxd.Event) {
    if (refEvent != null) {
    }
    // startCapture@3070
    this.startCapture(f, onCancel, null);
  }

  function stopDrag() {
    // stopCapture@3071
    this.stopCapture();
  }

  function getFocus(): other {
    return this.currentFocus;
  }

  function updateCursor(_: other) {
    // indexOf@75
    if (this.overList.indexOf(i, null) != -1) {
      // selectCursor@3077
      this.selectCursor();
    }
  }

  function set_defaultCursor(_: other): other {
    // type_enum_eq@16377
    if (type_enum_eq(c, this.defaultCursor)) {
      return c;
    }
    this.defaultCursor = c;
    // selectCursor@3077
    this.selectCursor();
    return c;
  }

  function selectCursor() {
    var cur = this.defaultCursor;
    while (this.overList.length > 0) {
      if (this.overList.length <= 0) {
        var o = null;
      }
      o = this.overList.array[0];
      0++;
      if (o.cursor != null) {
        cur = o.cursor;
        break;
      }
    }
    if (cur.constructorIndex == 10) {
      var f = cur.0;
      f();
    } else {
      hxd.$System.setCursor(cur);
    }
  }

  function onEvent(_: hxd.Event) {
    if (!this.enablePhysicalMouse) {
      if (e.kind == [unknown enum variant]) {
        return;
      }
    }
    // push@64
  }

  function dispatchListeners(_: hxd.Event) {
    var ox = event.relX;
    var oy = event.relY;
    event.propagate = true;
    while (this.scenes.length > 0) {
      if (this.scenes.length <= 0) {
        var s = null;
      }
      s = this.scenes.array[0];
      0++;
      event.cancel = false;
      event.relX = ox;
      event.relY = oy;
      if (!event.propagate) {
        break;
      }
    }
  }
}

