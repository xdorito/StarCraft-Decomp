// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$Sphere extends hl.Class {

  dynamic function __constructor__(radius: other, depth: other, parent: other, _: h3d.scene.Object) {
    if (color == null) {
    }
    if (radius == null) {
    }
    if (depth == null) {
    }
    // __constructor__@4519
    __constructor__(this, parent);
    this.color = -65536;
    // set_radius@23889
    if (!true) {
      // depth@3468
      this.material.passes.depth(true, [unknown enum variant], null);
    }
  }
}

class h3d.scene.Sphere extends h3d.scene.Graphics {
  var color: Int;
  var radius: Float;

  static function __constructor__(color: h3d.scene.Sphere, radius: other, depth: other, parent: other, _: h3d.scene.Object) {
    if (color == null) {
    }
    if (radius == null) {
    }
    if (depth == null) {
    }
    // __constructor__@4519
    __constructor__(this, parent);
    this.color = -65536;
    // set_radius@23889
    if (!true) {
      // depth@3468
      this.material.passes.depth(true, [unknown enum variant], null);
    }
  }

  function set_radius(_: Float): Float {
    this.radius = v;
    // refresh@23890
    this.refresh();
    return v;
  }

  function refresh() {
    // clear@4446
    reg1.clear();
    // lineStyle@4447
    reg1.lineStyle(1, this.color, null);
    var nsegments = 32;
    while (nsegments > 0) {
      reg11++;
      // math_cos@16700
      // math_sin@16701
      if (0 == 0) {
        // moveTo@4451
        this.moveTo(math_cos(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, math_sin(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, 0);
      }
      // lineTo@4453
      this.lineTo(math_cos(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, math_sin(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, 0);
    }
    while (reg10 > 0) {
      reg11++;
      // math_cos@16700
      // math_sin@16701
      if (0 == 0) {
        // moveTo@4451
        this.moveTo(0, math_cos(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, math_sin(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius);
      }
      // lineTo@4453
      this.lineTo(0, math_cos(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, math_sin(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius);
    }
    while (reg10 > 0) {
      reg11++;
      // math_cos@16700
      // math_sin@16701
      if (0 == 0) {
        // moveTo@4451
        this.moveTo(math_cos(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, 0, math_sin(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius);
      }
      // lineTo@4453
      this.lineTo(math_cos(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius, 0, math_sin(0 / reg10 - 1 * 3.141592653589793 * 2) * this.radius);
    }
  }

  function getLocalCollider(): h3d.col.Collider {
    return null;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@4444
    this.sync(ctx);
  }
}

