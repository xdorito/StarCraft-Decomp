// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d._Particles.$ParticleShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.has2DGradient__ = false;
    this.hasGradient__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

class h2d.$Particles extends hl.Class {
  var VERSION: Int;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onEnd == null) {
      // closure : onEnd@29248
      this.onEnd = this.onEnd;
    }
    // __constructor__@3463
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    this.pshader = new h2d._Particles.ParticleShader@5872();
    // addShader@3336
  }
}

class h2d.$ParticleGroup extends hl.Class {
  var FIELDS: hl.types.ArrayObj;

  dynamic function __constructor__(_: h2d.Particles) {
    this.rebuildOnChange = true;
    this.isRelative = true;
    this.animationRepeat = 1;
    this.frameDivisionY = 1;
    this.frameDivisionX = 1;
    this.frameCount = 0;
    this.fadePower = 1;
    this.fadeOut = 0.8;
    this.fadeIn = 0.2;
    this.rotAuto = false;
    this.rotSpeedRand = 0;
    this.rotSpeed = 0;
    this.rotInit = 0;
    this.gravityAngle = 0;
    this.gravity = 0;
    this.speedIncr = 0;
    this.speedRand = 0;
    this.speed = 50;
    this.lifeRand = 0;
    this.life = 1;
    this.sizeRand = 0;
    this.incrY = true;
    this.incrX = true;
    this.sizeIncr = 0;
    this.size = 1;
    this.emitDelay = 0;
    this.emitSync = 0;
    this.emitDirectionAsAngle = false;
    this.emitAngle = -0.5;
    this.emitDistY = 50;
    this.emitDist = 50;
    this.emitStartDist = 0;
    this.emitMode = [unknown enum variant];
    this.emitLoop = true;
    this.dy = 0;
    this.dx = 0;
    this.nparts = 100;
    this.blendMode = [unknown enum variant];
    this.sortMode = [unknown enum variant];
    this.enable = true;
    this.needRebuild = true;
    this.parts = p;
    this.batch = new h2d.SpriteBatch@5873(null, p);
    // set_visible@3102
    this.batch.hasRotationScale = true;
    this.batch.hasUpdate = true;
    this.texture = null;
    // makeTiles@29242
    this.makeTiles();
  }

  dynamic function getFields(): hl.types.ArrayObj {
    if (h2d.$ParticleGroup.FIELDS != null) {
      return h2d.$ParticleGroup.FIELDS;
    }
    // getInstanceFields@16373
    h2d.$ParticleGroup.FIELDS = getInstanceFields(h2d.$ParticleGroup);
    var f = "parts";
    // remove@74
    f = "pshader";
    // remove@74
    f = "batch";
    // remove@74
    f = "needRebuild";
    // remove@74
    f = "emitMode";
    // remove@74
    f = "sortMode";
    // remove@74
    f = "blendMode";
    // remove@74
    f = "texture";
    // remove@74
    f = "colorGradient";
    // remove@74
    f = "tiles";
    // remove@74
    // copy@78
    while (h2d.$ParticleGroup.FIELDS.copy().length > 0) {
      if (h2d.$ParticleGroup.FIELDS.copy().length <= 0) {
        f = null;
      }
      f = h2d.$ParticleGroup.FIELDS.copy().array[0];
      0++;
      // field@15987
      if ([missing expr] == 10) {
        // remove@74
      }
    }
    // closure : dyn_compare@16406
    // sort@68
    h2d.$ParticleGroup.FIELDS.sort([Unresolved closure function]);
    return h2d.$ParticleGroup.FIELDS;
  }
}

class h2d.ParticleGroup {
  var parts: h2d.Particles;
  var batch: h2d.SpriteBatch;
  var needRebuild: Bool;
  var tiles: hl.types.ArrayObj;
  var name: <none>;
  var enable: Bool;
  var sortMode: other;
  var blendMode: other;
  var nparts: Int;
  var dx: Int;
  var dy: Int;
  var emitLoop: Bool;
  var emitMode: other;
  var emitStartDist: Float;
  var emitDist: Float;
  var emitDistY: Float;
  var emitAngle: Float;
  var emitDirectionAsAngle: Bool;
  var emitSync: Float;
  var emitDelay: Float;
  var size: Float;
  var sizeIncr: Float;
  var incrX: Bool;
  var incrY: Bool;
  var sizeRand: Float;
  var life: Float;
  var lifeRand: Float;
  var speed: Float;
  var speedRand: Float;
  var speedIncr: Float;
  var gravity: Float;
  var gravityAngle: Float;
  var cosGravityAngle: Float;
  var sinGravityAngle: Float;
  var rotInit: Float;
  var rotSpeed: Float;
  var rotSpeedRand: Float;
  var rotAuto: Bool;
  var fadeIn: Float;
  var fadeOut: Float;
  var fadePower: Float;
  var frameCount: Int;
  var frameDivisionX: Int;
  var frameDivisionY: Int;
  var animationRepeat: Float;
  var texture: h3d.mat.Texture;
  var colorGradient: h3d.mat.Texture;
  var isRelative: Bool;
  var rebuildOnChange: Bool;
  static var FIELDS: hl.types.ArrayObj;

  static function __constructor__(p: h2d.ParticleGroup, _: h2d.Particles) {
    this.rebuildOnChange = true;
    this.isRelative = true;
    this.animationRepeat = 1;
    this.frameDivisionY = 1;
    this.frameDivisionX = 1;
    this.frameCount = 0;
    this.fadePower = 1;
    this.fadeOut = 0.8;
    this.fadeIn = 0.2;
    this.rotAuto = false;
    this.rotSpeedRand = 0;
    this.rotSpeed = 0;
    this.rotInit = 0;
    this.gravityAngle = 0;
    this.gravity = 0;
    this.speedIncr = 0;
    this.speedRand = 0;
    this.speed = 50;
    this.lifeRand = 0;
    this.life = 1;
    this.sizeRand = 0;
    this.incrY = true;
    this.incrX = true;
    this.sizeIncr = 0;
    this.size = 1;
    this.emitDelay = 0;
    this.emitSync = 0;
    this.emitDirectionAsAngle = false;
    this.emitAngle = -0.5;
    this.emitDistY = 50;
    this.emitDist = 50;
    this.emitStartDist = 0;
    this.emitMode = [unknown enum variant];
    this.emitLoop = true;
    this.dy = 0;
    this.dx = 0;
    this.nparts = 100;
    this.blendMode = [unknown enum variant];
    this.sortMode = [unknown enum variant];
    this.enable = true;
    this.needRebuild = true;
    this.parts = p;
    this.batch = new h2d.SpriteBatch@5873(null, p);
    // set_visible@3102
    this.batch.hasRotationScale = true;
    this.batch.hasUpdate = true;
    this.texture = null;
    // makeTiles@29242
    this.makeTiles();
  }

  static function getFields(inst: h2d.ParticleGroup): hl.types.ArrayObj {
    if (h2d.$ParticleGroup.FIELDS != null) {
      return h2d.$ParticleGroup.FIELDS;
    }
    // getInstanceFields@16373
    h2d.$ParticleGroup.FIELDS = getInstanceFields(h2d.$ParticleGroup);
    var f = "parts";
    // remove@74
    f = "pshader";
    // remove@74
    f = "batch";
    // remove@74
    f = "needRebuild";
    // remove@74
    f = "emitMode";
    // remove@74
    f = "sortMode";
    // remove@74
    f = "blendMode";
    // remove@74
    f = "texture";
    // remove@74
    f = "colorGradient";
    // remove@74
    f = "tiles";
    // remove@74
    // copy@78
    while (h2d.$ParticleGroup.FIELDS.copy().length > 0) {
      if (h2d.$ParticleGroup.FIELDS.copy().length <= 0) {
        f = null;
      }
      f = h2d.$ParticleGroup.FIELDS.copy().array[0];
      0++;
      // field@15987
      if ([missing expr] == 10) {
        // remove@74
      }
    }
    // closure : dyn_compare@16406
    // sort@68
    h2d.$ParticleGroup.FIELDS.sort([Unresolved closure function]);
    return h2d.$ParticleGroup.FIELDS;
  }

  function set_enable(_: Bool): Bool {
    this.enable = v;
    if (!v) {
      // clear@14059
      this.batch.clear();
      this.needRebuild = true;
    }
    return v;
  }

  function set_sortMode(_: other): other {
    this.needRebuild = true;
    this.sortMode = v;
    return v;
  }

  function set_blendMode(_: other): other {
    this.batch.blendMode = v;
    this.blendMode = v;
    return v;
  }

  function set_size(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.size = v;
    return v;
  }

  function set_sizeRand(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.sizeRand = v;
    return v;
  }

  function set_sizeIncr(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.sizeIncr = v;
    return v;
  }

  function set_incrX(_: Bool): Bool {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.incrX = v;
    return v;
  }

  function set_incrY(_: Bool): Bool {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.incrY = v;
    return v;
  }

  function set_speed(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.speed = v;
    return v;
  }

  function set_speedIncr(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.speedIncr = v;
    return v;
  }

  function set_gravity(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.gravity = v;
    return v;
  }

  function set_gravityAngle(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    // math_cos@16700
    this.cosGravityAngle = math_cos(v * $Math.PI * 0.5);
    // math_sin@16701
    this.sinGravityAngle = math_sin(v * $Math.PI * 0.5);
    this.gravityAngle = v;
    return v;
  }

  function set_speedRand(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.speedRand = v;
    return v;
  }

  function set_life(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.life = v;
    return v;
  }

  function set_lifeRand(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.lifeRand = v;
    return v;
  }

  function set_nparts(_: Int): Int {
    this.needRebuild = true;
    this.nparts = n;
    return n;
  }

  function set_dx(_: Int): Int {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.dx = v;
    return v;
  }

  function set_dy(_: Int): Int {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.dy = v;
    return v;
  }

  function set_emitLoop(_: Bool): Bool {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitLoop = v;
    return v;
  }

  function set_emitMode(_: other): other {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitMode = v;
    return v;
  }

  function set_emitStartDist(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitStartDist = v;
    return v;
  }

  function set_emitDist(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitDist = v;
    return v;
  }

  function set_emitDistY(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitDistY = v;
    return v;
  }

  function set_emitAngle(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitAngle = v;
    return v;
  }

  function set_emitDirectionAsAngle(_: Bool): Bool {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitDirectionAsAngle = v;
    return v;
  }

  function set_emitSync(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitSync = v;
    return v;
  }

  function set_emitDelay(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitDelay = v;
    return v;
  }

  function set_rotInit(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.rotInit = v;
    return v;
  }

  function set_rotSpeed(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.rotSpeed = v;
    return v;
  }

  function set_rotSpeedRand(_: Float): Float {
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.rotSpeedRand = v;
    return v;
  }

  function set_texture(_: h3d.mat.Texture): h3d.mat.Texture {
    this.texture = t;
    // makeTiles@29242
    this.makeTiles();
    return t;
  }

  function set_colorGradient(_: h3d.mat.Texture): h3d.mat.Texture {
    this.colorGradient = t;
    return t;
  }

  function set_frameCount(_: Int): Int {
    this.frameCount = v;
    // makeTiles@29242
    this.makeTiles();
    return v;
  }

  function set_frameDivisionX(_: Int): Int {
    this.frameDivisionX = v;
    // makeTiles@29242
    this.makeTiles();
    return v;
  }

  function set_frameDivisionY(_: Int): Int {
    this.frameDivisionY = v;
    // makeTiles@29242
    this.makeTiles();
    return v;
  }

  function set_animationRepeat(_: Float): Float {
    this.animationRepeat = v;
    return v;
  }

  function set_isRelative(_: Bool): Bool {
    this.needRebuild = true;
    this.isRelative = v;
    return v;
  }

  function makeTiles() {
    if (h3d.$Engine.CURRENT == null) {
      // alloc_array@333
      // <none>@334
      this.tiles = <none>(alloc_array([missing expr], 0));
      this.needRebuild = true;
      return;
    }
    var t = if (this.texture == null) {
      // fromColor@8485
      fromColor(16777215, 16, 16, null);
    } else {
      // fromTexture@8488
      fromTexture(this.texture);
    };
    this.batch.tile = t;
    var dx = t.width / this.frameDivisionX;
    var dy = t.height / this.frameDivisionY;
    // alloc_array@333
    // <none>@334
    while (this.frameDivisionY > 0) {
      var y = 0;
      y++;
      while (this.frameDivisionX > 0) {
        var x = 0;
        x++;
        if (this.frameCount != 0) {
        }
        if (this.frameCount > y * this.frameDivisionX + x) {
          // sub@8464
          // push@64
        }
      }
    }
    this.tiles = <none>(alloc_array([missing expr], 0));
    this.needRebuild = true;
  }

  function rebuild() {
    this.needRebuild = false;
    // clear@14059
    this.batch.clear();
    var i = 0;
    while (this.nparts > i) {
      i++;
      var p = new h2d._Particles.Particle@21931(this);
      // add@14058
      // init@29244
      this.init(p);
    }
  }

  function init(_: h2d._Particles.Particle) {
    // srand@20919
    var size = this.size * 1 + srand(null) * this.sizeRand;
    // srand@20919
    var rot = srand(null) * $Math.PI * this.rotInit;
    // srand@20919
    var vrot = this.rotSpeed * 1 + random() * this.rotSpeedRand * 1;
    // srand@20919
    var life = this.life * 1 + srand(null) * this.lifeRand;
    var delay = random() * life * 1 - this.emitSync + this.emitDelay;
    // srand@20919
    var speed = this.speed * 1 + srand(null) * this.speedRand;
    if (this.life == 0) {
      life = 10000000000;
    }
    p.x = this.dx;
    p.y = this.dy;
    switch (this.emitMode.constructorIndex) {
      case 0:
        // srand@20919
        p.vx = srand(null);
        // srand@20919
        p.vy = srand(null);
        // math_sqrt@15808
        speed = speed * 1 / math_sqrt(p.vx * p.vx + p.vy * p.vy);
        var r = this.emitStartDist + this.emitDist * random();
        p.x = p.x + p.vx * r;
        p.y = p.y + p.vy * r;
      case 1:
        if (this.emitAngle == 0) {
          p.vx = 0;
          p.vy = 0;
        } else {
          var theta = random() * $Math.PI * 2;
          // srand@20919
          var phi = this.emitAngle * 0.5 * $Math.PI * srand(null);
          phi = phi + $Math.PI;
          // math_sin@16701
          // math_cos@16700
          p.vx = math_sin(phi) * math_cos(theta);
          // math_cos@16700
          p.vy = math_cos(phi);
        }
        r = this.emitStartDist + this.emitDist * random();
        p.x = p.x + p.vx * r;
        p.y = p.y + p.vy * r;
      case 2:
        // srand@20919
        p.vx = srand(null);
        // srand@20919
        p.vy = srand(null);
        // srand@20919
        p.x = p.x + this.emitDist * srand(null);
        // srand@20919
        p.y = p.y + this.emitDistY * srand(null);
        var a = this.emitAngle * 0.5 * $Math.PI;
        a = a + $Math.PI;
        // math_cos@16700
        var cosA = math_cos(a);
        // math_sin@16701
        var sinA = math_sin(a);
        var xx = cosA * p.x - this.dx - sinA * p.y - this.dy + this.dx;
        var yy = sinA * p.x - this.dx + cosA * p.y - this.dy + this.dy;
        p.x = xx;
        p.y = yy;
      case 3:
        // math_abs@16696
        speed = math_abs(speed);
        // math_cos@16700
        p.vx = math_cos(this.emitAngle);
        // math_sin@16701
        p.vy = math_sin(this.emitAngle);
        r = this.emitStartDist + this.emitDist * random();
        // math_cos@16700
        p.x = p.x + r * math_cos(this.emitAngle - $Math.PI / 2);
        // math_sin@16701
        p.y = p.y + r * math_sin(this.emitAngle - $Math.PI / 2);
    }
    p.scaleY = size;
    p.scaleX = size;
    p.rotation = rot;
    p.vSize = this.sizeIncr;
    p.vr = vrot;
    if (this.animationRepeat == 0) {
      // random@386
      if (this.tiles.length <= random(this.tiles.length)) {
      }
    } else {
      if (this.tiles.length <= 0) {
      }
    }
    p.t = this.tiles.array[0];
    p.delay = delay;
    p.vx = p.vx * speed;
    p.vy = p.vy * speed;
    p.life = 0;
    p.maxLife = life;
    rot = if (this.emitDirectionAsAngle) {
      // math_atan2@16707
      math_atan2(p.vy, p.vx);
    } else {
      // srand@20919
      srand(null) * $Math.PI * this.rotInit;
    };
    p.rotation = rot;
    if (!this.isRelative) {
      var parts = this.parts;
      var px = p.x;
      p.x = px * parts.matA + p.y * parts.matC + parts.absX;
      p.y = px * parts.matB + p.y * parts.matD + parts.absY;
      // math_sqrt@15808
      p.scaleX = math_sqrt(parts.matA * parts.matA + parts.matC * parts.matC) * size;
      // math_sqrt@15808
      p.scaleY = math_sqrt(parts.matB * parts.matB + parts.matD * parts.matD) * size;
      // math_atan2@16707
      rot = math_atan2(parts.matB / p.scaleY, parts.matA / p.scaleX);
      p.rotation = p.rotation + rot;
      // math_cos@16700
      var cos = math_cos(rot);
      // math_sin@16701
      var sin = math_sin(rot);
      px = p.vx;
      p.vx = px * cos - p.vy * sin;
      p.vy = px * sin + p.vy * cos;
    }
  }

  function save(): Dynamic {
    var o = new dynobj@10325();
    // getFields@29258
    while (getFields(this).length > 0) {
      if (getFields(this).length <= 0) {
        var f = null;
      }
      f = getFields(this).array[0];
      0++;
      // field@15987
      // setField@15989
      setField(o, f, field(this, f));
    }
    // enumConstructor@16378
    o["emitMode"] = enumConstructor(this.emitMode);
    // enumConstructor@16378
    o["sortMode"] = enumConstructor(this.sortMode);
    // enumConstructor@16378
    o["blendMode"] = enumConstructor(this.blendMode);
    if (this.texture != null) {
      o["texture"] = this.texture.name;
    }
    if (this.colorGradient != null) {
      o["colorGradient"] = this.colorGradient.name;
    }
    return o;
  }

  function load(o: Int, _: Dynamic) {
    // getFields@29258
    while (getFields(this).length > 0) {
      if (getFields(this).length <= 0) {
        var f = null;
      }
      f = getFields(this).array[0];
      0++;
      // hasField@15988
      if (hasField(o, f)) {
        // field@15987
        // setProperty@16405
        setProperty(this, f, field(o, f));
      }
    }
    // createEnum@16345
    if (this.rebuildOnChange) {
      this.needRebuild = true;
    }
    this.emitMode = createEnum(h2d.$PartEmitMode, o["emitMode"], null);
    // createEnum@16345
    this.needRebuild = true;
    this.sortMode = createEnum(h2d.$PartSortMode, o["sortMode"], null);
    // createEnum@16345
    this.batch.blendMode = createEnum(h2d.$BlendMode, o["blendMode"], null);
    this.blendMode = createEnum(h2d.$BlendMode, o["blendMode"], null);
    if (o["texture"] != null) {
      // loadTexture@29247
      this.texture = this.parts.loadTexture(o["texture"]);
      // makeTiles@29242
      this.makeTiles();
    }
    if (o["colorGradient"] != null) {
      // loadTexture@29247
      this.colorGradient = this.parts.loadTexture(o["colorGradient"]);
    }
  }
}

class h2d.Particles extends h2d.Drawable {
  var groups: hl.types.ArrayObj;
  var resourcePath: <none>;
  var hideProps: Dynamic;
  var pshader: h2d._Particles.ParticleShader;
  static var VERSION: Int;

  dynamic function onEnd() {
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      g.needRebuild = true;
    }
  }

  static function __constructor__(parent: h2d.Particles, _: h2d.Object) {
    if (this.onEnd == null) {
      // closure : onEnd@29248
      this.onEnd = this.onEnd;
    }
    // __constructor__@3463
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    this.pshader = new h2d._Particles.ParticleShader@5872();
    // addShader@3336
  }

  function loadTexture(_: <none>): h3d.mat.Texture {
    // load@11797
    // toTexture@11785
    return hxd.res.$Loader.currentInstance.load(path).toTexture();
  }

  function save(): Dynamic {
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      // save@29245
      // push@559
    }
    var obj = {groups: alloc(<none>(alloc_array([missing expr], 0)), true), type: "particles2D", version: 1};
    if (this.hideProps != null) {
      obj["hide"] = this.hideProps;
    }
    return obj;
  }

  function load(resourcePath: Dynamic, _: <none>) {
    this.resourcePath = resourcePath;
    if (o["version"] != 0) {
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Unsupported version " + string(o["version"]))
    while (o["groups"].get_length() > 0) {
      // get_length@552
      var g = o["groups"].array(0);
      0++;
      // addGroup@29251
      // load@29246
      this.addGroup(null, null).load(o["version"], g);
    }
    this.hideProps = o["hide"];
  }

  function addGroup(index: h2d.ParticleGroup, _: other): h2d.ParticleGroup {
    if (g == null) {
      g = new h2d.ParticleGroup@5870(this);
    }
    if (g.name == null) {
      // itos@24
      // __alloc__@16
      // __add__@21
      g.name = "Group#" + this.groups.length + 1;
    }
    if (index == null) {
      index = this.groups.length;
    }
    // insert@72
    this.groups.insert(index, g);
    return g;
  }

  function removeGroup(_: h2d.ParticleGroup) {
    // indexOf@75
    var idx = this.groups.indexOf(g, null);
    if (0 > idx) {
      return;
    }
    // splice@69
  }

  function getGroup(_: <none>): h2d.ParticleGroup {
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      if (g.name == name) {
        return g;
      }
    }
    return null;
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    var hasPart = false;
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      if (g.needRebuild) {
        if (g.enable) {
          // rebuild@29243
          g.rebuild();
        }
      }
      if (g.batch.first != null) {
        hasPart = true;
      }
    }
    if (!hasPart) {
      this.onEnd();
    }
  }

  function draw(_: h2d.RenderContext) {
    var old = this.blendMode;
    var realX = this.absX;
    var realY = this.absY;
    var realA = this.matA;
    var realB = this.matB;
    var realC = this.matC;
    var realD = this.matD;
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      if (g.enable) {
        this.pshader.gradient__ = g.colorGradient;
        this.pshader.constModified = true;
        if (g.colorGradient != null) {
          if (g.colorGradient.height == 1) {
          }
        }
        this.pshader.hasGradient__ = false;
        this.pshader.constModified = true;
        if (g.colorGradient != null) {
          if (g.colorGradient.height > 1) {
          }
        }
        this.pshader.has2DGradient__ = false;
        this.blendMode = g.batch.blendMode;
        if (g.isRelative) {
          // drawWith@14066
          g.batch.drawWith(ctx, this);
        }
        this.matA = 1;
        this.matB = 0;
        this.matC = 0;
        this.matD = 1;
        this.absX = 0;
        this.absY = 0;
        // drawWith@14066
        g.batch.drawWith(ctx, this);
        this.matA = realA;
        this.matB = realB;
        this.matC = realC;
        this.matD = realD;
        this.absX = realX;
        this.absY = realY;
      }
    }
    this.blendMode = old;
  }

  function getGroups(): haxe.iterators.ArrayIterator {
    return new haxe.iterators.ArrayIterator@8845(this.groups);
  }
}

class h2d._Particles.$Particle extends hl.Class {

  dynamic function __constructor__(_: h2d.ParticleGroup) {
    // __constructor__@14075
    __constructor__(this, null);
    this.group = group;
  }
}

class h2d._Particles.Particle extends h2d.BatchElement {
  var group: h2d.ParticleGroup;
  var vx: Float;
  var vy: Float;
  var vSize: Float;
  var vr: Float;
  var maxLife: Float;
  var life: Float;
  var delay: Float;

  static function __constructor__(group: h2d._Particles.Particle, _: h2d.ParticleGroup) {
    // __constructor__@14075
    __constructor__(this, null);
    this.group = group;
  }

  function update(_: Float): Bool {
    this.delay = this.delay - et;
    this.visible = true;
    this.visible = false;
    return true;
    // math_pow@620
    var dv = math_pow(1 + this.group.speedIncr, et);
    this.vx = this.vx * dv;
    this.vy = this.vy * dv;
    this.vx = this.vx + this.group.gravity * et * this.group.sinGravityAngle;
    this.vy = this.vy + this.group.gravity * et * this.group.cosGravityAngle;
    this.x = this.x + this.vx * et;
    this.y = this.y + this.vy * et;
    this.life = this.life + et;
    if (this.group.rotAuto) {
      // math_atan2@16707
      this.rotation = math_atan2(this.vy, this.vx) + this.life * this.vr + this.group.rotInit * $Math.PI;
    } else {
      this.rotation = this.rotation + this.vr * et;
    }
    if (this.group.incrX) {
      // math_pow@620
      this.scaleX = this.scaleX * math_pow(1 + this.vSize, et);
    }
    if (this.group.incrY) {
      // math_pow@620
      this.scaleY = this.scaleY * math_pow(1 + this.vSize, et);
    }
    var t = this.life / this.maxLife;
    // math_pow@620
    this.a = math_pow(t / this.group.fadeIn, this.group.fadePower);
    // math_pow@620
    this.a = math_pow(1 - t / 1 - this.group.fadeOut, this.group.fadePower);
    this.a = 1;
    this.r = t;
    if (this.group.tiles.length <= t * this.group.tiles.length * this.group.animationRepeat % this.group.tiles.length) {
    }
    this.t = this.group.tiles.array[t * this.group.tiles.length * this.group.animationRepeat % this.group.tiles.length];
    if (this.group.emitLoop) {
      // init@29244
      this.group.init(this);
      this.delay = 0;
    } else {
      return false;
    }
    return true;
  }
}

