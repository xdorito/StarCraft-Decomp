// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.PlanetPrimitive extends h3d.prim.MeshPrimitive {
  var subdiv: Int;
  var cellWidth: Float;

  static function __constructor__(subdiv: prefab.planet.PlanetPrimitive, _: Int) {
    // __constructor__@4684
    __constructor__(this);
    // init@8040
    this.init(subdiv);
  }

  function init(_: Int) {
    // dispose@4682
    this.dispose();
    this.subdiv = subdiv;
    this.cellWidth = 1 / subdiv;
  }

  function getBounds(): h3d.col.Bounds {
    return new h3d.col.Bounds@672();
  }

  function alloc(_: h3d.Engine) {
    // dispose@4682
    this.dispose();
    var vertexCount = this.subdiv + 1 * this.subdiv + 1;
    var is32 = if (vertexCount > 65536) {
      true;
    } else {
      false;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("pos2d", 2, 1);
    // <none>@334
    // make@2726
    var format = make(<none>(alloc_array([missing expr], 1)));
    this.buffer = new h3d.Buffer@307(vertexCount, format, null);
    var bytesCount = vertexCount * format.strideBytes;
    var p = 0;
    // alloc@350
    var bytes = alloc(bytesCount);
    while (this.subdiv + 1 > 0) {
      var y = 0;
      y++;
      while (this.subdiv + 1 > 0) {
        var x = 0;
        x++;
        var X = x * this.cellWidth - 0.5;
        var Y = y * this.cellWidth - 0.5;
        // float32to16@2727
        var f = float32to16(X, null);
        // float32to16@2727
        f = f || float32to16(Y, null) << 16;
        // setInt32@363
        bytes.setInt32(p, f);
        p = p + 4;
      }
    }
    // uploadBytes@2693
    uploadBytes(this.buffer, bytes, 0, vertexCount, null);
    var indexStride = if (is32) {
      4;
    } else {
      2;
    };
    var indexCount = this.subdiv * this.subdiv * 6;
    // alloc@350
    var indices = alloc(indexCount * indexStride);
    p = 0;
    while (this.subdiv > 0) {
      y = 0;
      y++;
      while (this.subdiv > 0) {
        x = 0;
        x++;
        var s = x + y * this.subdiv + 1;
        if (is32) {
          // setInt32@363
          indices.setInt32(p + indexStride * 0, s);
          // setInt32@363
          indices.setInt32(p + indexStride, s + 1);
          // setInt32@363
          indices.setInt32(p + indexStride * 2, s + this.subdiv + 1);
          // setInt32@363
          indices.setInt32(p + indexStride * 3, s + 1);
          // setInt32@363
          indices.setInt32(p + indexStride * 4, s + this.subdiv + 2);
          // setInt32@363
          indices.setInt32(p + indexStride * 5, s + this.subdiv + 1);
        }
        if (indices.length <= p + indexStride * 0 + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (indices.length <= p + indexStride + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (indices.length <= p + indexStride * 2 + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (indices.length <= p + indexStride * 3 + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (indices.length <= p + indexStride * 4 + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (indices.length <= p + indexStride * 5 + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        p = p + indexStride * 6;
      }
    }
    // _hx_new@29645
    this.indexes = _hx_new(indexCount, is32);
    // uploadBytes@2693
    uploadBytes(this.indexes, indices, 0, indexCount, null);
  }
}

class prefab.planet.$PlanetPrimitive extends hl.Class {

  dynamic function __constructor__(_: Int) {
    // __constructor__@4684
    __constructor__(this);
    // init@8040
    this.init(subdiv);
  }
}

