// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.TerrainUtils {

  static function isUnderwater(pos: h3d.VectorImpl, planet: ent.Planet, offset: other): Bool {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    if (planet.planetObj == null) {
      return false;
    }
    // hasWater@7398
    if (!planet.planetObj.hasWater()) {
      return false;
    }
    // math_sqrt@15808
    // getWaterRadius@7399
    return false;
  }

  static function getNormal(pos: h3d.VectorImpl, planet: ent.Planet): h3d.VectorImpl {
    // getOrbitCoordinatesFromPos@5497
    var coord = planet.getOrbitCoordinatesFromPos(pos);
    // getZLatLon@7381
    var dist = planet.planetObj.getZLatLon(coord.lat, coord.lon);
    // math_atan2@16707
    // getSmoothNormal@7380
    return getSmoothNormal(planet.planetObj, coord.lat, coord.lon, math_atan2(10, dist), null);
  }

  static function getSnappedTerrainPosition(entity: ent.Entity, planet: ent.Planet, heightOffset: other): h3d.VectorImpl {
    heightOffset = if (heightOffset == null) {
      0;
    } else {
      heightOffset;
    };
    // getSnappedTerrainPositionFromPos@22218
    return getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(entity.x, entity.y, entity.z), planet, heightOffset);
  }

  static function getSnappedTerrainPositionFromPos(pos: h3d.VectorImpl, planet: ent.Planet, heightOffset: other): h3d.VectorImpl {
    heightOffset = if (heightOffset == null) {
      0;
    } else {
      heightOffset;
    };
    var scenePos = new h3d.VectorImpl@664(pos.x + $Game._inst.s3d.x, pos.y + $Game._inst.s3d.y, pos.z + $Game._inst.s3d.z);
    // getZ@7379
    var hardZ = planet.planetObj.getZ(scenePos);
    // math_atan2@16707
    // getSmoothZ@7377
    var groundHeight = planet.planetObj.getSmoothZ(scenePos, math_atan2(10, hardZ), null);
    // math_sqrt@15808
    var distanceToGround = math_sqrt(pos.x - planet.x * pos.x - planet.x + pos.y - planet.y * pos.y - planet.y + pos.z - planet.z * pos.z - planet.z) - groundHeight;
    // math_sqrt@15808
    return new h3d.VectorImpl@664(pos.x + pos.x - planet.x * 1 / math_sqrt(0) * -distanceToGround + heightOffset, pos.y + pos.y - planet.y * 1 / math_sqrt(0) * -distanceToGround + heightOffset, pos.z + pos.z - planet.z * 1 / math_sqrt(0) * -distanceToGround + heightOffset);
  }

  static function getGroundMaterials(pos: h3d.VectorImpl, planet: ent.Planet): h3d.Vector4Impl {
    var scenePos = new h3d.VectorImpl@664(pos.x + $Game._inst.s3d.x, pos.y + $Game._inst.s3d.y, pos.z + $Game._inst.s3d.z);
    // getGroundMaterials@7385
    return planet.planetObj.getGroundMaterials(scenePos);
  }

  static function getGroundHeight(pos: h3d.VectorImpl, planet: ent.Planet): Float {
    var scenePos = new h3d.VectorImpl@664(pos.x + $Game._inst.s3d.x, pos.y + $Game._inst.s3d.y, pos.z + $Game._inst.s3d.z);
    // getZ@7379
    var hardZ = planet.planetObj.getZ(scenePos);
    // math_atan2@16707
    // getSmoothZ@7377
    return planet.planetObj.getSmoothZ(scenePos, math_atan2(10, hardZ), null);
  }

  static function getSphericalRotator(x: Float, y: Float): h3d.Quat {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(1, 0, 0, -y);
    var q2 = new h3d.Quat@656(null, null, null, null);
    q2 = new h3d.Quat@656(0, 1, 0, x);
    return q;
  }

  static function isBelowGround(pos: h3d.VectorImpl, planet: ent.Planet): Bool {
    if (planet.planetObj == null) {
      return false;
    }
    // getGroundDistance@28974
    return false;
  }

  static function getGroundDistance(pos: h3d.VectorImpl, planet: ent.Planet): Float {
    var scenePos = new h3d.VectorImpl@664(pos.x + $Game._inst.s3d.x, pos.y + $Game._inst.s3d.y, pos.z + $Game._inst.s3d.z);
    // getZ@7379
    var hardZ = planet.planetObj.getZ(scenePos);
    // math_atan2@16707
    // getSmoothZ@7377
    var groundHeight = planet.planetObj.getSmoothZ(scenePos, math_atan2(10, hardZ), null);
    // math_sqrt@15808
    return math_sqrt(pos.x - planet.x * pos.x - planet.x + pos.y - planet.y * pos.y - planet.y + pos.z - planet.z * pos.z - planet.z) - groundHeight;
  }
}

