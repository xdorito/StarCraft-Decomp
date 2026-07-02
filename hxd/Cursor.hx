// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$CustomCursor extends hl.Class {

  dynamic function __constructor__(speed: hl.types.ArrayObj, offsetX: Float, offsetY: Int, _: Int) {
    this.frames = frames;
    this.speed = speed;
    this.offsetX = offsetX;
    this.offsetY = offsetY;
    this.frameDelay = 1 / speed;
    this.frameTime = 0;
    this.frameIndex = 0;
  }
}

class hxd.$Cursor extends hl.Enum {
  var Button: other;
  var Default: other;
  var Hide: other;
  var Move: other;
  var ResizeNESW: other;
  var ResizeNS: other;
  var ResizeNWSE: other;
  var ResizeWE: other;
  var TextInput: other;

  dynamic function Custom(): other {
    return Custom(reg0);
  }

  dynamic function Callback(): other {
    return Callback(reg0);
  }
}

class hxd.CustomCursor {
  var frames: hl.types.ArrayObj;
  var speed: Float;
  var offsetX: Int;
  var offsetY: Int;
  var alloc: hl.types.ArrayObj;
  var frameDelay: Float;
  var frameTime: Float;
  var frameIndex: Int;

  static function __constructor__(frames: hxd.CustomCursor, speed: hl.types.ArrayObj, offsetX: Float, offsetY: Int, _: Int) {
    this.frames = frames;
    this.speed = speed;
    this.offsetX = offsetX;
    this.offsetY = offsetY;
    this.frameDelay = 1 / speed;
    this.frameTime = 0;
    this.frameIndex = 0;
  }

  function reset() {
    this.frameTime = 0;
    this.frameIndex = 0;
  }

  function update(_: Float): Int {
    var newTime = this.frameTime + dt;
    var delay = this.frameDelay;
    var index = this.frameIndex;
    while ([no condition]) {
      newTime = newTime - delay;
      index++;
    }
    this.frameTime = newTime;
    if (this.frames.length <= index) {
      index = index % this.frames.length;
    }
    if (index != this.frameIndex) {
      this.frameIndex = index;
      return index;
    }
    return -1;
  }

  function dispose() {
    while (this.frames.length > 0) {
      if (this.frames.length <= 0) {
        var f = null;
      }
      f = this.frames.array[0];
      0++;
      f.data = null;
    }
    // alloc_array@333
    // <none>@334
    this.frames = <none>(alloc_array([missing expr], 0));
    if (this.alloc != null) {
      while (this.alloc.length > 0) {
        if (this.alloc.length <= 0) {
          var cur = null;
        }
        cur = this.alloc.array[0];
        0++;
        // destroy@19329
        destroy(cur);
      }
      this.alloc = null;
    }
  }
}

