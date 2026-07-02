// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Polygon extends hl.Class {

  dynamic function __constructor__(idx: hl.types.ArrayObj, _: hl.types.ArrayBytes_hl_UI16) {
    this.translatedZ = 0;
    this.translatedY = 0;
    this.translatedX = 0;
    this.scaled = 1;
    // __constructor__@4684
    __constructor__(this);
    this.points = points;
    this.idx = idx;
  }
}

class h3d.prim.Polygon extends h3d.prim.MeshPrimitive {
  var points: hl.types.ArrayObj;
  var normals: hl.types.ArrayObj;
  var tangents: hl.types.ArrayObj;
  var uvs: hl.types.ArrayObj;
  var idx: hl.types.ArrayBytes_hl_UI16;
  var colors: hl.types.ArrayObj;
  var scaled: Float;
  var translatedX: Float;
  var translatedY: Float;
  var translatedZ: Float;

  static function __constructor__(points: h3d.prim.Polygon, idx: hl.types.ArrayObj, _: hl.types.ArrayBytes_hl_UI16) {
    this.translatedZ = 0;
    this.translatedY = 0;
    this.translatedX = 0;
    this.scaled = 1;
    // __constructor__@4684
    __constructor__(this);
    this.points = points;
    this.idx = idx;
  }

  function getBounds(): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var p = null;
      }
      p = this.points.array[0];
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

  function alloc(_: h3d.Engine) {
    // dispose@4682
    this.dispose();
    var format = get_POS3D();
    if (this.normals != null) {
      // append@2701
      format = format.append("normal", 3);
    }
    if (this.tangents != null) {
      // append@2701
      format = format.append("tangent", 3);
    }
    if (this.uvs != null) {
      // append@2701
      format = format.append("uv", 2);
    }
    if (this.colors != null) {
      // append@2701
      format = format.append("color", 3);
    }
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    var buf = new hl.types.ArrayBytes_hl_F32@34();
    while (this.points.length > 0) {
      var k = 0;
      k++;
      if (this.points.length <= k) {
        var p = null;
      }
      p = this.points.array[k];
      // push@200
      // push@200
      // push@200
      if (this.normals != null) {
        if (this.normals.length <= k) {
          var n = null;
        }
        n = this.normals.array[k];
        // push@200
        // push@200
        // push@200
      }
      if (this.tangents != null) {
        if (this.tangents.length <= k) {
          var t = null;
        }
        t = this.tangents.array[k];
        // push@200
        // push@200
        // push@200
      }
      if (this.uvs != null) {
        if (this.uvs.length <= k) {
          t = null;
        }
        t = this.uvs.array[k];
        // push@200
        // push@200
      }
      if (this.colors != null) {
        if (this.colors.length <= k) {
          var c = null;
        }
        c = this.colors.array[k];
        // push@200
        // push@200
        // push@200
      }
    }
    // ofFloats@2744
    this.buffer = ofFloats(buf, format, null);
    if (this.idx != null) {
      // alloc@25830
      this.indexes = alloc(this.idx, null, null);
    }
  }

  function unindex() {
    if (this.idx != null) {
      if (this.points.length != this.idx.length) {
        // alloc_array@333
        // <none>@334
        var p = <none>(alloc_array([missing expr], 0));
        while (this.idx.length > 0) {
          var i = 0;
          i++;
          if (this.idx.length <= i) {
          }
          if (this.points.length <= 0) {
          }
          // push@64
        }
        if (this.normals != null) {
          // alloc_array@333
          // <none>@334
          var n = <none>(alloc_array([missing expr], 0));
          while (this.idx.length > 0) {
            i = 0;
            i++;
            if (this.idx.length <= i) {
            }
            if (this.normals.length <= 0) {
            }
            // push@64
          }
          this.normals = n;
        }
        if (this.tangents != null) {
          // alloc_array@333
          // <none>@334
          var t = <none>(alloc_array([missing expr], 0));
          while (this.idx.length > 0) {
            i = 0;
            i++;
            if (this.idx.length <= i) {
            }
            if (this.tangents.length <= 0) {
            }
            // push@64
          }
          this.tangents = t;
        }
        if (this.colors != null) {
          // alloc_array@333
          // <none>@334
          n = <none>(alloc_array([missing expr], 0));
          while (this.idx.length > 0) {
            i = 0;
            i++;
            if (this.idx.length <= i) {
            }
            if (this.colors.length <= 0) {
            }
            // push@64
          }
          this.colors = n;
        }
        if (this.uvs != null) {
          // alloc_array@333
          // <none>@334
          t = <none>(alloc_array([missing expr], 0));
          while (this.idx.length > 0) {
            i = 0;
            i++;
            if (this.idx.length <= i) {
            }
            if (this.uvs.length <= 0) {
            }
            // clone@9353
            // push@64
          }
          this.uvs = t;
        }
        this.points = p;
        this.idx = null;
      }
    }
  }

  function translate(dy: Float, dz: Float, _: Float) {
    this.translatedX = this.translatedX + dx;
    this.translatedY = this.translatedY + dy;
    this.translatedZ = this.translatedZ + dz;
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var p = null;
      }
      p = this.points.array[0];
      0++;
      p.x = p.x + dx;
      p.y = p.y + dy;
      p.z = p.z + dz;
    }
  }

  function scale(_: Float) {
    this.scaled = this.scaled * s;
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var p = null;
      }
      p = this.points.array[0];
      0++;
      p.x = p.x * s;
      p.y = p.y * s;
      p.z = p.z * s;
    }
  }

  function addNormals() {
    this.normals = new hl.types.ArrayObj@45();
    while (this.points.length > 0) {
      var i = 0;
      i++;
      if (this.normals.length <= i) {
        // __expand@84
        this.normals.__expand(i);
      }
      this.normals.array[i] = new h3d.VectorImpl@664(0, 0, 0);
    }
    var pos = 0;
    i = 0;
    // triCount@9349
    while (this.triCount() > i) {
      i++;
      if (this.idx == null) {
        pos++;
        var i0 = pos - 1;
        pos++;
        var i1 = pos - 1;
        pos++;
        var i2 = pos - 1;
      }
      reg19++;
      if (this.idx.length <= pos) {
      }
      i0 = 0;
      reg19++;
      if (this.idx.length <= reg19) {
      }
      i1 = 0;
      reg19++;
      if (this.idx.length <= reg19) {
      }
      i2 = 0;
      if (this.points.length <= i0) {
        var p0 = null;
      }
      p0 = this.points.array[i0];
      if (this.points.length <= i1) {
        var p1 = null;
      }
      p1 = this.points.array[i1];
      if (this.points.length <= i2) {
        var p2 = null;
      }
      p2 = this.points.array[i2];
      var n.x = p1.y - p0.y * p2.z - p0.z - p1.z - p0.z * p2.y - p0.y;
      var n.y = p1.z - p0.z * p2.x - p0.x - p1.x - p0.x * p2.z - p0.z;
      var n.z = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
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

  function addTangents() {
    if (this.normals == null) {
      this.addNormals();
    }
    if (this.uvs == null) {
      this.addUVs();
    }
    // alloc_array@333
    // <none>@334
    this.tangents = <none>(alloc_array([missing expr], 0));
    while (this.points.length > 0) {
      var i = 0;
      i++;
      if (this.tangents.length <= i) {
        // __expand@84
        this.tangents.__expand(i);
      }
      this.tangents.array[i] = new h3d.VectorImpl@664(0, 0, 0);
    }
    var pos = 0;
    i = 0;
    // triCount@9349
    while (this.triCount() > i) {
      i++;
      if (this.idx == null) {
        pos++;
        var i0 = pos - 1;
        pos++;
        var i1 = pos - 1;
        pos++;
        var i2 = pos - 1;
      }
      reg21++;
      if (this.idx.length <= pos) {
      }
      i0 = 0;
      reg21++;
      if (this.idx.length <= reg21) {
      }
      i1 = 0;
      reg21++;
      if (this.idx.length <= reg21) {
      }
      i2 = 0;
      if (this.points.length <= i0) {
        var p0 = null;
      }
      p0 = this.points.array[i0];
      if (this.points.length <= i1) {
        var p1 = null;
      }
      p1 = this.points.array[i1];
      if (this.points.length <= i2) {
        var p2 = null;
      }
      p2 = this.points.array[i2];
      if (this.uvs.length <= i0) {
        var uv0 = null;
      }
      uv0 = this.uvs.array[i0];
      if (this.uvs.length <= i1) {
        var uv1 = null;
      }
      uv1 = this.uvs.array[i1];
      if (this.uvs.length <= i2) {
        var uv2 = null;
      }
      uv2 = this.uvs.array[i2];
      if (this.normals.length <= i0) {
        var n = null;
      }
      n = this.normals.array[i0];
      var k0.x = p1.x - p0.x;
      var k0.y = p1.y - p0.y;
      var k0.z = p1.z - p0.z;
      var k1.x = p2.x - p0.x;
      var k1.y = p2.y - p0.y;
      var k1.z = p2.z - p0.z;
      k0.x = k0.x * uv2.v - uv0.v;
      k0.y = k0.y * uv2.v - uv0.v;
      k0.z = k0.z * uv2.v - uv0.v;
      k1.x = k1.x * uv1.v - uv0.v;
      k1.y = k1.y * uv1.v - uv0.v;
      k1.z = k1.z * uv1.v - uv0.v;
      var t = new h3d.VectorImpl@664(k0.x - k1.x, k0.y - k1.y, k0.z - k1.z);
      var _this.x = n.y * t.z - n.z * t.y;
      var _this.y = n.z * t.x - n.x * t.z;
      var _this.z = n.x * t.y - n.y * t.x;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      t = new h3d.VectorImpl@664(_this.y * n.z - _this.z * n.y, _this.z * n.x - _this.x * n.z, _this.x * n.y - _this.y * n.x);
      // math_sqrt@15808
      t.x = t.x * 1 / math_sqrt(0);
      t.y = t.y * 1 / math_sqrt(0);
      t.z = t.z * 1 / math_sqrt(0);
      if (this.tangents.length <= i0) {
      }
      this.tangents.array[i0].x = this.tangents.array[i0].x + t.x;
      if (this.tangents.length <= i0) {
      }
      this.tangents.array[i0].y = this.tangents.array[i0].y + t.y;
      if (this.tangents.length <= i0) {
      }
      this.tangents.array[i0].z = this.tangents.array[i0].z + t.z;
      if (this.tangents.length <= i1) {
      }
      this.tangents.array[i1].x = this.tangents.array[i1].x + t.x;
      if (this.tangents.length <= i1) {
      }
      this.tangents.array[i1].y = this.tangents.array[i1].y + t.y;
      if (this.tangents.length <= i1) {
      }
      this.tangents.array[i1].z = this.tangents.array[i1].z + t.z;
      if (this.tangents.length <= i2) {
      }
      this.tangents.array[i2].x = this.tangents.array[i2].x + t.x;
      if (this.tangents.length <= i2) {
      }
      this.tangents.array[i2].y = this.tangents.array[i2].y + t.y;
      if (this.tangents.length <= i2) {
      }
      this.tangents.array[i2].z = this.tangents.array[i2].z + t.z;
    }
    while (this.tangents.length > 0) {
      if (this.tangents.length <= 0) {
        t = null;
      }
      t = this.tangents.array[0];
      0++;
      // math_sqrt@15808
      t.x = t.x * 1 / math_sqrt(0);
      t.y = t.y * 1 / math_sqrt(0);
      t.z = t.z * 1 / math_sqrt(0);
    }
  }

  function addUVs() {
    // alloc_array@333
    // <none>@334
    this.uvs = <none>(alloc_array([missing expr], 0));
    while (this.points.length > 0) {
      var i = 0;
      i++;
      if (this.points.length <= i) {
      }
      if (this.points.length <= i) {
      }
      if (this.uvs.length <= i) {
        // __expand@84
        this.uvs.__expand(i);
      }
      this.uvs.array[i] = new h3d.prim.UV@22919(this.points.array[i].x, this.points.array[i].y);
    }
  }

  function uvScale(sv: Float, _: Float) {
    if (this.uvs == null) {
      // thrown@23
      throw thrown("Missing UVs")
    }
    var m = new haxe.ds.ObjectMap@347();
    while (this.uvs.length > 0) {
      if (this.uvs.length <= 0) {
        var t = null;
      }
      t = this.uvs.array[0];
      0++;
      // exists@2569
      if (m.exists(t)) {
        continue;
      }
      // set@2567
      m.set(t, true);
      t.u = t.u * su;
      t.v = t.v * sv;
    }
  }

  function triCount(): Int {
    // triCount@4467
    var n = this.triCount();
    if (n != 0) {
      return n;
    }
    if (this.idx == null) {
    }
    return this.idx.length / 3;
  }

  function vertexCount(): Int {
    return this.points.length;
  }

  function getCollider(): h3d.col.Collider {
    // alloc_bytes@14396
    // allocF32@56
    if (this.points.length * 3 > 0) {
      if (allocF32(alloc_bytes(0), 0).length <= this.points.length * 3 - 1) {
        // __expand@230
        allocF32(alloc_bytes(0), 0).__expand(this.points.length * 3 - 1);
      }
      allocF32(alloc_bytes(0), 0).bytes[this.points.length * 3 - 1 << 2] = null;
    }
    var vertexes = allocF32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    if (this.idx.length > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= this.idx.length - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(this.idx.length - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[this.idx.length - 1 << 2] = null;
    }
    var indexes = allocI32(alloc_bytes(0), 0);
    var vid = 0;
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var p = null;
      }
      p = this.points.array[0];
      0++;
      reg15++;
      if (vertexes.length <= vid) {
        // __expand@230
        vertexes.__expand(vid);
      }
      vertexes.bytes[vid << 2] = p.x;
      reg15++;
      if (vertexes.length <= reg15) {
        // __expand@230
        vertexes.__expand(reg15);
      }
      vertexes.bytes[reg15 << 2] = p.y;
      reg15++;
      if (vertexes.length <= reg15) {
        // __expand@230
        vertexes.__expand(reg15);
      }
      vertexes.bytes[reg15 << 2] = p.z;
    }
    while (this.idx.length > 0) {
      var i = 0;
      i++;
      if (this.idx.length <= i) {
      }
      if (indexes.length <= i) {
        // __expand@332
        indexes.__expand(i);
      }
      indexes.bytes[i << 2] = 0;
    }
    var poly = new h3d.col.Polygon@5976(null);
    // addBuffers@29789
    poly.addBuffers(vertexes, indexes, null);
    return poly;
  }

  function render(_: h3d.Engine) {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      // alloc@9341
      this.alloc(engine);
    }
    var indexes = this.indexes;
    // triCount@9349
    var count = this.triCount();
    if (indexes == null) {
      // getTriIndexes@2673
      indexes = engine.mem.getTriIndexes(count * 3);
    }
    if (this.buffers != null) {
      // renderMultiBuffers@2538
      renderMultiBuffers(engine, this.formats, this.buffers, indexes, 0, count);
    } else {
      // renderIndexed@2537
      renderIndexed(engine, this.buffer, indexes, 0, reg9);
    }
  }
}

