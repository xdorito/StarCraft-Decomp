// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd.$BlendShape extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$SkinSplit extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Position extends hl.Class {
  var QTMP: h3d.Quat;

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Property extends hl.Enum {
  var FourBonesByVertex: other;
  var HasCollider: other;
  var HasColliders: other;
  var HasCustomCollider: other;
  var HasExtraTextures: other;
  var HasLod: other;
  var Unused_HasMaterialFlags: other;

  dynamic function CameraFOVY(): other {
    return CameraFOVY(reg0);
  }
}

class hxd.fmt.hmd.$SkinJoint extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Skin extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Model extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$AnimationEvent extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$AnimationObject extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Animation extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Material extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Geometry extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$Data extends hl.Class {
  var CURRENT_VERSION: Int;

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd.$ResolveResult extends hl.Enum {
  var Empty: other;
  var Shapes: other;

  dynamic function Mesh(): other {
    return Mesh(reg0);
  }

  dynamic function ConvexHulls(): other {
    return ConvexHulls(reg0);
  }
}

class hxd.fmt.hmd.Model {
  var name: <none>;
  var props: hl.types.ArrayObj;
  var parent: Int;
  var follow: <none>;
  var position: hxd.fmt.hmd.Position;
  var geometry: Int;
  var materials: hl.types.ArrayBytes_Int;
  var skin: hxd.fmt.hmd.Skin;
  var lods: hl.types.ArrayBytes_Int;
  var collider: other;
  var colliders: hl.types.ArrayBytes_Int;

  static function __constructor__(_: hxd.fmt.hmd.Model) {}

  function getObjectName(): <none> {
    if (this.name == null) {
      return this.name;
    }
    var reg = new EReg@256("_*-*LOD0", "");
    // replace@614
    return reg.replace(this.name, "");
  }

  function isLOD(): Bool {
    if (this.name != null) {
      // indexOf@5
      if (0 <= this.name.indexOf("LOD", null)) {
        // indexOf@5
      }
    }
    if (0 > this.name.indexOf("LOD0", null)) {
    }
    return false;
  }

  function isLOD0(_: <none>): Bool {
    if (this.name != null) {
      // indexOf@5
      if (this.name.indexOf(modelName, null) != -1) {
        // indexOf@5
      }
    }
    if (this.name.indexOf("LOD0", null) != -1) {
    }
    return false;
  }

  function toLODName(_: Int): <none> {
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return this.name + "LOD" + i;
  }

  function getLODInfos(): other {
    var keyword = "LOD";
    if (this.name != null) {
    }
    if (this.name.length <= keyword.length) {
      return {lodLevel: -1, modelName: null};
    }
    // substr@8
    if (this.name.substr(0, keyword.length) == keyword) {
      // substr@8
      // parseInt@389
      var parsedInt = parseInt(this.name.substr(keyword.length, 1));
      if (parsedInt != null) {
        // substr@8
        // parseInt@389
        if (parseInt(this.name.substr(keyword.length + 1, 1)) != null) {
          // __add__@21
          // thrown@23
          throw thrown("Did not expect a second number after LOD in " + this.name)
        }
        // substr@8
        return {lodLevel: parsedInt, modelName: this.name.substr(keyword.length, null)};
      }
    }
    var maxCursor = this.name.length - keyword.length - 1;
    // substr@8
    if (this.name.substr(maxCursor, keyword.length) == keyword) {
      // charAt@2
      // parseInt@389
      parsedInt = parseInt(this.name.charAt(this.name.length - 1));
      if (parsedInt != null) {
        // substr@8
        return {lodLevel: parsedInt, modelName: this.name.substr(0, maxCursor)};
      }
    }
    return {lodLevel: -1, modelName: null};
  }

  function isCollider(): Bool {
    if (this.name == null) {
      return false;
    }
    // lastIndexOf@6
    var idx = this.name.lastIndexOf("_", null);
    if (0 > idx) {
      return false;
    }
    // substr@8
    // startsWith@15800
    return startsWith(this.name.substr(idx, null), "_Collider");
  }
}

class hxd.fmt.hmd.Position {
  var x: Float;
  var y: Float;
  var z: Float;
  var qx: Float;
  var qy: Float;
  var qz: Float;
  var sx: Float;
  var sy: Float;
  var sz: Float;
  static var QTMP: h3d.Quat;

  static function __constructor__(_: hxd.fmt.hmd.Position) {}

  function isIdentity(): Bool {
    if (this.x == 0) {
      if (this.y == 0) {
        if (this.z == 0) {
          if (this.qx == 0) {
            if (this.qy == 0) {
              if (this.qz == 0) {
                if (this.sx == 1) {
                  if (this.sy == 1) {
                  }
                }
              }
            }
          }
        }
      }
    }
    if (this.sz == 1) {
    }
    return false;
  }

  function loadQuaternion(_: h3d.Quat) {
    q.x = this.qx;
    q.y = this.qy;
    q.z = this.qz;
    // get_qw@4720
    q.w = this.get_qw();
  }

  function get_qw(): Float {
    var qw = 1 - this.qx * this.qx + this.qy * this.qy + this.qz * this.qz;
    // math_sqrt@15808
    return -math_sqrt(-qw);
    // math_sqrt@15808
    return math_sqrt(qw);
  }

  function toMatrix(_: other): h3d.MatrixImpl {
    postScale = if (postScale == null) {
      false;
    } else {
      postScale;
    };
    var m = new h3d.MatrixImpl@649();
    var q = hxd.fmt.hmd.$Position.QTMP;
    q.x = this.qx;
    q.y = this.qy;
    q.z = this.qz;
    // get_qw@4720
    q.w = this.get_qw();
    // toMatrix@4363
    if (postScale) {
      // translate@4157
      m.translate(this.x, this.y, this.z);
      // scale@4158
      m.scale(this.sx, this.sy, this.sz);
    } else {
      m._11 = m._11 * this.sx;
      m._12 = m._12 * this.sx;
      m._13 = m._13 * this.sx;
      m._21 = m._21 * this.sy;
      m._22 = m._22 * this.sy;
      m._23 = m._23 * this.sy;
      m._31 = m._31 * this.sz;
      m._32 = m._32 * this.sz;
      m._33 = m._33 * this.sz;
      // translate@4157
      m.translate(this.x, this.y, this.z);
    }
    return m;
  }
}

class hxd.fmt.hmd.$Collider extends hl.Class {

  dynamic function findMeshModel(name: <none>): hxd.fmt.hmd.Model {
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

  dynamic function resolveColliderType(model: hxd.fmt.hmd.Model, params: other, isDefaultParams: Bool, collisionThresholdHeight: other, collisionUseLowLod: other, noCollision: other): other {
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

class hxd.fmt.hmd.Data {
  var version: Int;
  var props: hl.types.ArrayObj;
  var geometries: hl.types.ArrayObj;
  var materials: hl.types.ArrayObj;
  var models: hl.types.ArrayObj;
  var animations: hl.types.ArrayObj;
  var shapes: hl.types.ArrayObj;
  var colliders: hl.types.ArrayObj;
  var dataPosition: Int;
  var data: haxe.io.Bytes;
  static var CURRENT_VERSION: Int;

  static function __constructor__(_: hxd.fmt.hmd.Data) {}
}

class hxd.fmt.hmd.$ConvexHullsCollider extends hl.Class {

  dynamic function tmpFile(): <none> {
    // getEnv@457
    var tmp = getEnv("TMPDIR");
    if (tmp == null) {
      // getEnv@457
      tmp = getEnv("TMP");
    }
    if (tmp == null) {
      // getEnv@457
      tmp = getEnv("TEMP");
    }
    if (tmp == null) {
      tmp = ".";
    }
    // __add__@21
    // __add__@21
    // getTime@418
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // random@386
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return tmp + "/" + name + __alloc__(ftos(now().getTime(), [missing expr]), [missing expr]) + "_" + random(16777216) + ".bin";
  }

  dynamic function __constructor__() {
    this.type = 0;
  }

  dynamic function buildConvexHulls(indexes: hl.types.ArrayBytes_Int, params: other): hl.types.ArrayObj {
    var vCount = vertices.length / 3;
    var triCount = indexes.length / 3;
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    var outputData = new haxe.io.BytesBuffer@814();
    if (outputData.pos + 4 > outputData.size) {
      // __expand@5199
      outputData.__expand(0);
    }
    outputData.b[outputData.pos] = vCount;
    outputData.pos = outputData.pos + 4;
    while (vCount > 0) {
      var idx = 0;
      idx++;
      if (vertices.length <= idx * 3) {
        var x = 0;
      }
      x = vertices.bytes[idx * 3 << 3];
      if (vertices.length <= idx * 3 + 1) {
        var y = 0;
      }
      y = vertices.bytes[idx * 3 + 1 << 3];
      if (vertices.length <= idx * 3 + 2) {
        var z = 0;
      }
      z = vertices.bytes[idx * 3 + 2 << 3];
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = x;
      outputData.pos = outputData.pos + 4;
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = y;
      outputData.pos = outputData.pos + 4;
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = z;
      outputData.pos = outputData.pos + 4;
    }
    if (outputData.pos + 4 > outputData.size) {
      // __expand@5199
      outputData.__expand(0);
    }
    outputData.b[outputData.pos] = triCount;
    outputData.pos = outputData.pos + 4;
    while (indexes.length > 0) {
      if (indexes.length <= 0) {
        idx = 0;
      }
      idx = indexes.bytes[0 << 2];
      0++;
      if (outputData.pos + 4 > outputData.size) {
        // __expand@5199
        outputData.__expand(0);
      }
      outputData.b[outputData.pos] = idx;
      outputData.pos = outputData.pos + 4;
    }
    // tmpFile@30428
    var fileName = tmpFile("vhacd_data");
    // __add__@21
    var outFile = fileName + ".out";
    // getBytes@5201
    // saveBytes@15995
    saveBytes(fileName, outputData.getBytes());
    try {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = "vhacd";
      alloc_array([missing expr], 5)[1] = fileName;
      alloc_array([missing expr], 5)[2] = outFile;
      // itos@24
      // __alloc__@16
      // __add__@21
      alloc_array([missing expr], 5)[3] = "" + params.maxConvexHulls;
      // itos@24
      // __alloc__@16
      // __add__@21
      alloc_array([missing expr], 5)[4] = "" + params.maxResolution;
      // <none>@334
      // command@459
      var ret = command("meshTools", <none>(alloc_array([missing expr], 5)));
    }
    ret = -1;
    if (ret != 0) {
      // deleteFile@447
      deleteFile(fileName);
      // thrown@23
      throw thrown("Failed to call 'meshTools' executable required to generate collision data. Please ensure it's in your PATH (see tools/meshTools for build)")
    }
    // getBytes@15993
    var bytes = getBytes(outFile);
    var i = 0;
    reg19++;
    // getInt32@361
    var convexHullCount = bytes.getInt32(i << 2);
    idx = 0;
    while (convexHullCount > idx) {
      idx++;
      reg36++;
      // getInt32@361
      var pointCount = bytes.getInt32(reg19 << 2);
      // alloc_bytes@14396
      // allocF64@57
      vertices = allocF64(alloc_bytes(0), 0);
      var _ = 0;
      while (pointCount > _) {
        _++;
        // getDouble@357
        x = bytes.getDouble(reg36 << 2);
        // push@166
        i = reg36 + 2;
        // getDouble@357
        y = bytes.getDouble(i << 2);
        // push@166
        i = i + 2;
        // getDouble@357
        z = bytes.getDouble(i << 2);
        // push@166
        i = i + 2;
      }
      reg37++;
      // getInt32@361
      var triangleCount = bytes.getInt32(i << 2);
      // alloc_bytes@14396
      // allocI32@53
      indexes = allocI32(alloc_bytes(0), 0);
      _ = 0;
      while (triangleCount > _) {
        _++;
        reg41++;
        // getInt32@361
        // push@302
        reg41++;
        // getInt32@361
        // push@302
        reg41++;
        // getInt32@361
        // push@302
      }
      // push@64
    }
    // deleteFile@447
    deleteFile(fileName);
    // deleteFile@447
    deleteFile(outFile);
    return out;
  }
}

class hxd.fmt.hmd.$MeshCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 1;
  }
}

class hxd.fmt.hmd.$GroupCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 2;
  }
}

class hxd.fmt.hmd.$SphereCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 3;
  }
}

class hxd.fmt.hmd.$BoxCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 4;
  }
}

class hxd.fmt.hmd.$CapsuleCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 5;
  }
}

class hxd.fmt.hmd.$CylinderCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 6;
  }
}

class hxd.fmt.hmd.$EmptyCollider extends hl.Class {

  dynamic function __constructor__() {
    this.type = 255;
  }
}

class hxd.fmt.hmd.Geometry {
  var props: hl.types.ArrayObj;
  var vertexCount: Int;
  var vertexFormat: hxd.BufferFormat;
  var vertexPosition: Int;
  var indexCounts: hl.types.ArrayBytes_Int;
  var indexPosition: Int;
  var bounds: h3d.col.Bounds;

  static function __constructor__(_: hxd.fmt.hmd.Geometry) {}

  function get_indexCount(): Int {
    var k = 0;
    while (this.indexCounts.length > 0) {
      if (this.indexCounts.length <= 0) {
        var i = 0;
      }
      i = this.indexCounts.bytes[0 << 2];
      0++;
      k = k + i;
    }
    return k;
  }
}

class hxd.fmt.hmd.AnimationObject {
  var name: <none>;
  var flags: Int;
  var props: hl.types.ArrayObj;

  static function __constructor__(_: hxd.fmt.hmd.AnimationObject) {}

  function getStride(): Int {
    var stride = 0;
    if (this.flags && 1 != 0) {
      stride = stride + 3;
    }
    if (this.flags && 2 != 0) {
      stride = stride + 3;
    }
    if (this.flags && 4 != 0) {
      stride = stride + 3;
    }
    if (this.flags && 8 != 0) {
      stride = stride + 2;
    }
    if (this.flags && 16 != 0) {
      stride++;
    }
    if (this.flags && 64 != 0) {
      stride = stride + this.props.length;
    }
    return stride;
  }
}

