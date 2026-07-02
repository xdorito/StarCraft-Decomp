// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.TurbulenceSimulation extends hrt.prefab.fx.gpuemitter.SimulationShader {
  var intensity: Float;
  var octaves: Int;
  var noiseScale: Float;
  var scrollSpeedX: Float;
  var scrollSpeedY: Float;
  var scrollSpeedZ: Float;
  var innerTurmoil: Float;
  var lacunarity: Float;
  var persistence: Float;
  static var noiseTex: h3d.mat.Texture;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "octaves", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeedX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeedY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeedZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "innerTurmoil", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "lacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "persistence", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.TurbulenceSimulation, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.persistence = 0.5;
    this.lacunarity = 2;
    this.innerTurmoil = 0;
    this.scrollSpeedZ = 0;
    this.scrollSpeedY = 0;
    this.scrollSpeedX = 1;
    this.noiseScale = 1;
    this.octaves = 2;
    this.intensity = 1;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.TurbulenceSimulationShader@26742();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    if (hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.noiseTex != null) {
      if (hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.noiseTex.t == null) {
        // isDepth@2619
        if (!hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.noiseTex.isDepth()) {
        }
      }
      if (hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.noiseTex.realloc == null) {
      }
    }
    if (true) {
      if (hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.noiseTex == null) {
      }
      var rand = new hxd.Rand@940(0);
      var _ = 0;
      while (65536 > _) {
        _++;
      }
      while (256 > 0) {
        var x = 0;
        x++;
        while (256 > 0) {
          var y = 0;
          y++;
          if ([missing expr].length <= x + y * 256) {
            var r = 0;
          }
          r = [missing expr].bytes[r << 2];
          if ([missing expr].length <= x - 37 && 255 + y - 239 && 255 * 256) {
            var g = 0;
          }
          g = [missing expr].bytes[g << 2];
          var off = x + y * 256 * 4;
        }
      }
      // set_wrap@2624
    }
    var sh = this.shader;
    sh.noiseTex__ = hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.noiseTex;
    sh.intensity__ = this.intensity;
    sh.constModified = true;
    sh.octaves__ = this.octaves;
    sh.noiseScale__ = this.noiseScale;
    sh.scrollSpeed__.x = this.scrollSpeedX;
    sh.scrollSpeed__.y = this.scrollSpeedY;
    sh.scrollSpeed__.z = this.scrollSpeedZ;
    sh.innerTurmoil__ = this.innerTurmoil;
    sh.lacunarity__ = this.lacunarity;
    sh.persistence__ = this.persistence;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Simulation");
    element = new hide.kit.Range@16892(element, "intensity", 0, 5);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32523
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.intensity = temp.0.get_value();
    };
    // closure : <none>@32524
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "octaves", 1, 4);
    element = new hide.kit.Range@16892("Octaves");
    element.int = true;
    element.fieldName = "octaves";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32525
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.octaves = temp.1.get_value();
    };
    // closure : <none>@32526
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "noiseScale", 0, 1);
    element = new hide.kit.Range@16892("Noise Scale");
    element.fieldName = "noiseScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32527
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseScale = temp.1.get_value();
    };
    // closure : <none>@32528
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Noise speed");
    element.label = "Noise speed";
    element = new hide.kit.Range@16892(element, "scrollSpeedX", -1, 1);
    element = new hide.kit.Range@16892("X");
    element.fieldName = "scrollSpeedX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32529
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scrollSpeedX = temp.1.get_value();
    };
    // closure : <none>@32530
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "scrollSpeedY", -1, 1);
    element = new hide.kit.Range@16892("Y");
    element.fieldName = "scrollSpeedY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32531
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scrollSpeedY = temp.1.get_value();
    };
    // closure : <none>@32532
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "scrollSpeedZ", -1, 1);
    element = new hide.kit.Range@16892("Z");
    element.fieldName = "scrollSpeedZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32533
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scrollSpeedZ = temp.1.get_value();
    };
    // closure : <none>@32534
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "innerTurmoil", 0, 1);
    element = new hide.kit.Range@16892("Turmoil");
    element.fieldName = "innerTurmoil";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32535
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.innerTurmoil = temp.1.get_value();
    };
    // closure : <none>@32536
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "lacunarity", 0, 2);
    element = new hide.kit.Range@16892("Lacunarity");
    element.fieldName = "lacunarity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32537
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lacunarity = temp.1.get_value();
    };
    // closure : <none>@32538
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "persistence", 0, 1);
    element = new hide.kit.Range@16892("Persistence");
    element.fieldName = "persistence";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32539
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.persistence = temp.1.get_value();
    };
    // closure : <none>@32540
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@32274
    this.copyFromDynamic(obj);
    if (obj["intensity"] != null) {
    }
    this.intensity = 1;
    if (obj["octaves"] != null) {
    }
    this.octaves = 2;
    if (obj["noiseScale"] != null) {
    }
    this.noiseScale = 1;
    if (obj["scrollSpeedX"] != null) {
    }
    this.scrollSpeedX = 1;
    if (obj["scrollSpeedY"] != null) {
    }
    this.scrollSpeedY = 0;
    if (obj["scrollSpeedZ"] != null) {
    }
    this.scrollSpeedZ = 0;
    if (obj["innerTurmoil"] != null) {
    }
    this.innerTurmoil = 0;
    if (obj["lacunarity"] != null) {
    }
    this.lacunarity = 2;
    if (obj["persistence"] != null) {
    }
    this.persistence = 0.5;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32275
    this.copyFromOther(obj);
    obj = obj;
    this.intensity = obj.intensity;
    this.octaves = obj.octaves;
    this.noiseScale = obj.noiseScale;
    this.scrollSpeedX = obj.scrollSpeedX;
    this.scrollSpeedY = obj.scrollSpeedY;
    this.scrollSpeedZ = obj.scrollSpeedZ;
    this.innerTurmoil = obj.innerTurmoil;
    this.lacunarity = obj.lacunarity;
    this.persistence = obj.persistence;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32276
    obj = this.copyToDynamic(obj);
    if (this.intensity != 1) {
      obj["intensity"] = this.intensity;
    }
    if (this.octaves != 2) {
      obj["octaves"] = this.octaves;
    }
    if (this.noiseScale != 1) {
      obj["noiseScale"] = this.noiseScale;
    }
    if (this.scrollSpeedX != 1) {
      obj["scrollSpeedX"] = this.scrollSpeedX;
    }
    if (this.scrollSpeedY != 0) {
      obj["scrollSpeedY"] = this.scrollSpeedY;
    }
    if (this.scrollSpeedZ != 0) {
      obj["scrollSpeedZ"] = this.scrollSpeedZ;
    }
    if (this.innerTurmoil != 0) {
      obj["innerTurmoil"] = this.innerTurmoil;
    }
    if (this.lacunarity != 2) {
      obj["lacunarity"] = this.lacunarity;
    }
    if (this.persistence != 0.5) {
      obj["persistence"] = this.persistence;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32277
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.intensity = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.octaves = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Int {
  return reg0.octaves;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.noiseScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scrollSpeedX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.scrollSpeedX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scrollSpeedY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.scrollSpeedY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scrollSpeedZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.scrollSpeedZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.innerTurmoil = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.innerTurmoil;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lacunarity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.lacunarity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.persistence = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.TurbulenceSimulation): Float {
  return reg0.persistence;
}

