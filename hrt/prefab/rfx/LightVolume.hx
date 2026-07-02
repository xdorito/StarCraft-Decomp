// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$LightVolume extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.ditheringIntensity = 1;
    this.textureSize = 0.5;
    this.blurRadius = 1;
    this.steps = 10;
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$LightVolume.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ditheringNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$LightVolume.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$LightVolume.serializablePropsFields;
  }
}

class hrt.prefab.rfx.LightVolume extends hrt.prefab.rfx.RendererFX {
  var blurPass: h3d.pass.Blur;
  var ssr: h3d.mat.Texture;
  var steps: Int;
  var blurRadius: Float;
  var textureSize: Float;
  var ditheringNoise: <none>;
  var ditheringIntensity: Float;
  var passes: h3d.pass.PassList;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.LightVolume, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.ditheringIntensity = 1;
    this.textureSize = 0.5;
    this.blurRadius = 1;
    this.steps = 10;
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$LightVolume.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ditheringNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$LightVolume.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$LightVolume.serializablePropsFields;
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      // get@4320
      var passes = r.get("lightVolume");
      // check@14
      var pbrRenderer = if (h3d.scene.pbr.$Renderer.check(r)) {
        r;
      } else {
        null;
      };
      if (pbrRenderer == null) {
        return;
      }
      // closure : <none>@34536
      while (passes.current != null) {
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider != null) {
        }
        if (r.<none>(reg11)) {
          if (null == null) {
          }
          passes.current.next = reg12;
        }
        if (passes.discarded == null) {
        }
        reg13.next = reg14;
      }
      if (reg12 != null) {
        reg12.next = null;
      }
      if (reg14 != null) {
        reg14.next = null;
      }
      passes.current = reg13;
      passes.discarded = reg15;
      passes.lastDisc = reg14;
      if (passes.current == null) {
        return;
      }
      r.passObjects("LightVolume");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var tex = allocTarget(r.ctx.textures, "lightVolume", math_round(r.ctx.renderResolutionWidth * this.textureSize), math_round(r.ctx.renderResolutionHeight * this.textureSize), false, [unknown enum variant], null);
      // clear@2612
      tex.clear(0, null, null);
      var it = passes.current;
      while (it != null) {
        // getShader@3478
        var shader = it.pass.getShader(hrt.prefab.pbr.$LightVolumeShader);
        if (shader != null) {
          shader.constModified = true;
          shader.steps__ = this.steps;
          shader.targetSize__.x = tex.width;
          shader.targetSize__.y = tex.height;
          shader.targetSize__.z = 0;
          shader.ditheringIntensity__ = this.ditheringIntensity;
          if (this.ditheringNoise != null) {
            // load@11797
            // toTexture@11785
          }
          // fromColor@2883
          shader.ditheringNoise__ = fromColor(0, null);
          // set_wrap@2624
          shader.constModified = true;
          if (this.ditheringNoise != null) {
          }
          shader.USE_DITHERING__ = false;
          shader.ditheringSize__.x = shader.ditheringNoise__.width;
          shader.ditheringSize__.y = shader.ditheringNoise__.height;
          shader.ditheringSize__.z = 0;
        }
        it = it.next;
      }
      // pushTarget@2552
      pushTarget(r.ctx.engine, tex, null, null, null);
      r.defaultPass.ctx(passes, null);
      // popTarget@2556
      r.ctx.engine.popTarget();
      // set_radius@9328
      // apply@9335
      this.blurPass.apply(r.ctx, tex, null);
      // getCurrentTarget@2551
      // run@18504
      run(tex, h3d.$Engine.CURRENT.getCurrentTarget(), [unknown enum variant], null, null, null, null);
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Range@16892(__parent, "steps", 1, 255);
    element = new hide.kit.Range@16892("Steps");
    element.int = true;
    element.fieldName = "steps";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34537
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.steps = temp.0.get_value();
    };
    // closure : <none>@34538
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(__parent, "blurRadius", 0, 5);
    element = new hide.kit.Range@16892("Blur Radius");
    element.fieldName = "blurRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34539
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurRadius = temp.1.get_value();
    };
    // closure : <none>@34540
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(__parent, "textureSize", 0, 1);
    element = new hide.kit.Range@16892("Texture Size");
    element.fieldName = "textureSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34541
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.textureSize = temp.1.get_value();
    };
    // closure : <none>@34542
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(__parent, "ditheringNoise");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "ditheringNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34543
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ditheringNoise = temp.1.get_value();
    };
    // closure : <none>@34544
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(__parent, "ditheringIntensity", 0, 1);
    element = new hide.kit.Range@16892("Dithering Intensity");
    element.fieldName = "ditheringIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34545
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ditheringIntensity = temp.1.get_value();
    };
    // closure : <none>@34546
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
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    if (obj["steps"] != null) {
    }
    this.steps = 10;
    if (obj["blurRadius"] != null) {
    }
    this.blurRadius = 1;
    if (obj["textureSize"] != null) {
    }
    this.textureSize = 0.5;
    this.ditheringNoise = obj["ditheringNoise"];
    if (obj["ditheringIntensity"] != null) {
    }
    this.ditheringIntensity = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.steps = obj.steps;
    this.blurRadius = obj.blurRadius;
    this.textureSize = obj.textureSize;
    this.ditheringNoise = obj.ditheringNoise;
    this.ditheringIntensity = obj.ditheringIntensity;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.steps != 10) {
      obj["steps"] = this.steps;
    }
    if (this.blurRadius != 1) {
      obj["blurRadius"] = this.blurRadius;
    }
    if (this.textureSize != 0.5) {
      obj["textureSize"] = this.textureSize;
    }
    if (this.ditheringNoise != null) {
      obj["ditheringNoise"] = this.ditheringNoise;
    }
    if (this.ditheringIntensity != 1) {
      obj["ditheringIntensity"] = this.ditheringIntensity;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }
}

static function <none>(col: h3d.scene.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.steps = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.LightVolume): Int {
  return reg0.steps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.LightVolume): Float {
  return reg0.blurRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.textureSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.LightVolume): Float {
  return reg0.textureSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ditheringNoise = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.LightVolume): <none> {
  return reg0.ditheringNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ditheringIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.LightVolume): Float {
  return reg0.ditheringIntensity;
}

