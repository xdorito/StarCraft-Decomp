// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.parts.$GpuPart extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.parts.$GpuParticles extends hl.Class {
  var VERSION: Int;
  var STRIDE: Int;
  var PFORMAT: hxd.BufferFormat;
  var PUVS: hl.types.ArrayObj;

  dynamic function __constructor__(_: h3d.scene.Object) {
    if (this.onEnd == null) {
      // closure : onEnd@30073
      this.onEnd = this.onEnd;
    }
    this.amount = 1;
    this.duration = 0;
    this.currentTime = 0;
    // random@386
    this.seed = random(16777216);
    this.prevZ = 0;
    this.prevY = 0;
    this.prevX = 0;
    this.rnd = new hxd.Rand@940(0);
    // alloc_array@333
    // <none>@334
    // __constructor__@4420
    __constructor__(this, null, <none>(alloc_array([missing expr], 0)), parent);
    this.bounds = new h3d.col.Bounds@672();
    this.bounds.xMin = 0;
    this.bounds.xMax = 0;
    this.bounds.yMin = 0;
    this.bounds.yMax = 0;
    this.bounds.zMin = 0;
    this.bounds.zMax = 0;
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.primitiveBuffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.primitives = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.parts.$GpuPartGroup extends hl.Class {
  var FIELDS: hl.types.ArrayObj;

  dynamic function __constructor__(_: h3d.parts.GpuParticles) {
    this.distanceToCam = 0;
    this.attachToCam = false;
    this.isRelative = false;
    this.colorGradient = null;
    this.texture = null;
    this.animationRepeat = 1;
    this.frameDivisionY = 1;
    this.frameDivisionX = 1;
    this.frameCount = 0;
    this.fadePower = 1;
    this.fadeOut = 0.8;
    this.fadeIn = 0.2;
    this.rotSpeedRand = 0;
    this.rotSpeed = 0;
    this.rotInit = 0;
    this.gravity = 0;
    this.speedIncr = 0;
    this.speedRand = 0;
    this.speed = 1;
    this.lifeRand = 0;
    this.life = 1;
    this.sizeRand = 0;
    this.sizeIncr = 0;
    this.size = 1;
    this.transform3D = false;
    this.clipBounds = false;
    this.emitOnBorder = false;
    this.emitDelay = 0;
    this.emitSync = 0;
    this.emitAngle = 1.5;
    this.emitDist = 1;
    this.emitStartDist = 0;
    this.emitMode = [unknown enum variant];
    this.emitLoop = true;
    this.nparts = 100;
    this.sortMode = [unknown enum variant];
    this.material = new dynobj@10325();
    this.enable = true;
    this.amount = 1;
    this.lastMove = 0;
    this.maxTime = -1;
    this.currentParts = 0;
    this.partIndex = 0;
    this.pshader = new h3d.shader.GpuParticle@6019();
    this.needRebuild = true;
    this.parent = parent;
  }

  dynamic function getFields(): hl.types.ArrayObj {
    if (h3d.parts.$GpuPartGroup.FIELDS != null) {
      return h3d.parts.$GpuPartGroup.FIELDS;
    }
    // getInstanceFields@16373
    h3d.parts.$GpuPartGroup.FIELDS = getInstanceFields(h3d.parts.$GpuPartGroup);
    var f = "parent";
    // remove@74
    f = "sortMode";
    // remove@74
    f = "emitMode";
    // remove@74
    f = "needRebuild";
    // remove@74
    f = "pshader";
    // remove@74
    f = "partIndex";
    // remove@74
    f = "particles";
    // remove@74
    f = "texture";
    // remove@74
    f = "colorGradient";
    // remove@74
    f = "amount";
    // remove@74
    f = "currentParts";
    // remove@74
    f = "ebounds";
    // remove@74
    f = "maxTime";
    // remove@74
    f = "lastMove";
    // remove@74
    // copy@78
    while (h3d.parts.$GpuPartGroup.FIELDS.copy().length > 0) {
      if (h3d.parts.$GpuPartGroup.FIELDS.copy().length <= 0) {
        f = null;
      }
      f = h3d.parts.$GpuPartGroup.FIELDS.copy().array[0];
      0++;
      // field@15987
      if ([missing expr] == 10) {
        // remove@74
      }
    }
    // closure : dyn_compare@16406
    // sort@68
    h3d.parts.$GpuPartGroup.FIELDS.sort([Unresolved closure function]);
    return h3d.parts.$GpuPartGroup.FIELDS;
  }
}

// <failed to decompile class h3d.parts.GpuPartGroup>

// <failed to decompile class h3d.parts.GpuParticles>

class h3d.parts.GpuPart {
  var index: Int;
  var x: Float;
  var y: Float;
  var z: Float;
  var w: Float;
  var sx: Float;
  var sy: Float;
  var sz: Float;
  var vx: Float;
  var vy: Float;
  var vz: Float;
  var time: Float;
  var life: Float;
  var initX: Float;
  var initY: Float;
  var deltaX: Float;
  var deltaY: Float;
  var next: h3d.parts.GpuPart;

  static function __constructor__(_: h3d.parts.GpuPart) {}

  function updatePos(gravity: Float, _: Float) {
    var t = time + this.time % this.life;
    this.x = this.sx + this.vx * t;
    this.y = this.sy + this.vy * t;
    this.z = this.sz + this.vz - gravity * t * t;
  }
}

