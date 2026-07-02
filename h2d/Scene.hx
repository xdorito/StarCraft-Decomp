// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$ScaleMode extends hl.Enum {
  var Resize: other;

  dynamic function LetterBox(_: Int, _: other, _: other, _: other): other {
    return LetterBox(reg0, reg1, reg2, reg3, reg4);
  }

  dynamic function Fixed(_: Int, _: Float, _: other, _: other): other {
    return Fixed(reg0, reg1, reg2, reg3, reg4);
  }

  dynamic function AutoZoom(_: Int, _: other): other {
    return AutoZoom(reg0, reg1, reg2);
  }

  dynamic function Custom(_: Int, _: Float, _: Float): other {
    return Custom(reg0, reg1, reg2, reg3);
  }

  dynamic function Zoom(): other {
    return Zoom(reg0);
  }

  dynamic function Stretch(_: Int): other {
    return Stretch(reg0, reg1);
  }
}

class h2d.$Scene extends hl.Class {

  dynamic function __constructor__() {
    if (this.mark == null) {
      // closure : mark@3199
      this.mark = this.mark;
    }
    this.scaleMode = [unknown enum variant];
    // __constructor__@3159
    __constructor__(this, null);
    var e = h3d.$Engine.CURRENT;
    this.ctx = new h2d.RenderContext@1079(this);
    // alloc_array@333
    // <none>@334
    this._cameras = <none>(alloc_array([missing expr], 0));
    if (this._cameras.length <= 0) {
    }
    // set_interactiveCamera@3170
    this.width = e.width;
    this.height = e.height;
    this.viewportA = 2 / e.width;
    this.viewportD = 2 / e.height;
    this.viewportX = -1;
    this.viewportY = -1;
    this.viewportScaleX = 1;
    this.viewportScaleY = 1;
    this.offsetX = 0;
    this.offsetY = 0;
    this.interactive = new hl.types.ArrayObj@45();
    this.eventListeners = new hl.types.ArrayObj@45();
    this.shapePoint = new h2d.col.PointImpl@447(0, 0);
    this.window = getInstance();
    this.posChanged = true;
  }
}

// <failed to decompile class h2d.Scene>

static function <none>(e: other, _: hxd.Event) {
  // screenToViewport@3182
  e.1.screenToViewport(reg1);
  e.0(reg1);
}

