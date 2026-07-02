// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$AutoExposure extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.useLightZ = true;
    this.transitionSpeed = 1;
    this.lightPower = 1;
    this.lightBack = 0;
    this.lightFront = 0;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$AutoExposure.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "lightFront", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "lightBack", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "lightPower", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "transitionSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useLightZ", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$AutoExposure.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$AutoExposure.serializablePropsFields;
  }
}

class hrt.prefab.rfx.AutoExposure extends hrt.prefab.rfx.RendererFX {
  var lightFront: Float;
  var lightBack: Float;
  var lightPower: Float;
  var transitionSpeed: Float;
  var useLightZ: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.AutoExposure, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.useLightZ = true;
    this.transitionSpeed = 1;
    this.lightPower = 1;
    this.lightBack = 0;
    this.lightFront = 0;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$AutoExposure.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "lightFront", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "lightBack", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "lightPower", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "transitionSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useLightZ", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$AutoExposure.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$AutoExposure.serializablePropsFields;
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step != [unknown enum variant]) {
      return;
    }
    var exp = 0;
    var l = r.ctx.lights;
    var mainLight = null;
    while (l != null) {
      // check@14
      if (h3d.scene.pbr.$DirLight.check(l)) {
        var pbrLight = l;
      }
      pbrLight = null;
      if (pbrLight != null) {
        if (pbrLight.isMainLight) {
          mainLight = pbrLight;
          break;
        }
      }
      l = l.next;
    }
    if (mainLight != null) {
      // getAbsPos@3919
      var _this.x = mainLight.getAbsPos()._11;
      var _this.y = mainLight.getAbsPos()._12;
      var _this.z = mainLight.getAbsPos()._13;
    } else {
      // math_sqrt@15808
    }
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    _this.x = r.ctx.camera.target.x - r.ctx.camera.pos.x;
    _this.y = r.ctx.camera.target.y - r.ctx.camera.pos.y;
    _this.z = r.ctx.camera.target.z - r.ctx.camera.pos.z;
    if (!this.useLightZ) {
      _this.z = 0;
      _this.z = 0;
    }
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    var dir = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z + 1 * 0.5;
    // math_pow@620
    exp = exp + this.lightFront + math_pow(dir, this.lightPower * this.lightPower) * this.lightBack - this.lightFront;
    var render = r;
    // math_pow@620
    var f = 1 - math_pow(1 - this.transitionSpeed * this.transitionSpeed, r.ctx.elapsedTime * 60);
    // set_exposure@26158
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // getScene3d@13389
    var render = ctx.getScene3d().renderer;
    var __parent = ctx.root;
    var element = new hide.kit.Range@16892(__parent, "lightFront", -2, 2);
    element = new hide.kit.Range@16892("Light Front");
    element.fieldName = "lightFront";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33965
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.lightFront = temp.0.get_value();
    };
    // closure : <none>@33966
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(__parent, "lightBack", -2, 2);
    element = new hide.kit.Range@16892("Light Back");
    element.fieldName = "lightBack";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33967
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lightBack = temp.1.get_value();
    };
    // closure : <none>@33968
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(__parent, "lightPower", 0, 3);
    element = new hide.kit.Range@16892("Light Power");
    element.fieldName = "lightPower";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33969
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lightPower = temp.1.get_value();
    };
    // closure : <none>@33970
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(__parent, "useLightZ");
    // set_label@24711
    element.fieldName = "useLightZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33971
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useLightZ = temp.1.get_value();
    };
    // closure : <none>@33972
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(__parent, "transitionSpeed", 0, 1);
    element = new hide.kit.Range@16892("Transition Speed");
    element.fieldName = "transitionSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33973
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.transitionSpeed = temp.1.get_value();
    };
    // closure : <none>@33974
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Text@24889(__parent, "#Text:5", "Current ");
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
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    if (obj["lightFront"] != null) {
    }
    this.lightFront = 0;
    if (obj["lightBack"] != null) {
    }
    this.lightBack = 0;
    if (obj["lightPower"] != null) {
    }
    this.lightPower = 1;
    if (obj["transitionSpeed"] != null) {
    }
    this.transitionSpeed = 1;
    if (obj["useLightZ"] != null) {
    }
    this.useLightZ = true;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.lightFront = obj.lightFront;
    this.lightBack = obj.lightBack;
    this.lightPower = obj.lightPower;
    this.transitionSpeed = obj.transitionSpeed;
    this.useLightZ = obj.useLightZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.lightFront != 0) {
      obj["lightFront"] = this.lightFront;
    }
    if (this.lightBack != 0) {
      obj["lightBack"] = this.lightBack;
    }
    if (this.lightPower != 1) {
      obj["lightPower"] = this.lightPower;
    }
    if (this.transitionSpeed != 1) {
      obj["transitionSpeed"] = this.transitionSpeed;
    }
    if (this.useLightZ != true) {
      obj["useLightZ"] = this.useLightZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.lightFront = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.AutoExposure): Float {
  return reg0.lightFront;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lightBack = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.AutoExposure): Float {
  return reg0.lightBack;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lightPower = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.AutoExposure): Float {
  return reg0.lightPower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useLightZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.AutoExposure): Bool {
  return reg0.useLightZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.transitionSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.AutoExposure): Float {
  return reg0.transitionSpeed;
}

