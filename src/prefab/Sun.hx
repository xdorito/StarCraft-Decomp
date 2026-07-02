// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$Sun extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.radius = 100;
    this.intensity = 1;
    this.color = -1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Sun.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 20)[13] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 20)[14] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 20)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Sun.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return prefab.$Sun.serializablePropsFields;
  }
}

class prefab.Sun extends hrt.prefab.Object3D {
  var color: Int;
  var intensity: Float;
  var radius: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.Sun, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.radius = 100;
    this.intensity = 1;
    this.color = -1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Sun.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 20)[13] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 20)[14] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 20)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Sun.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return prefab.$Sun.serializablePropsFields;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var prim = new h3d.prim.Sphere@4977(1, 20, 20, null);
    prim = new h3d.prim.Sphere@4977();
    var sphere = new h3d.scene.Mesh@794(prim, null, parent3d);
    // set_culling@3494
    // set_castShadows@4571
    return sphere;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (this.local3d.scaleX != this.radius) {
      if (true) {
        this.local3d.flags = this.local3d.flags || 1;
      } else {
        this.local3d.flags = this.local3d.flags && 1 ^ -1;
      }
      if (true) {
        if (this.local3d.flags && 131072 != 0) {
          this.local3d.flags = this.local3d.flags || 262144;
        }
      }
    }
    this.local3d.scaleX = this.radius;
    if (this.local3d.scaleY != this.radius) {
      if (true) {
        this.local3d.flags = this.local3d.flags || 1;
      } else {
        this.local3d.flags = this.local3d.flags && 1 ^ -1;
      }
      if (true) {
        if (this.local3d.flags && 131072 != 0) {
          this.local3d.flags = this.local3d.flags || 262144;
        }
      }
    }
    this.local3d.scaleY = this.radius;
    if (this.local3d.scaleZ != this.radius) {
      if (true) {
        this.local3d.flags = this.local3d.flags || 1;
      } else {
        this.local3d.flags = this.local3d.flags && 1 ^ -1;
      }
      if (true) {
        if (this.local3d.flags && 131072 != 0) {
          this.local3d.flags = this.local3d.flags || 262144;
        }
      }
    }
    this.local3d.scaleZ = this.radius;
    if (true) {
      this.local3d.flags = this.local3d.flags || 1;
    } else {
      this.local3d.flags = this.local3d.flags && 1 ^ -1;
    }
    if (true) {
      if (this.local3d.flags && 131072 != 0) {
        this.local3d.flags = this.local3d.flags || 262144;
      }
    }
    while (this.local3d.children(null, null).length > 0) {
      if (this.local3d.children(null, null).length <= 0) {
        var m = null;
      }
      m = this.local3d.children(null, null).array[0];
      0++;
      // getShader@3478
      var def = m.passes.getShader(h3d.shader.pbr.$PropsValues);
      if (def != null) {
        def.emissiveValue__ = this.intensity;
      }
      // getShader@3478
      var colorMult = m.passes.getShader(h3d.shader.$ColorMult);
      if (colorMult == null) {
        colorMult = new h3d.shader.ColorMult@2319();
        // addShader@3472
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Sun");
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38904
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.color = temp.0.get_value();
    };
    // closure : <none>@38905
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "intensity", 0, 10);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38906
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.intensity = temp.1.get_value();
    };
    // closure : <none>@38907
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "radius", 1, 1000);
    element = new hide.kit.Range@16892("Radius");
    element.fieldName = "radius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38908
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radius = temp.1.get_value();
    };
    // closure : <none>@38909
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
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
    if (obj["color"] != null) {
    }
    this.color = -1;
    if (obj["intensity"] != null) {
    }
    this.intensity = 1;
    if (obj["radius"] != null) {
    }
    this.radius = 100;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.color = obj.color;
    this.intensity = obj.intensity;
    this.radius = obj.radius;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.color != -1) {
      obj["color"] = this.color;
    }
    if (this.intensity != 1) {
      obj["intensity"] = this.intensity;
    }
    if (this.radius != 100) {
      obj["radius"] = this.radius;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.color = temp.0.get_value();
}

static function <none>(_: prefab.Sun): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensity = temp.1.get_value();
}

static function <none>(_: prefab.Sun): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radius = temp.1.get_value();
}

static function <none>(_: prefab.Sun): Float {
  return reg0.radius;
}

