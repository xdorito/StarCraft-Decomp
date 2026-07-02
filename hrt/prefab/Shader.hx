// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hrt.prefab.Shader>

static function <none>(obj: hl.types.ArrayObj, _: h3d.scene.Object) {
  while (obj.array[0].length > 0) {
    if (obj.length <= 0) {
    }
    if (obj.length <= 0) {
    }
    if (obj.array[0].length <= 0) {
      var o = null;
    }
    o = obj.array[0].array[0];
    0++;
    if (o == reg1) {
      return;
    }
  }
  if (obj.length <= 0) {
  }
  // push@64
}

static function <none>(obj: hrt.prefab.Shader, mat: h3d.scene.Object, _: h3d.mat.Material) {
  // checkMaterial@25282
  if (obj.checkMaterial(reg2)) {
    obj.<field32>(mat, reg2, obj.shader);
  }
}

static function <none>(obj: hrt.prefab.Shader, mat: h3d.scene.Object, _: h3d.mat.Material) {
  // checkMaterial@25282
  if (obj.checkMaterial(reg2)) {
    obj.<field31>(mat, reg2, obj.shader);
  }
}

static function <none>(obj: other, mat: h3d.scene.Object, _: h3d.mat.Material) {
  // checkMaterial@25282
  if (obj.1.checkMaterial(reg2)) {
    obj.1.<field31>(mat, reg2, obj.0);
  }
}

