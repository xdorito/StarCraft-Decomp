// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.DustWeather extends lib.GameAccess {
  var ship: ent.Ship;
  var dustFields: haxe.ds.EnumValueMap;
  var speedDust: hrt.prefab.fx.FXAnimation;
  var highSpeedEmitter: hrt.prefab.fx.EmitterObject;
  var speedDustRes: hrt.prefab.Resource;
  var noDustZones: hl.types.ArrayObj;
  var alphaCursor: Float;
  var lastPos: h3d.VectorImpl;

  static function __constructor__(_: gfx.DustWeather) {
    // alloc_array@333
    // <none>@334
    this.noDustZones = <none>(alloc_array([missing expr], 0));
    this.dustFields = new haxe.ds.EnumValueMap@2251();
  }

  function init() {
    // loadCache@11798
    this.speedDustRes = get_loader().loadCache("assets/fx/Ambiant/Space/SpaceDustMovement.fx", hrt.prefab.$Resource);
    // loadSpeedDust@13562
    this.loadSpeedDust();
    // loadCache@11798
    // loadCache@11798
    // toTexture@7802
    // loadField@13563
    this.loadField([unknown enum variant], get_loader().loadCache("assets/fx/Dust/Default/model.fbx", hxd.res.$Model), get_loader().loadCache("assets/fx/Dust/Default/texture.jpg", hxd.res.$Image).toTexture());
    if (null == null) {
    } else {
      // closure : <none>@28713
    }
    // getEntities@4954
    var asteroids = $Game._inst.getEntities(ent.$Asteroid, null.<none>, null);
    while (asteroids.length > 0) {
      if (asteroids.length <= 0) {
        var a = null;
      }
      a = asteroids.array[0];
      0++;
      // addFieldData@13564
      addFieldData(this, [unknown enum variant], new h3d.VectorImpl@664(a.x, a.y, a.z), 1200, 800, null);
    }
  }

  function addNoDustZone(y: Float, z: Float, rad: Float, _: Float) {
    // push@64
  }

  function isInNoDustZone(): Bool {
    if (this.ship.planet != null) {
    }
    return false;
  }

  function loadSpeedDust() {
    if (this.ship == null) {
      return;
    }
    if (this.speedDust != null) {
      if (this.speedDust != null) {
        if (this.speedDust.parent != null) {
          // removeChild@3915
          this.speedDust.parent.removeChild(this.speedDust);
        }
      }
    }
    // loadPrefab@13681
    var obj = $Game._inst.cache.loadPrefab(this.speedDustRes, null, this.ship.obj);
    // check@14
    if (hrt.prefab.fx.$FXAnimation.check(obj)) {
    }
    this.speedDust = null;
    // set_autoCull@6386
    while (this.speedDust.emitters.length > 0) {
      if (this.speedDust.emitters.length <= 0) {
      }
      0++;
      if (this.speedDust.emitters.array[0].name == "HighSpeed") {
        break;
      }
    }
    this.highSpeedEmitter = this.speedDust.emitters.array[0];
    this.lastPos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
  }

  function loadField(res: other, tex: hxd.res.Model, _: h3d.mat.Texture) {
    // get@13570
    var df = this.dustFields.get(id);
    if (df == null) {
      // alloc_array@333
      // <none>@334
      // alloc_array@333
      // <none>@334
      df = {datas: <none>(alloc_array([missing expr], 0)), fields: <none>(alloc_array([missing expr], 0))};
      // set@13569
      this.dustFields.set(id, df);
    }
    // loadModel@13674
    var model = $Game._inst.cache.loadModel(res);
    // getMeshes@3905
    var mesh = if (model.getMeshes(null).length <= 0) {
      null;
    } else {
      model.getMeshes(null).array[0];
    };
    // create@4645
    var mat = create(tex);
    var pf = new gfx.ParticleField@21470(mesh, mat, $Game._inst.s3d);
    pf.maxCount = 1000;
    pf.changed = true;
    pf.maxDist = 200;
    pf.changed = true;
    pf.cullRadius = 100;
    // push@64
  }

  function addFieldData(center: other, outerRad: h3d.VectorImpl, innerRad: Float, density: other, _: other) {
    density = if (density == null) {
      1;
    } else {
      density;
    };
    if (innerRad == null) {
      innerRad = outerRad;
    }
    // get@13570
    var df = this.dustFields.get(id);
    if (df != null) {
      // push@64
    }
  }

  function set_ship(_: ent.Ship): ent.Ship {
    this.ship = s;
    if (this.ship != null) {
      // loadSpeedDust@13562
      this.loadSpeedDust();
    }
    // iterator@13573
    var df = this.dustFields.iterator();
    while (df.hasNext()) {
      df = df.next();
      while (df.fields.length > 0) {
        if (df.fields.length <= 0) {
          var f = null;
        }
        f = df.fields.array[0];
        0++;
        f.objectOfFocus = this.ship.obj;
      }
    }
    return this.ship;
  }

  function onShipReleased() {
    this.alphaCursor = 0;
    // iterator@13573
    var df = this.dustFields.iterator();
    while (df.hasNext()) {
      df = df.next();
      while (df.fields.length > 0) {
        if (df.fields.length <= 0) {
          var f = null;
        }
        f = df.fields.array[0];
        0++;
        f.alpha = 0;
      }
    }
    if (this.speedDust != null) {
      this.speedDust.flags = this.speedDust.flags && 2 ^ -1;
    }
  }

  function getDensity(_: other): Float {
    var scenePos.x = $Game._inst.s3d.x;
    var scenePos.y = $Game._inst.s3d.y;
    var scenePos.z = $Game._inst.s3d.z;
    var _this.x = this.ship.x;
    var _this.y = this.ship.y;
    var _this.z = this.ship.z;
    var density = 0;
    while (df.datas.length > 0) {
      if (df.datas.length <= 0) {
        var data = null;
      }
      data = df.datas.array[0];
      0++;
      // math_sqrt@15808
      var dist = math_sqrt(data.center.x - _this.x * data.center.x - _this.x + data.center.y - _this.y * data.center.y - _this.y + data.center.z - _this.z * data.center.z - _this.z);
      density = 1 - dist - data.innerRad / data.outerRad - data.innerRad;
    }
    return density;
  }

  function update(_: Float) {
    // isInNoDustZone@13561
    if (this.isInNoDustZone()) {
    }
    this.alphaCursor = this.alphaCursor + dt;
    if (this.speedDust != null) {
      var fadeStart = $Const.ShipSpaceDustSpeedFadeInStart;
      var fadeEnd = $Const.ShipSpaceDustSpeedFadeInEnd;
    }
    var alpha = this.ship.maxSpeed * this.ship.thrust - fadeStart / fadeEnd - fadeStart;
    alpha = 0;
    if (this.highSpeedEmitter != null) {
      // getMaterials@3899
      while (this.highSpeedEmitter.getMaterials(null, null).length > 0) {
        if (this.highSpeedEmitter.getMaterials(null, null).length <= 0) {
          var m = null;
        }
        m = this.highSpeedEmitter.getMaterials(null, null).array[0];
        0++;
        m.mshader.color__.w = alpha * this.alphaCursor;
      }
    }
    var v = alpha * 1 + this.ship.boost;
    // setParameter@6381
    this.speedDust.setParameter("stretch", v);
    // setParameter@6381
    this.speedDust.setParameter("scale", v);
    // eval@17872
    // setParameter@6381
    this.speedDust.setParameter("Rate", eval($Const.ShipSpaceDustEmitRate, alpha * this.ship.thrust));
    if (this.speedDust.x != this.ship.maxSpeed * this.ship.thrust * $Const.ShipSpaceDustSpawnDistRatio) {
      if (true) {
        this.speedDust.flags = this.speedDust.flags || 1;
      } else {
        this.speedDust.flags = this.speedDust.flags && 1 ^ -1;
      }
      if (true) {
        if (this.speedDust.flags && 131072 != 0) {
          this.speedDust.flags = this.speedDust.flags || 262144;
        }
      }
    }
    this.speedDust.x = this.ship.maxSpeed * this.ship.thrust * $Const.ShipSpaceDustSpawnDistRatio;
    var pos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
    var dir = new h3d.VectorImpl@664(pos.x - this.lastPos.x * $Const.ShipSpaceDustSpeedRatio, pos.y - this.lastPos.y * $Const.ShipSpaceDustSpeedRatio, pos.z - this.lastPos.z * $Const.ShipSpaceDustSpeedRatio);
    this.lastPos = pos;
    var q = new h3d.Quat@656(null, null, null, null);
    if ($Game._inst.s3d.camera.directions == null) {
    }
    if ($Game._inst.s3d.camera.initFlag && 8 == 0) {
    }
    q = new h3d.Quat@656(dir, new h3d.VectorImpl@664(0, 0, 0));
    var e = this.highSpeedEmitter;
    while (e.particlesCount > 0) {
      var i = 0;
      i++;
      var p = e.particles[i];
      p.x = p.x + dir.x;
      p.y = p.y + dir.y;
      p.z = p.z + dir.z;
      p.qRot.x = q.x;
      p.qRot.y = q.y;
      p.qRot.z = q.z;
      p.qRot.w = q.w;
    }
    // iterator@13573
    var df = this.dustFields.iterator();
    while (df.hasNext()) {
      df = df.next();
      var fadeInStart = $Const.ShipSpaceDustSpeedFadeInStart;
      var fadeInEnd = $Const.ShipSpaceDustSpeedFadeInEnd;
      alpha = 1 - this.ship.maxSpeed * this.ship.thrust - fadeInStart / fadeInEnd - fadeInStart;
      // getDensity@13567
      var density = this.getDensity(df);
      while (df.fields.length > 0) {
        if (df.fields.length <= 0) {
          var f = null;
        }
        f = df.fields.array[0];
        0++;
        f.alpha = alpha * this.alphaCursor;
        f.density = density;
        // update@28718
        f.update(reg3);
      }
    }
  }
}

class gfx.$DustWeather extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.noDustZones = <none>(alloc_array([missing expr], 0));
    this.dustFields = new haxe.ds.EnumValueMap@2251();
  }
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

