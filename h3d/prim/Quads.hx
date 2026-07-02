// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Quads extends hl.Class {

  dynamic function __constructor__(uvs: hl.types.ArrayObj, normals: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    // __constructor__@4485
    __constructor__(this);
    this.pts = pts;
    this.uvs = uvs;
    this.normals = normals;
  }
}

class h3d.prim.Quads extends h3d.prim.Primitive {
  var pts: hl.types.ArrayObj;
  var uvs: hl.types.ArrayObj;
  var normals: hl.types.ArrayObj;

  static function __constructor__(pts: h3d.prim.Quads, uvs: hl.types.ArrayObj, normals: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    // __constructor__@4485
    __constructor__(this);
    this.pts = pts;
    this.uvs = uvs;
    this.normals = normals;
  }

  function getBounds(): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    while (this.pts.length > 0) {
      if (this.pts.length <= 0) {
        var p = null;
      }
      p = this.pts.array[0];
      0++;
      b.xMin = p.x;
      b.xMax = p.x;
      b.yMin = p.y;
      b.yMax = p.y;
      b.zMin = p.z;
      b.zMax = p.z;
    }
    return b;
  }

  function triCount(): Int {
    return this.pts.length >> 1;
  }

  function vertexCount(): Int {
    return this.pts.length;
  }

  function transform(_: h3d.MatrixImpl) {
    while (this.pts.length > 0) {
      if (this.pts.length <= 0) {
        var p = null;
      }
      p = this.pts.array[0];
      0++;
      p.x = p.x * m._11 + p.y * m._21 + p.z * m._31 + m._41;
      p.y = p.x * m._12 + p.y * m._22 + p.z * m._32 + m._42;
      p.z = p.x * m._13 + p.y * m._23 + p.z * m._33 + m._43;
    }
    if (this.normals != null) {
      while (this.normals.length > 0) {
        if (this.normals.length <= 0) {
          var n = null;
        }
        n = this.normals.array[0];
        0++;
        n.x = n.x * m._11 + n.y * m._21 + n.z * m._31;
        n.y = n.x * m._12 + n.y * m._22 + n.z * m._32;
        n.z = n.x * m._13 + n.y * m._23 + n.z * m._33;
        // math_sqrt@15808
        n.x = n.x * 1 / math_sqrt(0);
        n.y = n.y * 1 / math_sqrt(0);
        n.z = n.z * 1 / math_sqrt(0);
      }
    }
  }

  function translate(dy: Float, dz: Float, _: Float) {
    while (this.pts.length > 0) {
      if (this.pts.length <= 0) {
        var p = null;
      }
      p = this.pts.array[0];
      0++;
      p.x = p.x + dx;
      p.y = p.y + dy;
      p.z = p.z + dz;
    }
  }

  function scale(y: Float, z: Float, _: Float) {
    while (this.pts.length > 0) {
      if (this.pts.length <= 0) {
        var p = null;
      }
      p = this.pts.array[0];
      0++;
      p.x = p.x * x;
      p.y = p.y * y;
      p.z = p.z * z;
    }
  }

  function addUVs() {
    // alloc_array@333
    // <none>@334
    this.uvs = <none>(alloc_array([missing expr], 0));
    var a = new h3d.prim.UV@22919(0, 1);
    var b = new h3d.prim.UV@22919(1, 1);
    var c = new h3d.prim.UV@22919(0, 0);
    var d = new h3d.prim.UV@22919(1, 0);
    var i = 0;
    while (this.pts.length >> 2 > i) {
      i++;
      // push@64
      // push@64
      // push@64
      // push@64
    }
  }

  function alloc(_: h3d.Engine) {
    // dispose@4480
    this.dispose();
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    var v = new hl.types.ArrayBytes_hl_F32@34();
    while (this.pts.length > 0) {
      var i = 0;
      i++;
      if (this.pts.length <= i) {
        var pt = null;
      }
      pt = this.pts.array[i];
      // push@200
      // push@200
      // push@200
      if (this.normals != null) {
        if (this.normals.length <= i) {
          var n = null;
        }
        n = this.normals.array[i];
        // push@200
        // push@200
        // push@200
      }
      if (this.uvs != null) {
        if (this.uvs.length <= i) {
          var t = null;
        }
        t = this.uvs.array[i];
        // push@200
        // push@200
      }
    }
    if (this.normals != null) {
    }
    var format = if (this.uvs != null) {
      get_POS3D_NORMAL_UV();
    } else {
      if (this.normals != null) {
        get_POS3D_NORMAL();
      } else {
        if (this.uvs != null) {
          get_POS3D_UV();
        } else {
          get_POS3D();
        };
      };
    };
    // ofFloats@2744
    this.buffer = ofFloats(v, format, null);
  }

  function addNormals() {
    this.normals = new hl.types.ArrayObj@45();
    var points = this.pts;
    while (points.length > 0) {
      var i = 0;
      i++;
      if (this.normals.length <= i) {
        // __expand@84
        this.normals.__expand(i);
      }
      this.normals.array[i] = new h3d.VectorImpl@664(0, 0, 0);
    }
    var pos = 0;
    while (points.length >> 2 > 0) {
      i = 0;
      i++;
      i = i << 2;
      var i1 = i + 1;
      var i2 = i + 2;
      if (points.length <= i) {
        var p0 = null;
      }
      p0 = points.array[i];
      if (points.length <= i1) {
        var p1 = null;
      }
      p1 = points.array[i1];
      if (points.length <= i2) {
        var p2 = null;
      }
      p2 = points.array[i2];
      var n.x = p1.y - p0.y * p2.z - p0.z - p1.z - p0.z * p2.y - p0.y;
      var n.y = p1.z - p0.z * p2.x - p0.x - p1.x - p0.x * p2.z - p0.z;
      var n.z = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
      if (this.normals.length <= i) {
      }
      this.normals.array[i].x = this.normals.array[i].x + n.x;
      if (this.normals.length <= i) {
      }
      this.normals.array[i].y = this.normals.array[i].y + n.y;
      if (this.normals.length <= i) {
      }
      this.normals.array[i].z = this.normals.array[i].z + n.z;
      if (this.normals.length <= i1) {
      }
      this.normals.array[i1].x = this.normals.array[i1].x + n.x;
      if (this.normals.length <= i1) {
      }
      this.normals.array[i1].y = this.normals.array[i1].y + n.y;
      if (this.normals.length <= i1) {
      }
      this.normals.array[i1].z = this.normals.array[i1].z + n.z;
      if (this.normals.length <= i2) {
      }
      this.normals.array[i2].x = this.normals.array[i2].x + n.x;
      if (this.normals.length <= i2) {
      }
      this.normals.array[i2].y = this.normals.array[i2].y + n.y;
      if (this.normals.length <= i2) {
      }
      this.normals.array[i2].z = this.normals.array[i2].z + n.z;
      var i0 = i + 3;
      i1 = i + 2;
      i2 = i + 1;
      if (points.length <= i0) {
        p0 = null;
      }
      p0 = points.array[i0];
      if (points.length <= i1) {
        p1 = null;
      }
      p1 = points.array[i1];
      if (points.length <= i2) {
        p2 = null;
      }
      p2 = points.array[i2];
      n.x = p1.y - p0.y * p2.z - p0.z - p1.z - p0.z * p2.y - p0.y;
      n.y = p1.z - p0.z * p2.x - p0.x - p1.x - p0.x * p2.z - p0.z;
      n.z = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
      if (this.normals.length <= i0) {
      }
      this.normals.array[i0].x = this.normals.array[i0].x + n.x;
      if (this.normals.length <= i0) {
      }
      this.normals.array[i0].y = this.normals.array[i0].y + n.y;
      if (this.normals.length <= i0) {
      }
      this.normals.array[i0].z = this.normals.array[i0].z + n.z;
      if (this.normals.length <= i1) {
      }
      this.normals.array[i1].x = this.normals.array[i1].x + n.x;
      if (this.normals.length <= i1) {
      }
      this.normals.array[i1].y = this.normals.array[i1].y + n.y;
      if (this.normals.length <= i1) {
      }
      this.normals.array[i1].z = this.normals.array[i1].z + n.z;
      if (this.normals.length <= i2) {
      }
      this.normals.array[i2].x = this.normals.array[i2].x + n.x;
      if (this.normals.length <= i2) {
      }
      this.normals.array[i2].y = this.normals.array[i2].y + n.y;
      if (this.normals.length <= i2) {
      }
      this.normals.array[i2].z = this.normals.array[i2].z + n.z;
    }
    while (this.normals.length > 0) {
      if (this.normals.length <= 0) {
        var n = null;
      }
      n = this.normals.array[0];
      0++;
      // math_sqrt@15808
      n.x = n.x * 1 / math_sqrt(0);
      n.y = n.y * 1 / math_sqrt(0);
      n.z = n.z * 1 / math_sqrt(0);
    }
  }

  function getPoints(): hl.types.ArrayObj {
    return this.pts;
  }

  function render(_: h3d.Engine) {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      // alloc@29720
      this.alloc(engine);
    }
    // getQuadIndexes@2674
    // renderBuffer@2536
    renderBuffer(engine, this.buffer, engine.mem.getQuadIndexes(this.buffer.vertices), 2, 0, -1);
  }
}

