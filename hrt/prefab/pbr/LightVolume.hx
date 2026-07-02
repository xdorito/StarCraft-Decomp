// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.pbr.$PointLightVolumeShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@33820
    __constructor__(this);
  }
}

class hrt.prefab.pbr.$SpotLightVolumeShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.lightDir__ = new h3d.VectorImpl@664(0, 0, 0);
    this.angle__ = 0;
    this.angleFalloff__ = 0;
    this.shadowProj__ = new h3d.MatrixImpl@649();
    // __constructor__@33820
    __constructor__(this);
  }
}

class hrt.prefab.pbr.$LightVolumeObject extends hl.Class {

  dynamic function __constructor__(material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, primitive, material, parent);
  }
}

class hrt.prefab.pbr.$LightVolume extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.USE_SHADOW_MAP = false;
    this.opacity = 1;
    this.fallOff = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.pbr.$LightVolume.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fallOff", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_SHADOW_MAP", type: [unknown enum variant]};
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
      hrt.prefab.pbr.$LightVolume.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return hrt.prefab.pbr.$LightVolume.serializablePropsFields;
  }
}

class hrt.prefab.pbr.LightVolumeObject extends h3d.scene.Mesh {
  var USE_SHADOW_MAP: Bool;
  var shader: hrt.prefab.pbr.LightVolumeShader;

  static function __constructor__(primitive: hrt.prefab.pbr.LightVolumeObject, material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, primitive, material, parent);
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = this.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = this.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = this.getAbsPos()._43;
    this.shader.lightPos__ = new h3d.VectorImpl@664(0, 0, 0);
    // check@14
    var pointLight = if (h3d.scene.pbr.$PointLight.check(this.parent)) {
      this.parent;
    } else {
      null;
    };
    if (pointLight != null) {
      var shader = this.shader;
      // get_range@26523
      shader.range__ = pointLight.get_range();
      shader.constModified = true;
      if (this.USE_SHADOW_MAP) {
        if (pointLight.shadows != null) {
          if (pointLight.shadows.enabled) {
          }
        }
      }
      if (pointLight.shadows.mode != [unknown enum variant]) {
      }
      shader.HAS_SHADOW__ = false;
      if (shader.HAS_SHADOW__) {
        shader.shadowMap__ = pointLight.shadows.staticTexture();
      }
      // get_color@9256
      shader.lightColor__ = pointLight.get_color();
    } else {
      // check@14
      var spotLight = if (h3d.scene.pbr.$SpotLight.check(this.parent)) {
        this.parent;
      } else {
        null;
      };
      if (spotLight != null) {
        shader = this.shader;
        var spotShader = spotLight.pbr;
        // get_range@9261
        shader.range__ = spotLight.get_range();
        shader.angleFalloff__ = spotShader.fallOff__;
        shader.angle__ = spotShader.angle__;
        shader.lightDir__.x = spotShader.spotDir__.x;
        shader.lightDir__.y = spotShader.spotDir__.y;
        shader.lightDir__.z = spotShader.spotDir__.z;
        shader.constModified = true;
        if (this.USE_SHADOW_MAP) {
          if (spotLight.shadows != null) {
            if (spotLight.shadows.enabled) {
            }
          }
        }
        if (spotLight.shadows.mode != [unknown enum variant]) {
        }
        shader.HAS_SHADOW__ = false;
        if (shader.HAS_SHADOW__) {
          shader.shadowMap__ = spotLight.shadows.staticTexture();
          // load@4183
          shader.shadowProj__.load(spotLight.shadows.format());
        }
        // get_color@9256
        shader.lightColor__ = spotLight.get_color();
      }
    }
  }
}

class hrt.prefab.pbr.LightVolume extends hrt.prefab.Object3D {
  var fallOff: Float;
  var opacity: Float;
  var USE_SHADOW_MAP: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.pbr.LightVolume, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.USE_SHADOW_MAP = false;
    this.opacity = 1;
    this.fallOff = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.pbr.$LightVolume.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fallOff", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_SHADOW_MAP", type: [unknown enum variant]};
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
      hrt.prefab.pbr.$LightVolume.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return hrt.prefab.pbr.$LightVolume.serializablePropsFields;
  }

  function makeInstance() {
    // check@14
    var pbrLight = if (h3d.scene.pbr.$Light.check(this.shared.current3d)) {
      this.shared.current3d;
    } else {
      null;
    };
    if (pbrLight == null) {
      return;
    }
    var mesh = new hrt.prefab.pbr.LightVolumeObject@28051(pbrLight.primitive, null, this.shared.current3d);
    // check@14
    var pointLight = if (h3d.scene.pbr.$PointLight.check(this.shared.current3d)) {
      this.shared.current3d;
    } else {
      null;
    };
    if (pointLight != null) {
      var shader = new hrt.prefab.pbr.PointLightVolumeShader@28027();
      mesh.shader = shader;
      // addShader@3472
    } else {
      // check@14
      var spotLight = if (h3d.scene.pbr.$SpotLight.check(this.shared.current3d)) {
        this.shared.current3d;
      } else {
        null;
      };
      if (spotLight != null) {
        shader = new hrt.prefab.pbr.SpotLightVolumeShader@28036();
        mesh.shader = shader;
        // addShader@3472
      }
    }
    this.local3d = mesh;
    // set_castShadows@4571
    // setBlendMode@3467
    mesh.material.passes.setBlendMode([unknown enum variant]);
    // set_depthTest@3497
    // set_culling@3494
    // set_depthWrite@3495
    // setPassName@3465
    mesh.material.passes.setPassName("lightVolume");
    // updateInstance@33881
    this.updateInstance(null);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // check@14
    var lvo = if (hrt.prefab.pbr.$LightVolumeObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    lvo.USE_SHADOW_MAP = this.USE_SHADOW_MAP;
    lvo.shader.fallOff__ = this.fallOff;
    lvo.shader.opacity__ = this.opacity;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Fog");
    element = new hide.kit.Checkbox@16484(element, "USE_SHADOW_MAP");
    // set_label@24711
    element.fieldName = "USE_SHADOW_MAP";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33888
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.USE_SHADOW_MAP = temp.0.get_value();
    };
    // closure : <none>@33889
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "opacity", 0, 1);
    element = new hide.kit.Range@16892("Opacity");
    element.fieldName = "opacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33890
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.opacity = temp.1.get_value();
    };
    // closure : <none>@33891
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fallOff", 0.2, 4);
    element = new hide.kit.Range@16892("Fall Off");
    element.fieldName = "fallOff";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33892
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fallOff = temp.1.get_value();
    };
    // closure : <none>@33893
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
    if (obj["fallOff"] != null) {
    }
    this.fallOff = 1;
    if (obj["opacity"] != null) {
    }
    this.opacity = 1;
    if (obj["USE_SHADOW_MAP"] != null) {
    }
    if (obj["USE_SHADOW_MAP"]) {
    }
    this.USE_SHADOW_MAP = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.fallOff = obj.fallOff;
    this.opacity = obj.opacity;
    this.USE_SHADOW_MAP = obj.USE_SHADOW_MAP;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.fallOff != 1) {
      obj["fallOff"] = this.fallOff;
    }
    if (this.opacity != 1) {
      obj["opacity"] = this.opacity;
    }
    if (this.USE_SHADOW_MAP != false) {
      obj["USE_SHADOW_MAP"] = this.USE_SHADOW_MAP;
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
  temp.1.USE_SHADOW_MAP = temp.0.get_value();
}

static function <none>(_: hrt.prefab.pbr.LightVolume): Bool {
  return reg0.USE_SHADOW_MAP;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.LightVolume): Float {
  return reg0.opacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fallOff = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.LightVolume): Float {
  return reg0.fallOff;
}

