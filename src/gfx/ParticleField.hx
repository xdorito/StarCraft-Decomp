// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$ParticleField extends hl.Class {

  dynamic function __constructor__(material: h3d.scene.Mesh, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.tmpLocalPoint = new h3d.VectorImpl@664(0, 0, 0);
    this.tmpRotDelta = new h3d.Quat@656(null, null, null, null);
    this.density = 1;
    this.alpha = 1;
    this.changed = true;
    this.maxRotSpeed = 1;
    this.minRotSpeed = 0.3;
    this.maxScale = 0.1;
    this.minScale = 0.05;
    this.seed = 16777215;
    this.rnd = new hxd.Rand@940(this.seed);
  }
}

class gfx._ParticleField.$ParticleInstance extends hl.Class {

  dynamic function __constructor__() {}
}

class gfx.ParticleField extends h3d.scene.Object {
  var seed: Int;
  var rnd: hxd.Rand;
  var maxCount: Int;
  var maxDist: Float;
  var cullRadius: Float;
  var minScale: Float;
  var maxScale: Float;
  var minRotSpeed: Float;
  var maxRotSpeed: Float;
  var changed: Bool;
  var batch: h3d.scene.MeshBatch;
  var particles: other;
  var objectOfFocus: h3d.scene.Object;
  var alpha: Float;
  var density: Float;
  var alphaMult: h3d.shader.AlphaMult;
  var tmpRotDelta: h3d.Quat;
  var tmpLocalPoint: h3d.VectorImpl;

  static function __constructor__(mesh: gfx.ParticleField, material: h3d.scene.Mesh, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.tmpLocalPoint = new h3d.VectorImpl@664(0, 0, 0);
    this.tmpRotDelta = new h3d.Quat@656(null, null, null, null);
    this.density = 1;
    this.alpha = 1;
    this.changed = true;
    this.maxRotSpeed = 1;
    this.minRotSpeed = 0.3;
    this.maxScale = 0.1;
    this.minScale = 0.05;
    this.seed = 16777215;
    this.rnd = new hxd.Rand@940(this.seed);
  }

  function set_maxCount(_: Int): Int {
    this.maxCount = v;
    this.changed = true;
    return this.maxCount;
  }

  function set_maxDist(_: Float): Float {
    this.maxDist = v;
    this.changed = true;
    return this.maxDist;
  }

  function init(material: h3d.scene.Mesh, _: h3d.mat.Material) {
    var meshPrimitive = null;
    var meshMaterial = null;
    if (mesh != null) {
      // check@14
      if (h3d.prim.$MeshPrimitive.check(mesh.primitive)) {
      }
      meshPrimitive = null;
      meshMaterial = material;
      // set_castShadows@4571
      // depth@3468
      meshMaterial.passes.depth(true, [unknown enum variant], null);
      // setPassName@3465
      meshMaterial.passes.setPassName("overlay");
      this.alphaMult = new h3d.shader.AlphaMult@15155();
      // addShader@3472
      var s = new shaders.utils.CameraDistanceFade@21662();
      s.nearFade__ = 20;
      s.farFade__ = 50;
      // addShader@3472
      s = new shaders.utils.CameraDistanceFade@21662();
      s.nearFade__ = 100;
      s.farFade__ = 130;
      s.constModified = true;
      s.inverse__ = true;
      // addShader@3472
      if (mesh != null) {
        if (mesh.parent != null) {
          // removeChild@3915
          mesh.parent.removeChild(mesh);
        }
      }
    }
    if (meshPrimitive == null) {
      var shape = Quad(0);
      var cache = getPrimCache();
      // get@13570
      meshPrimitive = cache.get(shape);
      if (meshPrimitive == null) {
        // createPrimitive@20961
        meshPrimitive = createPrimitive(shape);
      }
    }
    if (meshPrimitive != null) {
      this.batch = new h3d.scene.MeshBatch@2302(meshPrimitive, meshMaterial, null);
      // addChildAt@3910
      this.addChildAt(this.batch, 0);
      this.batch.name = "particleField";
      this.batch.calcBounds = false;
    }
  }

  function rebuildParts() {
    // alloc_carray@25691
    this.particles = alloc_carray(gfx._ParticleField.$ParticleInstance.__type__, this.maxCount);
    while (this.maxCount > 0) {
      var i = 0;
      i++;
      var p = this.particles[i];
      p.x = random() * this.maxDist - this.maxDist / 2;
      p.y = random() * this.maxDist - this.maxDist / 2;
      p.z = random() * this.maxDist - this.maxDist / 2;
      p.priority = random();
      p.scale = this.minScale + this.maxScale - this.minScale * random();
      p.rotDelta = new h3d.VectorImpl@664(random() * 6.283185307179586, random() * 6.283185307179586, random() * 6.283185307179586);
      // math_sqrt@15808
      p.rotDelta.x = p.rotDelta.x * 1 / math_sqrt(0);
      p.rotDelta.y = p.rotDelta.y * 1 / math_sqrt(0);
      p.rotDelta.z = p.rotDelta.z * 1 / math_sqrt(0);
      p.rotSpeed = this.minRotSpeed + this.maxRotSpeed - this.minRotSpeed * random();
    }
    this.changed = false;
  }

  function update(_: Float) {
    if (this.particles == null) {
      return;
    }
    while (this.maxCount > 0) {
      var i = 0;
      i++;
      var p = this.particles[i];
      // initRotation@4351
      this.tmpRotDelta.initRotation(p.rotDelta.x, p.rotDelta.y, p.rotDelta.z);
      // math_sqrt@15808
      // math_atan2@16707
      // math_log@624
      this.tmpRotDelta.w = 0.5 * math_log(this.tmpRotDelta.w * this.tmpRotDelta.w + this.tmpRotDelta.x * this.tmpRotDelta.x + this.tmpRotDelta.y * this.tmpRotDelta.y + this.tmpRotDelta.z * this.tmpRotDelta.z);
      this.tmpRotDelta.x = this.tmpRotDelta.x * 0;
      this.tmpRotDelta.y = this.tmpRotDelta.y * 0;
      this.tmpRotDelta.z = this.tmpRotDelta.z * 0;
      this.tmpRotDelta.x = this.tmpRotDelta.x * p.rotSpeed * dt;
      this.tmpRotDelta.y = this.tmpRotDelta.y * p.rotSpeed * dt;
      this.tmpRotDelta.z = this.tmpRotDelta.z * p.rotSpeed * dt;
      this.tmpRotDelta.w = this.tmpRotDelta.w * p.rotSpeed * dt;
      // math_sqrt@15808
      // math_exp@16702
      // math_sin@16701
      // math_cos@16700
      this.tmpRotDelta.w = math_exp(this.tmpRotDelta.w) * math_cos(math_sqrt(this.tmpRotDelta.x * this.tmpRotDelta.x + this.tmpRotDelta.y * this.tmpRotDelta.y + this.tmpRotDelta.z * this.tmpRotDelta.z));
      this.tmpRotDelta.x = this.tmpRotDelta.x * 0;
      this.tmpRotDelta.y = this.tmpRotDelta.y * 0;
      this.tmpRotDelta.z = this.tmpRotDelta.z * 0;
      // multiply@4352
      p.qRot.multiply(p.qRot, this.tmpRotDelta);
      // normalize@4350
      p.qRot.normalize();
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.changed) {
      // rebuildParts@28717
      this.rebuildParts();
    }
    if (this.batch != null) {
    }
    if (this.objectOfFocus == null) {
      return;
    }
    if (false) {
      this.batch.flags = this.batch.flags || 2;
    } else {
      this.batch.flags = this.batch.flags && 2 ^ -1;
    }
    if (this.batch.flags && 2 != 0) {
      var _this.x = 0;
      var _this.y = 0;
      var _this.z = 0;
      _this.x = this.objectOfFocus.absPos._41;
      _this.y = this.objectOfFocus.absPos._42;
      _this.z = this.objectOfFocus.absPos._43;
      // getScene@3918
      var scene = this.getScene();
      var scenePos.x = scene.x;
      var scenePos.y = scene.y;
      var scenePos.z = scene.z;
      var halfMaxDist = this.maxDist / 2;
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 0;
      0++;
      // allocI32@53
      var count = allocI32(alloc_bytes(4), 1);
      // closure capture
      <construct0>().0 = scene;
      // closure capture
      <construct0>().1 = halfMaxDist;
      // closure capture
      <construct0>().2 = this;
      // closure capture
      <construct0>().3 = count;
      // closure capture
      <construct0>().4 = _this.x;
      // closure capture
      <construct0>().5 = _this.y;
      // closure capture
      <construct0>().6 = _this.z;
      // closure capture
      <construct0>().7 = scenePos.x;
      // closure capture
      <construct0>().8 = scenePos.y;
      // closure capture
      <construct0>().9 = scenePos.z;
      // closure : <none>@28806
      var emit = (p: other, _: other) -> {
        var px = reg1.x + p.4 - p.7 - reg1.x + 0 - p.1 / p.2.maxDist * p.2.maxDist;
        var py = reg1.y + p.5 - p.8 - reg1.y + 0 - p.1 / p.2.maxDist * p.2.maxDist;
        var pz = reg1.z + p.6 - p.9 - reg1.z + 0 - p.1 / p.2.maxDist * p.2.maxDist;
        p.2.tmpLocalPoint.x = px + p.0.x;
        p.2.tmpLocalPoint.y = py + p.0.y;
        p.2.tmpLocalPoint.z = pz + p.0.z;
        // math_sqrt@15808
        // hasPoint@4207
        if (!$Game._inst.s3d.camera.frustum.hasPoint(p.2.tmpLocalPoint)) {
          return;
        }
        if (p.2.batch.x != px) {
          if (true) {
            p.2.batch.flags = p.2.batch.flags || 1;
          } else {
            p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
          }
          if (true) {
            if (p.2.batch.flags && 131072 != 0) {
              p.2.batch.flags = p.2.batch.flags || 262144;
            }
          }
        }
        p.2.batch.x = px;
        if (p.2.batch.y != py) {
          if (true) {
            p.2.batch.flags = p.2.batch.flags || 1;
          } else {
            p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
          }
          if (true) {
            if (p.2.batch.flags && 131072 != 0) {
              p.2.batch.flags = p.2.batch.flags || 262144;
            }
          }
        }
        p.2.batch.y = py;
        if (p.2.batch.z != pz) {
          if (true) {
            p.2.batch.flags = p.2.batch.flags || 1;
          } else {
            p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
          }
          if (true) {
            if (p.2.batch.flags && 131072 != 0) {
              p.2.batch.flags = p.2.batch.flags || 262144;
            }
          }
        }
        p.2.batch.z = pz;
        p.2.batch.qRot.x = reg1.qRot.x;
        p.2.batch.qRot.y = reg1.qRot.y;
        p.2.batch.qRot.z = reg1.qRot.z;
        p.2.batch.qRot.w = reg1.qRot.w;
        if (p.2.batch.scaleX != reg1.scale) {
          if (true) {
            p.2.batch.flags = p.2.batch.flags || 1;
          } else {
            p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
          }
          if (true) {
            if (p.2.batch.flags && 131072 != 0) {
              p.2.batch.flags = p.2.batch.flags || 262144;
            }
          }
        }
        p.2.batch.scaleX = reg1.scale;
        if (p.2.batch.scaleY != reg1.scale) {
          if (true) {
            p.2.batch.flags = p.2.batch.flags || 1;
          } else {
            p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
          }
          if (true) {
            if (p.2.batch.flags && 131072 != 0) {
              p.2.batch.flags = p.2.batch.flags || 262144;
            }
          }
        }
        p.2.batch.scaleY = reg1.scale;
        if (p.2.batch.scaleZ != reg1.scale) {
          if (true) {
            p.2.batch.flags = p.2.batch.flags || 1;
          } else {
            p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
          }
          if (true) {
            if (p.2.batch.flags && 131072 != 0) {
              p.2.batch.flags = p.2.batch.flags || 262144;
            }
          }
        }
        p.2.batch.scaleZ = reg1.scale;
        if (true) {
          p.2.batch.flags = p.2.batch.flags || 1;
        } else {
          p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
        }
        if (true) {
          if (p.2.batch.flags && 131072 != 0) {
            p.2.batch.flags = p.2.batch.flags || 262144;
          }
        }
        p.2.alphaMult.alpha__ = p.2.alpha;
        // emitInstance@6329
        p.2.batch.emitInstance();
        if (p.3.length <= 0) {
          // __expand@332
          p.3.__expand(0);
        }
        p.3.bytes[0 << 2]++;
        p.3.bytes[0 << 2] = p.3.bytes[0 << 2];
      };
      this.maxCount--;
      this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 >> 4 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 >> 4 >> 8 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 >> 4 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 || this.maxCount || this.maxCount >> 1 || this.maxCount || this.maxCount >> 1 >> 2 >> 4 >> 8 >> 16++;
      while (this.maxCount > 0) {
        var i = 0;
        i++;
        var p = this.particles[i];
        emit(p);
      }
    }
  }
}

static function <none>(p: other, _: other) {
  var px = reg1.x + p.4 - p.7 - reg1.x + 0 - p.1 / p.2.maxDist * p.2.maxDist;
  var py = reg1.y + p.5 - p.8 - reg1.y + 0 - p.1 / p.2.maxDist * p.2.maxDist;
  var pz = reg1.z + p.6 - p.9 - reg1.z + 0 - p.1 / p.2.maxDist * p.2.maxDist;
  p.2.tmpLocalPoint.x = px + p.0.x;
  p.2.tmpLocalPoint.y = py + p.0.y;
  p.2.tmpLocalPoint.z = pz + p.0.z;
  // math_sqrt@15808
  // hasPoint@4207
  if (!$Game._inst.s3d.camera.frustum.hasPoint(p.2.tmpLocalPoint)) {
    return;
  }
  if (p.2.batch.x != px) {
    if (true) {
      p.2.batch.flags = p.2.batch.flags || 1;
    } else {
      p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
    }
    if (true) {
      if (p.2.batch.flags && 131072 != 0) {
        p.2.batch.flags = p.2.batch.flags || 262144;
      }
    }
  }
  p.2.batch.x = px;
  if (p.2.batch.y != py) {
    if (true) {
      p.2.batch.flags = p.2.batch.flags || 1;
    } else {
      p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
    }
    if (true) {
      if (p.2.batch.flags && 131072 != 0) {
        p.2.batch.flags = p.2.batch.flags || 262144;
      }
    }
  }
  p.2.batch.y = py;
  if (p.2.batch.z != pz) {
    if (true) {
      p.2.batch.flags = p.2.batch.flags || 1;
    } else {
      p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
    }
    if (true) {
      if (p.2.batch.flags && 131072 != 0) {
        p.2.batch.flags = p.2.batch.flags || 262144;
      }
    }
  }
  p.2.batch.z = pz;
  p.2.batch.qRot.x = reg1.qRot.x;
  p.2.batch.qRot.y = reg1.qRot.y;
  p.2.batch.qRot.z = reg1.qRot.z;
  p.2.batch.qRot.w = reg1.qRot.w;
  if (p.2.batch.scaleX != reg1.scale) {
    if (true) {
      p.2.batch.flags = p.2.batch.flags || 1;
    } else {
      p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
    }
    if (true) {
      if (p.2.batch.flags && 131072 != 0) {
        p.2.batch.flags = p.2.batch.flags || 262144;
      }
    }
  }
  p.2.batch.scaleX = reg1.scale;
  if (p.2.batch.scaleY != reg1.scale) {
    if (true) {
      p.2.batch.flags = p.2.batch.flags || 1;
    } else {
      p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
    }
    if (true) {
      if (p.2.batch.flags && 131072 != 0) {
        p.2.batch.flags = p.2.batch.flags || 262144;
      }
    }
  }
  p.2.batch.scaleY = reg1.scale;
  if (p.2.batch.scaleZ != reg1.scale) {
    if (true) {
      p.2.batch.flags = p.2.batch.flags || 1;
    } else {
      p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
    }
    if (true) {
      if (p.2.batch.flags && 131072 != 0) {
        p.2.batch.flags = p.2.batch.flags || 262144;
      }
    }
  }
  p.2.batch.scaleZ = reg1.scale;
  if (true) {
    p.2.batch.flags = p.2.batch.flags || 1;
  } else {
    p.2.batch.flags = p.2.batch.flags && 1 ^ -1;
  }
  if (true) {
    if (p.2.batch.flags && 131072 != 0) {
      p.2.batch.flags = p.2.batch.flags || 262144;
    }
  }
  p.2.alphaMult.alpha__ = p.2.alpha;
  // emitInstance@6329
  p.2.batch.emitInstance();
  if (p.3.length <= 0) {
    // __expand@332
    p.3.__expand(0);
  }
  p.3.bytes[0 << 2]++;
  p.3.bytes[0 << 2] = p.3.bytes[0 << 2];
}

