// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd.$Writer extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Output) {
    this.out = out;
  }
}

class hxd.fmt.hmd.Writer {
  var out: haxe.io.Output;
  var version: Int;

  static function __constructor__(out: hxd.fmt.hmd.Writer, _: haxe.io.Output) {
    this.out = out;
  }

  function writeProperty(_: other) {
    this.out.bigEndian(p.constructorIndex);
    switch (p.constructorIndex) {
      case 0:
        var v = p.0;
        // writeFloat@468
        this.out.writeFloat(v);
      case 1:
      case 2:
      case 3:
      case 4:
      case 5:
      case 6:
      case 7:
    }
  }

  function writeProps(_: hl.types.ArrayObj) {
    if (props == null) {
      if (this.version == 1) {
        return;
      }
      this.out.bigEndian(0);
      return;
    }
    if (this.version == 1) {
      // thrown@23
      throw thrown("Properties not supported in HMDv1")
    }
    this.out.bigEndian(props.length);
    while (props.length > 0) {
      if (props.length <= 0) {
        var p = null;
      }
      p = props.array[0];
      0++;
      // writeProperty@33719
      this.writeProperty(p);
    }
  }

  function writeName(_: <none>) {
    if (name == "") {
      // thrown@23
      throw thrown("?")
    }
    if (name == null) {
      this.out.bigEndian(255);
      return;
    }
    this.out.bigEndian(name.length);
    // writeString@476
    this.out.writeString(name, null);
  }

  function writeFloat(_: Float) {
    if (f == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(f);
  }

  function writeVector(_: h3d.VectorImpl) {
    if (p.x == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.x);
    if (p.y == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.y);
    if (p.z == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.z);
  }

  function writePosition(hasScale: hxd.fmt.hmd.Position, _: other) {
    hasScale = if (hasScale == null) {
      true;
    } else {
      hasScale;
    };
    if (p.x == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.x);
    if (p.y == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.y);
    if (p.z == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.z);
    if (p.qx == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.qx);
    if (p.qy == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.qy);
    if (p.qz == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(p.qz);
    if (hasScale) {
      if (p.sx == 0) {
      }
      // writeFloat@468
      this.out.writeFloat(p.sx);
      if (p.sy == 0) {
      }
      // writeFloat@468
      this.out.writeFloat(p.sy);
      if (p.sz == 0) {
      }
      // writeFloat@468
      this.out.writeFloat(p.sz);
    }
  }

  function writeBounds(_: h3d.col.Bounds) {
    if (b.xMin == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(b.xMin);
    if (b.yMin == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(b.yMin);
    if (b.zMin == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(b.zMin);
    if (b.xMax == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(b.xMax);
    if (b.yMax == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(b.yMax);
    if (b.zMax == 0) {
    }
    // writeFloat@468
    this.out.writeFloat(b.zMax);
  }

  function writeSkin(_: hxd.fmt.hmd.Skin) {
    if (s.name == null) {
    }
    // writeName@33721
    this.writeName(s.name);
    // writeProps@33720
    this.writeProps(s.props);
    // writeUInt16@471
    this.out.writeUInt16(s.joints.length);
    while (s.joints.length > 0) {
      if (s.joints.length <= 0) {
        var j = null;
      }
      j = s.joints.array[0];
      0++;
      // writeProps@33720
      this.writeProps(j.props);
      // writeName@33721
      this.writeName(j.name);
      if (j.position.sx == 1) {
        if (j.position.sy == 1) {
          if (j.position.sz == 1) {
            if (j.transpos != null) {
            }
            if (j.transpos.sx == 1) {
              if (j.transpos.sy == 1) {
                if (j.transpos.sz == 1) {
                  var rot = false;
                }
              }
            }
          }
        }
      }
      rot = true;
      if (rot) {
      }
      // writeUInt16@471
      this.out.writeUInt16(j.parent + 1 || 0);
      // writePosition@33724
      this.writePosition(j.position, rot);
      // writeUInt16@471
      this.out.writeUInt16(j.bind + 1);
      if (0 <= j.bind) {
        // writePosition@33724
        this.writePosition(j.transpos, reg17);
      }
    }
    if (s.split == null) {
    }
    this.out.bigEndian(s.split.length);
    if (s.split != null) {
      while (s.split.length > 0) {
        if (s.split.length <= 0) {
          var ss = null;
        }
        ss = s.split.array[0];
        0++;
        this.out.bigEndian(ss.materialIndex);
        this.out.bigEndian(ss.joints.length);
        while (ss.joints.length > 0) {
          if (ss.joints.length <= 0) {
            var i = 0;
          }
          i = ss.joints.bytes[0 << 2];
          0++;
          // writeUInt16@471
          this.out.writeUInt16(i);
        }
      }
    }
  }

  function write(_: hxd.fmt.hmd.Data) {
    var old = this.out;
    var header = new haxe.io.BytesOutput@6880();
    this.out = header;
    this.version = d.version;
    if (this.version > 6) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Can't write HMD v" + this.version)
    }
    // writeProps@33720
    reg2.writeProps(d.props);
    // closure : <none>@36600
    var writeFormat = reg2.<none>;
    // writeInt32@473
    this.out.writeInt32(d.geometries.length);
    while (d.geometries.length > 0) {
      if (d.geometries.length <= 0) {
        var g = null;
      }
      g = d.geometries.array[0];
      0++;
      // writeProps@33720
      reg2.writeProps(g.props);
      // writeInt32@473
      this.out.writeInt32(g.vertexCount);
      writeFormat(g.vertexFormat);
      // writeInt32@473
      this.out.writeInt32(g.vertexPosition);
      if (255 <= g.indexCounts.length) {
        this.out.bigEndian(255);
        // writeInt32@473
        this.out.writeInt32(g.indexCounts.length);
      }
      this.out.bigEndian(g.indexCounts.length);
      while (g.indexCounts.length > 0) {
        if (g.indexCounts.length <= 0) {
          var i = 0;
        }
        i = g.indexCounts.bytes[0 << 2];
        0++;
        // writeInt32@473
        this.out.writeInt32(i);
      }
      // writeInt32@473
      this.out.writeInt32(g.indexPosition);
      // writeBounds@33725
      reg2.writeBounds(g.bounds);
    }
    // writeInt32@473
    this.out.writeInt32(d.materials.length);
    while (d.materials.length > 0) {
      if (d.materials.length <= 0) {
        var m = null;
      }
      m = d.materials.array[0];
      0++;
      // writeProps@33720
      reg2.writeProps(m.props);
      // writeName@33721
      reg2.writeName(m.name);
      // writeName@33721
      reg2.writeName(m.diffuseTexture);
      this.out.bigEndian(m.blendMode.constructorIndex);
      this.out.bigEndian(1);
      // writeFloat@468
      this.out.writeFloat(1);
      if (m.props != null) {
        // indexOf@75
        if (0 <= m.props.indexOf([unknown enum variant], null)) {
          // writeName@33721
          reg2.writeName(m.specularTexture);
          // writeName@33721
          reg2.writeName(m.normalMap);
        }
      }
    }
    // writeInt32@473
    this.out.writeInt32(d.models.length);
    while (d.models.length > 0) {
      if (d.models.length <= 0) {
        m = null;
      }
      m = d.models.array[0];
      0++;
      // writeProps@33720
      reg2.writeProps(m.props);
      // writeName@33721
      reg2.writeName(m.name);
      // writeInt32@473
      this.out.writeInt32(m.parent + 1);
      // writeName@33721
      reg2.writeName(m.follow);
      // writePosition@33724
      reg2.writePosition(m.position, null);
      // writeInt32@473
      this.out.writeInt32(m.geometry + 1);
      if (0 > m.geometry) {
        continue;
      }
      if (255 <= m.materials.length) {
        this.out.bigEndian(255);
        // writeInt32@473
        this.out.writeInt32(m.materials.length);
      }
      this.out.bigEndian(m.materials.length);
      while (m.materials.length > 0) {
        if (m.materials.length <= 0) {
          m = 0;
        }
        m = m.materials.bytes[0 << 2];
        0++;
        // writeInt32@473
        this.out.writeInt32(m);
      }
      if (m.skin == null) {
        // writeName@33721
        reg2.writeName(null);
      }
      // writeSkin@33726
      reg2.writeSkin(m.skin);
      if (m.lods != null) {
        // writeInt32@473
        this.out.writeInt32(m.lods.length);
        while (m.lods.length > 0) {
          if (m.lods.length <= 0) {
            var lod = 0;
          }
          lod = m.lods.bytes[0 << 2];
          0++;
          // writeInt32@473
          this.out.writeInt32(lod);
        }
      }
      if (m.collider != null) {
        if (m.collider != null) {
          if (0 <= m.collider) {
            // writeInt32@473
            this.out.writeInt32(m.collider);
          }
        }
      }
      if (m.colliders != null) {
        if (m.colliders.length > 0) {
          // writeInt32@473
          this.out.writeInt32(m.colliders.length);
          while (m.colliders.length > 0) {
            if (m.colliders.length <= 0) {
              var c = 0;
            }
            c = m.colliders.bytes[0 << 2];
            0++;
            // writeInt32@473
            this.out.writeInt32(c);
          }
        }
      }
    }
    // writeInt32@473
    this.out.writeInt32(d.animations.length);
    while (d.animations.length > 0) {
      if (d.animations.length <= 0) {
        var a = null;
      }
      a = d.animations.array[0];
      0++;
      // writeProps@33720
      reg2.writeProps(a.props);
      // writeName@33721
      reg2.writeName(a.name);
      // writeInt32@473
      this.out.writeInt32(a.frames);
      if (a.sampling == 0) {
      }
      // writeFloat@468
      this.out.writeFloat(a.sampling);
      if (a.speed == 0) {
      }
      // writeFloat@468
      this.out.writeFloat(a.speed);
      if (a.loop) {
      }
      if (a.events != null) {
      }
      this.out.bigEndian(0 || 0);
      // writeInt32@473
      this.out.writeInt32(a.dataPosition);
      // writeInt32@473
      this.out.writeInt32(a.objects.length);
      while (a.objects.length > 0) {
        if (a.objects.length <= 0) {
          var o = null;
        }
        o = a.objects.array[0];
        0++;
        // writeName@33721
        reg2.writeName(o.name);
        this.out.bigEndian(o.flags);
        if (o.flags && 64 != 0) {
          this.out.bigEndian(o.props.length);
          while (o.props.length > 0) {
            if (o.props.length <= 0) {
              var n = null;
            }
            n = o.props.array[0];
            0++;
            // writeName@33721
            reg2.writeName(n);
          }
        }
      }
      if (a.events != null) {
        // writeInt32@473
        this.out.writeInt32(a.events.length);
        while (a.events.length > 0) {
          if (a.events.length <= 0) {
            var e = null;
          }
          e = a.events.array[0];
          0++;
          // writeInt32@473
          this.out.writeInt32(e.frame);
          // writeName@33721
          reg2.writeName(e.data);
        }
      }
    }
    // writeInt32@473
    this.out.writeInt32(d.shapes.length);
    while (d.shapes.length > 0) {
      if (d.shapes.length <= 0) {
        var s = null;
      }
      s = d.shapes.array[0];
      0++;
      // writeName@33721
      reg2.writeName(s.name);
      // writeInt32@473
      this.out.writeInt32(s.geom + 1);
      // writeInt32@473
      this.out.writeInt32(s.vertexCount);
      writeFormat(s.vertexFormat);
      // writeInt32@473
      this.out.writeInt32(s.vertexPosition);
      // writeInt32@473
      this.out.writeInt32(s.indexCount);
      // writeInt32@473
      this.out.writeInt32(s.remapPosition);
    }
    if (d.colliders != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var writeCollider = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = writeCollider;
      // closure : <none>@36601
      if (writeCollider.length <= 0) {
        // __expand@84
        writeCollider.__expand(0);
      }
      writeCollider.array[0] = (c: other, withType: hxd.fmt.hmd.Collider, _: Bool) -> {
        var type = withType.type;
        if (reg2) {
          c.0.out.bigEndian(type);
        }
        switch (type) {
          case 0:
            // check@14
            c = if (hxd.fmt.hmd.$ConvexHullsCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeInt32@473
            c.0.out.writeInt32(c.vertexCounts.length);
            while (c.vertexCounts.length > 0) {
              if (c.vertexCounts.length <= 0) {
                var v = 0;
              }
              v = c.vertexCounts.bytes[0 << 2];
              0++;
              // writeInt32@473
              c.0.out.writeInt32(v);
            }
            // writeInt32@473
            c.0.out.writeInt32(c.vertexPosition);
            if (c.indexCounts.length != c.vertexCounts.length) {
              // thrown@23
              throw thrown("assert")
            }
            while (c.indexCounts.length > 0) {
              if (c.indexCounts.length <= 0) {
                var i = 0;
              }
              i = c.indexCounts.bytes[0 << 2];
              0++;
              // writeInt32@473
              c.0.out.writeInt32(i);
            }
            // writeInt32@473
            c.0.out.writeInt32(c.indexPosition);
          case 1:
            // check@14
            c = if (hxd.fmt.hmd.$MeshCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeInt32@473
            c.0.out.writeInt32(c.vertexCount);
            // writeInt32@473
            c.0.out.writeInt32(c.vertexPosition);
            // writeInt32@473
            c.0.out.writeInt32(c.indexCount);
            // writeInt32@473
            c.0.out.writeInt32(c.indexPosition);
          case 2:
            // check@14
            c = if (hxd.fmt.hmd.$GroupCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeInt32@473
            c.0.out.writeInt32(c.colliders.length);
            while (c.colliders.length > 0) {
              if (c.colliders.length <= 0) {
                var sub = null;
              }
              sub = c.colliders.array[0];
              0++;
              if (c.1.length <= 0) {
              }
              c.1.array[0](sub, reg2);
            }
          case 3:
            // check@14
            c = if (hxd.fmt.hmd.$SphereCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeVector@33723
            c.0.writeVector(c.position);
            if (c.radius == 0) {
            }
            // writeFloat@468
            c.0.out.writeFloat(c.radius);
          case 4:
            // check@14
            c = if (hxd.fmt.hmd.$BoxCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeVector@33723
            c.0.writeVector(c.position);
            // writeVector@33723
            c.0.writeVector(c.halfExtent);
            // writeVector@33723
            c.0.writeVector(c.rotation);
          case 5:
            // check@14
            c = if (hxd.fmt.hmd.$CapsuleCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeVector@33723
            c.0.writeVector(c.position);
            // writeVector@33723
            c.0.writeVector(c.halfExtent);
            if (c.radius == 0) {
            }
            // writeFloat@468
            c.0.out.writeFloat(c.radius);
          case 6:
            // check@14
            c = if (hxd.fmt.hmd.$CylinderCollider.check(withType)) {
              withType;
            } else {
              null;
            };
            // writeVector@33723
            c.0.writeVector(c.position);
            // writeVector@33723
            c.0.writeVector(c.halfExtent);
            if (c.radius == 0) {
            }
            // writeFloat@468
            c.0.out.writeFloat(c.radius);
          case 255:
        }
      };
      // writeInt32@473
      this.out.writeInt32(d.colliders.length);
      if (d.props != null) {
        // indexOf@75
      }
      var hasCustom = if (0 <= d.props.indexOf([unknown enum variant], null)) {
        true;
      } else {
        false;
      };
      while (d.colliders.length > 0) {
        if (d.colliders.length <= 0) {
          c = null;
        }
        c = d.colliders.array[0];
        0++;
        if (writeCollider.length <= 0) {
        }
        writeCollider.array[0](c, hasCustom);
      }
    }
    // getBytes@16676
    var bytes = header.getBytes();
    this.out = old;
    // writeString@476
    this.out.writeString("HMD", null);
    this.out.bigEndian(d.version);
    // writeInt32@473
    this.out.writeInt32(bytes.length + 12);
    // write@466
    this.out.write(bytes);
    // writeInt32@473
    this.out.writeInt32(d.data.length);
    // write@466
    this.out.write(d.data);
  }
}

static function <none>(format: hxd.fmt.hmd.Writer, _: hxd.BufferFormat) {
  format.out.bigEndian(reg1.stride);
  format.out.bigEndian(reg1.inputs.length);
  var f = new haxe.iterators.ArrayIterator@8845(reg1.inputs);
  while (f.hasNext()) {
    f = f.next();
    // writeName@33721
    format.writeName(f.name);
    format.out.bigEndian(f.type || f.precision << 4);
  }
}

static function <none>(c: other, withType: hxd.fmt.hmd.Collider, _: Bool) {
  var type = withType.type;
  if (reg2) {
    c.0.out.bigEndian(type);
  }
  switch (type) {
    case 0:
      // check@14
      c = if (hxd.fmt.hmd.$ConvexHullsCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeInt32@473
      c.0.out.writeInt32(c.vertexCounts.length);
      while (c.vertexCounts.length > 0) {
        if (c.vertexCounts.length <= 0) {
          var v = 0;
        }
        v = c.vertexCounts.bytes[0 << 2];
        0++;
        // writeInt32@473
        c.0.out.writeInt32(v);
      }
      // writeInt32@473
      c.0.out.writeInt32(c.vertexPosition);
      if (c.indexCounts.length != c.vertexCounts.length) {
        // thrown@23
        throw thrown("assert")
      }
      while (c.indexCounts.length > 0) {
        if (c.indexCounts.length <= 0) {
          var i = 0;
        }
        i = c.indexCounts.bytes[0 << 2];
        0++;
        // writeInt32@473
        c.0.out.writeInt32(i);
      }
      // writeInt32@473
      c.0.out.writeInt32(c.indexPosition);
    case 1:
      // check@14
      c = if (hxd.fmt.hmd.$MeshCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeInt32@473
      c.0.out.writeInt32(c.vertexCount);
      // writeInt32@473
      c.0.out.writeInt32(c.vertexPosition);
      // writeInt32@473
      c.0.out.writeInt32(c.indexCount);
      // writeInt32@473
      c.0.out.writeInt32(c.indexPosition);
    case 2:
      // check@14
      c = if (hxd.fmt.hmd.$GroupCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeInt32@473
      c.0.out.writeInt32(c.colliders.length);
      while (c.colliders.length > 0) {
        if (c.colliders.length <= 0) {
          var sub = null;
        }
        sub = c.colliders.array[0];
        0++;
        if (c.1.length <= 0) {
        }
        c.1.array[0](sub, reg2);
      }
    case 3:
      // check@14
      c = if (hxd.fmt.hmd.$SphereCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeVector@33723
      c.0.writeVector(c.position);
      if (c.radius == 0) {
      }
      // writeFloat@468
      c.0.out.writeFloat(c.radius);
    case 4:
      // check@14
      c = if (hxd.fmt.hmd.$BoxCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeVector@33723
      c.0.writeVector(c.position);
      // writeVector@33723
      c.0.writeVector(c.halfExtent);
      // writeVector@33723
      c.0.writeVector(c.rotation);
    case 5:
      // check@14
      c = if (hxd.fmt.hmd.$CapsuleCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeVector@33723
      c.0.writeVector(c.position);
      // writeVector@33723
      c.0.writeVector(c.halfExtent);
      if (c.radius == 0) {
      }
      // writeFloat@468
      c.0.out.writeFloat(c.radius);
    case 6:
      // check@14
      c = if (hxd.fmt.hmd.$CylinderCollider.check(withType)) {
        withType;
      } else {
        null;
      };
      // writeVector@33723
      c.0.writeVector(c.position);
      // writeVector@33723
      c.0.writeVector(c.halfExtent);
      if (c.radius == 0) {
      }
      // writeFloat@468
      c.0.out.writeFloat(c.radius);
    case 255:
  }
}

