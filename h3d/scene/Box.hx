// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.Box extends h3d.scene.Graphics {
  var color: Int;
  var bounds: h3d.col.Bounds;
  var thickness: Float;
  var prevXMin: Float;
  var prevYMin: Float;
  var prevZMin: Float;
  var prevXMax: Float;
  var prevYMax: Float;
  var prevZMax: Float;

  static function __constructor__(color: h3d.scene.Box, bounds: other, depth: h3d.col.Bounds, parent: other, _: h3d.scene.Object) {
    if (color == null) {
    }
    if (depth == null) {
    }
    this.prevZMax = -1000000000;
    this.prevYMax = -1000000000;
    this.prevXMax = -1000000000;
    this.prevZMin = 1000000000;
    this.prevYMin = 1000000000;
    this.prevXMin = 1000000000;
    this.thickness = 1;
    // __constructor__@4519
    __constructor__(this, parent);
    this.color = -65536;
    this.bounds = bounds;
    if (!true) {
      // depth@3468
      this.material.passes.depth(true, [unknown enum variant], null);
    }
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var b = if (o == null) {
      new h3d.col.Bounds@672().xMin = this.bounds.xMin;
      new h3d.col.Bounds@672().xMax = this.bounds.xMax;
      new h3d.col.Bounds@672().yMin = this.bounds.yMin;
      new h3d.col.Bounds@672().yMax = this.bounds.yMax;
      new h3d.col.Bounds@672().zMin = this.bounds.zMin;
      new h3d.col.Bounds@672().zMax = this.bounds.zMax;
      new h3d.scene.Box@2287(this.color, new h3d.col.Bounds@672(), this.material.passes.depthWrite, null);
    } else {
      o;
    };
    return b;
  }

  function getLocalCollider(): h3d.col.Collider {
    return null;
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.bounds == null) {
      if (this.prevXMin == -0.5) {
        if (this.prevYMin == -0.5) {
          if (this.prevZMin == -0.5) {
            if (this.prevXMax == 0.5) {
              if (this.prevYMax == 0.5) {
                if (this.prevZMax == 0.5) {
                  return;
                }
              }
            }
          }
        }
      }
      this.prevXMin = -0.5;
      this.prevYMin = -0.5;
      this.prevZMin = -0.5;
      this.prevXMax = 0.5;
      this.prevYMax = 0.5;
      this.prevZMax = 0.5;
    } else {
      if (this.prevXMin == this.bounds.xMin) {
        if (this.prevYMin == this.bounds.yMin) {
          if (this.prevZMin == this.bounds.zMin) {
            if (this.prevXMax == this.bounds.xMax) {
              if (this.prevYMax == this.bounds.yMax) {
                if (this.prevZMax == this.bounds.zMax) {
                  return;
                }
              }
            }
          }
        }
      }
      this.prevXMin = this.bounds.xMin;
      this.prevYMin = this.bounds.yMin;
      this.prevZMin = this.bounds.zMin;
      this.prevXMax = this.bounds.xMax;
      this.prevYMax = this.bounds.yMax;
      this.prevZMax = this.bounds.zMax;
    }
    // clear@4446
    this.clear();
    // lineStyle@4447
    this.lineStyle(this.thickness, this.color, null);
    // moveTo@4451
    this.moveTo(this.prevXMin, this.prevYMin, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMax, this.prevYMin, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMax, this.prevYMax, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMin, this.prevYMax, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMin, this.prevYMin, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMin, this.prevYMin, this.prevZMax);
    // lineTo@4453
    this.lineTo(this.prevXMax, this.prevYMin, this.prevZMax);
    // lineTo@4453
    this.lineTo(this.prevXMax, this.prevYMax, this.prevZMax);
    // lineTo@4453
    this.lineTo(this.prevXMin, this.prevYMax, this.prevZMax);
    // lineTo@4453
    this.lineTo(this.prevXMin, this.prevYMin, this.prevZMax);
    // moveTo@4451
    this.moveTo(this.prevXMax, this.prevYMin, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMax, this.prevYMin, this.prevZMax);
    // moveTo@4451
    this.moveTo(this.prevXMin, this.prevYMax, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMin, this.prevYMax, this.prevZMax);
    // moveTo@4451
    this.moveTo(this.prevXMax, this.prevYMax, this.prevZMin);
    // lineTo@4453
    this.lineTo(this.prevXMax, this.prevYMax, this.prevZMax);
    // sync@4444
    this.sync(ctx);
  }
}

class h3d.scene.$Box extends hl.Class {

  dynamic function __constructor__(bounds: other, depth: h3d.col.Bounds, parent: other, _: h3d.scene.Object) {
    if (color == null) {
    }
    if (depth == null) {
    }
    this.prevZMax = -1000000000;
    this.prevYMax = -1000000000;
    this.prevXMax = -1000000000;
    this.prevZMin = 1000000000;
    this.prevYMin = 1000000000;
    this.prevXMin = 1000000000;
    this.thickness = 1;
    // __constructor__@4519
    __constructor__(this, parent);
    this.color = -65536;
    this.bounds = bounds;
    if (!true) {
      // depth@3468
      this.material.passes.depth(true, [unknown enum variant], null);
    }
  }
}

