// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$DirShadowMap extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Light) {
    if (this.calcShadowBounds == null) {
      // closure : calcShadowBounds@25633
      this.calcShadowBounds = this.calcShadowBounds;
    }
    this.minDist = -1;
    this.maxDist = -1;
    this.autoZPlanes = false;
    this.autoShrink = true;
    this.mergePass = new h3d.pass.ScreenFx@972(new h3d.shader.MinMaxShader@22975(), null);
    // __constructor__@9337
    __constructor__(this, light);
    this.lightCamera = new h3d.Camera@693(null, null, null, null, null, null);
    this.dshader = new h3d.shader.DirShadow@17063();
    this.shader = new h3d.shader.DirShadow@17063();
  }
}

class h3d.pass.DirShadowMap extends h3d.pass.Shadows {
  var depth: h3d.mat.Texture;
  var dshader: h3d.shader.DirShadow;
  var mergePass: h3d.pass.ScreenFx;
  var boundingObject: h3d.scene.Object;
  var autoShrink: Bool;
  var autoZPlanes: Bool;
  var maxDist: Float;
  var minDist: Float;
  var g: h3d.scene.Graphics;
  var debug: Bool;

  dynamic function calcShadowBounds(_: h3d.Camera) {
    var bounds = camera.orthoBounds;
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = -1000000000;
    0++;
    // allocF64@57
    var zMax = allocF64(alloc_bytes(8), 1);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 1000000000;
    0++;
    // allocF64@57
    var zMin = allocF64(alloc_bytes(8), 1);
    if (this.autoShrink) {
      var mtmp = new h3d.MatrixImpl@649();
      var identity = I();
      var btmp = if (this.autoZPlanes) {
        new h3d.col.Bounds@672();
      } else {
        null;
      };
      var obj = if (this.boundingObject != null) {
        this.boundingObject;
      } else {
        this.ctx.scene;
      };
      // closure capture
      <construct0>().0 = camera;
      // closure capture
      <construct0>().1 = bounds;
      // closure capture
      <construct0>().2 = zMax;
      // closure capture
      <construct0>().3 = zMin;
      // closure capture
      <construct0>().4 = mtmp;
      // closure capture
      <construct0>().5 = identity;
      // closure capture
      <construct0>().6 = btmp;
      // closure capture
      <construct0>().7 = this;
      // closure : <none>@30175
      obj.y((m: other, _: h3d.scene.Mesh) -> {
        if (reg1.primitive != null) {
        }
        if (!reg1.material.castShadows) {
          return;
        }
        var b = reg1.primitive.<field3>();
        // isOfType@387
        var absPos = if (isOfType(reg1.primitive, h3d.prim.$Instanced)) {
          m.5;
        } else {
          // getAbsPos@3919
          reg1.getAbsPos();
        };
        if (m.7.autoZPlanes) {
          // load@4260
          m.6.load(b);
          // transform@4245
          m.6.transform(absPos);
          if (m.2.length <= 0) {
          }
          if (m.2.length <= 0) {
            // __expand@196
            m.2.__expand(0);
          }
          m.2.bytes[0 << 3] = m.6.zMax;
          if (m.3.length <= 0) {
          }
          if (m.3.length <= 0) {
            // __expand@196
            m.3.__expand(0);
          }
          m.3.bytes[0 << 3] = m.6.zMin;
        }
        // multiply3x4@4168
        m.4.multiply3x4(absPos, m.0.mcam);
        var p.x = b.xMin;
        var p.y = b.yMin;
        var p.z = b.zMin;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMin;
        p.y = b.yMin;
        p.z = b.zMax;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMin;
        p.y = b.yMax;
        p.z = b.zMin;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMin;
        p.y = b.yMax;
        p.z = b.zMax;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMax;
        p.y = b.yMin;
        p.z = b.zMin;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMax;
        p.y = b.yMin;
        p.z = b.zMax;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMax;
        p.y = b.yMax;
        p.z = b.zMin;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
        p.x = b.xMax;
        p.y = b.yMax;
        p.z = b.zMax;
        p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
        p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
        p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
        m.1.xMin = p.x;
        m.1.xMax = p.x;
        m.1.yMin = p.y;
        m.1.yMax = p.y;
        m.1.zMin = p.z;
        m.1.zMax = p.z;
      });
    } else {
      if (this.mode == [unknown enum variant]) {
        bounds.xMin = -100000000000000000000;
        bounds.xMax = 100000000000000000000;
        bounds.yMin = -100000000000000000000;
        bounds.yMax = 100000000000000000000;
        bounds.zMin = -100000000000000000000;
        bounds.zMax = 100000000000000000000;
      }
    }
    var minDist = if (this.mode == [unknown enum variant]) {
      var cameraBounds = new h3d.col.Bounds@672();
      this.ctx.camera.zNear;
    } else {
      this.minDist;
    };
    var maxDist = this.ctx.camera.zFar;
    maxDist = this.maxDist;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(-1, -1, this.ctx.camera.distanceToDepth(minDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(-1, -1, this.ctx.camera.distanceToDepth(minDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(-1, -1, this.ctx.camera.distanceToDepth(minDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMax.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(-1, 1, this.ctx.camera.distanceToDepth(minDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(-1, 1, this.ctx.camera.distanceToDepth(minDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(-1, 1, this.ctx.camera.distanceToDepth(minDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMax.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(1, -1, this.ctx.camera.distanceToDepth(minDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(1, -1, this.ctx.camera.distanceToDepth(minDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(1, -1, this.ctx.camera.distanceToDepth(minDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMax.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(1, 1, this.ctx.camera.distanceToDepth(minDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(1, 1, this.ctx.camera.distanceToDepth(minDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(1, 1, this.ctx.camera.distanceToDepth(minDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMax.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(-1, -1, this.ctx.camera.distanceToDepth(maxDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(-1, -1, this.ctx.camera.distanceToDepth(maxDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(-1, -1, this.ctx.camera.distanceToDepth(maxDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMin.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(-1, 1, this.ctx.camera.distanceToDepth(maxDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(-1, 1, this.ctx.camera.distanceToDepth(maxDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(-1, 1, this.ctx.camera.distanceToDepth(maxDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMin.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(1, -1, this.ctx.camera.distanceToDepth(maxDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(1, -1, this.ctx.camera.distanceToDepth(maxDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(1, -1, this.ctx.camera.distanceToDepth(maxDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMin.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    // distanceToDepth@4136
    // unproject@4121
    if (this.autoShrink) {
      if (this.autoZPlanes) {
        new h3d.col.Ray@1406().px = this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().py = this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().pz = this.ctx.camera.pos.z;
        new h3d.col.Ray@1406().lx = this.ctx.camera.unproject(1, 1, this.ctx.camera.distanceToDepth(maxDist)).x - this.ctx.camera.pos.x;
        new h3d.col.Ray@1406().ly = this.ctx.camera.unproject(1, 1, this.ctx.camera.distanceToDepth(maxDist)).y - this.ctx.camera.pos.y;
        new h3d.col.Ray@1406().lz = this.ctx.camera.unproject(1, 1, this.ctx.camera.distanceToDepth(maxDist)).z - this.ctx.camera.pos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        if (zMin.length <= 0) {
        }
      }
    }
    cameraBounds.xMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.xMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._11 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._21 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._31 + camera.mcam._41;
    cameraBounds.yMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.yMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._12 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._22 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._32 + camera.mcam._42;
    cameraBounds.zMin = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    cameraBounds.zMax = new h3d.col.Ray@1406().px + reg40 / reg40 * new h3d.col.Ray@1406().lx * camera.mcam._13 + new h3d.col.Ray@1406().py + reg40 / reg40 * new h3d.col.Ray@1406().ly * camera.mcam._23 + new h3d.col.Ray@1406().pz + reg40 / reg40 * new h3d.col.Ray@1406().lz * camera.mcam._33 + camera.mcam._43;
    if (this.autoShrink) {
      cameraBounds.zMin = bounds.zMin;
      // intersection@4256
      bounds.intersection(bounds, cameraBounds);
      if (this.autoZPlanes) {
      } else {
        // math_sqrt@15808
      }
      var v.x = camera.target.x - camera.pos.x * 1 / math_sqrt(0);
      var v.y = camera.target.y - camera.pos.y * 1 / math_sqrt(0);
      var v.z = camera.target.z - camera.pos.z * 1 / math_sqrt(0);
      var dMin = 1000000000;
      var px = bounds.xMin;
      var py = bounds.yMin;
      // getInverseView@4115
      var r0.x = px * camera.getInverseView()._11 + py * camera.getInverseView()._21 + bounds.zMin * camera.getInverseView()._31 + camera.getInverseView()._41;
      var r0.y = px * camera.getInverseView()._12 + py * camera.getInverseView()._22 + bounds.zMin * camera.getInverseView()._32 + camera.getInverseView()._42;
      var r0.z = px * camera.getInverseView()._13 + py * camera.getInverseView()._23 + bounds.zMin * camera.getInverseView()._33 + camera.getInverseView()._43;
      var r = new h3d.col.Ray@1406();
      r.px = r0.x;
      r.py = r0.y;
      r.pz = r0.z;
      r.lx = v.x;
      r.ly = v.y;
      r.lz = v.z;
      // normalize@7425
      r.normalize();
      if (zMax.length <= 0) {
      }
    }
    var d = 0;
    d = -1;
    d = reg52 / reg52;
    dMin = d;
    px = bounds.xMin;
    py = bounds.yMax;
    // getInverseView@4115
    r0.x = px * camera.getInverseView()._11 + py * camera.getInverseView()._21 + bounds.zMin * camera.getInverseView()._31 + camera.getInverseView()._41;
    r0.y = px * camera.getInverseView()._12 + py * camera.getInverseView()._22 + bounds.zMin * camera.getInverseView()._32 + camera.getInverseView()._42;
    r0.z = px * camera.getInverseView()._13 + py * camera.getInverseView()._23 + bounds.zMin * camera.getInverseView()._33 + camera.getInverseView()._43;
    r = new h3d.col.Ray@1406();
    r.px = r0.x;
    r.py = r0.y;
    r.pz = r0.z;
    r.lx = v.x;
    r.ly = v.y;
    r.lz = v.z;
    // normalize@7425
    r.normalize();
    if (zMax.length <= 0) {
    }
    d = 0;
    d = -1;
    d = reg52 / reg52;
    dMin = d;
    px = bounds.xMax;
    py = bounds.yMin;
    // getInverseView@4115
    r0.x = px * camera.getInverseView()._11 + py * camera.getInverseView()._21 + bounds.zMin * camera.getInverseView()._31 + camera.getInverseView()._41;
    r0.y = px * camera.getInverseView()._12 + py * camera.getInverseView()._22 + bounds.zMin * camera.getInverseView()._32 + camera.getInverseView()._42;
    r0.z = px * camera.getInverseView()._13 + py * camera.getInverseView()._23 + bounds.zMin * camera.getInverseView()._33 + camera.getInverseView()._43;
    r = new h3d.col.Ray@1406();
    r.px = r0.x;
    r.py = r0.y;
    r.pz = r0.z;
    r.lx = v.x;
    r.ly = v.y;
    r.lz = v.z;
    // normalize@7425
    r.normalize();
    if (zMax.length <= 0) {
    }
    d = 0;
    d = -1;
    d = reg52 / reg52;
    dMin = d;
    px = bounds.xMax;
    py = bounds.yMax;
    // getInverseView@4115
    r0.x = px * camera.getInverseView()._11 + py * camera.getInverseView()._21 + bounds.zMin * camera.getInverseView()._31 + camera.getInverseView()._41;
    r0.y = px * camera.getInverseView()._12 + py * camera.getInverseView()._22 + bounds.zMin * camera.getInverseView()._32 + camera.getInverseView()._42;
    r0.z = px * camera.getInverseView()._13 + py * camera.getInverseView()._23 + bounds.zMin * camera.getInverseView()._33 + camera.getInverseView()._43;
    r = new h3d.col.Ray@1406();
    r.px = r0.x;
    r.py = r0.y;
    r.pz = r0.z;
    r.lx = v.x;
    r.ly = v.y;
    r.lz = v.z;
    // normalize@7425
    r.normalize();
    if (zMax.length <= 0) {
    }
    d = 0;
    d = -1;
    d = reg52 / reg52;
    dMin = d;
    bounds.zMin = bounds.zMin + dMin;
    // load@4260
    bounds.load(cameraBounds);
    // scaleCenter@4262
    bounds.scaleCenter(1.01);
  }

  static function __constructor__(light: h3d.pass.DirShadowMap, _: h3d.scene.Light) {
    if (this.calcShadowBounds == null) {
      // closure : calcShadowBounds@25633
      this.calcShadowBounds = this.calcShadowBounds;
    }
    this.minDist = -1;
    this.maxDist = -1;
    this.autoZPlanes = false;
    this.autoShrink = true;
    this.mergePass = new h3d.pass.ScreenFx@972(new h3d.shader.MinMaxShader@22975(), null);
    // __constructor__@9337
    __constructor__(this, light);
    this.lightCamera = new h3d.Camera@693(null, null, null, null, null, null);
    this.dshader = new h3d.shader.DirShadow@17063();
    this.shader = new h3d.shader.DirShadow@17063();
  }

  function set_mode(_: other): other {
    this.dshader.constModified = true;
    if (m != [unknown enum variant]) {
    }
    this.dshader.enable__ = false;
    this.mode = m;
    return m;
  }

  function set_enabled(_: Bool): Bool {
    this.dshader.constModified = true;
    if (b) {
    }
    if (this.mode != [unknown enum variant]) {
    }
    this.dshader.enable__ = false;
    this.enabled = b;
    return b;
  }

  function dispose() {
    // dispose@9314
    this.dispose();
    if (this.depth != null) {
      // dispose@2617
      this.depth.dispose();
    }
  }

  function getShadowTex(): h3d.mat.Texture {
    return this.dshader.shadowMap__;
  }

  function syncShader(_: h3d.mat.Texture) {
    this.dshader.constModified = true;
    this.dshader.shadowMap__ = texture;
    this.dshader.constModified = true;
    if (this.format == h3d.mat.$Texture.nativeFormat) {
    }
    this.dshader.shadowMapChannel__ = [unknown enum variant];
    this.dshader.shadowBias__ = this.bias;
    this.dshader.shadowPower__ = this.power;
    this.dshader.shadowProj__ = this.getShadowProj();
    this.dshader.constModified = true;
    if (this.samplingKind == [unknown enum variant]) {
    }
    this.dshader.USE_ESM__ = false;
    this.dshader.shadowPower__ = this.power;
    this.dshader.constModified = true;
    if (this.samplingKind == [unknown enum variant]) {
    }
    this.dshader.USE_PCF__ = false;
    this.dshader.shadowRes__.x = texture.width;
    this.dshader.shadowRes__.y = texture.height;
    this.dshader.shadowRes__.z = 0;
    this.dshader.pcfScale__ = this.pcfScale;
    // set_pcfQuality@25644
  }

  function saveStaticData(): haxe.io.Bytes {
    if (this.mode != [unknown enum variant]) {
      if (this.mode != [unknown enum variant]) {
        return null;
      }
    }
    if (this.staticTexture == null) {
      // thrown@23
      throw thrown("Data not computed")
    }
    // capturePixels@2621
    // run@19256
    var bytes = run(this.staticTexture.capturePixels(null, null, null).bytes, 9);
    var buffer = new haxe.io.BytesBuffer@814();
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.staticTexture.width;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.pos.x;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.pos.y;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.pos.z;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.target.x;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.target.y;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.target.z;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.orthoBounds.xMin;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.orthoBounds.yMin;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.orthoBounds.zMin;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.orthoBounds.xMax;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.orthoBounds.yMax;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = this.lightCamera.orthoBounds.zMax;
    buffer.pos = buffer.pos + 4;
    if (buffer.pos + 4 > buffer.size) {
      // __expand@5199
      buffer.__expand(0);
    }
    buffer.b[buffer.pos] = bytes.length;
    buffer.pos = buffer.pos + 4;
    // __add@5200
    buffer.__add(bytes.b, 0, bytes.length);
    // getBytes@5201
    return buffer.getBytes();
  }

  function loadStaticData(_: haxe.io.Bytes): Bool {
    if (this.mode != [unknown enum variant]) {
    }
    if (this.mode == [unknown enum variant]) {
    }
    if (bytes == null) {
      return false;
    }
    var buffer = new haxe.io.BytesInput@10629(bytes, null, null);
    // readInt32@14348
    var size = buffer.readInt32();
    if (size != this.size) {
      return false;
    }
    // readFloat@14343
    this.lightCamera.pos.x = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.pos.y = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.pos.z = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.target.x = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.target.y = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.target.z = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.orthoBounds.xMin = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.orthoBounds.yMin = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.orthoBounds.zMin = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.orthoBounds.xMax = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.orthoBounds.yMax = buffer.readFloat();
    // readFloat@14343
    this.lightCamera.orthoBounds.zMax = buffer.readFloat();
    // update@4123
    this.lightCamera.update();
    // readInt32@14348
    var len = buffer.readInt32();
    var pixels = new hxd.Pixels@378(size, size, [missing expr], this.format, null);
    if (this.staticTexture != null) {
    }
    [missing expr][0] = [unknown enum variant];
    this.staticTexture = new h3d.mat.Texture@340(size, size, [missing expr], this.format);
    return true;
  }

  function processShadowMap(tex: h3d.pass.PassList, sort: h3d.mat.Texture, _: Function): h3d.mat.Texture {
    // get@2580
    var prevViewProj = this.ctx.globals.map.get(this.ctx.cameraViewProj_id);
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraViewProj_id, this.getShadowProj());
    // isDepth@2619
    if (tex.isDepth()) {
      // pushDepth@2555
      this.ctx.engine.pushDepth(tex);
      // clear@2560
      this.ctx.engine.clear(null, 1, null);
    } else {
      // pushTarget@2552
      pushTarget(this.ctx.engine, tex, null, null, null);
      // clear@2560
      this.ctx.engine.clear(16777215, 1, null);
    }
    // draw@4336
    this.draw(passes, sort);
    if (!this.ctx.computingStatic) {
    }
    var computingStatic = if (!this.updateStatic) {
      false;
    } else {
      true;
    };
    if (this.mode == [unknown enum variant]) {
    }
    var doBlur = if (!computingStatic) {
      true;
    } else {
      false;
    };
    // popTarget@2556
    this.ctx.engine.popTarget();
    if (this.mode == [unknown enum variant]) {
      if (!computingStatic) {
      }
    }
    if (this.staticTexture != null) {
      if (this.staticTexture.t == null) {
        // isDepth@2619
        if (!this.staticTexture.isDepth()) {
        }
      }
      if (this.staticTexture.realloc == null) {
      }
    }
    if (false) {
      if (this.staticTexture.width != tex.width) {
        // thrown@23
        throw thrown("Static shadow map doesnt match dynamic shadow map")
      }
      // allocTarget@3741
      var merge = allocTarget(this.ctx.textures, "mergedDirShadowMap", this.size, this.size, false, this.format, null);
      this.mergePass.shader.texA__ = tex;
      this.mergePass.shader.texB__ = this.staticTexture;
      // pushTarget@2552
      pushTarget(this.ctx.engine, merge, null, null, null);
      // render@6564
      this.mergePass.render();
      // popTarget@2556
      this.ctx.engine.popTarget();
      tex = merge;
    }
    if (doBlur) {
      // isDepth@2619
      if (tex.isDepth()) {
        // allocTarget@3741
        var tmp = allocTarget(this.ctx.textures, "dirShadowMapFloat", this.size, this.size, false, this.format, null);
        // run@18504
        run(tex, tmp, null, null, null, null, null);
        tex = tmp;
      }
      // apply@9335
      this.blur.apply(this.ctx, tex, null);
    }
    // set@2579
    this.ctx.globals.map.set(this.ctx.cameraViewProj_id, prevViewProj);
    return tex;
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    if (!this.enabled) {
      return;
    }
    // filterPasses@9326
    if (!this.filterPasses(passes)) {
      return;
    }
    if (!this.ctx.computingStatic) {
    }
    var computingStatic = if (!this.updateStatic) {
      false;
    } else {
      true;
    };
    if (this.mode == [unknown enum variant]) {
    }
    if (computingStatic) {
      var ct = this.ctx.camera.target;
      var slight = if (this.light == null) {
        this.ctx.lightSystem.shadowLight;
      } else {
        this.light;
      };
      var ldir = if (slight == null) {
        null;
      } else {
        slight.next(null);
      };
      if (ldir == null) {
        this.lightCamera.target.x = 0;
        this.lightCamera.target.y = 0;
        this.lightCamera.target.z = -1;
      } else {
        this.lightCamera.target.x = ldir.x;
        this.lightCamera.target.y = ldir.y;
        this.lightCamera.target.z = ldir.z;
        // math_sqrt@15808
        this.lightCamera.target.x = this.lightCamera.target.x * 1 / math_sqrt(0);
        this.lightCamera.target.y = this.lightCamera.target.y * 1 / math_sqrt(0);
        this.lightCamera.target.z = this.lightCamera.target.z * 1 / math_sqrt(0);
      }
      this.lightCamera.target.x = this.lightCamera.target.x + ct.x;
      this.lightCamera.target.y = this.lightCamera.target.y + ct.y;
      this.lightCamera.target.z = this.lightCamera.target.z + ct.z;
      this.lightCamera.pos.x = ct.x;
      this.lightCamera.pos.y = ct.y;
      this.lightCamera.pos.z = ct.z;
      // update@4123
      this.lightCamera.update();
      this.lightCamera.orthoBounds.xMin = 100000000000000000000;
      this.lightCamera.orthoBounds.xMax = -100000000000000000000;
      this.lightCamera.orthoBounds.yMin = 100000000000000000000;
      this.lightCamera.orthoBounds.yMax = -100000000000000000000;
      this.lightCamera.orthoBounds.zMin = 100000000000000000000;
      this.lightCamera.orthoBounds.zMax = -100000000000000000000;
      if (passes.current != null) {
        this.calcShadowBounds(this.lightCamera);
      }
      // update@4123
      this.lightCamera.update();
    }
    // closure : <none>@30176
    while (passes.current != null) {
      if (passes.current.obj.cullingCollider == null) {
      }
      if (passes.current.obj.cullingCollider != null) {
      }
      if (this.<none>(reg22)) {
        if (null == null) {
        }
        passes.current.next = reg19;
      }
      if (passes.discarded == null) {
      }
      reg23.next = reg24;
    }
    if (reg19 != null) {
      reg19.next = null;
    }
    if (reg24 != null) {
      reg24.next = null;
    }
    passes.current = reg23;
    passes.discarded = reg25;
    passes.lastDisc = reg24;
    // allocTarget@3741
    this.depth = allocTarget(this.ctx.textures, "dirShadowMap", this.size, this.size, false, [unknown enum variant], null);
    var texture = this.depth;
    // set_filter@2623
    // processShadowMap@25637
    texture = this.processShadowMap(passes, texture, sort);
    // syncShader@25634
    this.syncShader(texture);
    this.updateStatic = false;
  }

  function computeStatic(_: h3d.pass.PassList) {
    if (this.mode != [unknown enum variant]) {
      if (this.mode != [unknown enum variant]) {
        return;
      }
    }
    this.draw(passes, null);
    var texture = this.dshader.shadowMap__;
    var old = this.staticTexture;
    this.staticTexture = texture.mem();
    this.staticTexture.name = "StaticDirShadowMap";
    // preventAutoDispose@2605
    this.staticTexture.preventAutoDispose();
    this.dshader.constModified = true;
    this.dshader.shadowMap__ = this.staticTexture;
    if (old != null) {
      // dispose@2617
      old.dispose();
    }
  }

  function drawDebug() {
    if (this.g == null) {
      this.g = new h3d.scene.Graphics@2284(this.ctx.scene);
      this.g.name = "frustumDebug";
      // setPassName@3465
      this.g.material.passes.setPassName("overlay");
      this.g.flags = this.g.flags || 512;
    }
    if (!this.debug) {
      return;
    }
    // clear@4446
    this.g.clear();
    // getInverseViewProj@4113
    // drawBounds@25641
    this.drawBounds(this.lightCamera.getInverseViewProj(), 16777215);
  }

  function drawBounds(color: h3d.MatrixImpl, _: Int) {
    new h3d.VectorImpl@664(-1, 1, 0).x = new h3d.VectorImpl@664(-1, 1, 0).x * invViewModel._11 + new h3d.VectorImpl@664(-1, 1, 0).y * invViewModel._21 + new h3d.VectorImpl@664(-1, 1, 0).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(-1, 1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(-1, 1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(-1, 1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, 1, 0).y = new h3d.VectorImpl@664(-1, 1, 0).x * invViewModel._12 + new h3d.VectorImpl@664(-1, 1, 0).y * invViewModel._22 + new h3d.VectorImpl@664(-1, 1, 0).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(-1, 1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(-1, 1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(-1, 1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, 1, 0).z = new h3d.VectorImpl@664(-1, 1, 0).x * invViewModel._13 + new h3d.VectorImpl@664(-1, 1, 0).y * invViewModel._23 + new h3d.VectorImpl@664(-1, 1, 0).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(-1, 1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(-1, 1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(-1, 1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, 1, 0).x = new h3d.VectorImpl@664(1, 1, 0).x * invViewModel._11 + new h3d.VectorImpl@664(1, 1, 0).y * invViewModel._21 + new h3d.VectorImpl@664(1, 1, 0).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(1, 1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(1, 1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(1, 1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, 1, 0).y = new h3d.VectorImpl@664(1, 1, 0).x * invViewModel._12 + new h3d.VectorImpl@664(1, 1, 0).y * invViewModel._22 + new h3d.VectorImpl@664(1, 1, 0).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(1, 1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(1, 1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(1, 1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, 1, 0).z = new h3d.VectorImpl@664(1, 1, 0).x * invViewModel._13 + new h3d.VectorImpl@664(1, 1, 0).y * invViewModel._23 + new h3d.VectorImpl@664(1, 1, 0).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(1, 1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(1, 1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(1, 1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, -1, 0).x = new h3d.VectorImpl@664(1, -1, 0).x * invViewModel._11 + new h3d.VectorImpl@664(1, -1, 0).y * invViewModel._21 + new h3d.VectorImpl@664(1, -1, 0).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(1, -1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(1, -1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(1, -1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, -1, 0).y = new h3d.VectorImpl@664(1, -1, 0).x * invViewModel._12 + new h3d.VectorImpl@664(1, -1, 0).y * invViewModel._22 + new h3d.VectorImpl@664(1, -1, 0).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(1, -1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(1, -1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(1, -1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, -1, 0).z = new h3d.VectorImpl@664(1, -1, 0).x * invViewModel._13 + new h3d.VectorImpl@664(1, -1, 0).y * invViewModel._23 + new h3d.VectorImpl@664(1, -1, 0).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(1, -1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(1, -1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(1, -1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, -1, 0).x = new h3d.VectorImpl@664(-1, -1, 0).x * invViewModel._11 + new h3d.VectorImpl@664(-1, -1, 0).y * invViewModel._21 + new h3d.VectorImpl@664(-1, -1, 0).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(-1, -1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(-1, -1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(-1, -1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, -1, 0).y = new h3d.VectorImpl@664(-1, -1, 0).x * invViewModel._12 + new h3d.VectorImpl@664(-1, -1, 0).y * invViewModel._22 + new h3d.VectorImpl@664(-1, -1, 0).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(-1, -1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(-1, -1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(-1, -1, 0).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, -1, 0).z = new h3d.VectorImpl@664(-1, -1, 0).x * invViewModel._13 + new h3d.VectorImpl@664(-1, -1, 0).y * invViewModel._23 + new h3d.VectorImpl@664(-1, -1, 0).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(-1, -1, 0).x * invViewModel._14 + new h3d.VectorImpl@664(-1, -1, 0).y * invViewModel._24 + new h3d.VectorImpl@664(-1, -1, 0).z * invViewModel._34 + invViewModel._44;
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = new h3d.VectorImpl@664(-1, 1, 0);
    alloc_array([missing expr], 4)[1] = new h3d.VectorImpl@664(1, 1, 0);
    alloc_array([missing expr], 4)[2] = new h3d.VectorImpl@664(1, -1, 0);
    alloc_array([missing expr], 4)[3] = new h3d.VectorImpl@664(-1, -1, 0);
    // <none>@334
    var nearPlaneCorner = <none>(alloc_array([missing expr], 4));
    new h3d.VectorImpl@664(-1, 1, 1).x = new h3d.VectorImpl@664(-1, 1, 1).x * invViewModel._11 + new h3d.VectorImpl@664(-1, 1, 1).y * invViewModel._21 + new h3d.VectorImpl@664(-1, 1, 1).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(-1, 1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(-1, 1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(-1, 1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, 1, 1).y = new h3d.VectorImpl@664(-1, 1, 1).x * invViewModel._12 + new h3d.VectorImpl@664(-1, 1, 1).y * invViewModel._22 + new h3d.VectorImpl@664(-1, 1, 1).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(-1, 1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(-1, 1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(-1, 1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, 1, 1).z = new h3d.VectorImpl@664(-1, 1, 1).x * invViewModel._13 + new h3d.VectorImpl@664(-1, 1, 1).y * invViewModel._23 + new h3d.VectorImpl@664(-1, 1, 1).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(-1, 1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(-1, 1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(-1, 1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, 1, 1).x = new h3d.VectorImpl@664(1, 1, 1).x * invViewModel._11 + new h3d.VectorImpl@664(1, 1, 1).y * invViewModel._21 + new h3d.VectorImpl@664(1, 1, 1).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(1, 1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(1, 1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(1, 1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, 1, 1).y = new h3d.VectorImpl@664(1, 1, 1).x * invViewModel._12 + new h3d.VectorImpl@664(1, 1, 1).y * invViewModel._22 + new h3d.VectorImpl@664(1, 1, 1).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(1, 1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(1, 1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(1, 1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, 1, 1).z = new h3d.VectorImpl@664(1, 1, 1).x * invViewModel._13 + new h3d.VectorImpl@664(1, 1, 1).y * invViewModel._23 + new h3d.VectorImpl@664(1, 1, 1).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(1, 1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(1, 1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(1, 1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, -1, 1).x = new h3d.VectorImpl@664(1, -1, 1).x * invViewModel._11 + new h3d.VectorImpl@664(1, -1, 1).y * invViewModel._21 + new h3d.VectorImpl@664(1, -1, 1).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(1, -1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(1, -1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(1, -1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, -1, 1).y = new h3d.VectorImpl@664(1, -1, 1).x * invViewModel._12 + new h3d.VectorImpl@664(1, -1, 1).y * invViewModel._22 + new h3d.VectorImpl@664(1, -1, 1).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(1, -1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(1, -1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(1, -1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(1, -1, 1).z = new h3d.VectorImpl@664(1, -1, 1).x * invViewModel._13 + new h3d.VectorImpl@664(1, -1, 1).y * invViewModel._23 + new h3d.VectorImpl@664(1, -1, 1).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(1, -1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(1, -1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(1, -1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, -1, 1).x = new h3d.VectorImpl@664(-1, -1, 1).x * invViewModel._11 + new h3d.VectorImpl@664(-1, -1, 1).y * invViewModel._21 + new h3d.VectorImpl@664(-1, -1, 1).z * invViewModel._31 + invViewModel._41 * 1 / new h3d.VectorImpl@664(-1, -1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(-1, -1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(-1, -1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, -1, 1).y = new h3d.VectorImpl@664(-1, -1, 1).x * invViewModel._12 + new h3d.VectorImpl@664(-1, -1, 1).y * invViewModel._22 + new h3d.VectorImpl@664(-1, -1, 1).z * invViewModel._32 + invViewModel._42 * 1 / new h3d.VectorImpl@664(-1, -1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(-1, -1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(-1, -1, 1).z * invViewModel._34 + invViewModel._44;
    new h3d.VectorImpl@664(-1, -1, 1).z = new h3d.VectorImpl@664(-1, -1, 1).x * invViewModel._13 + new h3d.VectorImpl@664(-1, -1, 1).y * invViewModel._23 + new h3d.VectorImpl@664(-1, -1, 1).z * invViewModel._33 + invViewModel._43 * 1 / new h3d.VectorImpl@664(-1, -1, 1).x * invViewModel._14 + new h3d.VectorImpl@664(-1, -1, 1).y * invViewModel._24 + new h3d.VectorImpl@664(-1, -1, 1).z * invViewModel._34 + invViewModel._44;
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = new h3d.VectorImpl@664(-1, 1, 1);
    alloc_array([missing expr], 4)[1] = new h3d.VectorImpl@664(1, 1, 1);
    alloc_array([missing expr], 4)[2] = new h3d.VectorImpl@664(1, -1, 1);
    alloc_array([missing expr], 4)[3] = new h3d.VectorImpl@664(-1, -1, 1);
    // <none>@334
    var farPlaneCorner = <none>(alloc_array([missing expr], 4));
    // lineStyle@4447
    this.g.lineStyle(1, color, null);
    var last = if (nearPlaneCorner.length <= nearPlaneCorner.length - 1) {
      null;
    } else {
      nearPlaneCorner.array[nearPlaneCorner.length - 1];
    };
    // moveTo@4451
    reg3.g.moveTo(last.x - reg3.ctx.scene.x, last.y - reg3.ctx.scene.y, last.z - reg3.ctx.scene.z);
    while (nearPlaneCorner.length > 0) {
      if (nearPlaneCorner.length <= 0) {
        var fc = null;
      }
      fc = nearPlaneCorner.array[0];
      0++;
      // lineTo@4453
      this.g.lineTo(fc.x - this.ctx.scene.x, fc.y - this.ctx.scene.y, fc.z - this.ctx.scene.z);
    }
    last = if (farPlaneCorner.length <= farPlaneCorner.length - 1) {
      null;
    } else {
      farPlaneCorner.array[farPlaneCorner.length - 1];
    };
    // moveTo@4451
    this.g.moveTo(last.x - this.ctx.scene.x, last.y - this.ctx.scene.y, last.z - this.ctx.scene.z);
    while (farPlaneCorner.length > 0) {
      if (farPlaneCorner.length <= 0) {
        fc = null;
      }
      fc = farPlaneCorner.array[0];
      0++;
      // lineTo@4453
      this.g.lineTo(fc.x - this.ctx.scene.x, fc.y - this.ctx.scene.y, fc.z - this.ctx.scene.z);
    }
    var np = if (nearPlaneCorner.length <= 0) {
      null;
    } else {
      nearPlaneCorner.array[0];
    };
    var fp = if (farPlaneCorner.length <= 0) {
      null;
    } else {
      farPlaneCorner.array[0];
    };
    // moveTo@4451
    this.g.moveTo(np.x - this.ctx.scene.x, np.y - this.ctx.scene.y, np.z - this.ctx.scene.z);
    // lineTo@4453
    this.g.lineTo(fp.x - this.ctx.scene.x, fp.y - this.ctx.scene.y, fp.z - this.ctx.scene.z);
    np = if (nearPlaneCorner.length <= 1) {
      null;
    } else {
      nearPlaneCorner.array[1];
    };
    fp = if (farPlaneCorner.length <= 1) {
      null;
    } else {
      farPlaneCorner.array[1];
    };
    // moveTo@4451
    this.g.moveTo(np.x - this.ctx.scene.x, np.y - this.ctx.scene.y, np.z - this.ctx.scene.z);
    // lineTo@4453
    this.g.lineTo(fp.x - this.ctx.scene.x, fp.y - this.ctx.scene.y, fp.z - this.ctx.scene.z);
    np = if (nearPlaneCorner.length <= 2) {
      null;
    } else {
      nearPlaneCorner.array[2];
    };
    fp = if (farPlaneCorner.length <= 2) {
      null;
    } else {
      farPlaneCorner.array[2];
    };
    // moveTo@4451
    this.g.moveTo(np.x - this.ctx.scene.x, np.y - this.ctx.scene.y, np.z - this.ctx.scene.z);
    // lineTo@4453
    this.g.lineTo(fp.x - this.ctx.scene.x, fp.y - this.ctx.scene.y, fp.z - this.ctx.scene.z);
    np = if (nearPlaneCorner.length <= 3) {
      null;
    } else {
      nearPlaneCorner.array[3];
    };
    fp = if (farPlaneCorner.length <= 3) {
      null;
    } else {
      farPlaneCorner.array[3];
    };
    // moveTo@4451
    this.g.moveTo(np.x - this.ctx.scene.x, np.y - this.ctx.scene.y, np.z - this.ctx.scene.z);
    // lineTo@4453
    this.g.lineTo(fp.x - this.ctx.scene.x, fp.y - this.ctx.scene.y, fp.z - this.ctx.scene.z);
  }
}

static function <none>(m: other, _: h3d.scene.Mesh) {
  if (reg1.primitive != null) {
  }
  if (!reg1.material.castShadows) {
    return;
  }
  var b = reg1.primitive.<field3>();
  // isOfType@387
  var absPos = if (isOfType(reg1.primitive, h3d.prim.$Instanced)) {
    m.5;
  } else {
    // getAbsPos@3919
    reg1.getAbsPos();
  };
  if (m.7.autoZPlanes) {
    // load@4260
    m.6.load(b);
    // transform@4245
    m.6.transform(absPos);
    if (m.2.length <= 0) {
    }
    if (m.2.length <= 0) {
      // __expand@196
      m.2.__expand(0);
    }
    m.2.bytes[0 << 3] = m.6.zMax;
    if (m.3.length <= 0) {
    }
    if (m.3.length <= 0) {
      // __expand@196
      m.3.__expand(0);
    }
    m.3.bytes[0 << 3] = m.6.zMin;
  }
  // multiply3x4@4168
  m.4.multiply3x4(absPos, m.0.mcam);
  var p.x = b.xMin;
  var p.y = b.yMin;
  var p.z = b.zMin;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMin;
  p.y = b.yMin;
  p.z = b.zMax;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMin;
  p.y = b.yMax;
  p.z = b.zMin;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMin;
  p.y = b.yMax;
  p.z = b.zMax;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMax;
  p.y = b.yMin;
  p.z = b.zMin;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMax;
  p.y = b.yMin;
  p.z = b.zMax;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMax;
  p.y = b.yMax;
  p.z = b.zMin;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
  p.x = b.xMax;
  p.y = b.yMax;
  p.z = b.zMax;
  p.x = p.x * m.4._11 + p.y * m.4._21 + p.z * m.4._31 + m.4._41;
  p.z = p.x * m.4._13 + p.y * m.4._23 + p.z * m.4._33 + m.4._43;
  p.y = p.x * m.4._12 + p.y * m.4._22 + p.z * m.4._32 + m.4._42;
  m.1.xMin = p.x;
  m.1.xMax = p.x;
  m.1.yMin = p.y;
  m.1.yMax = p.y;
  m.1.zMin = p.z;
  m.1.zMax = p.z;
}

static function <none>(col: h3d.pass.DirShadowMap, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.lightCamera.frustum, null);
}

