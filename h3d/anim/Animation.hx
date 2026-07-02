// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.Animation {
  var name: <none>;
  var resourcePath: <none>;
  var frameCount: Int;
  var sampling: Float;
  var frame: Float;
  var speed: Float;
  var onAnimEnd: Function;
  var onEvent: Function;
  var pause: Bool;
  var loop: Bool;
  var sourceEvents: hl.types.ArrayObj;
  var events: hl.types.ArrayObj;
  var isInstance: Bool;
  var objects: hl.types.ArrayObj;
  var isSync: Bool;
  var lastEvent: Int;
  static var EPSILON: Float;

  static function isAnimation(filename: <none>): Bool {
    // toLowerCase@1
    var lowerCase = filename.toLowerCase();
    // startsWith@15800
    if (!startsWith(lowerCase, "anim_")) {
      // indexOf@5
    }
    if (lowerCase.indexOf("_anim_", null) <= 0) {
    }
    return true;
  }

  static function __constructor__(name: h3d.anim.Animation, frameCount: <none>, sampling: Int, _: Float) {
    this.name = name;
    this.frameCount = frameCount;
    this.sampling = sampling;
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.lastEvent = -1;
    this.frame = 0;
    this.speed = 1;
    this.loop = true;
    this.pause = false;
  }

  function getDuration(): Float {
    return this.frameCount / this.sampling * this.speed;
  }

  function frameToTime(_: Int): Float {
    return f / this.sampling * this.speed;
  }

  function getIFrame(): Int {
    var f = this.frame;
    var max = this.endFrame();
    if (f == max) {
      f--;
    }
    return f;
  }

  function unbind(_: <none>) {
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var o = null;
      }
      o = this.objects.array[0];
      0++;
      if (o.objectName == objectName) {
        this.isSync = false;
        o.targetObject = null;
        o.targetSkin = null;
        return;
      }
    }
  }

  function getEvents(): hl.types.ArrayObj {
    return this.events;
  }

  function getSourceEvents(): hl.types.ArrayObj {
    return this.sourceEvents;
  }

  function setEvents(_: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    var i = 0;
    while (this.frameCount > i) {
      i++;
      // push@64
    }
    this.events = <none>(alloc_array([missing expr], 0));
    while (evts.length > 0) {
      if (evts.length <= 0) {
        var e = null;
      }
      e = evts.array[0];
      0++;
      if (this.events.length <= e.frame) {
      }
      if (null.array[e.frame] == null) {
        // alloc_array@333
        // <none>@334
        if (this.events.length <= e.frame) {
          // __expand@84
          this.events.__expand(e.frame);
        }
        this.events.array[e.frame] = <none>(alloc_array([missing expr], 0));
      }
      if (this.events.length <= e.frame) {
      }
      // push@64
    }
  }

  function addEvent(name: Int, originalEvent: <none>, _: other) {
    if (this.events == null) {
      // alloc_array@333
      // <none>@334
      this.events = <none>(alloc_array([missing expr], 0));
    }
    var e = {frame: frame, name: name, originalEvent: originalEvent};
    if (this.events.length <= frame) {
    }
    if (null.array[frame] == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = e;
      // <none>@334
      if (this.events.length <= frame) {
        // __expand@84
        this.events.__expand(frame);
      }
      this.events.array[frame] = <none>(alloc_array([missing expr], 1));
    } else {
      if (this.events.length <= frame) {
      }
      // push@64
    }
  }

  function removeEvent(name: Int, _: <none>) {
    if (this.events != null) {
      if (this.events.length <= frame) {
      }
    }
    if (null.array[frame] == null) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Can't delete event " + name + " because it doesn't exist at frame " + frame)
    }
    if (this.events.length <= reg5) {
    }
    while (null.array[reg5].length > 0) {
      if (null.array[reg5].length <= 0) {
        var e = null;
      }
      e = null.array[reg5].array[0];
      0++;
      if (e.name == name) {
        if (e.frame == reg5) {
          if (this.events.length <= reg5) {
          }
          // remove@74
          if (this.events.length <= reg5) {
          }
          if (null.array[reg5].length == 0) {
            if (this.events.length <= reg5) {
              // __expand@84
              this.events.__expand(reg5);
            }
            this.events.array[reg5] = null;
          }
          break;
        }
      }
    }
  }

  function getEventTime(_: <none>): other {
    if (this.events == null) {
      return null;
    }
    while (this.events.length > 0) {
      var idx = 0;
      idx++;
      if (this.events.length <= idx) {
        var ev = null;
      }
      ev = ev.array[idx];
      if (ev == null) {
        continue;
      }
      while (ev.length > 0) {
        if (ev.length <= 0) {
          var event = null;
        }
        event = ev.array[0];
        0++;
        if (event.name == name) {
          return event.frame / this.sampling * this.speed;
        }
      }
    }
    return null;
  }

  function getObjects(): hl.types.ArrayObj {
    return this.objects;
  }

  function setFrame(_: Float) {
    this.frame = f;
    this.lastEvent = -1;
    while ([no condition]) {
      this.frame = this.frame + this.frameCount;
    }
    while ([no condition]) {
      this.frame = this.frame - this.frameCount;
    }
  }

  function clone(_: h3d.anim.Animation): h3d.anim.Animation {
    if (a == null) {
      a = new h3d.anim.Animation@654(this.name, this.frameCount, this.sampling);
    }
    a.objects = this.objects;
    a.speed = this.speed;
    a.loop = this.loop;
    a.pause = this.pause;
    a.events = this.events;
    a.resourcePath = this.resourcePath;
    return a;
  }

  function initInstance() {
    this.isInstance = true;
  }

  function loadProps(_: Dynamic) {
    // field@15987
    var animationData = field(props, "animations");
    // split@7
    // pop@63
    // field@15987
    var data = field(animationData, this.resourcePath.split("/").pop());
    // field@15987
    var eventsData = field(data, "events");
    // alloc_array@333
    // <none>@334
    this.events = <none>(alloc_array([missing expr], 0));
    if (eventsData != null) {
      // get_length@552
      if (eventsData.get_length() > 0) {
        // hasField@15988
      }
    }
    if (hasField(eventsData.array(0), "data")) {
      // alloc_array@333
      // <none>@334
      while (eventsData.get_length() > 0) {
        // get_length@552
        var e = eventsData.array(0);
        0++;
        new dynobj@10325()["frame"] = e["frame"];
        new dynobj@10325()["name"] = e["data"];
        // push@64
      }
      // setEvents@4374
      this.setEvents(<none>(alloc_array([missing expr], 0)));
    } else {
      if (this.sourceEvents != null) {
        while (this.sourceEvents.length > 0) {
          if (this.sourceEvents.length <= 0) {
            var se = null;
          }
          se = this.sourceEvents.array[0];
          0++;
          var overrideEvent = null;
          if (eventsData != null) {
            while (eventsData.get_length() > 0) {
              // get_length@552
              e = eventsData.array(0);
              0++;
              var ev = e;
              if (ev.originalEvent != null) {
                if (ev.originalEvent.name == se.name) {
                  if (ev.originalEvent.frame == se.frame) {
                    overrideEvent = ev;
                    break;
                  }
                }
              }
            }
          }
          if (overrideEvent != null) {
            // addEvent@4375
            this.addEvent(overrideEvent.frame, overrideEvent.name, overrideEvent.originalEvent);
          }
          // addEvent@4375
          this.addEvent(se.frame, se.name, se);
        }
      }
      if (eventsData != null) {
        while (eventsData.get_length() > 0) {
          // get_length@552
          e = eventsData.array(0);
          0++;
          ev = e;
          if (ev.originalEvent != null) {
            continue;
          }
          // addEvent@4375
          this.addEvent(ev.frame, ev.name, null);
        }
      }
    }
  }

  function createInstance(_: h3d.scene.Object): h3d.anim.Animation {
    // alloc_array@333
    // <none>@334
    var objects = <none>(alloc_array([missing expr], 0));
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var a = null;
      }
      a = this.objects.array[0];
      0++;
      // push@64
    }
    a = this.clone(null);
    a.objects = objects;
    a.onAnimEnd(base);
    a.frame();
    return a;
  }

  function bind(_: h3d.scene.Object) {
    var currentSkin = null;
    // copy@78
    while (this.objects.copy().length > 0) {
      if (this.objects.copy().length <= 0) {
        var a = null;
      }
      a = this.objects.copy().array[0];
      0++;
      if (currentSkin != null) {
        // get@532
        var j = currentSkin.skinData.namedJoints.get(a.objectName);
        if (j != null) {
          a.targetSkin = currentSkin;
          a.targetJoint = j.index;
          continue;
        }
      }
      var obj = base.cullingCollider(a.objectName);
      if (obj == null) {
        // remove@74
        continue;
      }
      // check@14
      if (h3d.scene.$Joint.check(obj)) {
        var joint = obj;
      }
      joint = null;
      if (joint != null) {
        currentSkin = joint.parent;
        if (currentSkin != null) {
        }
        a.targetSkin = joint.skin;
        a.targetJoint = joint.index;
      }
      a.targetObject = obj;
    }
    this.isSync = false;
  }

  function getPropValue(propName: <none>, _: <none>): other {
    return null;
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    // thrown@23
    throw thrown("assert")
  }

  function isPlaying(): Bool {
    if (!this.pause) {
    }
    return false;
  }

  function endFrame(): Int {
    return this.frameCount;
  }

  function update(_: Float): Float {
    if (!this.isInstance) {
      // thrown@23
      throw thrown("You must instantiate this animation first")
    }
    // isPlaying@4387
    if (!this.isPlaying()) {
      return 0;
    }
    if (this.events != null) {
      if (this.onEvent != null) {
        var f0 = this.frame;
        var f1 = this.frame + dt * this.speed * this.sampling;
        if (this.frameCount <= f1) {
          f1 = this.frameCount - 1;
        }
        while (f1 + 1 > f0) {
          var f = f0;
          f++;
          if (f == this.lastEvent) {
            continue;
          }
          this.lastEvent = f;
          if (this.events.length <= f) {
          }
          if (null.array[f] != null) {
            var oldF = this.frame;
            var oldDT = dt;
            dt = oldDT - f - this.frame / this.speed * this.sampling;
            this.frame = f;
            if (this.events.length <= f) {
            }
            while (null.array[f].length > 0) {
              if (null.array[f].length <= 0) {
                var e = null;
              }
              e = null.array[f].array[0];
              0++;
              this.onEvent(e.name);
            }
            if (this.frame == f) {
              if (f == this.frameCount - 1) {
                this.frame = oldF;
                dt = oldDT;
                break;
              }
            }
            return dt;
          }
        }
      }
    }
    if (this.onAnimEnd != null) {
      var end = this.endFrame();
      var et = if (this.speed == 0) {
        0;
      } else {
        end - this.frame / this.speed * this.sampling;
      };
      this.frame = end;
      dt = dt - et;
      this.onAnimEnd();
      if (this.frame == end) {
        // isPlaying@4387
        if (this.isPlaying()) {
          if (this.loop) {
            this.frame = 0;
          } else {
            dt = 0;
          }
        }
      }
      return dt;
    }
    this.frame = this.frame + dt * this.speed * this.sampling;
    if (this.loop) {
      this.frame = this.frame % this.frameCount;
    } else {
      this.frame = this.frameCount;
    }
    return 0;
  }

  function initAndBind(_: h3d.scene.Object) {
    this.bind(obj);
    this.initInstance();
    this.pause = true;
  }

  function toString(): <none> {
    return this.name;
  }

  function __string(): hl.Bytes {
    // toString@4391
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d.anim.$AnimatedObject extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.objectName = name;
  }
}

class h3d.anim.$Animation extends hl.Class {
  var EPSILON: Float;

  dynamic function isAnimation(): Bool {
    // toLowerCase@1
    var lowerCase = filename.toLowerCase();
    // startsWith@15800
    if (!startsWith(lowerCase, "anim_")) {
      // indexOf@5
    }
    if (lowerCase.indexOf("_anim_", null) <= 0) {
    }
    return true;
  }

  dynamic function __constructor__(frameCount: <none>, sampling: Int, _: Float) {
    this.name = name;
    this.frameCount = frameCount;
    this.sampling = sampling;
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.lastEvent = -1;
    this.frame = 0;
    this.speed = 1;
    this.loop = true;
    this.pause = false;
  }
}

class h3d.anim.AnimatedObject {
  var objectName: <none>;
  var targetObject: h3d.scene.Object;
  var targetSkin: h3d.scene.Skin;
  var targetJoint: Int;

  static function __constructor__(name: h3d.anim.AnimatedObject, _: <none>) {
    this.objectName = name;
  }

  function clone(): h3d.anim.AnimatedObject {
    return new h3d.anim.AnimatedObject@4222(this.objectName);
  }
}

