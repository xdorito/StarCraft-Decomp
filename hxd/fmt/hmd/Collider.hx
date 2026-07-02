// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd.Collider {
  var type: Int;

  static function findMeshModel(d: hxd.fmt.hmd.Data, name: <none>): hxd.fmt.hmd.Model {
    if (name == null) {
      return null;
    }
    while (d.models.length > 0) {
      if (d.models.length <= 0) {
        var model = null;
      }
      model = d.models.array[0];
      0++;
      if (0 <= model.geometry) {
        if (model.name == name) {
          return model;
        }
      }
    }
    return null;
  }

  static function resolveColliderType(d: hxd.fmt.hmd.Data, model: hxd.fmt.hmd.Model, params: other, isDefaultParams: Bool, collisionThresholdHeight: other, collisionUseLowLod: other, noCollision: other): other {
    if (noCollision != null) {
    }
    if (!noCollision) {
    }
    if (params == null) {
      if (!isDefaultParams) {
        return [unknown enum variant];
      }
    }
    var dimension = if (isDefaultParams) {
      // getObjectName@4711
      // __add__@21
      // findMeshModel@4710
      var colliderModel = findMeshModel(d, model.getObjectName() + "_Collider");
      if (colliderModel != null) {
        return Mesh(colliderModel);
      }
      if (collisionThresholdHeight != null) {
        if (d.geometries.length <= model.geometry) {
        }
      }
      d.geometries.array[model.geometry].bounds.yMax - d.geometries.array[model.geometry].bounds.yMin;
    } else {
      d.geometries.array[model.geometry].bounds.xMax - d.geometries.array[model.geometry].bounds.xMin;
    };
    if (collisionThresholdHeight != null) {
      return [unknown enum variant];
    }
    if (collisionUseLowLod != null) {
      if (model.lods != null) {
        if (model.lods.length > 0) {
          if (model.lods.length <= model.lods.length - 1) {
          }
          if (d.models.length <= model.lods.bytes[0 << 2]) {
          }
          return Mesh(d.models.array[model.lods.bytes[0 << 2]]);
        }
      }
    }
    if (params != null) {
      // findMeshModel@4710
      colliderModel = if (findMeshModel(d, params.mesh) != null) {
        findMeshModel(d, params.mesh);
      } else {
        model;
      };
      if (params.precision != null) {
        return ConvexHulls(colliderModel);
      }
      if (params.mesh != null) {
        return Mesh(colliderModel);
      }
      if (params.shapes != null) {
        return [unknown enum variant];
      }
    }
    if (isDefaultParams) {
      return Mesh(colliderModel);
    }
    return null;
  }
}

