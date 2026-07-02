// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene._Graphics.$GPoint extends hl.Class {

  dynamic function __constructor__(y: Float, z: Float, r: Float, g: Float, b: Float, a: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
    this.r = r;
    this.g = g;
    this.b = b;
    this.a = a;
  }
}

class h3d.scene.$Graphics extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.lineSize = 0;
    this.curR = 0;
    this.curZ = 0;
    this.curY = 0;
    this.curX = 0;
    this.bprim = new h3d.prim.BigPrimitive@2285(get_POS3D_NORMAL_UV_RGBA(), null);
    this.bprim.isStatic = false;
    // __constructor__@4413
    __constructor__(this, this.bprim, null, parent);
    // alloc_array@333
    // <none>@334
    this.tmpPoints = <none>(alloc_array([missing expr], 0));
    this.lineShader = new h3d.shader.LineShader@2286(null, null);
    // setPriority@3343
    this.lineShader.setPriority(-100);
    // set_castShadows@4571
    // set_enableLights@3489
    // addShader@3472
    var vcolor = new h3d.shader.VertexColorAlpha@2315();
    // setPriority@3343
    vcolor.setPriority(-100);
    // addShader@3472
    // set_culling@3494
  }
}

class h3d.scene.Graphics extends h3d.scene.Mesh {
  var bprim: h3d.prim.BigPrimitive;
  var curX: Float;
  var curY: Float;
  var curZ: Float;
  var curR: Float;
  var curG: Float;
  var curB: Float;
  var curA: Float;
  var lineSize: Float;
  var lineShader: h3d.shader.LineShader;
  var tmpPoints: hl.types.ArrayObj;
  var is3D: Bool;

  static function __constructor__(parent: h3d.scene.Graphics, _: h3d.scene.Object) {
    this.lineSize = 0;
    this.curR = 0;
    this.curZ = 0;
    this.curY = 0;
    this.curX = 0;
    this.bprim = new h3d.prim.BigPrimitive@2285(get_POS3D_NORMAL_UV_RGBA(), null);
    this.bprim.isStatic = false;
    // __constructor__@4413
    __constructor__(this, this.bprim, null, parent);
    // alloc_array@333
    // <none>@334
    this.tmpPoints = <none>(alloc_array([missing expr], 0));
    this.lineShader = new h3d.shader.LineShader@2286(null, null);
    // setPriority@3343
    this.lineShader.setPriority(-100);
    // set_castShadows@4571
    // set_enableLights@3489
    // addShader@3472
    var vcolor = new h3d.shader.VertexColorAlpha@2315();
    // setPriority@3343
    vcolor.setPriority(-100);
    // addShader@3472
    // set_culling@3494
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    // clear@4497
    this.bprim.clear();
  }

  function set_is3D(_: Bool): Bool {
    if (this.is3D == v) {
      return v;
    }
    if (v) {
      // fromColor@2883
      // set_texture@4578
      // removeShader@3476
    } else {
      // set_texture@4578
      // addShader@3472
    }
    // clear@4497
    this.bprim.clear();
    // alloc_array@333
    // <none>@334
    this.tmpPoints = <none>(alloc_array([missing expr], 0));
    this.is3D = v;
    return v;
  }

  function flushLine() {
    var pts = this.tmpPoints;
    var last = pts.length - 1;
    var prev = if (pts.length <= last) {
      null;
    } else {
      pts.array[last];
    };
    var p = if (pts.length <= 0) {
      null;
    } else {
      pts.array[0];
    };
    if (p.x == prev.x) {
      if (p.y == prev.y) {
      }
    }
    var closed = if (p.z == prev.z) {
      true;
    } else {
      false;
    };
    var count = pts.length;
    if (!closed) {
      var prevLast = if (pts.length <= last - 1) {
        null;
      } else {
        pts.array[last - 1];
      };
      if (prevLast == null) {
        prevLast = p;
      }
      var pNext = if (pts.length <= 1) {
        null;
      } else {
        pts.array[1];
      };
      if (pNext == null) {
        pNext = prevLast;
      }
      prev = new h3d.scene._Graphics.GPoint@17356(pNext.x * 2 - pNext.x, pNext.y * 2 - pNext.y, pNext.z * 2 - pNext.z, 0, 0, 0, 0);
    } else {
      if (pNext != prev) {
        count--;
        last--;
        if (pts.length <= last) {
        }
        prev = pts.array[last];
      }
    }
    var pindex = 1;
    var v = 0;
    while (count > 0) {
      var i = 0;
      i++;
      if (pts.length <= i + 1 % pts.length) {
        var next = null;
      }
      next = pts.array[i + 1 % pts.length];
      var nx1 = prev.y - pNext.y;
      var ny1 = pNext.x - prev.x;
      var ns1 = 1 / nx1 * nx1 + ny1 * ny1;
      var nx2 = pNext.y - next.y;
      var ny2 = next.x - pNext.x;
      var ns2 = 1 / nx2 * nx2 + ny2 * ny2;
      var nx = nx1 * ns1 + nx2 * ns2;
      var ny = ny1 * ns1 + ny2 * ns2;
      var ns = 1 / nx * nx + ny * ny;
      nx = nx * ns;
      ny = ny * ns;
      var size = nx * nx1 * ns1 + ny * ny1 * ns1;
      var d = this.lineSize * 0.5 / size;
      nx = nx * d;
      ny = ny * d;
      if (reg26 - 1 <= i) {
        if (!closed) {
          var hasIndex = false;
        }
      }
      hasIndex = true;
      if (hasIndex) {
      }
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.x + nx;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.y + ny;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.z;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = v;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.r;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.g;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.b;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.a;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.x - nx;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.y - ny;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.z;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = v;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.r;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.g;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.b;
      reg29++;
      if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
      }
      this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = pNext.a;
      v = 1 - v;
      if (hasIndex) {
        if (i == last) {
          var pnext = pindex - pindex;
        }
        pnext = 2;
        reg36++;
        if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
        }
        reg36++;
        if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
        }
        reg36++;
        if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
        }
        reg36++;
        if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
        }
        reg36++;
        if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
        }
        reg36++;
        if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
        }
      }
      pindex = pindex + 2;
      prev = pNext;
      p = next;
    }
  }

  function flush() {
    if (this.tmpPoints.length == 0) {
      return;
    }
    if (this.is3D) {
      // flushLine@4442
      this.flushLine();
      // alloc_array@333
      // <none>@334
      this.tmpPoints = <none>(alloc_array([missing expr], 0));
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // flush@4443
    this.flush();
    // flush@4493
    this.bprim.flush();
  }

  function draw(_: h3d.scene.RenderContext) {
    // flush@4443
    this.flush();
    // flush@4493
    this.bprim.flush();
    // draw@4398
    this.draw(ctx);
  }

  function clear() {
    // flush@4443
    this.flush();
    // clear@4497
    this.bprim.clear();
  }

  function lineStyle(color: other, alpha: other, _: other) {
    size = if (size == null) {
      0;
    } else {
      size;
    };
    color = if (color == null) {
      0;
    } else {
      color;
    };
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    // flush@4443
    this.flush();
    if (this.lineSize != size) {
      this.lineSize = size;
      if (!this.is3D) {
        this.lineShader.width__ = this.lineSize;
      }
    }
    // setColor@4449
    this.setColor(color, alpha);
  }

  function setColorF(g: Float, b: Float, a: Float, _: other) {
    a = if (a == null) {
      1;
    } else {
      a;
    };
    this.curA = a;
    this.curR = r;
    this.curG = g;
    this.curB = b;
  }

  function setColor(alpha: Int, _: other) {
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    this.curA = alpha;
    this.curR = color >> 16 && 255 / 255;
    this.curG = color >> 8 && 255 / 255;
    this.curB = color && 255 / 255;
  }

  function drawLine(p2: h3d.VectorImpl, _: h3d.VectorImpl) {
    // moveTo@4451
    this.moveTo(p1.x, p1.y, p1.z);
    // lineTo@4453
    this.lineTo(p2.x, p2.y, p2.z);
  }

  function moveTo(y: Float, z: Float, _: Float) {
    if (this.is3D) {
      // flush@4443
      this.flush();
      // lineTo@4453
      this.lineTo(x, y, z);
    } else {
      this.curX = x;
      this.curY = y;
      this.curZ = z;
    }
  }

  function addVertex(y: Float, z: Float, r: Float, g: Float, b: Float, a: Float, _: Float) {}

  function lineTo(y: Float, z: Float, _: Float) {
    if (this.is3D) {
      this.bprim.bounds.xMin = this.curX;
      this.bprim.bounds.xMax = this.curX;
      this.bprim.bounds.yMin = this.curY;
      this.bprim.bounds.yMax = this.curY;
      this.bprim.bounds.zMin = this.curZ;
      this.bprim.bounds.zMax = this.curZ;
      this.bprim.bounds.xMin = x;
      this.bprim.bounds.xMax = x;
      this.bprim.bounds.yMin = y;
      this.bprim.bounds.yMax = y;
      this.bprim.bounds.zMin = z;
      this.bprim.bounds.zMax = z;
      return;
    }
    var nx = x - this.curX;
    var ny = y - this.curY;
    var nz = z - this.curZ;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curX;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curY;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curZ;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nx;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = ny;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nz;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curR;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curG;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curB;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curA;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curX;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curY;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curZ;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nx;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = ny;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nz;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curR;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curG;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curB;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curA;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curX;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curY;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curZ;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nx;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = ny;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nz;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 0;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curR;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curG;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curB;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curA;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curX;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curY;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curZ;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nx;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = ny;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = nz;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = 1;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curR;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curG;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curB;
    reg18++;
    if (this.bprim.tmpBuf.length <= this.bprim.bufPos) {
    }
    this.bprim.tmpBuf.bytes[this.bprim.bufPos << 2] = this.curA;
    reg18++;
    if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
    }
    reg18++;
    if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
    }
    reg18++;
    if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
    }
    reg18++;
    if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
    }
    reg18++;
    if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
    }
    reg18++;
    if (this.bprim.tmpIdx.length <= this.bprim.idxPos) {
    }
    this.curX = x;
    this.curY = y;
    this.curZ = z;
  }
}

