// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.$Tools extends hl.Class {
  var workMatrix: h3d.MatrixImpl;

  dynamic function decomposeMatrix(outMatrix: h3d.MatrixImpl) {
    // load@4183
    hrt.animgraph.$Tools.workMatrix.load(inMatrix);
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(hrt.animgraph.$Tools.workMatrix._11 * hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._12 * hrt.animgraph.$Tools.workMatrix._12 + hrt.animgraph.$Tools.workMatrix._13 * hrt.animgraph.$Tools.workMatrix._13);
    // math_sqrt@15808
    scale.y = math_sqrt(hrt.animgraph.$Tools.workMatrix._21 * hrt.animgraph.$Tools.workMatrix._21 + hrt.animgraph.$Tools.workMatrix._22 * hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._23 * hrt.animgraph.$Tools.workMatrix._23);
    // math_sqrt@15808
    scale.z = math_sqrt(hrt.animgraph.$Tools.workMatrix._31 * hrt.animgraph.$Tools.workMatrix._31 + hrt.animgraph.$Tools.workMatrix._32 * hrt.animgraph.$Tools.workMatrix._32 + hrt.animgraph.$Tools.workMatrix._33 * hrt.animgraph.$Tools.workMatrix._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // prependScale@4167
    hrt.animgraph.$Tools.workMatrix.prependScale(1 / scale.x, 1 / scale.y, 1 / scale.z);
    var quat.x = 0;
    var quat.y = 0;
    var quat.z = 0;
    var quat.w = 1;
    // math_sqrt@15808
    quat.x = hrt.animgraph.$Tools.workMatrix._23 - hrt.animgraph.$Tools.workMatrix._32 * 1 / math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    quat.y = hrt.animgraph.$Tools.workMatrix._31 - hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    quat.z = hrt.animgraph.$Tools.workMatrix._12 - hrt.animgraph.$Tools.workMatrix._21 * 1 / math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    quat.w = 0.25 * math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    // math_sqrt@15808
    quat.x = 0.25 * math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.y = hrt.animgraph.$Tools.workMatrix._21 + hrt.animgraph.$Tools.workMatrix._12 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.z = hrt.animgraph.$Tools.workMatrix._31 + hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.w = hrt.animgraph.$Tools.workMatrix._23 - hrt.animgraph.$Tools.workMatrix._32 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    // math_sqrt@15808
    quat.x = hrt.animgraph.$Tools.workMatrix._21 + hrt.animgraph.$Tools.workMatrix._12 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.y = 0.25 * math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.z = hrt.animgraph.$Tools.workMatrix._32 + hrt.animgraph.$Tools.workMatrix._23 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.w = hrt.animgraph.$Tools.workMatrix._31 - hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    // math_sqrt@15808
    quat.x = hrt.animgraph.$Tools.workMatrix._31 + hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    quat.y = hrt.animgraph.$Tools.workMatrix._32 + hrt.animgraph.$Tools.workMatrix._23 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    quat.z = 0.25 * math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    quat.w = hrt.animgraph.$Tools.workMatrix._12 - hrt.animgraph.$Tools.workMatrix._21 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    // zero@4146
    outMatrix.zero();
    outMatrix._11 = scale.x;
    outMatrix._22 = scale.y;
    outMatrix._33 = scale.z;
    outMatrix._12 = quat.x;
    outMatrix._13 = quat.y;
    outMatrix._21 = quat.z;
    outMatrix._23 = quat.w;
    outMatrix._41 = inMatrix._41;
    outMatrix._42 = inMatrix._42;
    outMatrix._43 = inMatrix._43;
  }

  dynamic function recomposeMatrix(outMatrix: h3d.MatrixImpl) {
    var quat.x = inMatrix._12;
    var quat.y = inMatrix._13;
    var quat.z = inMatrix._21;
    var quat.w = inMatrix._23;
    if (reg3 == null) {
    }
    new h3d.MatrixImpl@649()._11 = 1 - 2 * quat.y * quat.y + quat.z * quat.z;
    new h3d.MatrixImpl@649()._12 = 2 * quat.x * quat.y + quat.z * quat.w;
    new h3d.MatrixImpl@649()._13 = 2 * quat.x * quat.z - quat.y * quat.w;
    new h3d.MatrixImpl@649()._14 = 0;
    new h3d.MatrixImpl@649()._21 = 2 * quat.x * quat.y - quat.z * quat.w;
    new h3d.MatrixImpl@649()._22 = 1 - 2 * quat.x * quat.x + quat.z * quat.z;
    new h3d.MatrixImpl@649()._23 = 2 * quat.y * quat.z + quat.x * quat.w;
    new h3d.MatrixImpl@649()._24 = 0;
    new h3d.MatrixImpl@649()._31 = 2 * quat.x * quat.z + quat.y * quat.w;
    new h3d.MatrixImpl@649()._32 = 2 * quat.y * quat.z - quat.x * quat.w;
    new h3d.MatrixImpl@649()._33 = 1 - 2 * quat.x * quat.x + quat.y * quat.y;
    new h3d.MatrixImpl@649()._34 = 0;
    new h3d.MatrixImpl@649()._41 = 0;
    new h3d.MatrixImpl@649()._42 = 0;
    new h3d.MatrixImpl@649()._43 = 0;
    new h3d.MatrixImpl@649()._44 = 1;
    reg3._11 = reg3._11 * inMatrix._11;
    reg3._12 = reg3._12 * inMatrix._11;
    reg3._13 = reg3._13 * inMatrix._11;
    reg3._21 = reg3._21 * inMatrix._22;
    reg3._22 = reg3._22 * inMatrix._22;
    reg3._23 = reg3._23 * inMatrix._22;
    reg3._31 = reg3._31 * inMatrix._33;
    reg3._32 = reg3._32 * inMatrix._33;
    reg3._33 = reg3._33 * inMatrix._33;
    reg3._41 = inMatrix._41;
    reg3._42 = inMatrix._42;
    reg3._43 = inMatrix._43;
  }

  dynamic function weightedBlend(inReference: h3d.Quat, inWeights: hl.types.ArrayBytes_Float, outRotation: h3d.Quat) {
    outRotation.x = 0;
    outRotation.y = 0;
    outRotation.z = 0;
    outRotation.w = 0;
    var mulRes.x = 0;
    var mulRes.y = 0;
    var mulRes.z = 0;
    var mulRes.w = 1;
    var invRef.x = inReference.x;
    var invRef.y = inReference.y;
    var invRef.z = inReference.z;
    var invRef.w = inReference.w;
    invRef.x = -invRef.x;
    invRef.y = -invRef.y;
    invRef.z = -invRef.z;
    while (inRotations.length > 0) {
      if (inRotations.length <= 0) {
        var rotation = null;
      }
      rotation = inRotations.array[0];
      var index = 0;
      index++;
      if (inWeights.length <= index) {
        var weight = 0;
      }
      weight = inWeights.bytes[index << 3];
      mulRes.x = invRef.x * rotation.w + invRef.w * rotation.x + invRef.y * rotation.z - invRef.z * rotation.y;
      mulRes.y = invRef.w * rotation.y - invRef.x * rotation.z + invRef.y * rotation.w + invRef.z * rotation.x;
      mulRes.z = invRef.w * rotation.z + invRef.x * rotation.y - invRef.y * rotation.x + invRef.z * rotation.w;
      mulRes.w = invRef.w * rotation.w - invRef.x * rotation.x - invRef.y * rotation.y - invRef.z * rotation.z;
      mulRes.x = -mulRes.x;
      mulRes.y = -mulRes.y;
      mulRes.z = -mulRes.z;
      mulRes.w = -mulRes.w;
      mulRes.w = mulRes.w * weight;
      mulRes.x = mulRes.x * weight;
      mulRes.y = mulRes.y * weight;
      mulRes.z = mulRes.z * weight;
      outRotation.w = outRotation.w + mulRes.w;
      outRotation.x = outRotation.x + mulRes.x;
      outRotation.y = outRotation.y + mulRes.y;
      outRotation.z = outRotation.z + mulRes.z;
    }
    // normalize@4350
    outRotation.normalize();
    outRotation.x = inReference.x * outRotation.w + inReference.w * outRotation.x + inReference.y * outRotation.z - inReference.z * outRotation.y;
    outRotation.y = inReference.w * outRotation.y - inReference.x * outRotation.z + inReference.y * outRotation.w + inReference.z * outRotation.x;
    outRotation.z = inReference.w * outRotation.z + inReference.x * outRotation.y - inReference.y * outRotation.x + inReference.z * outRotation.w;
    outRotation.w = inReference.w * outRotation.w - inReference.x * outRotation.x - inReference.y * outRotation.y - inReference.z * outRotation.z;
    mulRes.x = -mulRes.x;
    mulRes.y = -mulRes.y;
    mulRes.z = -mulRes.z;
    mulRes.w = -mulRes.w;
  }
}

class hrt.animgraph.Tools {
  static var workMatrix: h3d.MatrixImpl;

  static function decomposeMatrix(inMatrix: h3d.MatrixImpl, outMatrix: h3d.MatrixImpl) {
    // load@4183
    hrt.animgraph.$Tools.workMatrix.load(inMatrix);
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(hrt.animgraph.$Tools.workMatrix._11 * hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._12 * hrt.animgraph.$Tools.workMatrix._12 + hrt.animgraph.$Tools.workMatrix._13 * hrt.animgraph.$Tools.workMatrix._13);
    // math_sqrt@15808
    scale.y = math_sqrt(hrt.animgraph.$Tools.workMatrix._21 * hrt.animgraph.$Tools.workMatrix._21 + hrt.animgraph.$Tools.workMatrix._22 * hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._23 * hrt.animgraph.$Tools.workMatrix._23);
    // math_sqrt@15808
    scale.z = math_sqrt(hrt.animgraph.$Tools.workMatrix._31 * hrt.animgraph.$Tools.workMatrix._31 + hrt.animgraph.$Tools.workMatrix._32 * hrt.animgraph.$Tools.workMatrix._32 + hrt.animgraph.$Tools.workMatrix._33 * hrt.animgraph.$Tools.workMatrix._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // prependScale@4167
    hrt.animgraph.$Tools.workMatrix.prependScale(1 / scale.x, 1 / scale.y, 1 / scale.z);
    var quat.x = 0;
    var quat.y = 0;
    var quat.z = 0;
    var quat.w = 1;
    // math_sqrt@15808
    quat.x = hrt.animgraph.$Tools.workMatrix._23 - hrt.animgraph.$Tools.workMatrix._32 * 1 / math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    quat.y = hrt.animgraph.$Tools.workMatrix._31 - hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    quat.z = hrt.animgraph.$Tools.workMatrix._12 - hrt.animgraph.$Tools.workMatrix._21 * 1 / math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    quat.w = 0.25 * math_sqrt(hrt.animgraph.$Tools.workMatrix._11 + hrt.animgraph.$Tools.workMatrix._22 + hrt.animgraph.$Tools.workMatrix._33 + 1) * 2;
    // math_sqrt@15808
    quat.x = 0.25 * math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.y = hrt.animgraph.$Tools.workMatrix._21 + hrt.animgraph.$Tools.workMatrix._12 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.z = hrt.animgraph.$Tools.workMatrix._31 + hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.w = hrt.animgraph.$Tools.workMatrix._23 - hrt.animgraph.$Tools.workMatrix._32 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    // math_sqrt@15808
    quat.x = hrt.animgraph.$Tools.workMatrix._21 + hrt.animgraph.$Tools.workMatrix._12 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.y = 0.25 * math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.z = hrt.animgraph.$Tools.workMatrix._32 + hrt.animgraph.$Tools.workMatrix._23 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    quat.w = hrt.animgraph.$Tools.workMatrix._31 - hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._22 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._33) * 2;
    // math_sqrt@15808
    quat.x = hrt.animgraph.$Tools.workMatrix._31 + hrt.animgraph.$Tools.workMatrix._13 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    quat.y = hrt.animgraph.$Tools.workMatrix._32 + hrt.animgraph.$Tools.workMatrix._23 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    quat.z = 0.25 * math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    quat.w = hrt.animgraph.$Tools.workMatrix._12 - hrt.animgraph.$Tools.workMatrix._21 * 1 / math_sqrt(1 + hrt.animgraph.$Tools.workMatrix._33 - hrt.animgraph.$Tools.workMatrix._11 - hrt.animgraph.$Tools.workMatrix._22) * 2;
    // zero@4146
    outMatrix.zero();
    outMatrix._11 = scale.x;
    outMatrix._22 = scale.y;
    outMatrix._33 = scale.z;
    outMatrix._12 = quat.x;
    outMatrix._13 = quat.y;
    outMatrix._21 = quat.z;
    outMatrix._23 = quat.w;
    outMatrix._41 = inMatrix._41;
    outMatrix._42 = inMatrix._42;
    outMatrix._43 = inMatrix._43;
  }

  static function recomposeMatrix(inMatrix: h3d.MatrixImpl, outMatrix: h3d.MatrixImpl) {
    var quat.x = inMatrix._12;
    var quat.y = inMatrix._13;
    var quat.z = inMatrix._21;
    var quat.w = inMatrix._23;
    if (reg3 == null) {
    }
    new h3d.MatrixImpl@649()._11 = 1 - 2 * quat.y * quat.y + quat.z * quat.z;
    new h3d.MatrixImpl@649()._12 = 2 * quat.x * quat.y + quat.z * quat.w;
    new h3d.MatrixImpl@649()._13 = 2 * quat.x * quat.z - quat.y * quat.w;
    new h3d.MatrixImpl@649()._14 = 0;
    new h3d.MatrixImpl@649()._21 = 2 * quat.x * quat.y - quat.z * quat.w;
    new h3d.MatrixImpl@649()._22 = 1 - 2 * quat.x * quat.x + quat.z * quat.z;
    new h3d.MatrixImpl@649()._23 = 2 * quat.y * quat.z + quat.x * quat.w;
    new h3d.MatrixImpl@649()._24 = 0;
    new h3d.MatrixImpl@649()._31 = 2 * quat.x * quat.z + quat.y * quat.w;
    new h3d.MatrixImpl@649()._32 = 2 * quat.y * quat.z - quat.x * quat.w;
    new h3d.MatrixImpl@649()._33 = 1 - 2 * quat.x * quat.x + quat.y * quat.y;
    new h3d.MatrixImpl@649()._34 = 0;
    new h3d.MatrixImpl@649()._41 = 0;
    new h3d.MatrixImpl@649()._42 = 0;
    new h3d.MatrixImpl@649()._43 = 0;
    new h3d.MatrixImpl@649()._44 = 1;
    reg3._11 = reg3._11 * inMatrix._11;
    reg3._12 = reg3._12 * inMatrix._11;
    reg3._13 = reg3._13 * inMatrix._11;
    reg3._21 = reg3._21 * inMatrix._22;
    reg3._22 = reg3._22 * inMatrix._22;
    reg3._23 = reg3._23 * inMatrix._22;
    reg3._31 = reg3._31 * inMatrix._33;
    reg3._32 = reg3._32 * inMatrix._33;
    reg3._33 = reg3._33 * inMatrix._33;
    reg3._41 = inMatrix._41;
    reg3._42 = inMatrix._42;
    reg3._43 = inMatrix._43;
  }

  static function weightedBlend(inRotations: hl.types.ArrayObj, inReference: h3d.Quat, inWeights: hl.types.ArrayBytes_Float, outRotation: h3d.Quat) {
    outRotation.x = 0;
    outRotation.y = 0;
    outRotation.z = 0;
    outRotation.w = 0;
    var mulRes.x = 0;
    var mulRes.y = 0;
    var mulRes.z = 0;
    var mulRes.w = 1;
    var invRef.x = inReference.x;
    var invRef.y = inReference.y;
    var invRef.z = inReference.z;
    var invRef.w = inReference.w;
    invRef.x = -invRef.x;
    invRef.y = -invRef.y;
    invRef.z = -invRef.z;
    while (inRotations.length > 0) {
      if (inRotations.length <= 0) {
        var rotation = null;
      }
      rotation = inRotations.array[0];
      var index = 0;
      index++;
      if (inWeights.length <= index) {
        var weight = 0;
      }
      weight = inWeights.bytes[index << 3];
      mulRes.x = invRef.x * rotation.w + invRef.w * rotation.x + invRef.y * rotation.z - invRef.z * rotation.y;
      mulRes.y = invRef.w * rotation.y - invRef.x * rotation.z + invRef.y * rotation.w + invRef.z * rotation.x;
      mulRes.z = invRef.w * rotation.z + invRef.x * rotation.y - invRef.y * rotation.x + invRef.z * rotation.w;
      mulRes.w = invRef.w * rotation.w - invRef.x * rotation.x - invRef.y * rotation.y - invRef.z * rotation.z;
      mulRes.x = -mulRes.x;
      mulRes.y = -mulRes.y;
      mulRes.z = -mulRes.z;
      mulRes.w = -mulRes.w;
      mulRes.w = mulRes.w * weight;
      mulRes.x = mulRes.x * weight;
      mulRes.y = mulRes.y * weight;
      mulRes.z = mulRes.z * weight;
      outRotation.w = outRotation.w + mulRes.w;
      outRotation.x = outRotation.x + mulRes.x;
      outRotation.y = outRotation.y + mulRes.y;
      outRotation.z = outRotation.z + mulRes.z;
    }
    // normalize@4350
    outRotation.normalize();
    outRotation.x = inReference.x * outRotation.w + inReference.w * outRotation.x + inReference.y * outRotation.z - inReference.z * outRotation.y;
    outRotation.y = inReference.w * outRotation.y - inReference.x * outRotation.z + inReference.y * outRotation.w + inReference.z * outRotation.x;
    outRotation.z = inReference.w * outRotation.z + inReference.x * outRotation.y - inReference.y * outRotation.x + inReference.z * outRotation.w;
    outRotation.w = inReference.w * outRotation.w - inReference.x * outRotation.x - inReference.y * outRotation.y - inReference.z * outRotation.z;
    mulRes.x = -mulRes.x;
    mulRes.y = -mulRes.y;
    mulRes.z = -mulRes.z;
    mulRes.w = -mulRes.w;
  }
}

