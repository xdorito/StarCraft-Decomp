// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd.$Reader extends hl.Class {
  var BLEND: hl.types.ArrayObj;
  var CULLING: hl.types.ArrayObj;
  var HMD_STRINGS: haxe.ds.StringMap;

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
  }
}

class hxd.fmt.hmd.Reader {
  var i: haxe.io.Input;
  var version: Int;
  static var BLEND: hl.types.ArrayObj;
  static var CULLING: hl.types.ArrayObj;
  static var HMD_STRINGS: haxe.ds.StringMap;

  static function __constructor__(i: hxd.fmt.hmd.Reader, _: haxe.io.Input) {
    this.i = i;
  }

  function readProperty(): other {
    var unk = this.i.bigEndian();
    switch (unk) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown property #" + unk)
        // readFloat@14343
        return CameraFOVY(this.i.readFloat());
        // thrown@23
        throw thrown("Obsolete HasMaterialFlags")
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  function readProps(): hl.types.ArrayObj {
    if (this.version == 1) {
      return null;
    }
    var n = this.i.bigEndian();
    if (n == 0) {
      return null;
    }
    // alloc_array@333
    // <none>@334
    var i = 0;
    while (n > i) {
      i++;
      // readProperty@25158
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function readName(): <none> {
    var b = this.i.bigEndian();
    if (b == 255) {
      return null;
    }
    // readString@14349
    return this.i.readString(b, null);
  }

  function readCachedName(): <none> {
    // readName@25160
    var name = this.readName();
    if (name == null) {
      return null;
    }
    if (hxd.fmt.hmd.$Reader.HMD_STRINGS == null) {
      hxd.fmt.hmd.$Reader.HMD_STRINGS = new haxe.ds.StringMap@137();
    }
    // get@532
    var n = hxd.fmt.hmd.$Reader.HMD_STRINGS.get(name);
    if (n != null) {
      return n;
    }
    // set@533
    hxd.fmt.hmd.$Reader.HMD_STRINGS.set(name, name);
    return name;
  }

  function readVector(): h3d.VectorImpl {
    // readFloat@14343
    var x = this.i.readFloat();
    // readFloat@14343
    var y = this.i.readFloat();
    // readFloat@14343
    var z = this.i.readFloat();
    return new h3d.VectorImpl@664(x, y, z);
  }

  function readPosition(_: other): hxd.fmt.hmd.Position {
    hasScale = if (hasScale == null) {
      true;
    } else {
      hasScale;
    };
    var p = new hxd.fmt.hmd.Position@748();
    // readFloat@14343
    p.x = this.i.readFloat();
    // readFloat@14343
    p.y = this.i.readFloat();
    // readFloat@14343
    p.z = this.i.readFloat();
    // readFloat@14343
    p.qx = this.i.readFloat();
    // readFloat@14343
    p.qy = this.i.readFloat();
    // readFloat@14343
    p.qz = this.i.readFloat();
    if (hasScale) {
      // readFloat@14343
      p.sx = this.i.readFloat();
      // readFloat@14343
      p.sy = this.i.readFloat();
      // readFloat@14343
      p.sz = this.i.readFloat();
    } else {
      p.sx = 1;
      p.sy = 1;
      p.sz = 1;
    }
    return p;
  }

  function readBounds(): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    // readFloat@14343
    b.xMin = this.i.readFloat();
    // readFloat@14343
    b.yMin = this.i.readFloat();
    // readFloat@14343
    b.zMin = this.i.readFloat();
    // readFloat@14343
    b.xMax = this.i.readFloat();
    // readFloat@14343
    b.yMax = this.i.readFloat();
    // readFloat@14343
    b.zMax = this.i.readFloat();
    return b;
  }

  function readSkin(): hxd.fmt.hmd.Skin {
    // readCachedName@25161
    var name = this.readCachedName();
    if (name == null) {
      return null;
    }
    var s = new hxd.fmt.hmd.Skin@749();
    // readProps@25159
    s.props = this.readProps();
    s.name = name;
    // alloc_array@333
    // <none>@334
    s.joints = <none>(alloc_array([missing expr], 0));
    var k = 0;
    // readUInt16@14346
    while (this.i.readUInt16() > k) {
      k++;
      var j = new hxd.fmt.hmd.SkinJoint@17000();
      // readProps@25159
      j.props = this.readProps();
      // readCachedName@25161
      j.name = this.readCachedName();
      // readUInt16@14346
      var pid = this.i.readUInt16();
      if (pid && 32768 != 0) {
        var hasScale = true;
      }
      hasScale = false;
      if (hasScale) {
        pid = pid && 32767;
      }
      j.parent = pid - 1;
      // readPosition@25163
      j.position = this.readPosition(hasScale);
      // readUInt16@14346
      j.bind = this.i.readUInt16() - 1;
      if (0 <= j.bind) {
        // readPosition@25163
        j.transpos = this.readPosition(reg18);
      }
      // push@64
    }
    var count = this.i.bigEndian();
    if (count > 0) {
      // alloc_array@333
      // <none>@334
      s.split = <none>(alloc_array([missing expr], 0));
      k = 0;
      while (count > k) {
        k++;
        var ss = new hxd.fmt.hmd.SkinSplit@17004();
        ss.materialIndex = this.i.bigEndian();
        // alloc_bytes@14396
        // allocI32@53
        k = 0;
        while (this.i.bigEndian() > k) {
          k++;
          // readUInt16@14346
          // push@302
        }
        ss.joints = allocI32(alloc_bytes(0), 0);
        // push@64
      }
    }
    return s;
  }

  function readLods(): hl.types.ArrayBytes_Int {
    // readInt32@14348
    var lodCount = this.i.readInt32();
    // alloc_bytes@14396
    // allocI32@53
    var _ = 0;
    while (lodCount > _) {
      _++;
      // readInt32@14348
      // push@302
    }
    return allocI32(alloc_bytes(0), 0);
  }

  function readHeader(_: other): hxd.fmt.hmd.Data {
    fast = if (fast == null) {
      false;
    } else {
      fast;
    };
    var d = new hxd.fmt.hmd.Data@753();
    // readString@14349
    var h = this.i.readString(3, null);
    if (h != "HMD") {
      // charCodeAt@3
      if (h.charCodeAt(0) != null) {
        if (h.charCodeAt(0) == 59) {
          // thrown@23
          throw thrown("FBX was not converted to HMD")
        }
      }
      // url_encode@347
      throw thrown("FBX was not converted to HMD")
    }
    this.version = this.i.bigEndian();
    if (this.version > 6) {
      // thrown@23
      throw thrown(new String@13("Invalid HMD header "))
    }
    d.version = this.version;
    // alloc_array@333
    // <none>@334
    d.geometries = <none>(alloc_array([missing expr], 0));
    // readInt32@14348
    d.dataPosition = this.i.readInt32();
    if (fast) {
      this.i = new haxe.io.BytesInput@10629([missing expr], null, null);
    }
    // readProps@25159
    d.props = reg3.readProps();
    var k = 0;
    // readInt32@14348
    while (this.i.readInt32() > k) {
      k++;
      var g = new hxd.fmt.hmd.Geometry@16985();
      // readProps@25159
      g.props = reg3.readProps();
      // readInt32@14348
      g.vertexCount = this.i.readInt32();
      // alloc_array@333
      // <none>@334
      while (this.i.bigEndian() > 0) {
        0++;
        // readCachedName@25161
        // push@64
      }
      // make@2726
      if (this.i.bigEndian() != make(<none>(alloc_array([missing expr], 0))).stride) {
        // thrown@23
        throw thrown("assert")
      }
      g.vertexFormat = make(<none>(alloc_array([missing expr], 0)));
      // readInt32@14348
      g.vertexPosition = this.i.readInt32();
      var subCount = this.i.bigEndian();
      if (subCount == 255) {
        // readInt32@14348
        subCount = this.i.readInt32();
      }
      // alloc_bytes@14396
      // allocI32@53
      k = 0;
      while (subCount > k) {
        k++;
        // readInt32@14348
        // push@302
      }
      g.indexCounts = allocI32(alloc_bytes(0), 0);
      // readInt32@14348
      g.indexPosition = this.i.readInt32();
      // readBounds@25164
      g.bounds = reg3.readBounds();
      // push@64
    }
    // alloc_array@333
    // <none>@334
    d.materials = <none>(alloc_array([missing expr], 0));
    k = 0;
    // readInt32@14348
    while (this.i.readInt32() > k) {
      k++;
      var m = new hxd.fmt.hmd.Material@6532();
      // readProps@25159
      m.props = reg3.readProps();
      // readName@25160
      m.name = reg3.readName();
      // readName@25160
      m.diffuseTexture = reg3.readName();
      if (hxd.fmt.hmd.$Reader.BLEND.length <= this.i.bigEndian()) {
      }
      m.blendMode = hxd.fmt.hmd.$Reader.BLEND.array[this.i.bigEndian()];
      // readFloat@14343
      if (m.props != null) {
        // indexOf@75
        if (0 <= m.props.indexOf([unknown enum variant], null)) {
          // readName@25160
          m.specularTexture = reg3.readName();
          // readName@25160
          m.normalMap = reg3.readName();
        }
      }
      // push@64
    }
    // alloc_array@333
    // <none>@334
    d.models = <none>(alloc_array([missing expr], 0));
    var hasCollider = false;
    k = 0;
    // readInt32@14348
    while (this.i.readInt32() > k) {
      k++;
      m = new hxd.fmt.hmd.Model@747();
      // readProps@25159
      m.props = reg3.readProps();
      // readCachedName@25161
      m.name = reg3.readCachedName();
      // readInt32@14348
      m.parent = this.i.readInt32() - 1;
      // readCachedName@25161
      m.follow = reg3.readCachedName();
      // readPosition@25163
      m.position = reg3.readPosition(null);
      // readInt32@14348
      m.geometry = this.i.readInt32() - 1;
      // push@64
      if (0 > m.geometry) {
        continue;
      }
      // alloc_bytes@14396
      // allocI32@53
      m.materials = allocI32(alloc_bytes(0), 0);
      var matCount = this.i.bigEndian();
      if (matCount == 255) {
        // readInt32@14348
        matCount = this.i.readInt32();
      }
      k = 0;
      while (matCount > k) {
        k++;
        // readInt32@14348
        // push@302
      }
      // readSkin@25165
      m.skin = reg3.readSkin();
      if (m.props != null) {
        // contains@73
        if (m.props.contains([unknown enum variant])) {
          // readLods@25166
        }
        m.lods = null;
        // contains@73
        if (m.props.contains([unknown enum variant])) {
          // readInt32@14348
          m.collider = this.i.readInt32();
          hasCollider = true;
        }
        // contains@73
        if (m.props.contains([unknown enum variant])) {
          // alloc_bytes@14396
          // allocI32@53
          m.colliders = allocI32(alloc_bytes(0), 0);
          k = 0;
          // readInt32@14348
          while (this.i.readInt32() > k) {
            k++;
            // readInt32@14348
            // push@302
          }
          hasCollider = true;
        }
      }
    }
    // alloc_array@333
    // <none>@334
    d.animations = <none>(alloc_array([missing expr], 0));
    k = 0;
    // readInt32@14348
    while (this.i.readInt32() > k) {
      k++;
      var a = new hxd.fmt.hmd.Animation@17014();
      // readProps@25159
      a.props = reg3.readProps();
      // readName@25160
      a.name = reg3.readName();
      // readInt32@14348
      a.frames = this.i.readInt32();
      // readFloat@14343
      a.sampling = this.i.readFloat();
      // readFloat@14343
      a.speed = this.i.readFloat();
      var flags = this.i.bigEndian();
      if (flags && 1 != 0) {
      }
      a.loop = false;
      // readInt32@14348
      a.dataPosition = this.i.readInt32();
      // alloc_array@333
      // <none>@334
      a.objects = <none>(alloc_array([missing expr], 0));
      k = 0;
      // readInt32@14348
      while (this.i.readInt32() > k) {
        k++;
        var o = new hxd.fmt.hmd.AnimationObject@17024();
        // readCachedName@25161
        o.name = reg3.readCachedName();
        o.flags = this.i.bigEndian();
        // push@64
        if (o.flags && 64 != 0) {
          // alloc_array@333
          // <none>@334
          var i = 0;
          while (this.i.bigEndian() > i) {
            i++;
            // readName@25160
            // push@64
          }
          o.props = <none>(alloc_array([missing expr], 0));
        }
      }
      if (flags && 2 != 0) {
        // alloc_array@333
        // <none>@334
        a.events = <none>(alloc_array([missing expr], 0));
        k = 0;
        // readInt32@14348
        while (this.i.readInt32() > k) {
          k++;
          var e = new hxd.fmt.hmd.AnimationEvent@17019();
          // readInt32@14348
          e.frame = this.i.readInt32();
          // readCachedName@25161
          e.data = reg3.readCachedName();
          // push@64
        }
      }
      // push@64
    }
    if (4 <= d.version) {
      // readInt32@14348
      var shapeLength = this.i.readInt32();
      // alloc_array@333
      // <none>@334
      d.shapes = <none>(alloc_array([missing expr], 0));
      k = 0;
      while (shapeLength > k) {
        k++;
        var s = new hxd.fmt.hmd.BlendShape@17045();
        // readName@25160
        s.name = reg3.readName();
        // readInt32@14348
        s.geom = this.i.readInt32() - 1;
        // readInt32@14348
        s.vertexCount = this.i.readInt32();
        // alloc_array@333
        // <none>@334
        while (this.i.bigEndian() > 0) {
          0++;
          // readCachedName@25161
          // push@64
        }
        // make@2726
        if (this.i.bigEndian() != make(<none>(alloc_array([missing expr], 0))).stride) {
          // thrown@23
          throw thrown("assert")
        }
        s.vertexFormat = make(<none>(alloc_array([missing expr], 0)));
        // readInt32@14348
        s.vertexPosition = this.i.readInt32();
        // readInt32@14348
        s.indexCount = this.i.readInt32();
        // readInt32@14348
        s.remapPosition = this.i.readInt32();
        // push@64
      }
    }
    if (hasCollider) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var readCollider = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = readCollider;
      // closure : <none>@36599
      if (readCollider.length <= 0) {
        // __expand@84
        readCollider.__expand(0);
      }
      readCollider.array[0] = (hasType: other, _: Bool) -> {
        var type = if (reg1) {
          hasType.0.i.bigEndian();
        } else {
          0;
        };
        switch (type) {
          case 0:
            var c = new hxd.fmt.hmd.ConvexHullsCollider@23206();
            // readInt32@14348
            var n = hasType.0.i.readInt32();
            // alloc_bytes@14396
            // allocI32@53
            var v = 0;
            while (n > v) {
              v++;
              // readInt32@14348
              // push@302
            }
            c.vertexCounts = allocI32(alloc_bytes(0), 0);
            // readInt32@14348
            c.vertexPosition = hasType.0.i.readInt32();
            // alloc_bytes@14396
            // allocI32@53
            v = 0;
            while (reg11 > v) {
              v++;
              // readInt32@14348
              // push@302
            }
            c.indexCounts = allocI32(alloc_bytes(0), 0);
            // readInt32@14348
            c.indexPosition = hasType.0.i.readInt32();
            return c;
            c = new hxd.fmt.hmd.MeshCollider@23208();
            // readInt32@14348
            c.vertexCount = hasType.0.i.readInt32();
            // readInt32@14348
            c.vertexPosition = hasType.0.i.readInt32();
            // readInt32@14348
            c.indexCount = hasType.0.i.readInt32();
            // readInt32@14348
            c.indexPosition = hasType.0.i.readInt32();
            return c;
            c = new hxd.fmt.hmd.GroupCollider@23209();
            // readInt32@14348
            n = hasType.0.i.readInt32();
            // alloc_array@333
            // <none>@334
            v = 0;
            while (n > v) {
              v++;
              if (hasType.1.length <= 0) {
              }
              // push@64
            }
            c.colliders = <none>(alloc_array([missing expr], 0));
            return c;
            c = new hxd.fmt.hmd.SphereCollider@23210();
            // readVector@25162
            c.position = hasType.0.readVector();
            // readFloat@14343
            c.radius = hasType.0.i.readFloat();
            return c;
            c = new hxd.fmt.hmd.BoxCollider@23211();
            // readVector@25162
            c.position = hasType.0.readVector();
            // readVector@25162
            c.halfExtent = hasType.0.readVector();
            // readVector@25162
            c.rotation = hasType.0.readVector();
            return c;
            c = new hxd.fmt.hmd.CapsuleCollider@23212();
            // readVector@25162
            c.position = hasType.0.readVector();
            // readVector@25162
            c.halfExtent = hasType.0.readVector();
            // readFloat@14343
            c.radius = hasType.0.i.readFloat();
            return c;
            c = new hxd.fmt.hmd.CylinderCollider@23213();
            // readVector@25162
            c.position = hasType.0.readVector();
            // readVector@25162
            c.halfExtent = hasType.0.readVector();
            // readFloat@14343
            c.radius = hasType.0.i.readFloat();
            return c;
            c = new hxd.fmt.hmd.EmptyCollider@30784();
            return c;
        }
        return null;
      };
      // alloc_array@333
      // <none>@334
      d.colliders = <none>(alloc_array([missing expr], 0));
      if (d.props != null) {
        // contains@73
      }
      var hasCustom = if (d.props.contains([unknown enum variant])) {
        true;
      } else {
        false;
      };
      // readInt32@14348
      var colliderLength = this.i.readInt32();
      k = 0;
      while (colliderLength > k) {
        k++;
        if (readCollider.length <= 0) {
        }
        var c = readCollider.array[0](hasCustom);
        // push@64
      }
    }
    return d;
  }

  function read(): hxd.fmt.hmd.Data {
    // readHeader@25157
    var h = this.readHeader(null);
    // readInt32@14348
    // read@14340
    h.data = this.i.read(this.i.readInt32());
    return h;
  }
}

static function <none>(hasType: other, _: Bool): hxd.fmt.hmd.Collider {
  var type = if (reg1) {
    hasType.0.i.bigEndian();
  } else {
    0;
  };
  switch (type) {
    case 0:
      var c = new hxd.fmt.hmd.ConvexHullsCollider@23206();
      // readInt32@14348
      var n = hasType.0.i.readInt32();
      // alloc_bytes@14396
      // allocI32@53
      var v = 0;
      while (n > v) {
        v++;
        // readInt32@14348
        // push@302
      }
      c.vertexCounts = allocI32(alloc_bytes(0), 0);
      // readInt32@14348
      c.vertexPosition = hasType.0.i.readInt32();
      // alloc_bytes@14396
      // allocI32@53
      v = 0;
      while (reg11 > v) {
        v++;
        // readInt32@14348
        // push@302
      }
      c.indexCounts = allocI32(alloc_bytes(0), 0);
      // readInt32@14348
      c.indexPosition = hasType.0.i.readInt32();
      return c;
      c = new hxd.fmt.hmd.MeshCollider@23208();
      // readInt32@14348
      c.vertexCount = hasType.0.i.readInt32();
      // readInt32@14348
      c.vertexPosition = hasType.0.i.readInt32();
      // readInt32@14348
      c.indexCount = hasType.0.i.readInt32();
      // readInt32@14348
      c.indexPosition = hasType.0.i.readInt32();
      return c;
      c = new hxd.fmt.hmd.GroupCollider@23209();
      // readInt32@14348
      n = hasType.0.i.readInt32();
      // alloc_array@333
      // <none>@334
      v = 0;
      while (n > v) {
        v++;
        if (hasType.1.length <= 0) {
        }
        // push@64
      }
      c.colliders = <none>(alloc_array([missing expr], 0));
      return c;
      c = new hxd.fmt.hmd.SphereCollider@23210();
      // readVector@25162
      c.position = hasType.0.readVector();
      // readFloat@14343
      c.radius = hasType.0.i.readFloat();
      return c;
      c = new hxd.fmt.hmd.BoxCollider@23211();
      // readVector@25162
      c.position = hasType.0.readVector();
      // readVector@25162
      c.halfExtent = hasType.0.readVector();
      // readVector@25162
      c.rotation = hasType.0.readVector();
      return c;
      c = new hxd.fmt.hmd.CapsuleCollider@23212();
      // readVector@25162
      c.position = hasType.0.readVector();
      // readVector@25162
      c.halfExtent = hasType.0.readVector();
      // readFloat@14343
      c.radius = hasType.0.i.readFloat();
      return c;
      c = new hxd.fmt.hmd.CylinderCollider@23213();
      // readVector@25162
      c.position = hasType.0.readVector();
      // readVector@25162
      c.halfExtent = hasType.0.readVector();
      // readFloat@14343
      c.radius = hasType.0.i.readFloat();
      return c;
      c = new hxd.fmt.hmd.EmptyCollider@30784();
      return c;
  }
  return null;
}

