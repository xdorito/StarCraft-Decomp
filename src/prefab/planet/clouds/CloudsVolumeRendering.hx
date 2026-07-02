// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.clouds.CloudsVolumeRendering extends hrt.prefab.rfx.RendererFX {
  var blend: <none>;
  var size: Float;
  var steps: Int;
  var roughSteps: Int;
  var lightSteps: Int;
  var ditheringIntensity: Float;
  var maxDist: Float;
  var blur: Float;
  var halfingDepthPass: h3d.pass.ScreenFx;
  var upsamplingPass: h3d.pass.ScreenFx;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.clouds.$CloudsVolumeRendering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[1] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[2] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[3] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "roughSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "lightSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.clouds.$CloudsVolumeRendering.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return prefab.planet.clouds.$CloudsVolumeRendering.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.clouds.CloudsVolumeRendering, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.upsamplingPass = new h3d.pass.ScreenFx@972(new h3d.shader.DepthAwareUpsampling@23951(), null);
    this.halfingDepthPass = new h3d.pass.ScreenFx@972(new h3d.shader.CheckerboardDepth@23888(), null);
    this.blur = 5;
    this.maxDist = 0;
    this.ditheringIntensity = 1;
    this.lightSteps = 3;
    this.roughSteps = 20;
    this.steps = 20;
    this.size = 0.5;
    this.blend = "AlphaAdd";
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (getCloudsQuality() == 0) {
      return;
    }
    if (step == [unknown enum variant]) {
      // check@14
      var pbrRenderer = if (gfx.$Renderer.check(r)) {
        r;
      } else {
        null;
      };
      if (pbrRenderer == null) {
        return;
      }
      // get@4320
      var passes = r.get("cloudsVolume");
      // closure : <none>@39945
      while (passes.current != null) {
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider != null) {
        }
        if (r.<none>(reg13)) {
          if (null == null) {
          }
          passes.current.next = reg14;
        }
        if (passes.discarded == null) {
        }
        reg15.next = reg16;
      }
      if (reg14 != null) {
        reg14.next = null;
      }
      if (reg16 != null) {
        reg16.next = null;
      }
      passes.current = reg15;
      passes.discarded = reg17;
      passes.lastDisc = reg16;
      if (passes.current == null) {
        return;
      }
      r.passObjects("cloudsVolume");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var halfDepth = allocTarget(r.ctx.textures, "halfDepth", math_round(r.ctx.renderResolutionWidth * this.size), math_round(r.ctx.renderResolutionHeight * this.size), false, [unknown enum variant], null);
      // set_filter@2623
      // pushTarget@2552
      pushTarget(r.ctx.engine, halfDepth, null, null, null);
      this.halfingDepthPass.shader.source__ = pbrRenderer.textures.albedo.depthBuffer;
      this.halfingDepthPass.shader.texRatio__ = 1 / this.size;
      // render@6564
      this.halfingDepthPass.render();
      // popTarget@2556
      r.ctx.engine.popTarget();
      var prevFilter = pbrRenderer.textures.albedo.depthBuffer.filter;
      // set_filter@2623
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var tex = allocTarget(r.ctx.textures, "cloudsVolume", math_round(r.ctx.renderResolutionWidth * this.size), math_round(r.ctx.renderResolutionHeight * this.size), false, [unknown enum variant], null);
      // clear@2612
      tex.clear(0, 0, null);
      var it = passes.current;
      while (it != null) {
        // getShader@3478
        var atmoShader = it.pass.getShader(prefab.planet.clouds.$CloudsVolumeAtmoShader);
        // getShader@3478
        var cloudsShader = it.pass.getShader(prefab.planet.clouds.$CloudsVolumeShader);
        if (cloudsShader != null) {
          cloudsShader.targetSize__.x = tex.width;
          cloudsShader.targetSize__.y = tex.height;
          cloudsShader.targetSize__.z = 0;
          cloudsShader.halfDepthMap__ = halfDepth;
          cloudsShader.maxSteps__ = this.steps;
          cloudsShader.maxRoughSteps__ = this.roughSteps;
          cloudsShader.lightSteps__ = this.lightSteps;
          cloudsShader.ditheringIntensity__ = this.ditheringIntensity;
          cloudsShader.maxDist__ = this.maxDist;
          if (atmoShader != null) {
            atmoShader.bottom__ = cloudsShader.bottom__;
            atmoShader.top__ = cloudsShader.top__;
            atmoShader.targetSize__.x = cloudsShader.targetSize__.x;
            atmoShader.targetSize__.y = cloudsShader.targetSize__.y;
            atmoShader.targetSize__.z = cloudsShader.targetSize__.z;
          }
        }
        it = it.next;
      }
      // pushTarget@2552
      pushTarget(r.ctx.engine, tex, null, null, null);
      r.ctx("cloudsVolume");
      // popTarget@2556
      r.ctx.engine.popTarget();
      // getInverseProj@4114
      var inverseProj = r.ctx.camera.getInverseProj();
      var blurPass = new h3d.pass.Blur@1219(this.blur, null, null, null);
      blurPass = new h3d.pass.Blur@1219(r.ctx, tex, null);
      this.upsamplingPass.shader.source__ = tex;
      this.upsamplingPass.shader.sourceDepth__ = halfDepth;
      this.upsamplingPass.shader.destDepth__ = pbrRenderer.textures.albedo.depthBuffer;
      this.upsamplingPass.shader.inverseProj__ = inverseProj;
      if (this.blend != null) {
        if (this.blend.length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(this.blend.bytes, "Add", this.blend.length) != 0) {
        if (this.blend != null) {
          if (this.blend.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.blend.bytes, "Alpha", this.blend.length) != 0) {
        if (this.blend != null) {
          if (this.blend.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.blend.bytes, "AlphaAdd", this.blend.length) != 0) {
        if (this.blend != null) {
          if (this.blend.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.blend.bytes, "AlphaMultiply", this.blend.length) != 0) {
        if (this.blend != null) {
          if (this.blend.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.blend.bytes, "Multiply", this.blend.length) != 0) {
        if (this.blend != null) {
          if (this.blend.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.blend.bytes, "None", this.blend.length) != 0) {
      } else {
        var b = [unknown enum variant];
        b = [unknown enum variant];
        b = [unknown enum variant];
        b = [unknown enum variant];
        b = [unknown enum variant];
        b = [unknown enum variant];
      }
      // setBlendMode@3467
      this.upsamplingPass.pass.setBlendMode(b);
      // pushTarget@2552
      pushTarget(r.ctx.engine, pbrRenderer.textures.hdr, null, null, [unknown enum variant]);
      // render@6564
      this.upsamplingPass.render();
      // popTarget@2556
      r.ctx.engine.popTarget();
      // set_filter@2623
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Performance");
    element = new hide.kit.Select@16446(element, "blend", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = {label: "None", value: "None"};
      alloc_array([missing expr], 6)[1] = {label: "Alpha", value: "Alpha"};
      alloc_array([missing expr], 6)[2] = {label: "Add", value: "Add"};
      alloc_array([missing expr], 6)[3] = {label: "Alpha Add", value: "AlphaAdd"};
      alloc_array([missing expr], 6)[4] = {label: "Multiply", value: "Multiply"};
      alloc_array([missing expr], 6)[5] = {label: "Alpha Multiply", value: "AlphaMultiply"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 6)));
    }
    element.fieldName = "blend";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39946
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.blend = temp.0.get_value();
    };
    // closure : <none>@39947
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "size", 0, 1);
    element = new hide.kit.Range@16892("Size");
    element.fieldName = "size";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39948
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.size = temp.1.get_value();
    };
    // closure : <none>@39949
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "steps", 0, 255);
    element = new hide.kit.Range@16892("Steps");
    element.int = true;
    element.fieldName = "steps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39950
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.steps = temp.1.get_value();
    };
    // closure : <none>@39951
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "roughSteps", 0, 255);
    element = new hide.kit.Range@16892("Rough Steps");
    element.int = true;
    element.fieldName = "roughSteps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39952
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.roughSteps = temp.1.get_value();
    };
    // closure : <none>@39953
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "lightSteps", 0, 255);
    element = new hide.kit.Range@16892("Light Steps");
    element.int = true;
    element.fieldName = "lightSteps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39954
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lightSteps = temp.1.get_value();
    };
    // closure : <none>@39955
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur", 0, 10);
    element = new hide.kit.Range@16892("Blur");
    element.fieldName = "blur";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39956
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur = temp.1.get_value();
    };
    // closure : <none>@39957
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ditheringIntensity", 0, 1);
    element = new hide.kit.Range@16892("Dithering Intensity");
    element.fieldName = "ditheringIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39958
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ditheringIntensity = temp.1.get_value();
    };
    // closure : <none>@39959
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxDist", 0, 10);
    element = new hide.kit.Range@16892("Max Dist [m]");
    element.fieldName = "maxDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39960
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxDist = temp.1.get_value();
    };
    // closure : <none>@39961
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
    if (obj["blend"] != null) {
    }
    this.blend = "AlphaAdd";
    if (obj["size"] != null) {
    }
    this.size = 0.5;
    if (obj["steps"] != null) {
    }
    this.steps = 20;
    if (obj["roughSteps"] != null) {
    }
    this.roughSteps = 20;
    if (obj["lightSteps"] != null) {
    }
    this.lightSteps = 3;
    if (obj["ditheringIntensity"] != null) {
    }
    this.ditheringIntensity = 1;
    if (obj["maxDist"] != null) {
    }
    this.maxDist = 0;
    if (obj["blur"] != null) {
    }
    this.blur = 5;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.blend = obj.blend;
    this.size = obj.size;
    this.steps = obj.steps;
    this.roughSteps = obj.roughSteps;
    this.lightSteps = obj.lightSteps;
    this.ditheringIntensity = obj.ditheringIntensity;
    this.maxDist = obj.maxDist;
    this.blur = obj.blur;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.blend != "AlphaAdd") {
      obj["blend"] = this.blend;
    }
    if (this.size != 0.5) {
      obj["size"] = this.size;
    }
    if (this.steps != 20) {
      obj["steps"] = this.steps;
    }
    if (this.roughSteps != 20) {
      obj["roughSteps"] = this.roughSteps;
    }
    if (this.lightSteps != 3) {
      obj["lightSteps"] = this.lightSteps;
    }
    if (this.ditheringIntensity != 1) {
      obj["ditheringIntensity"] = this.ditheringIntensity;
    }
    if (this.maxDist != 0) {
      obj["maxDist"] = this.maxDist;
    }
    if (this.blur != 5) {
      obj["blur"] = this.blur;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.halfingDepthPass = new h3d.pass.ScreenFx@972(new h3d.shader.CheckerboardDepth@23888(), null);
    this.upsamplingPass = new h3d.pass.ScreenFx@972(new h3d.shader.DepthAwareUpsampling@23951(), null);
  }
}

static function <none>(col: h3d.scene.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.blend = temp.0.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): <none> {
  return reg0.blend;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.steps = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Int {
  return reg0.steps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.roughSteps = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Int {
  return reg0.roughSteps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lightSteps = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Int {
  return reg0.lightSteps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Float {
  return reg0.blur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ditheringIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Float {
  return reg0.ditheringIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxDist = temp.1.get_value();
}

static function <none>(_: prefab.planet.clouds.CloudsVolumeRendering): Float {
  return reg0.maxDist;
}

