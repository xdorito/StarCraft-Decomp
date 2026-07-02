// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$AsteroidHit extends hl.Class {

  dynamic function randomDir(): h3d.VectorImpl {
    // srand@20919
    // srand@20919
    // srand@20919
    // math_sqrt@15808
    return new h3d.VectorImpl@664(srand(1) * 1 / math_sqrt(0), srand(1) * 1 / math_sqrt(0), srand(1) * 1 / math_sqrt(0));
  }

  dynamic function __constructor__(hullDamage: ent.Ship, shieldDamage: Float, _: Float) {
    this.targetScale = 1;
    this.time = 0;
    this.duration = 1;
    this.ship = ship;
    this.hullDamage = hullDamage;
    this.shieldDamage = shieldDamage;
    // getRandomAsteroidObject@9228
    this.obj = this.getRandomAsteroidObject();
    // srand@20919
    if (this.obj.scaleX != this.obj.scaleX * 1 + srand(0.15)) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleX = this.obj.scaleX * 1 + srand(0.15);
    if (this.obj.scaleY != this.obj.scaleY * 1 + srand(0.15)) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleY = this.obj.scaleY * 1 + srand(0.15);
    if (this.obj.scaleZ != this.obj.scaleZ * 1 + srand(0.15)) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleZ = this.obj.scaleZ * 1 + srand(0.15);
    if (true) {
      this.obj.flags = this.obj.flags || 1;
    } else {
      this.obj.flags = this.obj.flags && 1 ^ -1;
    }
    if (true) {
      if (this.obj.flags && 131072 != 0) {
        this.obj.flags = this.obj.flags || 262144;
      }
    }
    this.targetScale = this.obj.scaleX;
    // addChild@3909
    $Game._inst.s3d.addChild(this.obj);
    // get_noHit@9227
    // pickRandomHitSegment@9233
    var segment = pickRandomHitSegment(ship, this.get_noHit());
    this.origin = segment.origin;
    this.hitPos = segment.hitPos;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var pos.x = ship.x + get_value(st.$State.CURRENT_MODE).0.s3d.x + this.origin.x;
    var pos.y = ship.y + get_value(st.$State.CURRENT_MODE).0.s3d.y + this.origin.y;
    var pos.z = ship.z + get_value(st.$State.CURRENT_MODE).0.s3d.z + this.origin.z;
    if (this.obj.x != pos.x) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = pos.x;
    if (this.obj.y != pos.y) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = pos.y;
    if (this.obj.z != pos.z) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = pos.z;
    // get_noHit@9227
    if (this.get_noHit()) {
      this.duration = this.duration + 0.5 + random() * 1.5;
    }
    var rd = randomDir();
    this.angularMotion = new h3d.Quat@656(null, null, null, null);
    var maxAngularMotion = 12.566370614359172;
  }

  dynamic function pickRandomHitSegment(noHit: other): other {
    if (noHit == null) {
    }
    var shipObj = ship.obj;
    if (shipObj == null) {
      return {hitPos: new h3d.VectorImpl@664(0, 0, 0), origin: new h3d.VectorImpl@664(randomDir().x * 50, randomDir().y * 50, randomDir().z * 50)};
    }
    var spawnDistanceFactor = 8;
    var shipBounds = shipObj.collideBox;
    var shipRadius = shipBounds.xMax - shipBounds.xMin / 2;
    var dir = randomDir();
    var originLocal = new h3d.VectorImpl@664(dir.x * shipRadius * spawnDistanceFactor, dir.y * shipRadius * spawnDistanceFactor, dir.z * shipRadius * spawnDistanceFactor);
    var hitPosLocal = new h3d.VectorImpl@664(0, 0, 0);
    if (false) {
      var q = new h3d.Quat@656(null, null, null, null);
      q = new h3d.Quat@656(originLocal, null);
      // toMatrix@4363
      var m = q.toMatrix(null);
      // srand@20919
      // rotateAxis@4160
      m.rotateAxis(new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w), srand(null) * 3.141592653589793);
      var dist = shipRadius * 1.2 + random() * 2;
    } else {
      // math_sqrt@15808
    }
    var avoidPos.x = m._21 * 1 / math_sqrt(0) * dist;
    var avoidPos.y = m._22 * 1 / math_sqrt(0) * dist;
    var avoidPos.z = m._23 * 1 / math_sqrt(0) * dist;
    hitPosLocal = new h3d.VectorImpl@664(avoidPos.x - originLocal.x * 2, avoidPos.y - originLocal.y * 2, avoidPos.z - originLocal.z * 2);
    var colIndex = random() * shipObj.collideBoxes.length;
    // getHitPos@8871
    hitPosLocal = ship.getHitPos(originLocal, colIndex);
    return {hitPos: hitPosLocal, origin: originLocal};
  }
}

class gfx.AsteroidHit extends lib.GameAccess {
  var hullDamage: Float;
  var shieldDamage: Float;
  var ship: ent.Ship;
  var obj: h3d.scene.Object;
  var duration: Float;
  var time: Float;
  var origin: h3d.VectorImpl;
  var hitPos: h3d.VectorImpl;
  var angularMotion: h3d.Quat;
  var targetScale: Float;

  static function randomDir(): h3d.VectorImpl {
    // srand@20919
    // srand@20919
    // srand@20919
    // math_sqrt@15808
    return new h3d.VectorImpl@664(srand(1) * 1 / math_sqrt(0), srand(1) * 1 / math_sqrt(0), srand(1) * 1 / math_sqrt(0));
  }

  static function __constructor__(ship: gfx.AsteroidHit, hullDamage: ent.Ship, shieldDamage: Float, _: Float) {
    this.targetScale = 1;
    this.time = 0;
    this.duration = 1;
    this.ship = ship;
    this.hullDamage = hullDamage;
    this.shieldDamage = shieldDamage;
    // getRandomAsteroidObject@9228
    this.obj = this.getRandomAsteroidObject();
    // srand@20919
    if (this.obj.scaleX != this.obj.scaleX * 1 + srand(0.15)) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleX = this.obj.scaleX * 1 + srand(0.15);
    if (this.obj.scaleY != this.obj.scaleY * 1 + srand(0.15)) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleY = this.obj.scaleY * 1 + srand(0.15);
    if (this.obj.scaleZ != this.obj.scaleZ * 1 + srand(0.15)) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleZ = this.obj.scaleZ * 1 + srand(0.15);
    if (true) {
      this.obj.flags = this.obj.flags || 1;
    } else {
      this.obj.flags = this.obj.flags && 1 ^ -1;
    }
    if (true) {
      if (this.obj.flags && 131072 != 0) {
        this.obj.flags = this.obj.flags || 262144;
      }
    }
    this.targetScale = this.obj.scaleX;
    // addChild@3909
    $Game._inst.s3d.addChild(this.obj);
    // get_noHit@9227
    // pickRandomHitSegment@9233
    var segment = pickRandomHitSegment(ship, this.get_noHit());
    this.origin = segment.origin;
    this.hitPos = segment.hitPos;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var pos.x = ship.x + get_value(st.$State.CURRENT_MODE).0.s3d.x + this.origin.x;
    var pos.y = ship.y + get_value(st.$State.CURRENT_MODE).0.s3d.y + this.origin.y;
    var pos.z = ship.z + get_value(st.$State.CURRENT_MODE).0.s3d.z + this.origin.z;
    if (this.obj.x != pos.x) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = pos.x;
    if (this.obj.y != pos.y) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = pos.y;
    if (this.obj.z != pos.z) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = pos.z;
    // get_noHit@9227
    if (this.get_noHit()) {
      this.duration = this.duration + 0.5 + random() * 1.5;
    }
    var rd = randomDir();
    this.angularMotion = new h3d.Quat@656(null, null, null, null);
    var maxAngularMotion = 12.566370614359172;
  }

  static function pickRandomHitSegment(ship: ent.Ship, noHit: other): other {
    if (noHit == null) {
    }
    var shipObj = ship.obj;
    if (shipObj == null) {
      return {hitPos: new h3d.VectorImpl@664(0, 0, 0), origin: new h3d.VectorImpl@664(randomDir().x * 50, randomDir().y * 50, randomDir().z * 50)};
    }
    var spawnDistanceFactor = 8;
    var shipBounds = shipObj.collideBox;
    var shipRadius = shipBounds.xMax - shipBounds.xMin / 2;
    var dir = randomDir();
    var originLocal = new h3d.VectorImpl@664(dir.x * shipRadius * spawnDistanceFactor, dir.y * shipRadius * spawnDistanceFactor, dir.z * shipRadius * spawnDistanceFactor);
    var hitPosLocal = new h3d.VectorImpl@664(0, 0, 0);
    if (false) {
      var q = new h3d.Quat@656(null, null, null, null);
      q = new h3d.Quat@656(originLocal, null);
      // toMatrix@4363
      var m = q.toMatrix(null);
      // srand@20919
      // rotateAxis@4160
      m.rotateAxis(new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w), srand(null) * 3.141592653589793);
      var dist = shipRadius * 1.2 + random() * 2;
    } else {
      // math_sqrt@15808
    }
    var avoidPos.x = m._21 * 1 / math_sqrt(0) * dist;
    var avoidPos.y = m._22 * 1 / math_sqrt(0) * dist;
    var avoidPos.z = m._23 * 1 / math_sqrt(0) * dist;
    hitPosLocal = new h3d.VectorImpl@664(avoidPos.x - originLocal.x * 2, avoidPos.y - originLocal.y * 2, avoidPos.z - originLocal.z * 2);
    var colIndex = random() * shipObj.collideBoxes.length;
    // getHitPos@8871
    hitPosLocal = ship.getHitPos(originLocal, colIndex);
    return {hitPos: hitPosLocal, origin: originLocal};
  }

  function get_noHit(): Bool {
    if (this.hullDamage == -1) {
    }
    if (this.shieldDamage == -1) {
    }
    return false;
  }

  function getRandomAsteroidObject(): h3d.scene.Object {
    // load@14468
    // toPrefab@11790
    var prefab = load($Const.AsteroidHitPrefab).toPrefab().reloadedVersion();
    if (null == null) {
    } else {
      // closure : <none>@28712
    }
    // findAll@4790
    var all = findAll(prefab, hrt.prefab.$Model, null.<none>, null, null);
    // random@386
    var asset = if (all.length <= random(all.length)) {
      null;
    } else {
      all.array[random(all.length)];
    };
    // load@14468
    // toModel@11784
    var model = load(asset.source).toModel();
    // loadModel@13674
    var obj = $Game._inst.cache.loadModel(model);
    if (obj.scaleX != asset.scaleX) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = asset.scaleX;
    if (obj.scaleY != asset.scaleY) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = asset.scaleY;
    if (obj.scaleZ != asset.scaleZ) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleZ = asset.scaleZ;
    return obj;
  }

  function update(_: Float) {
    if (this.obj == null) {
      return;
    }
    this.time = this.time + dt;
    var scaleRatio = 2 * this.time;
    if (this.obj.scaleX != scaleRatio * this.targetScale) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleX = scaleRatio * this.targetScale;
    if (this.obj.scaleY != scaleRatio * this.targetScale) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleY = scaleRatio * this.targetScale;
    if (this.obj.scaleZ != scaleRatio * this.targetScale) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleZ = scaleRatio * this.targetScale;
    if (true) {
      this.obj.flags = this.obj.flags || 1;
    } else {
      this.obj.flags = this.obj.flags && 1 ^ -1;
    }
    if (true) {
      if (this.obj.flags && 131072 != 0) {
        this.obj.flags = this.obj.flags || 262144;
      }
    }
    var relPos = new h3d.VectorImpl@664(0, 0, 0);
    relPos.x = this.origin.x + this.time / this.duration * this.hitPos.x - this.origin.x;
    relPos.y = this.origin.y + this.time / this.duration * this.hitPos.y - this.origin.y;
    relPos.z = this.origin.z + this.time / this.duration * this.hitPos.z - this.origin.z;
    var pos.x = this.ship.x + relPos.x;
    var pos.y = this.ship.y + relPos.y;
    var pos.z = this.ship.z + relPos.z;
    if (this.obj.x != pos.x) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = pos.x;
    if (this.obj.y != pos.y) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = pos.y;
    if (this.obj.z != pos.z) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = pos.z;
    // getRotationQuat@3952
    var rot = this.obj.getRotationQuat();
    // multiply@4352
    rot.multiply(this.angularMotion, rot);
    // setRotationQuat@3953
    this.obj.setRotationQuat(rot);
    if (this.ship.shieldGfx != null) {
      // contains@9237
    }
    if (false) {
      this.time = this.duration;
      this.hitPos = relPos;
    }
    // get_noHit@9227
    if (!this.get_noHit()) {
      // onTakeDamages@8959
      this.ship.onTakeDamages(this.hullDamage, this.shieldDamage, {hitPos: this.hitPos, origin: this.origin});
    }
    if (this.obj != null) {
      if (this.obj.parent != null) {
        // removeChild@3915
        this.obj.parent.removeChild(this.obj);
      }
    }
    this.obj = null;
  }

  function isDone(): Bool {
    if (this.obj == null) {
    }
    return false;
  }

  function dispose() {
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
      this.obj = null;
    }
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

