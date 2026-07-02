// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Cube extends hl.Class {

  dynamic function __constructor__(y: other, z: other, centered: other, _: other) {
    x = if (x == null) {
      1;
    } else {
      x;
    };
    y = if (y == null) {
      1;
    } else {
      y;
    };
    z = if (z == null) {
      1;
    } else {
      z;
    };
    centered = if (centered == null) {
      false;
    } else {
      centered;
    };
    this.sizeX = x;
    this.sizeY = y;
    this.sizeZ = z;
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = new h3d.VectorImpl@664(0, 0, 0);
    alloc_array([missing expr], 8)[1] = new h3d.VectorImpl@664(x, 0, 0);
    alloc_array([missing expr], 8)[2] = new h3d.VectorImpl@664(0, y, 0);
    alloc_array([missing expr], 8)[3] = new h3d.VectorImpl@664(0, 0, z);
    alloc_array([missing expr], 8)[4] = new h3d.VectorImpl@664(reg19, reg23, 0);
    alloc_array([missing expr], 8)[5] = new h3d.VectorImpl@664(reg28, 0, reg27);
    alloc_array([missing expr], 8)[6] = new h3d.VectorImpl@664(0, reg29, reg33);
    alloc_array([missing expr], 8)[7] = new h3d.VectorImpl@664(reg31, reg35, reg36);
    // <none>@334
    var p = <none>(alloc_array([missing expr], 8));
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    if (0 > 0) {
      if (0 > idx.length) {
        if (idx.length <= 0 - 1) {
          // __expand@264
          idx.__expand(0 - 1);
        }
      }
    }
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // __constructor__@9357
    __constructor__(this, p, idx);
    if (centered) {
      // translate@9343
      this.translate(-reg37 * 0.5, -reg38 * 0.5, -reg39 * 0.5);
    }
  }

  dynamic function defaultUnitCube(): h3d.prim.Cube {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var c = engine.resCache.get(h3d.prim.$Cube);
    if (c != null) {
      return c;
    }
    c = new h3d.prim.Cube@4362(1, 1, 1, null);
    c = new h3d.prim.Cube@4362(-0.5, -0.5, -0.5);
    // unindex@9342
    c.unindex();
    // addNormals@9345
    c.addNormals();
    // addUniformUVs@20865
    c.addUniformUVs(1);
    // addTangents@9346
    c.addTangents();
    // set@2567
    engine.resCache.set(h3d.prim.$Cube, c);
    return c;
  }
}

class h3d.prim.Cube extends h3d.prim.Polygon {
  var sizeX: Float;
  var sizeY: Float;
  var sizeZ: Float;

  static function __constructor__(x: h3d.prim.Cube, y: other, z: other, centered: other, _: other) {
    x = if (x == null) {
      1;
    } else {
      x;
    };
    y = if (y == null) {
      1;
    } else {
      y;
    };
    z = if (z == null) {
      1;
    } else {
      z;
    };
    centered = if (centered == null) {
      false;
    } else {
      centered;
    };
    this.sizeX = x;
    this.sizeY = y;
    this.sizeZ = z;
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = new h3d.VectorImpl@664(0, 0, 0);
    alloc_array([missing expr], 8)[1] = new h3d.VectorImpl@664(x, 0, 0);
    alloc_array([missing expr], 8)[2] = new h3d.VectorImpl@664(0, y, 0);
    alloc_array([missing expr], 8)[3] = new h3d.VectorImpl@664(0, 0, z);
    alloc_array([missing expr], 8)[4] = new h3d.VectorImpl@664(reg19, reg23, 0);
    alloc_array([missing expr], 8)[5] = new h3d.VectorImpl@664(reg28, 0, reg27);
    alloc_array([missing expr], 8)[6] = new h3d.VectorImpl@664(0, reg29, reg33);
    alloc_array([missing expr], 8)[7] = new h3d.VectorImpl@664(reg31, reg35, reg36);
    // <none>@334
    var p = <none>(alloc_array([missing expr], 8));
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    if (0 > 0) {
      if (0 > idx.length) {
        if (idx.length <= 0 - 1) {
          // __expand@264
          idx.__expand(0 - 1);
        }
      }
    }
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // __constructor__@9357
    __constructor__(this, p, idx);
    if (centered) {
      // translate@9343
      this.translate(-reg37 * 0.5, -reg38 * 0.5, -reg39 * 0.5);
    }
  }

  static function defaultUnitCube(): h3d.prim.Cube {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var c = engine.resCache.get(h3d.prim.$Cube);
    if (c != null) {
      return c;
    }
    c = new h3d.prim.Cube@4362(1, 1, 1, null);
    c = new h3d.prim.Cube@4362(-0.5, -0.5, -0.5);
    // unindex@9342
    c.unindex();
    // addNormals@9345
    c.addNormals();
    // addUniformUVs@20865
    c.addUniformUVs(1);
    // addTangents@9346
    c.addTangents();
    // set@2567
    engine.resCache.set(h3d.prim.$Cube, c);
    return c;
  }

  function addUVs() {
    // unindex@9342
    this.unindex();
    var z = new h3d.prim.UV@22919(0, 1);
    var x = new h3d.prim.UV@22919(1, 1);
    var y = new h3d.prim.UV@22919(0, 0);
    var o = new h3d.prim.UV@22919(1, 0);
    // alloc_array@333
    alloc_array([missing expr], 36)[0] = x;
    alloc_array([missing expr], 36)[1] = z;
    alloc_array([missing expr], 36)[2] = y;
    alloc_array([missing expr], 36)[3] = x;
    alloc_array([missing expr], 36)[4] = y;
    alloc_array([missing expr], 36)[5] = o;
    alloc_array([missing expr], 36)[6] = x;
    alloc_array([missing expr], 36)[7] = z;
    alloc_array([missing expr], 36)[8] = y;
    alloc_array([missing expr], 36)[9] = x;
    alloc_array([missing expr], 36)[10] = y;
    alloc_array([missing expr], 36)[11] = o;
    alloc_array([missing expr], 36)[12] = x;
    alloc_array([missing expr], 36)[13] = z;
    alloc_array([missing expr], 36)[14] = y;
    alloc_array([missing expr], 36)[15] = x;
    alloc_array([missing expr], 36)[16] = y;
    alloc_array([missing expr], 36)[17] = o;
    alloc_array([missing expr], 36)[18] = z;
    alloc_array([missing expr], 36)[19] = o;
    alloc_array([missing expr], 36)[20] = x;
    alloc_array([missing expr], 36)[21] = z;
    alloc_array([missing expr], 36)[22] = y;
    alloc_array([missing expr], 36)[23] = o;
    alloc_array([missing expr], 36)[24] = z;
    alloc_array([missing expr], 36)[25] = o;
    alloc_array([missing expr], 36)[26] = x;
    alloc_array([missing expr], 36)[27] = z;
    alloc_array([missing expr], 36)[28] = y;
    alloc_array([missing expr], 36)[29] = o;
    alloc_array([missing expr], 36)[30] = z;
    alloc_array([missing expr], 36)[31] = o;
    alloc_array([missing expr], 36)[32] = x;
    alloc_array([missing expr], 36)[33] = z;
    alloc_array([missing expr], 36)[34] = y;
    alloc_array([missing expr], 36)[35] = o;
    // <none>@334
    this.uvs = <none>(alloc_array([missing expr], 36));
  }

  function addUniformUVs(_: other) {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    // unindex@9342
    this.unindex();
    // alloc_array@333
    alloc_array([missing expr], 36)[0] = new h3d.prim.UV@22919(scale * this.sizeX, scale * this.sizeZ);
    alloc_array([missing expr], 36)[1] = new h3d.prim.UV@22919(0, scale * this.sizeZ);
    alloc_array([missing expr], 36)[2] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[3] = new h3d.prim.UV@22919(scale * this.sizeX, scale * this.sizeZ);
    alloc_array([missing expr], 36)[4] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[5] = new h3d.prim.UV@22919(scale * this.sizeX, 0);
    alloc_array([missing expr], 36)[6] = new h3d.prim.UV@22919(scale * this.sizeY, scale * this.sizeZ);
    alloc_array([missing expr], 36)[7] = new h3d.prim.UV@22919(0, scale * this.sizeZ);
    alloc_array([missing expr], 36)[8] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[9] = new h3d.prim.UV@22919(scale * this.sizeY, scale * this.sizeZ);
    alloc_array([missing expr], 36)[10] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[11] = new h3d.prim.UV@22919(scale * this.sizeY, 0);
    alloc_array([missing expr], 36)[12] = new h3d.prim.UV@22919(scale * this.sizeX, scale * this.sizeY);
    alloc_array([missing expr], 36)[13] = new h3d.prim.UV@22919(0, scale * this.sizeY);
    alloc_array([missing expr], 36)[14] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[15] = new h3d.prim.UV@22919(scale * this.sizeX, scale * this.sizeY);
    alloc_array([missing expr], 36)[16] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[17] = new h3d.prim.UV@22919(scale * this.sizeX, 0);
    alloc_array([missing expr], 36)[18] = new h3d.prim.UV@22919(0, scale * this.sizeZ);
    alloc_array([missing expr], 36)[19] = new h3d.prim.UV@22919(scale * this.sizeY, 0);
    alloc_array([missing expr], 36)[20] = new h3d.prim.UV@22919(scale * this.sizeY, scale * this.sizeZ);
    alloc_array([missing expr], 36)[21] = new h3d.prim.UV@22919(0, scale * this.sizeZ);
    alloc_array([missing expr], 36)[22] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[23] = new h3d.prim.UV@22919(scale * this.sizeY, 0);
    alloc_array([missing expr], 36)[24] = new h3d.prim.UV@22919(0, scale * this.sizeZ);
    alloc_array([missing expr], 36)[25] = new h3d.prim.UV@22919(scale * this.sizeX, 0);
    alloc_array([missing expr], 36)[26] = new h3d.prim.UV@22919(scale * this.sizeX, scale * this.sizeZ);
    alloc_array([missing expr], 36)[27] = new h3d.prim.UV@22919(0, scale * this.sizeZ);
    alloc_array([missing expr], 36)[28] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[29] = new h3d.prim.UV@22919(scale * this.sizeX, 0);
    alloc_array([missing expr], 36)[30] = new h3d.prim.UV@22919(0, scale * this.sizeY);
    alloc_array([missing expr], 36)[31] = new h3d.prim.UV@22919(scale * this.sizeX, 0);
    alloc_array([missing expr], 36)[32] = new h3d.prim.UV@22919(scale * this.sizeX, scale * this.sizeY);
    alloc_array([missing expr], 36)[33] = new h3d.prim.UV@22919(0, scale * this.sizeY);
    alloc_array([missing expr], 36)[34] = new h3d.prim.UV@22919(0, 0);
    alloc_array([missing expr], 36)[35] = new h3d.prim.UV@22919(scale * this.sizeX, 0);
    // <none>@334
    this.uvs = <none>(alloc_array([missing expr], 36));
  }

  function getCollider(): h3d.col.Collider {
    new h3d.col.Bounds@672().xMin = this.translatedX;
    new h3d.col.Bounds@672().yMin = this.translatedY;
    new h3d.col.Bounds@672().zMin = this.translatedZ;
    new h3d.col.Bounds@672().xMax = this.translatedX + this.sizeX * this.scaled;
    new h3d.col.Bounds@672().yMax = this.translatedY + this.sizeY * this.scaled;
    new h3d.col.Bounds@672().zMax = this.translatedZ + this.sizeZ * this.scaled;
    return new h3d.col.Bounds@672();
  }
}

