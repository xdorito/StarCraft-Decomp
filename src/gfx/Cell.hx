// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$Cell extends hl.Class {

  dynamic function __constructor__(X: h3d.scene.Object, Y: Int, Z: Int, _: Int) {
    // __constructor__@12258
    __constructor__(this, parent);
    this.X = X;
    this.Y = Y;
    this.Z = Z;
    if (this.x != X * 1000) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = X * 1000;
    if (this.y != Y * 1000) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = Y * 1000;
    if (this.z != Z * 1000) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = Z * 1000;
  }
}

class gfx.Cell extends gfx.GPUAnchor {
  var X: Int;
  var Y: Int;
  var Z: Int;

  static function __constructor__(parent: gfx.Cell, X: h3d.scene.Object, Y: Int, Z: Int, _: Int) {
    // __constructor__@12258
    __constructor__(this, parent);
    this.X = X;
    this.Y = Y;
    this.Z = Z;
    if (this.x != X * 1000) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = X * 1000;
    if (this.y != Y * 1000) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = Y * 1000;
    if (this.z != Z * 1000) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = Z * 1000;
  }

  function compare(Y: Int, Z: Int, _: Int): Bool {
    if (this.X == X) {
      if (this.Y == Y) {
      }
    }
    if (this.Z == Z) {
    }
    return false;
  }
}

