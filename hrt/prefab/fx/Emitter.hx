// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.ParticleInstance {
  var prev: other;
  var next: other;
  var x: other;
  var y: other;
  var z: other;
  var scaleX: other;
  var scaleY: other;
  var scaleZ: other;
  var trail: other;
  var trailGeneration: Int;
  var subEmitters: hl.types.ArrayObj;
  var speedAccumulation: other;
  var qRot: other;
  var absPos: other;
  var emitOrientation: other;
  var colorMult: Int;
  var idx: Int;
  var startFrame: other;
  var life: other;
  var lifeTime: other;
  var random: other;
  var distToCam: other;
  var startTime: other;
  static var REMOVED_IDX: Int;
  static var tmpRot: h3d.Vector4Impl;
  static var tmpOffset: h3d.Vector4Impl;
  static var tmpScale: h3d.Vector4Impl;
  static var tmpLocalSpeed: h3d.Vector4Impl;
  static var tmpWorldSpeed: h3d.Vector4Impl;
  static var tmpSpeedAccumulation: h3d.Vector4Impl;
  static var tmpGroundNormal: h3d.VectorImpl;
  static var tmpSpeed: h3d.VectorImpl;
  static var tmpMat: h3d.MatrixImpl;
  static var tmpMat2: h3d.MatrixImpl;
  static var tmpCamRotAxis: h3d.VectorImpl;
  static var tmpCamAlign: h3d.VectorImpl;
  static var tmpCamVec: h3d.VectorImpl;
  static var tmpCamVec2: h3d.VectorImpl;
  static var tmpQuat: h3d.Quat;

  static function __constructor__(_: other) {
    this.subEmitters = null;
    this.trailGeneration = 0;
  }

  function load(_: other) {
    this.x = p.x;
    this.y = p.y;
    this.z = p.z;
    this.scaleX = p.scaleX;
    this.scaleY = p.scaleY;
    this.scaleZ = p.scaleZ;
    this.speedAccumulation.x = p.speedAccumulation.x;
    this.speedAccumulation.y = p.speedAccumulation.y;
    this.speedAccumulation.z = p.speedAccumulation.z;
    this.qRot.x = p.qRot.x;
    this.qRot.y = p.qRot.y;
    this.qRot.z = p.qRot.z;
    this.qRot.w = p.qRot.w;
    this.absPos._11 = p.absPos._11;
    this.absPos._12 = p.absPos._12;
    this.absPos._13 = p.absPos._13;
    this.absPos._14 = p.absPos._14;
    this.absPos._21 = p.absPos._21;
    this.absPos._22 = p.absPos._22;
    this.absPos._23 = p.absPos._23;
    this.absPos._24 = p.absPos._24;
    this.absPos._31 = p.absPos._31;
    this.absPos._32 = p.absPos._32;
    this.absPos._33 = p.absPos._33;
    this.absPos._34 = p.absPos._34;
    this.absPos._41 = p.absPos._41;
    this.absPos._42 = p.absPos._42;
    this.absPos._43 = p.absPos._43;
    this.absPos._44 = p.absPos._44;
    this.emitOrientation._11 = p.emitOrientation._11;
    this.emitOrientation._12 = p.emitOrientation._12;
    this.emitOrientation._13 = p.emitOrientation._13;
    this.emitOrientation._21 = p.emitOrientation._21;
    this.emitOrientation._22 = p.emitOrientation._22;
    this.emitOrientation._23 = p.emitOrientation._23;
    this.emitOrientation._31 = p.emitOrientation._31;
    this.emitOrientation._32 = p.emitOrientation._32;
    this.emitOrientation._33 = p.emitOrientation._33;
    this.colorMult = p.colorMult;
    this.idx = p.idx;
    this.startFrame = p.startFrame;
    this.life = p.life;
    this.lifeTime = p.lifeTime;
    this.random = p.random;
    this.distToCam = p.distToCam;
    this.startTime = p.startTime;
    this.prev = p.prev;
    this.next = p.next;
    this.trail = p.trail;
    this.trailGeneration = p.trailGeneration;
    this.subEmitters = p.subEmitters;
  }

  function clear(_: hrt.prefab.fx.EmitterObject) {
    if (this.subEmitters != null) {
      while (this.subEmitters.length > 0) {
        if (this.subEmitters.length <= 0) {
          var sub = null;
        }
        sub = this.subEmitters.array[0];
        0++;
        if (emitter != null) {
          if (emitter.subEmitters != null) {
          }
          // alloc_array@333
          // <none>@334
          emitter.subEmitters = <none>(alloc_array([missing expr], 0));
          // push@64
          sub.enable = false;
        }
        if (sub != null) {
          if (sub.parent != null) {
            // removeChild@3915
            sub.parent.removeChild(sub);
          }
        }
      }
      this.subEmitters = null;
    }
    if (this.trail != null) {
      if (emitter != null) {
        if (emitter.trails != null) {
          // disposeTrail@6236
          emitter.trails.disposeTrail(this.trail);
          this.trail = null;
        }
      }
    }
    this.idx = -1;
  }

  function init(emitter: Int, _: hrt.prefab.fx.EmitterObject) {
    this.x = 0;
    this.y = 0;
    this.z = 0;
    this.scaleX = 1;
    this.scaleY = 1;
    this.scaleZ = 1;
    this.colorMult = -1;
    if (this.idx != -1) {
      // error@6060
      emitter.error(null);
    }
    this.idx = idx;
    this.speedAccumulation.x = 0;
    this.speedAccumulation.y = 0;
    this.speedAccumulation.z = 0;
    this.life = 0;
    this.lifeTime = 0;
    this.startFrame = 0;
    emitter.random.seed = 36969 * emitter.random.seed && 65535 + emitter.random.seed >> 16;
    emitter.random.seed2 = 18000 * emitter.random.seed2 && 65535 + emitter.random.seed2 >> 16;
    this.random = emitter.random.seed << 16 + emitter.random.seed2 && 1073741823 % 10007 / 10007;
    if (emitter.trails != null) {
      // allocTrail@6235
      this.trail = emitter.trails.allocTrail();
      this.trailGeneration = this.trail.generation;
    }
  }

  function add(v2: h3d.VectorImpl, _: h3d.Vector4Impl) {
    v1.x = v1.x + v2.x;
    v1.y = v1.y + v2.y;
    v1.z = v1.z + v2.z;
  }

  function sub(v2: h3d.VectorImpl, _: h3d.Vector4Impl) {
    v1.x = v1.x - v2.x;
    v1.y = v1.y - v2.y;
    v1.z = v1.z - v2.z;
  }

  function cross(v2: h3d.VectorImpl, _: h3d.VectorImpl) {
    v1.x = v1.x - v1.y * v2.z - v1.z * v2.y;
    v1.y = v1.y - v1.z * v2.x - v1.x * v2.z;
    v1.z = v1.z - v1.x * v2.y - v1.y * v2.x;
  }

  function getPosition(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function setPosition(y: other, z: other, _: other) {
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function setScale(y: other, z: other, _: other) {
    this.scaleX = x;
    this.scaleY = y;
    this.scaleZ = z;
  }

  function updateAbsPos(_: hrt.prefab.fx.EmitterObject) {
    var absPos = hrt.prefab.fx.$ParticleInstance.tmpMat;
    switch (emitter.alignMode.constructorIndex) {
      default:
        if (reg13 == null) {
        }
        new h3d.MatrixImpl@649()._11 = 1 - 2 * this.qRot.y * this.qRot.y + this.qRot.z * this.qRot.z;
        new h3d.MatrixImpl@649()._12 = 2 * this.qRot.x * this.qRot.y + this.qRot.z * this.qRot.w;
        new h3d.MatrixImpl@649()._13 = 2 * this.qRot.x * this.qRot.z - this.qRot.y * this.qRot.w;
        new h3d.MatrixImpl@649()._14 = 0;
        new h3d.MatrixImpl@649()._21 = 2 * this.qRot.x * this.qRot.y - this.qRot.z * this.qRot.w;
        new h3d.MatrixImpl@649()._22 = 1 - 2 * this.qRot.x * this.qRot.x + this.qRot.z * this.qRot.z;
        new h3d.MatrixImpl@649()._23 = 2 * this.qRot.y * this.qRot.z + this.qRot.x * this.qRot.w;
        new h3d.MatrixImpl@649()._24 = 0;
        new h3d.MatrixImpl@649()._31 = 2 * this.qRot.x * this.qRot.z + this.qRot.y * this.qRot.w;
        new h3d.MatrixImpl@649()._32 = 2 * this.qRot.y * this.qRot.z - this.qRot.x * this.qRot.w;
        new h3d.MatrixImpl@649()._33 = 1 - 2 * this.qRot.x * this.qRot.x + this.qRot.y * this.qRot.y;
        new h3d.MatrixImpl@649()._34 = 0;
        new h3d.MatrixImpl@649()._41 = 0;
        new h3d.MatrixImpl@649()._42 = 0;
        new h3d.MatrixImpl@649()._43 = 0;
        new h3d.MatrixImpl@649()._44 = 1;
      case 1:
        if (emitter.followRotation) {
          if (reg13 == null) {
          }
          new h3d.MatrixImpl@649()._11 = 1 - 2 * this.qRot.y * this.qRot.y + this.qRot.z * this.qRot.z;
          new h3d.MatrixImpl@649()._12 = 2 * this.qRot.x * this.qRot.y + this.qRot.z * this.qRot.w;
          new h3d.MatrixImpl@649()._13 = 2 * this.qRot.x * this.qRot.z - this.qRot.y * this.qRot.w;
          new h3d.MatrixImpl@649()._14 = 0;
          new h3d.MatrixImpl@649()._21 = 2 * this.qRot.x * this.qRot.y - this.qRot.z * this.qRot.w;
          new h3d.MatrixImpl@649()._22 = 1 - 2 * this.qRot.x * this.qRot.x + this.qRot.z * this.qRot.z;
          new h3d.MatrixImpl@649()._23 = 2 * this.qRot.y * this.qRot.z + this.qRot.x * this.qRot.w;
          new h3d.MatrixImpl@649()._24 = 0;
          new h3d.MatrixImpl@649()._31 = 2 * this.qRot.x * this.qRot.z + this.qRot.y * this.qRot.w;
          new h3d.MatrixImpl@649()._32 = 2 * this.qRot.y * this.qRot.z - this.qRot.x * this.qRot.w;
          new h3d.MatrixImpl@649()._33 = 1 - 2 * this.qRot.x * this.qRot.x + this.qRot.y * this.qRot.y;
          new h3d.MatrixImpl@649()._34 = 0;
          new h3d.MatrixImpl@649()._41 = 0;
          new h3d.MatrixImpl@649()._42 = 0;
          new h3d.MatrixImpl@649()._43 = 0;
          new h3d.MatrixImpl@649()._44 = 1;
          // multiply@4170
          reg13.multiply(emitter.screenRot, reg13);
        } else {
          // load@4183
          reg13.load(emitter.screenRot);
        }
    }
    var localMat = hrt.prefab.fx.$ParticleInstance.tmpMat2;
    var sx = this.scaleX;
    var sy = this.scaleY;
    var sz = this.scaleZ;
    reg13._11 = reg13._11 * sx;
    reg13._12 = reg13._12 * sx;
    reg13._13 = reg13._13 * sx;
    reg13._21 = reg13._21 * sy;
    reg13._22 = reg13._22 * sy;
    reg13._23 = reg13._23 * sy;
    reg13._31 = reg13._31 * sz;
    reg13._32 = reg13._32 * sz;
    reg13._33 = reg13._33 * sz;
    reg13._41 = this.x;
    reg13._42 = this.y;
    reg13._43 = this.z;
    reg13._11 = reg13._11 * emitter.parentTransform._11 + reg13._12 * emitter.parentTransform._21 + reg13._13 * emitter.parentTransform._31;
    reg13._12 = reg13._11 * emitter.parentTransform._12 + reg13._12 * emitter.parentTransform._22 + reg13._13 * emitter.parentTransform._32;
    reg13._13 = reg13._11 * emitter.parentTransform._13 + reg13._12 * emitter.parentTransform._23 + reg13._13 * emitter.parentTransform._33;
    reg13._14 = 0;
    reg13._21 = reg13._21 * emitter.parentTransform._11 + reg13._22 * emitter.parentTransform._21 + reg13._23 * emitter.parentTransform._31;
    reg13._22 = reg13._21 * emitter.parentTransform._12 + reg13._22 * emitter.parentTransform._22 + reg13._23 * emitter.parentTransform._32;
    reg13._23 = reg13._21 * emitter.parentTransform._13 + reg13._22 * emitter.parentTransform._23 + reg13._23 * emitter.parentTransform._33;
    reg13._24 = 0;
    reg13._31 = reg13._31 * emitter.parentTransform._11 + reg13._32 * emitter.parentTransform._21 + reg13._33 * emitter.parentTransform._31;
    reg13._32 = reg13._31 * emitter.parentTransform._12 + reg13._32 * emitter.parentTransform._22 + reg13._33 * emitter.parentTransform._32;
    reg13._33 = reg13._31 * emitter.parentTransform._13 + reg13._32 * emitter.parentTransform._23 + reg13._33 * emitter.parentTransform._33;
    reg13._34 = 0;
    reg13._41 = reg13._41 * emitter.parentTransform._11 + reg13._42 * emitter.parentTransform._21 + reg13._43 * emitter.parentTransform._31 + emitter.parentTransform._41;
    reg13._42 = reg13._41 * emitter.parentTransform._12 + reg13._42 * emitter.parentTransform._22 + reg13._43 * emitter.parentTransform._32 + emitter.parentTransform._42;
    reg13._43 = reg13._41 * emitter.parentTransform._13 + reg13._42 * emitter.parentTransform._23 + reg13._43 * emitter.parentTransform._33 + emitter.parentTransform._43;
    reg13._44 = 1;
    var t = 0;
    t = 1;
    t = this.life / this.lifeTime;
    var evaluator = emitter.evaluator;
    var def = emitter.instDef;
    // getVector@6136
    var scaleVec = getVector(evaluator, this.idx, def.stretch, t, hrt.prefab.fx.$ParticleInstance.tmpScale);
    // getFloat@6134
    scaleVec.x = scaleVec.x * evaluator.getFloat(this.idx, def.scale, t);
    scaleVec.y = scaleVec.y * evaluator.getFloat(this.idx, def.scale, t);
    scaleVec.z = scaleVec.z * evaluator.getFloat(this.idx, def.scale, t);
    // getFloat@6134
    scaleVec.x = scaleVec.x * evaluator.getFloat(this.idx, def.scaleOverTime, emitter.curTime);
    scaleVec.y = scaleVec.y * evaluator.getFloat(this.idx, def.scaleOverTime, emitter.curTime);
    scaleVec.z = scaleVec.z * evaluator.getFloat(this.idx, def.scaleOverTime, emitter.curTime);
    // initScale@4154
    localMat.initScale(scaleVec.x, scaleVec.y, scaleVec.z);
    if (def.rotation != [unknown enum variant]) {
      // getVector@6136
      var rot = getVector(evaluator, this.idx, def.rotation, t, hrt.prefab.fx.$ParticleInstance.tmpRot);
      rot.x = rot.x * $Math.PI / 180;
      rot.y = rot.y * $Math.PI / 180;
      rot.z = rot.z * $Math.PI / 180;
      // rotate@4159
      localMat.rotate(rot.x, rot.y, rot.z);
    }
    if (def.localOffset != [unknown enum variant]) {
      // getVector@6136
      var offset = getVector(evaluator, this.idx, def.localOffset, t, hrt.prefab.fx.$ParticleInstance.tmpOffset);
      localMat._41 = localMat._41 + offset.x;
      localMat._42 = localMat._42 + offset.y;
      localMat._43 = localMat._43 + offset.z;
    }
    if (emitter.baseEmitMat != null) {
      // multiply@4170
      localMat.multiply(emitter.baseEmitMat, localMat);
    }
    // multiply@4170
    reg13.multiply(localMat, reg13);
    this.absPos._11 = reg13._11;
    this.absPos._12 = reg13._12;
    this.absPos._13 = reg13._13;
    this.absPos._14 = reg13._14;
    this.absPos._21 = reg13._21;
    this.absPos._22 = reg13._22;
    this.absPos._23 = reg13._23;
    this.absPos._24 = reg13._24;
    this.absPos._31 = reg13._31;
    this.absPos._32 = reg13._32;
    this.absPos._33 = reg13._33;
    this.absPos._34 = reg13._34;
    this.absPos._41 = reg13._41;
    this.absPos._42 = reg13._42;
    this.absPos._43 = reg13._43;
    this.absPos._44 = reg13._44;
  }

  function update(scene: hrt.prefab.fx.EmitterObject, dt: h3d.scene.Scene, _: Float) {
    var t = 0;
    t = 1;
    t = this.life / this.lifeTime;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = 0;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = 0;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = 0;
    var def = emitter.instDef;
    var evaluator = emitter.evaluator;
    var emitOrientation._11 = this.emitOrientation._11;
    var emitOrientation._12 = this.emitOrientation._12;
    var emitOrientation._13 = this.emitOrientation._13;
    var emitOrientation._21 = this.emitOrientation._21;
    var emitOrientation._22 = this.emitOrientation._22;
    var emitOrientation._23 = this.emitOrientation._23;
    var emitOrientation._31 = this.emitOrientation._31;
    var emitOrientation._32 = this.emitOrientation._32;
    var emitOrientation._33 = this.emitOrientation._33;
    var speedAccumulation.x = this.speedAccumulation.x;
    var speedAccumulation.y = this.speedAccumulation.y;
    var speedAccumulation.z = this.speedAccumulation.z;
    if (this.life == 0) {
      // getVector@6136
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitOrientation._11 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitOrientation._21 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitOrientation._31;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitOrientation._12 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitOrientation._22 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitOrientation._32;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitOrientation._13 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitOrientation._23 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitOrientation._33;
      speedAccumulation.x = speedAccumulation.x + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x;
      speedAccumulation.y = speedAccumulation.y + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y;
      speedAccumulation.z = speedAccumulation.z + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z;
      // getVector@6136
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitter.invTransform._11 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitter.invTransform._21 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitter.invTransform._31;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitter.invTransform._12 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitter.invTransform._22 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitter.invTransform._32;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitter.invTransform._13 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitter.invTransform._23 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitter.invTransform._33;
      speedAccumulation.x = speedAccumulation.x + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x;
      speedAccumulation.y = speedAccumulation.y + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y;
      speedAccumulation.z = speedAccumulation.z + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z;
    }
    if (def.acceleration != [unknown enum variant]) {
      // getVector@6136
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * dt;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * dt;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * dt;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitOrientation._11 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitOrientation._21 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitOrientation._31;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitOrientation._12 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitOrientation._22 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitOrientation._32;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitOrientation._13 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitOrientation._23 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitOrientation._33;
      speedAccumulation.x = speedAccumulation.x + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x;
      speedAccumulation.y = speedAccumulation.y + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y;
      speedAccumulation.z = speedAccumulation.z + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z;
    }
    if (def.worldAcceleration != [unknown enum variant]) {
      // getVector@6136
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * dt;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * dt;
      hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * dt;
      if (emitter.simulationSpace == [unknown enum variant]) {
        hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitter.invTransform._11 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitter.invTransform._21 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitter.invTransform._31;
        hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitter.invTransform._12 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitter.invTransform._22 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitter.invTransform._32;
        hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z = hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x * emitter.invTransform._13 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y * emitter.invTransform._23 + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z * emitter.invTransform._33;
      }
      speedAccumulation.x = speedAccumulation.x + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.x;
      speedAccumulation.y = speedAccumulation.y + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.y;
      speedAccumulation.z = speedAccumulation.z + hrt.prefab.fx.$ParticleInstance.tmpSpeedAccumulation.z;
    }
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x + speedAccumulation.x;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y + speedAccumulation.y;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z + speedAccumulation.z;
    if (def.localSpeed != [unknown enum variant]) {
      // getVector@6136
      hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x * emitOrientation._11 + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y * emitOrientation._21 + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z * emitOrientation._31;
      hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x * emitOrientation._12 + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y * emitOrientation._22 + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z * emitOrientation._32;
      hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x * emitOrientation._13 + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y * emitOrientation._23 + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z * emitOrientation._33;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z + hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z;
    }
    if (def.dampen != [unknown enum variant]) {
      // getFloat@6134
      var dampen = evaluator.getFloat(this.idx, def.dampen, t);
      // math_exp@16702
      var scale = math_exp(dampen * -dt);
      speedAccumulation.x = speedAccumulation.x * scale;
      speedAccumulation.y = speedAccumulation.y * scale;
      speedAccumulation.z = speedAccumulation.z * scale;
    }
    if (def.worldSpeed != [unknown enum variant]) {
      // getVector@6136
      if (emitter.simulationSpace == [unknown enum variant]) {
        hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.x * emitter.invTransform._11 + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.y * emitter.invTransform._21 + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.z * emitter.invTransform._31;
        hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.x * emitter.invTransform._12 + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.y * emitter.invTransform._22 + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.z * emitter.invTransform._32;
        hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.x * emitter.invTransform._13 + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.y * emitter.invTransform._23 + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.z * emitter.invTransform._33;
      }
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.x;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.y;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z + hrt.prefab.fx.$ParticleInstance.tmpWorldSpeed.z;
    }
    if (def.maxVelocity != [unknown enum variant]) {
      // getFloat@6134
      var maxVel = evaluator.getFloat(this.idx, def.maxVelocity, t);
      var curVelSq = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * hrt.prefab.fx.$ParticleInstance.tmpSpeed.x + hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z;
    } else {
      // math_sqrt@15808
    }
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * 1 / math_sqrt(0);
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0);
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0);
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * maxVel;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * maxVel;
    hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * maxVel;
    if (emitter.simulationSpace == [unknown enum variant]) {
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * emitter.worldScale.x;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * emitter.worldScale.y;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * emitter.worldScale.z;
    }
    var sx = if (def.stretchVelocity != [unknown enum variant]) {
      // getFloat@6134
      var s = evaluator.getFloat(this.idx, def.stretchVelocity, t);
      var up = hrt.prefab.fx.$ParticleInstance.tmpCamVec2;
      up.x = this.absPos._11;
      up.y = this.absPos._12;
      up.z = this.absPos._13;
      -hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * up.x + hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * up.y + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * up.z;
    } else {
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * up.x + hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * up.y + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * up.z;
    };
    sx = 0.25;
    this.absPos._11 = this.absPos._11 * s * sx;
    this.absPos._12 = this.absPos._12 * s * sx;
    this.absPos._13 = this.absPos._13 * s * sx;
    this.absPos._21 = this.absPos._21 * s / sx;
    this.absPos._22 = this.absPos._22 * s / sx;
    this.absPos._23 = this.absPos._23 * s / sx;
    this.absPos._31 = this.absPos._31 * s / sx;
    this.absPos._32 = this.absPos._32 * s / sx;
    this.absPos._33 = this.absPos._33 * s / sx;
    this.x = this.x + hrt.prefab.fx.$ParticleInstance.tmpSpeed.x * dt;
    this.y = this.y + hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * dt;
    this.z = this.z + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * dt;
    if (def.orbitSpeed != [unknown enum variant]) {
      // getVector@6136
      // getFloat@6134
      var factorOverTime = evaluator.getFloat(this.idx, def.orbitSpeedOverTime, emitter.curTime);
      hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x * factorOverTime;
      hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y * factorOverTime;
      hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z * factorOverTime;
      // initRotation@4156
      hrt.prefab.fx.$ParticleInstance.tmpMat.initRotation(hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.x * dt, hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.y * dt, hrt.prefab.fx.$ParticleInstance.tmpLocalSpeed.z * dt);
      var parentAbsPos = emitter.parentTransform;
      var prevPos.x = this.x;
      var prevPos.y = this.y;
      var prevPos.z = this.z;
      var _this.x = prevPos.x + parentAbsPos._41;
      var _this.y = prevPos.y + parentAbsPos._42;
      var _this.z = prevPos.z + parentAbsPos._43;
      // getInvPos@3902
      _this.x = _this.x * emitter.getInvPos()._11 + _this.y * emitter.getInvPos()._21 + _this.z * emitter.getInvPos()._31 + emitter.getInvPos()._41;
      _this.y = _this.x * emitter.getInvPos()._12 + _this.y * emitter.getInvPos()._22 + _this.z * emitter.getInvPos()._32 + emitter.getInvPos()._42;
      _this.z = _this.x * emitter.getInvPos()._13 + _this.y * emitter.getInvPos()._23 + _this.z * emitter.getInvPos()._33 + emitter.getInvPos()._43;
      _this.x = _this.x * hrt.prefab.fx.$ParticleInstance.tmpMat._11 + _this.y * hrt.prefab.fx.$ParticleInstance.tmpMat._21 + _this.z * hrt.prefab.fx.$ParticleInstance.tmpMat._31;
      _this.y = _this.x * hrt.prefab.fx.$ParticleInstance.tmpMat._12 + _this.y * hrt.prefab.fx.$ParticleInstance.tmpMat._22 + _this.z * hrt.prefab.fx.$ParticleInstance.tmpMat._32;
      _this.z = _this.x * hrt.prefab.fx.$ParticleInstance.tmpMat._13 + _this.y * hrt.prefab.fx.$ParticleInstance.tmpMat._23 + _this.z * hrt.prefab.fx.$ParticleInstance.tmpMat._33;
      // getAbsPos@3919
      _this.x = _this.x * emitter.getAbsPos()._11 + _this.y * emitter.getAbsPos()._21 + _this.z * emitter.getAbsPos()._31 + emitter.getAbsPos()._41;
      _this.z = _this.x * emitter.getAbsPos()._13 + _this.y * emitter.getAbsPos()._23 + _this.z * emitter.getAbsPos()._33 + emitter.getAbsPos()._43;
      _this.y = _this.x * emitter.getAbsPos()._12 + _this.y * emitter.getAbsPos()._22 + _this.z * emitter.getAbsPos()._32 + emitter.getAbsPos()._42;
      this.x = _this.x - parentAbsPos._41;
      this.y = _this.y - parentAbsPos._42;
      this.z = _this.z - parentAbsPos._43;
      var delta.x = this.x - prevPos.x;
      var delta.y = this.y - prevPos.y;
      var delta.z = this.z - prevPos.z;
      delta.x = delta.x * 1 / dt;
      delta.y = delta.y * 1 / dt;
      delta.z = delta.z * 1 / dt;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.x + delta.x;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y + delta.y;
      hrt.prefab.fx.$ParticleInstance.tmpSpeed.z = hrt.prefab.fx.$ParticleInstance.tmpSpeed.z + delta.z;
    }
    this.speedAccumulation.x = speedAccumulation.x;
    this.speedAccumulation.y = speedAccumulation.y;
    this.speedAccumulation.z = speedAccumulation.z;
    if (emitter.emitOrientation != [unknown enum variant]) {
    }
    if (emitter.alignMode == [unknown enum variant]) {
    }
    if (false) {
      var qRot.x = this.qRot.x;
      var qRot.y = this.qRot.y;
      var qRot.z = this.qRot.z;
      var qRot.w = this.qRot.w;
    } else {
      // math_sqrt@15808
    }
    if (null != null) {
    }
    // math_sqrt@15808
    // math_sqrt@15808
    qRot.x = reg62 - reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 * reg62 * 1 / math_sqrt(reg63 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) + 1) * 2;
    qRot.y = reg61 * reg62 - reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg62 * 1 / math_sqrt(reg63 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) + 1) * 2;
    qRot.z = reg61 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg63 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) + 1) * 2;
    qRot.w = 0.25 * math_sqrt(reg63 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) + 1) * 2;
    // math_sqrt@15808
    qRot.x = 0.25 * math_sqrt(1 + reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    qRot.y = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) + reg61 * 1 / math_sqrt(1 + reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    qRot.z = reg61 * reg62 - reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) + reg62 * 1 / math_sqrt(1 + reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    qRot.w = reg62 - reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 * reg62 * 1 / math_sqrt(1 + reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    // math_sqrt@15808
    qRot.x = hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) + reg61 * 1 / math_sqrt(1 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    qRot.y = 0.25 * math_sqrt(1 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    qRot.z = reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 * reg62 + reg62 * 1 / math_sqrt(1 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    qRot.w = reg61 * reg62 - reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg62 * 1 / math_sqrt(1 + hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg63 - reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0)) * 2;
    // math_sqrt@15808
    qRot.x = reg61 * reg62 - reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) + reg62 * 1 / math_sqrt(1 + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0)) * 2;
    qRot.y = reg62 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 * reg62 + reg62 * 1 / math_sqrt(1 + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0)) * 2;
    qRot.z = 0.25 * math_sqrt(1 + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0)) * 2;
    qRot.w = reg61 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) * 1 / math_sqrt(1 + reg63 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0) - reg61 * hrt.prefab.fx.$ParticleInstance.tmpSpeed.y * 1 / math_sqrt(0) - reg63 - hrt.prefab.fx.$ParticleInstance.tmpSpeed.z * 1 / math_sqrt(0)) * 2;
    this.qRot.x = qRot.x;
    this.qRot.y = qRot.y;
    this.qRot.z = qRot.z;
    this.qRot.w = qRot.w;
    if (this.subEmitters != null) {
      // updateAbsPos@6035
      this.updateAbsPos(emitter);
      while (this.subEmitters.length > 0) {
        if (this.subEmitters.length <= 0) {
          var sub = null;
        }
        sub = this.subEmitters.array[0];
        0++;
        var abs.x = 0;
        var abs.y = 0;
        var abs.z = 0;
        abs.x = this.absPos._41;
        abs.y = this.absPos._42;
        abs.z = this.absPos._43;
        if (sub.x != abs.x - scene.x) {
          if (true) {
            sub.flags = sub.flags || 1;
          }
          sub.flags = sub.flags && 1 ^ -1;
          if (true) {
            if (sub.flags && 131072 != 0) {
              sub.flags = sub.flags || 262144;
            }
          }
        }
        sub.x = abs.x - scene.x;
        if (sub.y != abs.y - scene.y) {
          if (true) {
            sub.flags = sub.flags || 1;
          }
          sub.flags = sub.flags && 1 ^ -1;
          if (true) {
            if (sub.flags && 131072 != 0) {
              sub.flags = sub.flags || 262144;
            }
          }
        }
        sub.y = abs.y - scene.y;
        if (sub.z != abs.z - scene.z) {
          if (true) {
            sub.flags = sub.flags || 1;
          }
          sub.flags = sub.flags && 1 ^ -1;
          if (true) {
            if (sub.flags && 131072 != 0) {
              sub.flags = sub.flags || 262144;
            }
          }
        }
        sub.z = abs.z - scene.z;
        // tick@6067
        sub.tick(dt, true);
      }
    }
  }
}

class hrt.prefab.fx.$SMatrix3 extends hl.Class {

  dynamic function __constructor__() {}
}

class hrt.prefab.fx.$SMatrix4 extends hl.Class {

  dynamic function __constructor__() {}
}

class hrt.prefab.fx.$SVector4 extends hl.Class {

  dynamic function __constructor__() {}
}

class hrt.prefab.fx.$SVector3 extends hl.Class {

  dynamic function __constructor__() {}
}

class hrt.prefab.fx.$InstanceDef extends hl.Class {

  dynamic function __constructor__() {}
}

class hrt.prefab.fx.$EmitterObject extends hl.Class {
  var tmpQuat: h3d.Quat;
  var tmpEmitterQuat: h3d.Quat;
  var tmpOffset: h3d.VectorImpl;
  var tmpVec: h3d.VectorImpl;
  var tmpVec2: h3d.VectorImpl;
  var tmpDir: h3d.VectorImpl;
  var tmpScale: h3d.VectorImpl;
  var tmpMat: h3d.MatrixImpl;
  var tmpMat2: h3d.MatrixImpl;
  var tmpPt: h3d.VectorImpl;

  dynamic function getEulerAngles(): h3d.VectorImpl {
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    s.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    s.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    // prependScale@4167
    m.prependScale(1 / s.x, 1 / s.y, 1 / s.z);
    // math_sqrt@15808
    var cy = math_sqrt(m._11 * m._11 + m._12 * m._12);
    // math_atan2@16707
    // math_atan2@16707
    // math_atan2@16707
    hrt.prefab.fx.$EmitterObject.tmpVec.x = math_atan2(m._23, m._33);
    hrt.prefab.fx.$EmitterObject.tmpVec.y = math_atan2(-m._13, cy);
    hrt.prefab.fx.$EmitterObject.tmpVec.z = math_atan2(m._12, m._11);
    // math_atan2@16707
    // math_atan2@16707
    // math_atan2@16707
    hrt.prefab.fx.$EmitterObject.tmpVec2.x = math_atan2(-m._23, -m._33);
    hrt.prefab.fx.$EmitterObject.tmpVec2.y = math_atan2(-m._13, -cy);
    hrt.prefab.fx.$EmitterObject.tmpVec2.z = math_atan2(-m._12, -m._11);
    return hrt.prefab.fx.$EmitterObject.tmpVec;
    return hrt.prefab.fx.$EmitterObject.tmpVec2;
    // math_atan2@16707
    // math_atan2@16707
    hrt.prefab.fx.$EmitterObject.tmpVec.x = math_atan2(-m._32, m._22);
    hrt.prefab.fx.$EmitterObject.tmpVec.y = math_atan2(-m._13, cy);
    hrt.prefab.fx.$EmitterObject.tmpVec.z = 0;
    return hrt.prefab.fx.$EmitterObject.tmpVec;
  }

  dynamic function __constructor__(_: h3d.scene.Object) {
    if (this.postParticleUpdate == null) {
      // closure : postParticleUpdate@6052
      this.postParticleUpdate = this.postParticleUpdate;
    }
    if (this.onEmit == null) {
      // closure : onEmit@6065
      this.onEmit = this.onEmit;
    }
    this.lastParentTime = 0;
    this.parentTransform = new h3d.MatrixImpl@649();
    this.colorMultShader = null;
    this.animatedTextureShader = null;
    this.baseEmitterShader = null;
    this.instanceCounter = 0;
    this.numInstances = 0;
    this.curTime = 0;
    this.emitTarget = 0;
    this.emitCount = 0;
    this.randomSeed = 0;
    this.worldScale = new h3d.VectorImpl@664(1, 1, 1);
    this.screenRot = new h3d.MatrixImpl@649();
    this.invTransform = new h3d.MatrixImpl@649();
    this.useRandomGradient = false;
    this.useRandomColor = false;
    this.useCollision = false;
    this.killOnCollision = 0;
    this.elasticity = 1;
    this.animationBlendBetweenFrames = true;
    this.animationUseSourceUVs = true;
    this.animationLoop = true;
    this.animationSpeed = 1;
    this.frameDivisionY = 1;
    this.frameDivisionX = 1;
    this.frameCount = 0;
    this.emitSurface = false;
    this.emitRad2 = 1;
    this.emitRad1 = 1;
    this.emitShape = [unknown enum variant];
    this.followRotation = false;
    this.sortMode = [unknown enum variant];
    this.maxCount = 20;
    this.emitScale = 1;
    this.emitRateTarget = $Math.NaN;
    this.emitRatePrevious = $Math.NaN;
    this.emitRateCurrent = $Math.NaN;
    this.emitRateChangeDelayStart = 0;
    this.emitRateChangeDelay = 1;
    this.emitDuration = 1;
    this.burstDelay = 1;
    this.burstCount = 1;
    this.emitType = [unknown enum variant];
    this.particleScaling = [unknown enum variant];
    this.simulationSpace = [unknown enum variant];
    this.emitOrientation = [unknown enum variant];
    this.delay = 0;
    this.warmUpTime = 0;
    this.speedFactor = 1;
    this.lifeTimeRand = 0;
    this.lifeTime = 2;
    this.seedGroup = 0;
    this.maxCatchupWindow = 0.5;
    this.totalBurstCount = 0;
    this.catchupSpeed = 4;
    this.parentEmitter = null;
    this.relativeScenePosition = false;
    this.isSubEmitter = false;
    // __constructor__@3962
    __constructor__(this, parent);
    // random@386
    this.randomSeed = random(16777215);
    this.random = new hxd.Rand@940(this.randomSeed);
  }

  dynamic function checkEnabled(): Bool {
    return prefab.enabled;
  }

  dynamic function sortZ(p2: other): Int {
    return 1;
    return -1;
  }
}

class hrt.prefab.fx.$ParticleInstance extends hl.Class {
  var REMOVED_IDX: Int;
  var tmpRot: h3d.Vector4Impl;
  var tmpOffset: h3d.Vector4Impl;
  var tmpScale: h3d.Vector4Impl;
  var tmpLocalSpeed: h3d.Vector4Impl;
  var tmpWorldSpeed: h3d.Vector4Impl;
  var tmpSpeedAccumulation: h3d.Vector4Impl;
  var tmpGroundNormal: h3d.VectorImpl;
  var tmpSpeed: h3d.VectorImpl;
  var tmpMat: h3d.MatrixImpl;
  var tmpMat2: h3d.MatrixImpl;
  var tmpCamRotAxis: h3d.VectorImpl;
  var tmpCamAlign: h3d.VectorImpl;
  var tmpCamVec: h3d.VectorImpl;
  var tmpCamVec2: h3d.VectorImpl;
  var tmpQuat: h3d.Quat;

  dynamic function __constructor__() {
    this.subEmitters = null;
    this.trailGeneration = 0;
  }
}

// <failed to decompile class hrt.prefab.fx.EmitterObject>

class hrt.prefab.fx.Emitter extends hrt.prefab.Object3D {
  static var emitterParams: hl.types.ArrayObj;
  static var instanceParams: hl.types.ArrayObj;
  static var PARAMS: haxe.ds.StringMap;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.Emitter, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Emitter.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Emitter.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.fx.$Emitter.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function save(): Dynamic {
    // save@4811
    var data = this.save();
    // obj_copy@16411
    data.props = obj_copy(this.props);
    // iterator@537
    var param = hrt.prefab.fx.$Emitter.PARAMS.iterator();
    while (param.hasNext()) {
      param = param.next();
      // field@15987
      var f = field(this.props, param.name);
      if (f != null) {
        // print@16673
        // print@16673
        if (print(f, null, null) != print(param.def, null, null)) {
          var val = f;
          if (param.t.constructorIndex == 10) {
            var en = param.t.0;
            // enumConstructor@16378
            val = enumConstructor(val);
          }
          // setField@15989
          setField(data.props, param.name, val);
        }
      }
      // deleteField@16410
    }
    return data;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    while (hrt.prefab.fx.$Emitter.emitterParams.length > 0) {
      if (hrt.prefab.fx.$Emitter.emitterParams.length <= 0) {
        var param = null;
      }
      param = hrt.prefab.fx.$Emitter.emitterParams.array[0];
      0++;
      // hasField@15988
      if (hasField(obj["props"], param.name)) {
        // field@15987
        var val = field(obj["props"], param.name);
        if (param.t.constructorIndex == 10) {
          var en = param.t.0;
          // createEnum@16345
          val = createEnum(en, val, null);
        }
        if (param.name == "warmUpTime") {
          // setField@15989
          setField(this.props, "delay", val);
          // deleteField@16410
        }
        // setField@15989
        setField(this.props, param.name, val);
      }
      if (param.def != null) {
        // resetParam@31903
        resetParam(this.props, param);
      }
      if (param.name == "randomGradient") {
        this.props["randomGradient"] = getDefaultGradientData();
      }
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(obj);
  }

  function getPreloadFiles(): hl.types.ArrayObj {
    // getPreloadFiles@4801
    var files = this.getPreloadFiles();
    // getParamVal@31904
    var sprite = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "spriteSheet", null);
    if (sprite != null) {
      // push@64
    }
    return files;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // check@14
    var emitterObj = if (hrt.prefab.fx.$EmitterObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (emitterObj == null) {
      this._parent._parent(null);
      return;
    }
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var randIdx = allocI32(alloc_bytes(4), 1);
    if (this._children != null) {
    }
    // closure : <none>@31905
    if ((c: hrt.prefab.Prefab) -> {
      if (c.enabled) {
        if (c.name != null) {
          // indexOf@5
        }
        if (c.name.indexOf("collision", null) == -1) {
          // to@4787
          if (c.to(hrt.prefab.$Object3D) != null) {
            // to@4787
            if (c.to(hrt.prefab.$Object3D).visible) {
              // to@4787
              if (c.to(hrt.prefab.fx.$Emitter) == null) {
                // to@4787
              }
            }
          }
        }
      }
      if (c.to(hrt.prefab.l3d.$Trails) == null) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@24691
    }
    // find@15959
    var template = find(hrt.prefab.$Prefab.NULL_CHILDREN, (c: hrt.prefab.Prefab) -> {
      if (c.enabled) {
        if (c.name != null) {
          // indexOf@5
        }
        if (c.name.indexOf("collision", null) == -1) {
          // to@4787
          if (c.to(hrt.prefab.$Object3D) != null) {
            // to@4787
            if (c.to(hrt.prefab.$Object3D).visible) {
              // to@4787
              if (c.to(hrt.prefab.fx.$Emitter) == null) {
                // to@4787
              }
            }
          }
        }
      }
      if (c.to(hrt.prefab.l3d.$Trails) == null) {
      }
      return false;
    }.<none>);
    // closure capture
    <construct0>().0 = randIdx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31906
    var makeParam = (scope: other, name: hrt.prefab.Prefab, _: <none>) -> {
      // closure : <none>@31907
      var getCurve = name.<none>;
      // closure capture
      <construct0>().0 = scope.0;
      // closure capture
      <construct0>().1 = getCurve;
      // closure : <none>@31908
      var makeCompVal = (baseProp: other, defVal: other, randProp: Float, pname: other, suffix: <none>, _: <none>) -> {
        if (defVal != null) {
        }
        // vVal@6138
        var xVal = vVal(randProp);
        // __add__@21
        // __add__@21
        var randCurve = baseProp.1(suffix + reg5 + ":rand", null);
        var randVal = [unknown enum variant];
        if (randCurve != null) {
          if (baseProp.0.length <= 0) {
            // __expand@332
            baseProp.0.__expand(0);
          }
          reg22++;
          baseProp.0.bytes[0 << 2] = reg22;
          // makeVal@6153
          if (pname != null) {
          }
          randVal = VRandom(baseProp.0.bytes[0 << 2], VMult(randCurve.makeVal(null), VConst(1)));
        } else {
          if (pname != null) {
            if (pname != null) {
            }
            if (pname != 0) {
              if (baseProp.0.length <= 0) {
                // __expand@332
                baseProp.0.__expand(0);
              }
              reg22++;
              baseProp.0.bytes[0 << 2] = reg22;
              randVal = VRandomScale(baseProp.0.bytes[0 << 2], pname);
            }
          }
        }
        // __add__@21
        var xCurve = baseProp.1(suffix + reg5, null);
        if (xCurve != null) {
          if (xCurve.blendMode == 2) {
            if (baseProp.0.length <= 0) {
              // __expand@332
              baseProp.0.__expand(0);
            }
            reg22++;
            baseProp.0.bytes[0 << 2] = reg22;
            return VRandomBetweenCurves(baseProp.0.bytes[0 << 2], xCurve);
          }
          // indexOf@5
          if (0 > suffix.indexOf("Rotation", null)) {
            // indexOf@5
          }
          if (0 <= suffix.indexOf("Offset", null)) {
            // vAdd@6140
            // makeVal@6153
            // vAdd@6140
            return vAdd(vAdd(xVal, randVal), xCurve.makeVal(null));
          }
          // vAdd@6140
          // makeVal@6153
          // vMult@6139
          return vMult(vAdd(xVal, randVal), xCurve.makeVal(null));
        }
        // vAdd@6140
        return vAdd(xVal, randVal);
      };
      // field@15987
      var baseProp = field(scope.1.props, reg2);
      // randProp@31909
      // field@15987
      var randProp = field(scope.1.props, randProp(reg2));
      // get@532
      var param = hrt.prefab.fx.$Emitter.PARAMS.get(reg2);
      if (param.t.constructorIndex == 2) {
        if (baseProp != null) {
        }
        if (param.def != null) {
        }
        if (randProp != null) {
        }
        if (baseProp != null) {
        }
        if (param.def != null) {
        }
        if (randProp != null) {
        }
        if (baseProp != null) {
        }
        if (param.def != null) {
        }
        if (randProp != null) {
        }
        var v = VVector(makeCompVal(null, 0, null, param.name, ":x"), makeCompVal(null, 0, null, param.name, ":y"), makeCompVal(null, 0, null, param.name, ":z"), null);
        if (v.constructorIndex == 13) {
          if (v.0.constructorIndex == 0) {
            if (v.1.constructorIndex == 0) {
            }
          }
        }
        if (v.2.constructorIndex == 0) {
          v = [unknown enum variant];
        } else {
          if (v.constructorIndex == 13) {
            if (v.0.constructorIndex == 1) {
              if (v.1.constructorIndex == 1) {
                if (v.2.constructorIndex == 1) {
                  v = [unknown enum variant];
                }
              }
            }
          }
        }
        return v;
      }
      if (param.def != null) {
      }
      return makeCompVal(baseProp, 0, randProp, param.name, "");
    };
    var d = new hrt.prefab.fx.InstanceDef@2300();
    d.localSpeed = makeParam(this, "instSpeed");
    d.worldSpeed = makeParam(this, "instWorldSpeed");
    d.orbitSpeed = makeParam(this, "instOrbitSpeed");
    d.orbitSpeedOverTime = makeParam(this, "instOrbitSpeedOverTime");
    d.acceleration = makeParam(this, "instAcceleration");
    d.worldAcceleration = makeParam(this, "instWorldAcceleration");
    d.localOffset = makeParam(this, "instOffset");
    d.scale = makeParam(this, "instScale");
    d.scaleOverTime = makeParam(this, "instScaleOverTime");
    d.dampen = makeParam(this, "instDampen");
    d.maxVelocity = makeParam(this, "instMaxVelocity");
    d.stretch = makeParam(this, "instStretch");
    d.stretchVelocity = makeParam(this, "instStretchVelocity");
    d.rotation = makeParam(this, "instRotation");
    emitterObj.instDef = d;
    emitterObj.particleTemplate = template;
    // alloc_array@333
    // <none>@334
    if (this._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
      }
      0++;
      if (hrt.prefab.$Prefab.NULL_CHILDREN.array[0].enabled) {
        // check@14
        if (hrt.prefab.fx.$Emitter.check(hrt.prefab.$Prefab.NULL_CHILDREN.array[0])) {
        }
        if (null != null) {
          // to@4787
          if (hrt.prefab.$Prefab.NULL_CHILDREN.array[0].to(hrt.prefab.$Object3D).visible) {
            // push@64
          }
        }
      }
    }
    var subEmitterTemplates = <none>(alloc_array([missing expr], 0));
    if (subEmitterTemplates.length > 0) {
      // alloc_array@333
      // <none>@334
      while (subEmitterTemplates.length > 0) {
        if (subEmitterTemplates.length <= 0) {
          var s = null;
        }
        s = subEmitterTemplates.array[0];
        0++;
        // push@64
      }
    }
    emitterObj.subEmitterTemplates = null;
    if (this._children != null) {
    }
    // closure : <none>@31910
    if ((p: hrt.prefab.Prefab) -> {
      if (p.enabled) {
        // isOfType@387
        if (isOfType(p, hrt.prefab.l3d.$Trails)) {
          // to@4787
        }
      }
      if (p.to(hrt.prefab.$Object3D).visible) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@24691
    }
    // find@15959
    var trailsTemplate = find(hrt.prefab.$Prefab.NULL_CHILDREN, (p: hrt.prefab.Prefab) -> {
      if (p.enabled) {
        // isOfType@387
        if (isOfType(p, hrt.prefab.l3d.$Trails)) {
          // to@4787
        }
      }
      if (p.to(hrt.prefab.$Object3D).visible) {
      }
      return false;
    }.<none>);
    emitterObj.trailsTemplate = trailsTemplate;
    // getParamVal@31904
    emitterObj.seedGroup = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "seedGroup", null);
    // getParamVal@31904
    emitterObj.subEmitterKind = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "subEmitterKind", null);
    // getParamVal@31904
    emitterObj.lifeTime = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "lifeTime", null);
    // getParamVal@31904
    emitterObj.lifeTimeRand = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "lifeTimeRand", null);
    // getParamVal@31904
    emitterObj.speedFactor = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "speedFactor", null);
    // getParamVal@31904
    emitterObj.warmUpTime = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "warmUpTime", null);
    // getParamVal@31904
    emitterObj.delay = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "delay", null);
    // getParamVal@31904
    emitterObj.emitType = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitType", null);
    // getParamVal@31904
    emitterObj.burstCount = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "burstCount", null);
    // getParamVal@31904
    emitterObj.burstDelay = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "burstDelay", null);
    emitterObj.burstParticleCount = makeParam(this, "burstParticleCount");
    // getParamVal@31904
    emitterObj.emitDuration = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitDuration", null);
    // getParamVal@31904
    emitterObj.simulationSpace = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "simulationSpace", null);
    // getParamVal@31904
    emitterObj.particleScaling = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "particleScaling", null);
    // getParamVal@31904
    emitterObj.emitOrientation = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitOrientation", null);
    // getParamVal@31904
    emitterObj.maxCount = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "maxCount", null);
    // getParamVal@31904
    if (getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "enableSort", null)) {
      // getParamVal@31904
    }
    emitterObj.sortMode = [unknown enum variant];
    emitterObj.emitRate = makeParam(this, "emitRate");
    emitterObj.emitRateMin = makeParam(this, "emitRateMin");
    emitterObj.emitRateMax = makeParam(this, "emitRateMax");
    // getParamVal@31904
    emitterObj.emitRateChangeDelay = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitRateChangeDelay", null);
    // getParamVal@31904
    emitterObj.emitShape = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitShape", null);
    // getParamVal@31904
    emitterObj.followRotation = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "followRotation", null);
    emitterObj.emitAngle = makeParam(this, "emitAngle");
    // getParamVal@31904
    emitterObj.emitRad1 = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitRad1", null);
    // getParamVal@31904
    emitterObj.emitRad2 = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitRad2", null);
    // getParamVal@31904
    emitterObj.emitSurface = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "emitSurface", null);
    // getParamVal@31904
    emitterObj.alignMode = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "alignMode", null);
    // getParamVal@31904
    emitterObj.alignLockAxis = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "alignLockAxis", null);
    // getParamVal@31904
    emitterObj.spriteSheet = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "spriteSheet", null);
    // getParamVal@31904
    emitterObj.frameCount = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "frameCount", null);
    // getParamVal@31904
    emitterObj.frameDivisionX = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "frameDivisionX", null);
    // getParamVal@31904
    emitterObj.frameDivisionY = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "frameDivisionY", null);
    // getParamVal@31904
    emitterObj.animationSpeed = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "animationSpeed", null);
    // getParamVal@31904
    emitterObj.animationLoop = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "animationLoop", null);
    // getParamVal@31904
    emitterObj.animationUseSourceUVs = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "animationUseSourceUVs", null);
    // getParamVal@31904
    emitterObj.animationBlendBetweenFrames = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "animationBlendBetweenFrames", null);
    // getParamVal@31904
    emitterObj.useCollision = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "useCollision", null);
    // getParamVal@31904
    emitterObj.killOnCollision = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "killOnCollision", null);
    // getParamVal@31904
    emitterObj.elasticity = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "elasticity", null);
    // getParamVal@31904
    emitterObj.useRandomColor = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "useRandomColor", null);
    // getParamVal@31904
    emitterObj.useRandomGradient = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "useRandomGradient", null);
    // getParamVal@31904
    emitterObj.randomColor1 = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "randomColor1", null);
    // getParamVal@31904
    emitterObj.randomColor2 = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "randomColor2", null);
    // getParamVal@31904
    emitterObj.randomGradient = getParamVal(hrt.prefab.fx.$Emitter.PARAMS, this.props, "randomGradient", null);
    emitterObj.startSpeed = makeParam(this, "instStartSpeed");
    emitterObj.startWorldSpeed = makeParam(this, "instStartWorldSpeed");
    if (randIdx.length <= 0) {
    }
    // init@6056
    emitterObj.init(randIdx.bytes[0 << 2], this);
  }

  function makeChild(_: hrt.prefab.Prefab) {}

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new hrt.prefab.fx.EmitterObject@2299(parent3d);
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.fx.SVector4 {
  var x: other;
  var y: other;
  var z: other;
  var w: other;

  static function __constructor__(_: other) {}

  function toQuat(): h3d.Quat {
    return new h3d.Quat@656(this.x, this.y, this.z, this.w);
  }

  function load(_: h3d.Vector4Impl) {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
    this.w = v.w;
  }

  function loadQuat(_: h3d.Quat) {
    this.x = q.x;
    this.y = q.y;
    this.z = q.z;
    this.w = q.w;
  }

  function toVector(): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x, this.y, this.z, this.w);
  }
}

class hrt.prefab.fx.SVector3 {
  var x: other;
  var y: other;
  var z: other;

  static function __constructor__(_: other) {}

  function toVector(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function load(_: h3d.VectorImpl) {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
  }
}

class hrt.prefab.fx.SMatrix4 {
  var _11: other;
  var _12: other;
  var _13: other;
  var _14: other;
  var _21: other;
  var _22: other;
  var _23: other;
  var _24: other;
  var _31: other;
  var _32: other;
  var _33: other;
  var _34: other;
  var _41: other;
  var _42: other;
  var _43: other;
  var _44: other;

  static function __constructor__(_: other) {}

  function getPosition(): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(0, 0, 0);
    v.x = this._41;
    v.y = this._42;
    v.z = this._43;
    return v;
  }

  function toMatrix(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    m._11 = this._11;
    m._12 = this._12;
    m._13 = this._13;
    m._14 = this._14;
    m._21 = this._21;
    m._22 = this._22;
    m._23 = this._23;
    m._24 = this._24;
    m._31 = this._31;
    m._32 = this._32;
    m._33 = this._33;
    m._34 = this._34;
    m._41 = this._41;
    m._42 = this._42;
    m._43 = this._43;
    m._44 = this._44;
    return m;
  }

  function load(_: h3d.MatrixImpl) {
    this._11 = m._11;
    this._12 = m._12;
    this._13 = m._13;
    this._14 = m._14;
    this._21 = m._21;
    this._22 = m._22;
    this._23 = m._23;
    this._24 = m._24;
    this._31 = m._31;
    this._32 = m._32;
    this._33 = m._33;
    this._34 = m._34;
    this._41 = m._41;
    this._42 = m._42;
    this._43 = m._43;
    this._44 = m._44;
  }
}

class hrt.prefab.fx.SMatrix3 {
  var _11: other;
  var _12: other;
  var _13: other;
  var _21: other;
  var _22: other;
  var _23: other;
  var _31: other;
  var _32: other;
  var _33: other;

  static function __constructor__(_: other) {}

  function toMatrix(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    m._11 = this._11;
    m._12 = this._12;
    m._13 = this._13;
    m._21 = this._21;
    m._22 = this._22;
    m._23 = this._23;
    m._31 = this._31;
    m._32 = this._32;
    m._33 = this._33;
    return m;
  }

  function load(_: h3d.MatrixImpl) {
    this._11 = m._11;
    this._12 = m._12;
    this._13 = m._13;
    this._21 = m._21;
    this._22 = m._22;
    this._23 = m._23;
    this._31 = m._31;
    this._32 = m._32;
    this._33 = m._33;
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(c: hrt.prefab.Prefab): Bool {
  if (c.enabled) {
    if (c.name != null) {
      // indexOf@5
    }
    if (c.name.indexOf("collision", null) == -1) {
      // to@4787
      if (c.to(hrt.prefab.$Object3D) != null) {
        // to@4787
        if (c.to(hrt.prefab.$Object3D).visible) {
          // to@4787
          if (c.to(hrt.prefab.fx.$Emitter) == null) {
            // to@4787
          }
        }
      }
    }
  }
  if (c.to(hrt.prefab.l3d.$Trails) == null) {
  }
  return false;
}

static function <none>(name: hrt.prefab.Prefab, onlyEnabled: <none>, _: other): hrt.prefab.Curve {
  if (reg2 == null) {
  }
  // getCurve@6177
  return getCurve(name, onlyEnabled, reg2);
}

static function <none>(baseProp: other, defVal: other, randProp: Float, pname: other, suffix: <none>, _: <none>): other {
  if (defVal != null) {
  }
  // vVal@6138
  var xVal = vVal(randProp);
  // __add__@21
  // __add__@21
  var randCurve = baseProp.1(suffix + reg5 + ":rand", null);
  var randVal = [unknown enum variant];
  if (randCurve != null) {
    if (baseProp.0.length <= 0) {
      // __expand@332
      baseProp.0.__expand(0);
    }
    reg22++;
    baseProp.0.bytes[0 << 2] = reg22;
    // makeVal@6153
    if (pname != null) {
    }
    randVal = VRandom(baseProp.0.bytes[0 << 2], VMult(randCurve.makeVal(null), VConst(1)));
  } else {
    if (pname != null) {
      if (pname != null) {
      }
      if (pname != 0) {
        if (baseProp.0.length <= 0) {
          // __expand@332
          baseProp.0.__expand(0);
        }
        reg22++;
        baseProp.0.bytes[0 << 2] = reg22;
        randVal = VRandomScale(baseProp.0.bytes[0 << 2], pname);
      }
    }
  }
  // __add__@21
  var xCurve = baseProp.1(suffix + reg5, null);
  if (xCurve != null) {
    if (xCurve.blendMode == 2) {
      if (baseProp.0.length <= 0) {
        // __expand@332
        baseProp.0.__expand(0);
      }
      reg22++;
      baseProp.0.bytes[0 << 2] = reg22;
      return VRandomBetweenCurves(baseProp.0.bytes[0 << 2], xCurve);
    }
    // indexOf@5
    if (0 > suffix.indexOf("Rotation", null)) {
      // indexOf@5
    }
    if (0 <= suffix.indexOf("Offset", null)) {
      // vAdd@6140
      // makeVal@6153
      // vAdd@6140
      return vAdd(vAdd(xVal, randVal), xCurve.makeVal(null));
    }
    // vAdd@6140
    // makeVal@6153
    // vMult@6139
    return vMult(vAdd(xVal, randVal), xCurve.makeVal(null));
  }
  // vAdd@6140
  return vAdd(xVal, randVal);
}

static function <none>(scope: other, name: hrt.prefab.Prefab, _: <none>): other {
  // closure : <none>@31907
  var getCurve = name.<none>;
  // closure capture
  <construct0>().0 = scope.0;
  // closure capture
  <construct0>().1 = getCurve;
  // closure : <none>@31908
  var makeCompVal = (baseProp: other, defVal: other, randProp: Float, pname: other, suffix: <none>, _: <none>) -> {
    if (defVal != null) {
    }
    // vVal@6138
    var xVal = vVal(randProp);
    // __add__@21
    // __add__@21
    var randCurve = baseProp.1(suffix + reg5 + ":rand", null);
    var randVal = [unknown enum variant];
    if (randCurve != null) {
      if (baseProp.0.length <= 0) {
        // __expand@332
        baseProp.0.__expand(0);
      }
      reg22++;
      baseProp.0.bytes[0 << 2] = reg22;
      // makeVal@6153
      if (pname != null) {
      }
      randVal = VRandom(baseProp.0.bytes[0 << 2], VMult(randCurve.makeVal(null), VConst(1)));
    } else {
      if (pname != null) {
        if (pname != null) {
        }
        if (pname != 0) {
          if (baseProp.0.length <= 0) {
            // __expand@332
            baseProp.0.__expand(0);
          }
          reg22++;
          baseProp.0.bytes[0 << 2] = reg22;
          randVal = VRandomScale(baseProp.0.bytes[0 << 2], pname);
        }
      }
    }
    // __add__@21
    var xCurve = baseProp.1(suffix + reg5, null);
    if (xCurve != null) {
      if (xCurve.blendMode == 2) {
        if (baseProp.0.length <= 0) {
          // __expand@332
          baseProp.0.__expand(0);
        }
        reg22++;
        baseProp.0.bytes[0 << 2] = reg22;
        return VRandomBetweenCurves(baseProp.0.bytes[0 << 2], xCurve);
      }
      // indexOf@5
      if (0 > suffix.indexOf("Rotation", null)) {
        // indexOf@5
      }
      if (0 <= suffix.indexOf("Offset", null)) {
        // vAdd@6140
        // makeVal@6153
        // vAdd@6140
        return vAdd(vAdd(xVal, randVal), xCurve.makeVal(null));
      }
      // vAdd@6140
      // makeVal@6153
      // vMult@6139
      return vMult(vAdd(xVal, randVal), xCurve.makeVal(null));
    }
    // vAdd@6140
    return vAdd(xVal, randVal);
  };
  // field@15987
  var baseProp = field(scope.1.props, reg2);
  // randProp@31909
  // field@15987
  var randProp = field(scope.1.props, randProp(reg2));
  // get@532
  var param = hrt.prefab.fx.$Emitter.PARAMS.get(reg2);
  if (param.t.constructorIndex == 2) {
    if (baseProp != null) {
    }
    if (param.def != null) {
    }
    if (randProp != null) {
    }
    if (baseProp != null) {
    }
    if (param.def != null) {
    }
    if (randProp != null) {
    }
    if (baseProp != null) {
    }
    if (param.def != null) {
    }
    if (randProp != null) {
    }
    var v = VVector(makeCompVal(null, 0, null, param.name, ":x"), makeCompVal(null, 0, null, param.name, ":y"), makeCompVal(null, 0, null, param.name, ":z"), null);
    if (v.constructorIndex == 13) {
      if (v.0.constructorIndex == 0) {
        if (v.1.constructorIndex == 0) {
        }
      }
    }
    if (v.2.constructorIndex == 0) {
      v = [unknown enum variant];
    } else {
      if (v.constructorIndex == 13) {
        if (v.0.constructorIndex == 1) {
          if (v.1.constructorIndex == 1) {
            if (v.2.constructorIndex == 1) {
              v = [unknown enum variant];
            }
          }
        }
      }
    }
    return v;
  }
  if (param.def != null) {
  }
  return makeCompVal(baseProp, 0, randProp, param.name, "");
}

static function <none>(p: hrt.prefab.Prefab): Bool {
  if (p.enabled) {
    // isOfType@387
    if (isOfType(p, hrt.prefab.l3d.$Trails)) {
      // to@4787
    }
  }
  if (p.to(hrt.prefab.$Object3D).visible) {
  }
  return false;
}

static function <none>(): haxe.ds.StringMap {
  var map = new haxe.ds.StringMap@137();
  while (hrt.prefab.fx.$Emitter.emitterParams.length > 0) {
    if (hrt.prefab.fx.$Emitter.emitterParams.length <= 0) {
      var e = null;
    }
    e = hrt.prefab.fx.$Emitter.emitterParams.array[0];
    0++;
    // set@533
    map.set(e.name, e);
  }
  while (hrt.prefab.fx.$Emitter.instanceParams.length > 0) {
    if (hrt.prefab.fx.$Emitter.instanceParams.length <= 0) {
      var i = null;
    }
    i = hrt.prefab.fx.$Emitter.instanceParams.array[0];
    0++;
    if (i.instance != null) {
    }
    i.instance = true;
    i.animate = true;
    // set@533
    map.set(i.name, i);
  }
  return map;
}

