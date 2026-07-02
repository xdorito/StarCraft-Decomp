// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$SplineMesh extends hl.Class {
  var SPLINE_FMT: hxd.BufferFormat;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.meshMaterial = null;
    this.meshPrimitive = null;
    this.previewRadius = 2;
    this.previewPointCount = 16;
    this.spacing = 2;
    this.count = 2;
    this.thickness = 2;
    this.subdivision = 0;
    this.scaleUVx = 1;
    this.scaleUVy = 1;
    this.spline = null;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$SplineMesh.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 25)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleUVy", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleUVx", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "subdivision", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[3] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "thickness", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[4] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "count", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[5] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "spacing", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[6] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "previewPointCount", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[7] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "previewRadius", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 25)[18] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 25)[19] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 25)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$SplineMesh.serializablePropsFields = <none>(alloc_array([missing expr], 25));
    }
    return hrt.prefab.l3d.$SplineMesh.serializablePropsFields;
  }
}

class hrt.prefab.l3d.$SplineUV extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.l3d.$SplineMeshObject extends hl.Class {

  dynamic function __constructor__(primitive: hrt.prefab.l3d.Spline, parent: h3d.prim.Primitive, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, primitive, null, parent);
    this.spline = spline;
    // addShader@3472
  }
}

class hrt.prefab.l3d.SplineMesh extends hrt.prefab.Object3D {
  var spline: hrt.prefab.l3d.Spline;
  var scaleUVy: Float;
  var scaleUVx: Float;
  var subdivision: Int;
  var thickness: Float;
  var count: Int;
  var spacing: Float;
  var previewPointCount: Int;
  var previewRadius: Int;
  var meshPrimitive: h3d.prim.RawPrimitive;
  var meshMaterial: h3d.mat.Material;
  var vertexPerPoint: Int;
  static var SPLINE_FMT: hxd.BufferFormat;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.SplineMesh, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.meshMaterial = null;
    this.meshPrimitive = null;
    this.previewRadius = 2;
    this.previewPointCount = 16;
    this.spacing = 2;
    this.count = 2;
    this.thickness = 2;
    this.subdivision = 0;
    this.scaleUVx = 1;
    this.scaleUVy = 1;
    this.spline = null;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$SplineMesh.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 25)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleUVy", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleUVx", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "subdivision", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[3] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "thickness", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[4] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "count", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[5] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "spacing", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[6] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "previewPointCount", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[7] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "previewRadius", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 25)[18] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 25)[19] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 25)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$SplineMesh.serializablePropsFields = <none>(alloc_array([missing expr], 25));
    }
    return hrt.prefab.l3d.$SplineMesh.serializablePropsFields;
  }

  function get_spline(): hrt.prefab.l3d.Spline {
    if (this.spline == null) {
      if (null == null) {
      } else {
        // closure : <none>@33545
      }
      // findParent@4791
      this.spline = findParent(this, hrt.prefab.l3d.$Spline, null.<none>, false, true);
    }
    return this.spline;
  }

  function get_vertexPerPoint(): Int {
    return this.subdivision + 4;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new hrt.prefab.l3d.SplineMeshObject@27722([missing expr], null, parent3d);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // disposeSplineMesh@33506
    this.disposeSplineMesh();
    // get_spline@33498
    if (this.get_spline() != null) {
      // get_spline@33498
      // get_samples@28205
    }
    if (this.get_spline().get_samples() == null) {
      // computeDefaultSplineMesh@33504
      this.computeDefaultSplineMesh();
    } else {
      // computeSplineMesh@33505
      this.computeSplineMesh();
    }
  }

  function getLocalPoints(): hl.types.ArrayBytes_Float {
    // get_vertexPerPoint@33499
    var vertexPerPoint = this.get_vertexPerPoint();
    // alloc_bytes@14396
    // allocF64@57
    var localPoints = allocF64(alloc_bytes(0), 0);
    // resize@185
    localPoints.resize(3 * vertexPerPoint);
    var angle = 0;
    var stepAngle = 360 / vertexPerPoint - 1 * 3.141592653589793 / 180;
    while (vertexPerPoint > 0) {
      var i = 0;
      i++;
      // math_sin@16701
      if (localPoints.length <= i * 3) {
        // __expand@196
        localPoints.__expand(i * 3);
      }
      localPoints.bytes[i * 3 << 3] = math_sin(angle) * this.thickness;
      // math_cos@16700
      if (localPoints.length <= i * 3 + 1) {
        // __expand@196
        localPoints.__expand(i * 3 + 1);
      }
      localPoints.bytes[i * 3 + 1 << 3] = math_cos(angle) * this.thickness;
      if (localPoints.length <= i * 3 + 2) {
        // __expand@196
        localPoints.__expand(i * 3 + 2);
      }
      localPoints.bytes[i * 3 + 2 << 3] = angle / 6.283185307179586;
      angle = angle + stepAngle;
    }
    return localPoints;
  }

  function fillPoint(dataPos: hl.types.ArrayBytes_hl_F32, localPoints: Int, trs: hl.types.ArrayBytes_Float, uvX: h3d.MatrixImpl, bounds: Float, _: h3d.col.Bounds) {
    // get_vertexPerPoint@33499
    var vertexPerPoint = this.get_vertexPerPoint();
    while (vertexPerPoint > 0) {
      var i = 0;
      i++;
      var pos.x = 0;
      if (localPoints.length <= i * 3) {
        var pos.y = 0;
      }
      pos.y = localPoints.bytes[i * 3 << 3];
      if (localPoints.length <= i * 3 + 1) {
        var pos.z = 0;
      }
      pos.z = localPoints.bytes[i * 3 + 1 << 3];
      pos.x = pos.x * trs._11 + pos.y * trs._21 + pos.z * trs._31 + trs._41;
      pos.y = pos.x * trs._12 + pos.y * trs._22 + pos.z * trs._32 + trs._42;
      pos.z = pos.x * trs._13 + pos.y * trs._23 + pos.z * trs._33 + trs._43;
      bounds.xMin = pos.x;
      bounds.xMax = pos.x;
      bounds.yMin = pos.y;
      bounds.yMax = pos.y;
      bounds.zMin = pos.z;
      bounds.zMax = pos.z;
      var _this.x = 0;
      if (localPoints.length <= i * 3) {
        var _this.y = 0;
      }
      _this.y = localPoints.bytes[i * 3 << 3];
      if (localPoints.length <= i * 3 + 1) {
        var _this.z = 0;
      }
      _this.z = localPoints.bytes[i * 3 + 1 << 3];
      _this.x = _this.x * trs._11 + _this.y * trs._21 + _this.z * trs._31;
      _this.y = _this.x * trs._12 + _this.y * trs._22 + _this.z * trs._32;
      _this.z = _this.x * trs._13 + _this.y * trs._23 + _this.z * trs._33;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      _this.x = 1;
      _this.y = 0;
      _this.z = 0;
      _this.x = _this.x * trs._11 + _this.y * trs._21 + _this.z * trs._31;
      _this.y = _this.x * trs._12 + _this.y * trs._22 + _this.z * trs._32;
      _this.z = _this.x * trs._13 + _this.y * trs._23 + _this.z * trs._33;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      uvX = uvX * this.scaleUVx;
      if (localPoints.length <= i * 3 + 2) {
      }
      var uvY = localPoints.bytes[i * 3 + 2 << 3] * this.scaleUVy;
      reg12++;
      if (vertexData.length <= dataPos) {
        // __expand@230
        vertexData.__expand(dataPos);
      }
      vertexData.bytes[dataPos << 2] = pos.x;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = pos.y;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = pos.z;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = _this.x;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = _this.y;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = _this.z;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = _this.x;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = _this.y;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = _this.z;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = uvX;
      reg12++;
      if (vertexData.length <= reg12) {
        // __expand@230
        vertexData.__expand(reg12);
      }
      vertexData.bytes[reg12 << 2] = uvY;
    }
  }

  function computeDefaultSplineMesh() {
    var bounds = new h3d.col.Bounds@672();
    // getLocalPoints@33502
    var localPoints = this.getLocalPoints();
    if (this.previewPointCount > 4) {
    }
    this.previewPointCount = 4;
    // get_vertexPerPoint@33499
    var vertexPerPoint = this.get_vertexPerPoint();
    var vertexCount = vertexPerPoint * this.previewPointCount;
    var vertexDataStride = hrt.prefab.l3d.$SplineMesh.SPLINE_FMT.stride;
    var splineDataSize = vertexDataStride * vertexCount;
    if (splineDataSize * this.count > 0) {
      if (splineDataSize * this.count > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= splineDataSize * this.count - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(splineDataSize * this.count - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[splineDataSize * this.count - 1 << 2] = 0;
      }
    }
    var vertexData = new hl.types.ArrayBytes_hl_F32@34();
    var dataPos = 0;
    while (this.count > 0) {
      var s = 0;
      s++;
      var spacing = s * this.spacing - this.spacing * this.count - 1 * 0.5;
      var uv = 0;
      var stepAngle = 360 / this.previewPointCount - 1 * 3.141592653589793 / 180;
      var angle = 0;
      var i = 0;
      while (this.previewPointCount > i) {
        i++;
        var trs = new h3d.MatrixImpl@649();
        // initTranslation@4153
        trs.initTranslation(0, this.previewRadius + spacing, null);
        // rotateAxis@4160
        trs.rotateAxis(new h3d.VectorImpl@664(0, 0, 1), angle);
        angle = angle + stepAngle;
        // get_vertexPerPoint@33499
        while (this.get_vertexPerPoint() > 0) {
          reg43++;
          if (localPoints.length <= 0 * 3) {
          }
          if (localPoints.length <= 0 * 3 + 1) {
          }
          bounds.xMin = reg38;
          bounds.xMax = reg38;
          bounds.yMin = reg39;
          bounds.yMax = reg39;
          bounds.zMin = reg46;
          bounds.zMax = reg46;
          if (localPoints.length <= 0 * 3) {
          }
          if (localPoints.length <= 0 * 3 + 1) {
          }
          // math_sqrt@15808
          // math_sqrt@15808
          if (localPoints.length <= 0 * 3 + 2) {
          }
          reg44++;
          if (vertexData.length <= dataPos) {
            // __expand@230
            vertexData.__expand(dataPos);
          }
          vertexData.bytes[dataPos << 2] = 0 * trs._11 + localPoints.bytes[0 * 3 << 3] * trs._21 + localPoints.bytes[0 * 3 + 1 << 3] * trs._31 + trs._41;
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 0 * trs._12 + localPoints.bytes[0 * 3 << 3] * trs._22 + localPoints.bytes[0 * 3 + 1 << 3] * trs._32 + trs._42;
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 0 * trs._13 + localPoints.bytes[0 * 3 << 3] * trs._23 + localPoints.bytes[0 * 3 + 1 << 3] * trs._33 + trs._43;
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 0 * trs._11 + localPoints.bytes[0 * 3 << 3] * trs._21 + localPoints.bytes[0 * 3 + 1 << 3] * trs._31 * 1 / math_sqrt(0);
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 0 * trs._12 + localPoints.bytes[0 * 3 << 3] * trs._22 + localPoints.bytes[0 * 3 + 1 << 3] * trs._32 * 1 / math_sqrt(0);
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 0 * trs._13 + localPoints.bytes[0 * 3 << 3] * trs._23 + localPoints.bytes[0 * 3 + 1 << 3] * trs._33 * 1 / math_sqrt(0);
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 1 * trs._11 + 0 * trs._21 + 0 * trs._31 * 1 / math_sqrt(0);
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 1 * trs._12 + 0 * trs._22 + 0 * trs._32 * 1 / math_sqrt(0);
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = 1 * trs._13 + 0 * trs._23 + 0 * trs._33 * 1 / math_sqrt(0);
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = uv * this.scaleUVx;
          reg44++;
          if (vertexData.length <= reg44) {
            // __expand@230
            vertexData.__expand(reg44);
          }
          vertexData.bytes[reg44 << 2] = localPoints.bytes[0 * 3 + 2 << 3] * this.scaleUVy;
        }
        dataPos = reg27 + vertexDataStride * vertexPerPoint;
        // math_atan@16704
        uv = uv + math_atan(stepAngle) * this.previewRadius;
      }
    }
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var indexBuffer = new hl.types.ArrayBytes_hl_UI16@32();
    while (this.count > 0) {
      s = 0;
      s++;
      while (this.previewPointCount > 1) {
        i = 1;
        i++;
        while (vertexPerPoint > 1) {
          var j = 1;
          j++;
          // push@234
          // push@234
          // push@234
          // push@234
          // push@234
          // push@234
        }
      }
    }
    this.meshPrimitive = new h3d.prim.RawPrimitive@2310({bounds: bounds, format: hrt.prefab.l3d.$SplineMesh.SPLINE_FMT, ibuf: indexBuffer, vbuf: vertexData}, null);
    var mesh = this.local3d;
    // set_primitive@4405
  }

  function computeSplineMesh() {
    // get_spline@33498
    // get_samples@28205
    var samples = this.get_spline().get_samples();
    if (2 <= samples.length) {
    }
    if (this.local3d == null) {
      return;
    }
    var bounds = new h3d.col.Bounds@672();
    // get_vertexPerPoint@33499
    var vertexPerPoint = this.get_vertexPerPoint();
    var vertexCount = vertexPerPoint * samples.length;
    var vertexDataStride = hrt.prefab.l3d.$SplineMesh.SPLINE_FMT.stride;
    var splineDataSize = vertexDataStride * vertexCount;
    if (splineDataSize * this.count > 0) {
      if (splineDataSize * this.count > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= splineDataSize * this.count - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(splineDataSize * this.count - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[splineDataSize * this.count - 1 << 2] = 0;
      }
    }
    var vertexData = new hl.types.ArrayBytes_hl_F32@34();
    // getLocalPoints@33502
    var localPoints = this.getLocalPoints();
    // get_spline@33498
    // getAbsPos@4870
    // getInverse@4173
    var splineInvAbsPos = this.get_spline().getAbsPos(true).getInverse(null);
    var dataPos = 0;
    while (this.count > 0) {
      var s = 0;
      s++;
      var spacing = s * this.spacing - this.spacing * this.count - 1 * 0.5;
      var uv = 0;
      // get_spline@33498
      if (samples.length <= 0) {
      }
      // globalToLocal@28221
      var prevPos = this.get_spline().globalToLocal(samples.array[0].pos);
      while (samples.length > 0) {
        var i = 0;
        i++;
        // get_spline@33498
        if (samples.length <= i) {
        }
        // globalToLocal@28221
        var absPos = this.get_spline().globalToLocal(samples.array[i].pos);
        var curPos = new h3d.VectorImpl@664(absPos.x, absPos.y, absPos.z);
        // math_sqrt@15808
        uv = uv + math_sqrt(prevPos.x - curPos.x * prevPos.x - curPos.x + prevPos.y - curPos.y * prevPos.y - curPos.y + prevPos.z - curPos.z * prevPos.z - curPos.z);
        if (samples.length <= i) {
        }
        // math_sqrt@15808
        var tangent = new h3d.VectorImpl@664(samples.array[i].tangentOut.x * splineInvAbsPos._11 + samples.array[i].tangentOut.y * splineInvAbsPos._21 + samples.array[i].tangentOut.z * splineInvAbsPos._31 * 1 / math_sqrt(0), samples.array[i].tangentOut.x * splineInvAbsPos._12 + samples.array[i].tangentOut.y * splineInvAbsPos._22 + samples.array[i].tangentOut.z * splineInvAbsPos._32 * 1 / math_sqrt(0), samples.array[i].tangentOut.x * splineInvAbsPos._13 + samples.array[i].tangentOut.y * splineInvAbsPos._23 + samples.array[i].tangentOut.z * splineInvAbsPos._33 * 1 / math_sqrt(0));
        var q = new h3d.Quat@656(null, null, null, null);
        q = new h3d.Quat@656(tangent, null);
        // toEuler@4353
        var euler = q.toEuler();
        var trs = new h3d.MatrixImpl@649();
        // initTranslation@4153
        trs.initTranslation(0, spacing, 0);
        // rotate@4159
        trs.rotate(euler.x, euler.y, euler.z);
        // translate@4157
        trs.translate(absPos.x, absPos.y, absPos.z);
        // get_vertexPerPoint@33499
        while (this.get_vertexPerPoint() > 0) {
          reg71++;
          if (localPoints.length <= 0 * 3) {
          }
          if (localPoints.length <= 0 * 3 + 1) {
          }
          bounds.xMin = reg73;
          bounds.xMax = reg73;
          bounds.yMin = reg75;
          bounds.yMax = reg75;
          bounds.zMin = reg76;
          bounds.zMax = reg76;
          if (localPoints.length <= 0 * 3) {
          }
          if (localPoints.length <= 0 * 3 + 1) {
          }
          // math_sqrt@15808
          // math_sqrt@15808
          if (localPoints.length <= 0 * 3 + 2) {
          }
          reg72++;
          if (vertexData.length <= dataPos) {
            // __expand@230
            vertexData.__expand(dataPos);
          }
          vertexData.bytes[dataPos << 2] = 0 * trs._11 + localPoints.bytes[0 * 3 << 3] * trs._21 + localPoints.bytes[0 * 3 + 1 << 3] * trs._31 + trs._41;
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 0 * trs._12 + localPoints.bytes[0 * 3 << 3] * trs._22 + localPoints.bytes[0 * 3 + 1 << 3] * trs._32 + trs._42;
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 0 * trs._13 + localPoints.bytes[0 * 3 << 3] * trs._23 + localPoints.bytes[0 * 3 + 1 << 3] * trs._33 + trs._43;
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 0 * trs._11 + localPoints.bytes[0 * 3 << 3] * trs._21 + localPoints.bytes[0 * 3 + 1 << 3] * trs._31 * 1 / math_sqrt(0);
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 0 * trs._12 + localPoints.bytes[0 * 3 << 3] * trs._22 + localPoints.bytes[0 * 3 + 1 << 3] * trs._32 * 1 / math_sqrt(0);
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 0 * trs._13 + localPoints.bytes[0 * 3 << 3] * trs._23 + localPoints.bytes[0 * 3 + 1 << 3] * trs._33 * 1 / math_sqrt(0);
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 1 * trs._11 + 0 * trs._21 + 0 * trs._31 * 1 / math_sqrt(0);
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 1 * trs._12 + 0 * trs._22 + 0 * trs._32 * 1 / math_sqrt(0);
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = 1 * trs._13 + 0 * trs._23 + 0 * trs._33 * 1 / math_sqrt(0);
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = uv * this.scaleUVx;
          reg72++;
          if (vertexData.length <= reg72) {
            // __expand@230
            vertexData.__expand(reg72);
          }
          vertexData.bytes[reg72 << 2] = localPoints.bytes[0 * 3 + 2 << 3] * this.scaleUVy;
        }
        dataPos = reg36 + vertexDataStride * vertexPerPoint;
        prevPos = curPos;
      }
    }
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var indexBuffer = new hl.types.ArrayBytes_hl_UI16@32();
    while (this.count > 0) {
      s = 0;
      s++;
      while (samples.length > 1) {
        i = 1;
        i++;
        while (vertexPerPoint > 1) {
          var j = 1;
          j++;
          // push@234
          // push@234
          // push@234
          // push@234
          // push@234
          // push@234
        }
      }
    }
    this.meshPrimitive = new h3d.prim.RawPrimitive@2310({bounds: bounds, format: hrt.prefab.l3d.$SplineMesh.SPLINE_FMT, ibuf: indexBuffer, vbuf: vertexData}, null);
    var mesh = this.local3d;
    // set_primitive@4405
  }

  function disposeSplineMesh() {
    if (this.meshPrimitive != null) {
      // dispose@6275
      this.meshPrimitive.dispose();
      this.meshPrimitive = null;
    }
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
    if (obj["scaleUVy"] != null) {
    }
    this.scaleUVy = 1;
    if (obj["scaleUVx"] != null) {
    }
    this.scaleUVx = 1;
    if (obj["subdivision"] != null) {
    }
    this.subdivision = 0;
    if (obj["thickness"] != null) {
    }
    this.thickness = 2;
    if (obj["count"] != null) {
    }
    this.count = 2;
    if (obj["spacing"] != null) {
    }
    this.spacing = 2;
    if (obj["previewPointCount"] != null) {
    }
    this.previewPointCount = 16;
    if (obj["previewRadius"] != null) {
    }
    this.previewRadius = 2;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.scaleUVy = obj.scaleUVy;
    this.scaleUVx = obj.scaleUVx;
    this.subdivision = obj.subdivision;
    this.thickness = obj.thickness;
    this.count = obj.count;
    this.spacing = obj.spacing;
    this.previewPointCount = obj.previewPointCount;
    this.previewRadius = obj.previewRadius;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.scaleUVy != 1) {
      obj["scaleUVy"] = this.scaleUVy;
    }
    if (this.scaleUVx != 1) {
      obj["scaleUVx"] = this.scaleUVx;
    }
    if (this.subdivision != 0) {
      obj["subdivision"] = this.subdivision;
    }
    if (this.thickness != 2) {
      obj["thickness"] = this.thickness;
    }
    if (this.count != 2) {
      obj["count"] = this.count;
    }
    if (this.spacing != 2) {
      obj["spacing"] = this.spacing;
    }
    if (this.previewPointCount != 16) {
      obj["previewPointCount"] = this.previewPointCount;
    }
    if (this.previewRadius != 2) {
      obj["previewRadius"] = this.previewRadius;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.spline = null;
    this.meshPrimitive = null;
    this.meshMaterial = null;
  }
}

class hrt.prefab.l3d.SplineMeshObject extends h3d.scene.Mesh {
  var spline: hrt.prefab.l3d.Spline;

  static function __constructor__(spline: hrt.prefab.l3d.SplineMeshObject, primitive: hrt.prefab.l3d.Spline, parent: h3d.prim.Primitive, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, primitive, null, parent);
    this.spline = spline;
    // addShader@3472
  }

  function addBoundsRec(relativeTo: h3d.col.Bounds, _: h3d.MatrixImpl) {
    // addBoundsRec@4395
    this.addBoundsRec(b, relativeTo);
    if (this.spline != null) {
      if (this.primitive != null) {
      }
    }
    if (this.flags && 512 != 0) {
      return;
    }
    // get_samples@28205
    if (this.spline.get_samples() != null) {
      // get_samples@28205
    }
    if (this.spline.get_samples().length == 0) {
      if (this.spline.shape == [unknown enum variant]) {
      }
      // sample@28229
      this.spline.sample(this.spline.sampleResolution);
    }
    // get_samples@28205
    while (this.spline.get_samples().length > 0) {
      if (this.spline.get_samples().length <= 0) {
        var s = null;
      }
      s = this.spline.get_samples().array[0];
      0++;
      // getAbsPos@4870
      var p = new h3d.VectorImpl@664(s.pos.x * this.spline.getAbsPos(true)._11 + s.pos.y * this.spline.getAbsPos(true)._21 + s.pos.z * this.spline.getAbsPos(true)._31 + this.spline.getAbsPos(true)._41, s.pos.x * this.spline.getAbsPos(true)._12 + s.pos.y * this.spline.getAbsPos(true)._22 + s.pos.z * this.spline.getAbsPos(true)._32 + this.spline.getAbsPos(true)._42, s.pos.x * this.spline.getAbsPos(true)._13 + s.pos.y * this.spline.getAbsPos(true)._23 + s.pos.z * this.spline.getAbsPos(true)._33 + this.spline.getAbsPos(true)._43);
      if (relativeTo != null) {
        p = new h3d.VectorImpl@664(p.x * relativeTo._11 + p.y * relativeTo._21 + p.z * relativeTo._31 + relativeTo._41, p.x * relativeTo._12 + p.y * relativeTo._22 + p.z * relativeTo._32 + relativeTo._42, p.x * relativeTo._13 + p.y * relativeTo._23 + p.z * relativeTo._33 + relativeTo._43);
      }
      b.xMin = p.x;
      b.xMax = p.x;
      b.yMin = p.y;
      b.yMax = p.y;
      b.zMin = p.z;
      b.zMax = p.z;
    }
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

