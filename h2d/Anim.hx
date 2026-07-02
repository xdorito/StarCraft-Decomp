// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$Anim extends hl.Class {

  dynamic function __constructor__(speed: hl.types.ArrayObj, parent: other, _: h2d.Object) {
    speed = if (speed == null) {
      15;
    } else {
      speed;
    };
    if (this.onAnimEnd == null) {
      // closure : onAnimEnd@23716
      this.onAnimEnd = this.onAnimEnd;
    }
    this.fading = false;
    this.loop = true;
    this.pause = false;
    // __constructor__@3463
    __constructor__(this, parent);
    if (frames == null) {
      // alloc_array@333
      // <none>@334
    }
    this.frames = frames;
    this.curFrame = 0;
    this.speed = speed;
  }
}

class h2d.Anim extends h2d.Drawable {
  var frames: hl.types.ArrayObj;
  var speed: Float;
  var pause: Bool;
  var loop: Bool;
  var fading: Bool;
  var curFrame: Float;

  dynamic function onAnimEnd() {}

  static function __constructor__(frames: h2d.Anim, speed: hl.types.ArrayObj, parent: other, _: h2d.Object) {
    speed = if (speed == null) {
      15;
    } else {
      speed;
    };
    if (this.onAnimEnd == null) {
      // closure : onAnimEnd@23716
      this.onAnimEnd = this.onAnimEnd;
    }
    this.fading = false;
    this.loop = true;
    this.pause = false;
    // __constructor__@3463
    __constructor__(this, parent);
    if (frames == null) {
      // alloc_array@333
      // <none>@334
    }
    this.frames = frames;
    this.curFrame = 0;
    this.speed = speed;
  }

  function get_currentFrame(): Float {
    return this.curFrame;
  }

  function play(atFrame: hl.types.ArrayObj, _: other) {
    atFrame = if (atFrame == null) {
      0;
    } else {
      atFrame;
    };
    if (frames == null) {
      // alloc_array@333
      // <none>@334
    }
    this.frames = frames;
    // set_currentFrame@23717
    this.pause = false;
  }

  function set_currentFrame(_: Float): Float {
    if (this.frames.length == 0) {
    }
    this.curFrame = frame % this.frames.length;
    this.curFrame = this.curFrame + this.frames.length;
    return this.curFrame;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    // getFrame@23720
    var tile = this.getFrame();
    if (tile != null) {
      // addBounds@3097
      addBounds(this, relativeTo, out, tile.dx, tile.dy, tile.width, tile.height);
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    var prev = this.curFrame;
    if (!this.pause) {
      this.curFrame = this.curFrame + this.speed * ctx.elapsedTime;
    }
    if (this.loop) {
      if (this.frames.length == 0) {
        this.curFrame = 0;
      } else {
        this.curFrame = this.curFrame % this.frames.length;
      }
      this.onAnimEnd();
    } else {
      this.curFrame = this.frames.length;
      if (this.curFrame != prev) {
        this.onAnimEnd();
      }
    }
  }

  function getFrame(): h2d.Tile {
    var i = this.curFrame;
    if (i == this.frames.length) {
      i--;
    }
    if (this.frames.length <= i) {
    }
    return this.frames.array[i];
  }

  function draw(_: h2d.RenderContext) {
    // getFrame@23720
    var t = this.getFrame();
    if (this.fading) {
      var i = this.curFrame + 1;
      if (this.frames.length <= i) {
        if (!this.loop) {
          return;
        }
        i = 0;
      }
      var t2 = if (this.frames.length <= i) {
        null;
      } else {
        this.frames.array[i];
      };
      var old = ctx.globalAlpha;
      var alpha = this.curFrame - this.curFrame;
      ctx.globalAlpha = ctx.globalAlpha * 1 - alpha;
      // emitTile@3338
      this.emitTile(ctx, t);
      ctx.globalAlpha = old * alpha;
      // emitTile@3338
      this.emitTile(ctx, t2);
      ctx.globalAlpha = old;
    } else {
      // emitTile@3338
      this.emitTile(ctx, t);
    }
  }
}

