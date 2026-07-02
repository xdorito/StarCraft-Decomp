// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$BigPrimitive extends hl.Class {
  var PREV_BUFFER: hl.types.ArrayBytes_hl_F32;
  var PREV_INDEX: hl.types.ArrayBytes_hl_UI16;

  dynamic function __constructor__(alloc: hxd.BufferFormat, _: hxd.impl.Allocator) {
    this.isStatic = true;
    this.hasTangents = false;
    this.startIndex = 0;
    this.idxPos = 0;
    this.bufPos = 0;
    // __constructor__@4485
    __constructor__(this);
    this.format = format;
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allIndexes = <none>(alloc_array([missing expr], 0));
    this.bounds = new h3d.col.Bounds@672();
    this.allocator = alloc;
    if (3 > format.stride) {
      // thrown@23
      throw thrown("Minimum stride = 3")
    }
    this.allocPos = make();
  }
}

class h3d.prim.BigPrimitive extends h3d.prim.Primitive {
  var format: hxd.BufferFormat;
  var buffers: hl.types.ArrayObj;
  var allIndexes: hl.types.ArrayObj;
  var tmpBuf: hl.types.ArrayBytes_hl_F32;
  var tmpIdx: hl.types.ArrayBytes_hl_UI16;
  var bounds: h3d.col.Bounds;
  var bufPos: Int;
  var idxPos: Int;
  var startIndex: Int;
  var flushing: Bool;
  var allocPos: hxd.impl.AllocPos;
  var allocator: hxd.impl.Allocator;
  var hasTangents: Bool;
  var isStatic: Bool;
  static var PREV_BUFFER: hl.types.ArrayBytes_hl_F32;
  static var PREV_INDEX: hl.types.ArrayBytes_hl_UI16;

  static function __constructor__(format: h3d.prim.BigPrimitive, alloc: hxd.BufferFormat, _: hxd.impl.Allocator) {
    this.isStatic = true;
    this.hasTangents = false;
    this.startIndex = 0;
    this.idxPos = 0;
    this.bufPos = 0;
    // __constructor__@4485
    __constructor__(this);
    this.format = format;
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allIndexes = <none>(alloc_array([missing expr], 0));
    this.bounds = new h3d.col.Bounds@672();
    this.allocator = alloc;
    if (3 > format.stride) {
      // thrown@23
      throw thrown("Minimum stride = 3")
    }
    this.allocPos = make();
  }

  function begin(icount: Int, _: Int) {
    this.startIndex = this.bufPos / this.format.stride;
    if (65535 <= this.startIndex + vcount) {
      if (65535 <= vcount) {
        // thrown@23
        throw thrown("Too many vertices in begin()")
      }
      // flush@4493
      this.flush();
    }
    if (this.tmpBuf == null) {
      this.tmpBuf = h3d.prim.$BigPrimitive.PREV_BUFFER;
      if (this.tmpBuf == null) {
        if (0 > 0) {
          if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
            if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
              // __expand@230
              new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
            }
            new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
          }
        }
        this.tmpBuf = new hl.types.ArrayBytes_hl_F32@34();
      } else {
        h3d.prim.$BigPrimitive.PREV_BUFFER = null;
      }
      if (this.isStatic) {
        if (65535 * this.format.stride > this.tmpBuf.length) {
          if (this.tmpBuf.length <= 65535 * this.format.stride - 1) {
            // __expand@230
            this.tmpBuf.__expand(65535 * this.format.stride - 1);
          }
          this.tmpBuf.bytes[65535 * this.format.stride - 1 << 2] = 0;
        }
      }
    }
    if (!this.isStatic) {
      if (vcount * this.format.stride + this.bufPos > this.tmpBuf.length) {
        if (this.tmpBuf.length <= vcount * this.format.stride + this.bufPos - 1) {
          // __expand@230
          this.tmpBuf.__expand(vcount * this.format.stride + this.bufPos - 1);
        }
        this.tmpBuf.bytes[vcount * this.format.stride + this.bufPos - 1 << 2] = 0;
      }
    }
    if (this.tmpIdx == null) {
      this.tmpIdx = h3d.prim.$BigPrimitive.PREV_INDEX;
      if (this.tmpIdx == null) {
        if (0 > 0) {
          if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
            if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
              // __expand@264
              new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
            }
          }
        }
        this.tmpIdx = new hl.types.ArrayBytes_hl_UI16@32();
      } else {
        h3d.prim.$BigPrimitive.PREV_INDEX = null;
      }
    }
    if (this.idxPos + icount > this.tmpIdx.length) {
      var size = if (this.tmpIdx.length == 0) {
        1024;
      } else {
        this.tmpIdx.length;
      };
      var req = this.idxPos + icount;
      while (req > size) {
        size = size << 1;
      }
      if (size > this.tmpIdx.length) {
        if (this.tmpIdx.length <= size - 1) {
          // __expand@264
          this.tmpIdx.__expand(size - 1);
        }
      }
    }
  }

  function addPoint(y: other, z: other, _: other) {
    reg6++;
    this.bufPos = reg6;
    if (this.tmpBuf.length <= this.bufPos) {
      // __expand@230
      this.tmpBuf.__expand(this.bufPos);
    }
    this.tmpBuf.bytes[this.bufPos << 2] = x;
    reg6++;
    this.bufPos = reg6;
    if (this.tmpBuf.length <= this.bufPos) {
      // __expand@230
      this.tmpBuf.__expand(this.bufPos);
    }
    this.tmpBuf.bytes[this.bufPos << 2] = y;
    reg6++;
    this.bufPos = reg6;
    if (this.tmpBuf.length <= this.bufPos) {
      // __expand@230
      this.tmpBuf.__expand(this.bufPos);
    }
    this.tmpBuf.bytes[this.bufPos << 2] = z;
    this.bounds.xMin = x;
    this.bounds.xMax = x;
    this.bounds.yMin = y;
    this.bounds.yMax = y;
    this.bounds.zMin = z;
    this.bounds.zMax = z;
  }

  function addBounds(y: Float, z: Float, _: Float) {
    this.bounds.xMin = x;
    this.bounds.xMax = x;
    this.bounds.yMin = y;
    this.bounds.yMax = y;
    this.bounds.zMin = z;
    this.bounds.zMax = z;
  }

  function addVertexValue(_: other) {
    reg4++;
    this.bufPos = reg4;
    if (this.tmpBuf.length <= this.bufPos) {
      // __expand@230
      this.tmpBuf.__expand(this.bufPos);
    }
    this.tmpBuf.bytes[this.bufPos << 2] = v;
  }

  function addIndex(_: Int) {
    reg4++;
    this.idxPos = reg4;
    if (this.tmpIdx.length <= this.idxPos) {
      // __expand@264
      this.tmpIdx.__expand(this.idxPos);
    }
  }

  function triCount(): Int {
    var count = 0;
    while (this.allIndexes.length > 0) {
      if (this.allIndexes.length <= 0) {
        var i = null;
      }
      i = this.allIndexes.array[0];
      0++;
      count = count + i.vertices;
    }
    count = count + this.idxPos;
    return count / 3;
  }

  function vertexCount(): Int {
    var count = 0;
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      count = count + b.vertices;
    }
    count = count + this.bufPos / this.format.stride;
    return count;
  }

  function flush() {
    if (this.tmpBuf != null) {
      if (this.bufPos > 0) {
        if (this.idxPos > 0) {
          this.flushing = true;
          var b = if (this.allocator != null) {
            // ofSubFloats@4504
            ofSubFloats(this.allocator, this.tmpBuf, this.bufPos / this.format.stride, this.format, null);
          } else {
            // ofSubFloats@2745
            ofSubFloats(this.tmpBuf, this.bufPos / this.format.stride, this.format, null);
          };
          // push@64
          var idx = if (this.allocator != null) {
            // ofIndexes@4507
            this.allocator.ofIndexes(this.tmpIdx, this.idxPos);
          } else {
            // alloc@25830
            alloc(this.tmpIdx, 0, this.idxPos);
          };
          // push@64
          this.flushing = false;
          b.allocPos = this.allocPos;
          idx.allocPos = this.allocPos;
        }
      }
      if (h3d.prim.$BigPrimitive.PREV_BUFFER != null) {
      }
      if (this.tmpBuf.length > h3d.prim.$BigPrimitive.PREV_BUFFER.length) {
        h3d.prim.$BigPrimitive.PREV_BUFFER = this.tmpBuf;
      }
      if (h3d.prim.$BigPrimitive.PREV_INDEX != null) {
      }
      if (this.tmpIdx.length > h3d.prim.$BigPrimitive.PREV_INDEX.length) {
        h3d.prim.$BigPrimitive.PREV_INDEX = this.tmpIdx;
      }
      this.tmpBuf = null;
      this.tmpIdx = null;
      this.bufPos = 0;
      this.idxPos = 0;
      this.startIndex = 0;
    }
  }

  function render(_: h3d.Engine) {
    if (this.tmpBuf != null) {
      // flush@4493
      this.flush();
    }
    while (this.buffers.length > 0) {
      var i = 0;
      i++;
      if (this.buffers.length <= i) {
      }
      if (this.allIndexes.length <= i) {
      }
      // renderIndexed@2537
      renderIndexed(engine, this.buffers.array[i], this.allIndexes.array[i], null, null);
    }
  }

  function getBounds(): h3d.col.Bounds {
    return this.bounds;
  }

  function dispose() {
    // clear@4497
    this.clear();
  }

  function clear() {
    if (this.flushing) {
      // thrown@23
      throw thrown("Cannot clear() BigPrimitive while it's flushing")
    }
    this.bounds.xMin = 100000000000000000000;
    this.bounds.xMax = -100000000000000000000;
    this.bounds.yMin = 100000000000000000000;
    this.bounds.yMax = -100000000000000000000;
    this.bounds.zMin = 100000000000000000000;
    this.bounds.zMax = -100000000000000000000;
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      if (this.allocator != null) {
        this.allocator.<field1>(b);
      }
      // dispose@2691
      b.dispose();
    }
    while (this.allIndexes.length > 0) {
      if (this.allIndexes.length <= 0) {
        var i = null;
      }
      i = this.allIndexes.array[0];
      0++;
      if (this.allocator != null) {
        this.allocator.<field3>(i);
      }
      // dispose@2691
      i.dispose();
    }
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allIndexes = <none>(alloc_array([missing expr], 0));
    this.bufPos = 0;
    this.idxPos = 0;
    this.tmpBuf = null;
    this.tmpIdx = null;
  }

  function add(idx: hl.types.ArrayBytes_hl_F32, dx: hl.types.ArrayBytes_hl_UI16, dy: other, dz: other, rotation: other, scale: other, stride: other, _: other) {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    rotation = if (rotation == null) {
      0;
    } else {
      rotation;
    };
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    stride = if (stride == null) {
      -1;
    } else {
      stride;
    };
    if (0 > stride) {
    }
    // addSub@4499
    addSub(this, buf, idx, 0, 0, buf.length / stride, idx.length / 3, dx, dy, dz, rotation, scale, reg16, null, null, null, null);
  }

  function addSub(idx: hl.types.ArrayBytes_hl_F32, startVert: hl.types.ArrayBytes_hl_UI16, startTri: Int, nvert: Int, triCount: Int, dx: Int, dy: other, dz: other, rotation: other, scale: other, stride: other, deltaU: other, deltaV: other, color: other, mat: other, _: h3d.MatrixImpl) {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    rotation = if (rotation == null) {
      0;
    } else {
      rotation;
    };
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    stride = if (stride == null) {
      -1;
    } else {
      stride;
    };
    deltaU = if (deltaU == null) {
      0;
    } else {
      deltaU;
    };
    deltaV = if (deltaV == null) {
      0;
    } else {
      deltaV;
    };
    color = if (color == null) {
      1;
    } else {
      color;
    };
    if (0 > stride) {
      stride = this.format.stride;
    }
    if (this.format.stride > stride) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("only stride >= " + this.format.stride + " allowed")
    }
    // begin@4486
    this.begin(nvert, triCount * 3);
    var start = this.startIndex;
    // math_cos@16700
    var cr = math_cos(rotation);
    // math_sin@16701
    var sr = math_sin(rotation);
    var pos = this.bufPos;
    var tmpBuf = this.tmpBuf;
    buf = buf.bytes;
    tmpBuf = tmpBuf.bytes;
    while (nvert > 0) {
      var i = 0;
      i++;
      var p = i + startVert * stride;
      reg42++;
      var x = buf[p << 2];
      reg44++;
      var y = buf[reg42 << 2];
      reg46++;
      var z = buf[reg44 << 2];
      if (mat != null) {
        var pt.x = x;
        var pt.y = y;
        var pt.z = z;
        pt.z = pt.x * mat._13 + pt.y * mat._23 + pt.z * mat._33 + mat._43;
        pt.x = pt.x * mat._11 + pt.y * mat._21 + pt.z * mat._31 + mat._41;
        pt.y = pt.x * mat._12 + pt.y * mat._22 + pt.z * mat._32 + mat._42;
        reg48++;
        tmpBuf[pos << 2] = pt.x;
        reg48++;
        tmpBuf[reg48 << 2] = pt.y;
        reg48++;
        tmpBuf[reg48 << 2] = pt.z;
        this.bounds.xMin = pt.x;
        this.bounds.xMax = pt.x;
        this.bounds.yMin = pt.y;
        this.bounds.yMax = pt.y;
        this.bounds.zMin = pt.z;
        this.bounds.zMax = pt.z;
      }
      var tx = x * cr - y * sr * scale;
      var ty = x * sr + y * cr * scale;
      var vx = dx + tx;
      var vy = dy + ty;
      var vz = dz + z * scale;
      reg48++;
      tmpBuf[reg48 << 2] = vx;
      reg48++;
      tmpBuf[reg48 << 2] = vy;
      reg48++;
      tmpBuf[reg48 << 2] = vz;
      this.bounds.xMin = vx;
      this.bounds.xMax = vx;
      this.bounds.yMin = vy;
      this.bounds.yMax = vy;
      this.bounds.zMin = vz;
      this.bounds.zMax = vz;
      stride = this.format.stride;
      if (6 <= stride) {
        reg50++;
        var nx = buf[reg46 << 2];
        reg61++;
        var ny = buf[reg50 << 2];
        reg63++;
        var nz = buf[reg61 << 2];
        if (mat != null) {
          var _this.x = nx;
          var _this.y = ny;
          var _this.z = nz;
          _this.x = _this.x * mat._11 + _this.y * mat._21 + _this.z * mat._31;
          _this.y = _this.x * mat._12 + _this.y * mat._22 + _this.z * mat._32;
          _this.z = _this.x * mat._13 + _this.y * mat._23 + _this.z * mat._33;
          // math_sqrt@15808
          _this.x = _this.x * 1 / math_sqrt(0);
          _this.y = _this.y * 1 / math_sqrt(0);
          _this.z = _this.z * 1 / math_sqrt(0);
          reg64++;
          tmpBuf[reg48 << 2] = _this.x;
          reg64++;
          tmpBuf[reg64 << 2] = _this.y;
          reg64++;
          tmpBuf[reg64 << 2] = _this.z;
        }
        var tnx = nx * cr - ny * sr;
        var tny = nx * sr + ny * cr;
        reg64++;
        tmpBuf[reg64 << 2] = tnx;
        reg64++;
        tmpBuf[reg64 << 2] = tny;
        reg64++;
        tmpBuf[reg64 << 2] = nz;
      }
      if (this.hasTangents) {
        reg50++;
        tx = buf[reg63 << 2];
        reg61++;
        ty = buf[reg50 << 2];
        reg63++;
        var tz = buf[reg61 << 2];
        if (mat != null) {
          _this.x = tx;
          _this.y = ty;
          _this.z = tz;
          var len = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
          _this.x = _this.x * mat._11 + _this.y * mat._21 + _this.z * mat._31;
          _this.y = _this.x * mat._12 + _this.y * mat._22 + _this.z * mat._32;
          _this.z = _this.x * mat._13 + _this.y * mat._23 + _this.z * mat._33;
          // math_sqrt@15808
          _this.x = _this.x * 1 / math_sqrt(0);
          _this.y = _this.y * 1 / math_sqrt(0);
          _this.z = _this.z * 1 / math_sqrt(0);
          _this.x = _this.x * 0.5;
          _this.y = _this.y * 0.5;
          _this.z = _this.z * 0.5;
          reg64++;
          tmpBuf[reg64 << 2] = _this.x;
          reg64++;
          tmpBuf[reg64 << 2] = _this.y;
          reg64++;
          tmpBuf[reg64 << 2] = _this.z;
        }
        tnx = tx * cr - ty * sr;
        tny = tx * sr + ty * cr;
        reg64++;
        tmpBuf[reg64 << 2] = tnx;
        reg64++;
        tmpBuf[reg64 << 2] = tny;
        reg64++;
        tmpBuf[reg64 << 2] = tz;
        stride = stride - 3;
      }
      switch (stride) {
        default:
          reg50++;
          reg61++;
          tmpBuf[reg64 << 2] = buf[reg63 << 2] + deltaU;
          reg50++;
          reg61++;
          tmpBuf[reg61 << 2] = buf[reg50 << 2] + deltaV;
          reg50++;
          reg61++;
          tmpBuf[reg61 << 2] = buf[reg50 << 2] * color;
          reg50++;
          reg61++;
          tmpBuf[reg61 << 2] = buf[reg50 << 2] * color;
          reg50++;
          reg61++;
          tmpBuf[reg61 << 2] = buf[reg50 << 2] * color;
          i = 11;
          while (stride > i) {
            i++;
            reg64++;
            reg66++;
            tmpBuf[reg61 << 2] = buf[reg50 << 2];
          }
        case 3:
          continue;
          reg50++;
          reg61++;
          tmpBuf[reg66 << 2] = buf[reg64 << 2] + deltaU;
        case 5:
          reg50++;
          reg61++;
          tmpBuf[reg61 << 2] = buf[reg50 << 2] + deltaU;
          reg50++;
          reg61++;
          tmpBuf[reg61 << 2] = buf[reg50 << 2] + deltaV;
          i = 8;
          while (reg61 > i) {
            i++;
            reg64++;
            reg66++;
            tmpBuf[reg61 << 2] = buf[reg50 << 2];
          }
      }
    }
    this.bufPos = reg66;
    start = start - startVert;
    while (triCount * 3 > 0) {
      i = 0;
      i++;
      if (idx.length <= i + startTri * 3) {
      }
      reg44++;
      this.idxPos = reg44;
      if (this.tmpIdx.length <= this.idxPos) {
        // __expand@264
        this.tmpIdx.__expand(this.idxPos);
      }
    }
  }
}

