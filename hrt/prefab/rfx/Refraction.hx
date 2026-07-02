// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$RefractionShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.rfx.Refraction extends hrt.prefab.rfx.RendererFX {
  var refractionShader: hrt.prefab.rfx.RefractionShader;
  var tex: h3d.mat.Texture;
  var passes: h3d.pass.PassList;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.Refraction, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Refraction.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Refraction.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.rfx.$Refraction.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.refractionShader = new hrt.prefab.rfx.RefractionShader@28549();
  }

  function cullPasses(f: h3d.pass.PassList, _: Function) {
    var prevCollider = null;
    var prevResult = true;
    while (passes.current != null) {
      if (passes.current.obj.cullingCollider == null) {
      }
      if (passes.current.obj.cullingCollider != prevCollider) {
        prevCollider = passes.current.obj.cullingCollider;
        prevResult = f(prevCollider);
      }
      if (prevResult) {
        if (null == null) {
        }
        passes.current.next = reg6;
      }
      if (passes.discarded == null) {
      }
      reg7.next = reg8;
    }
    if (reg6 != null) {
      reg6.next = null;
    }
    if (reg8 != null) {
      reg8.next = null;
    }
    passes.current = reg7;
    passes.discarded = reg9;
    passes.lastDisc = reg8;
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      // get@4320
      this.passes = r.get("refraction");
      // closure : <none>@34580
      while (this.passes.current != null) {
        if (this.passes.current.obj.cullingCollider == null) {
        }
        if (this.passes.current.obj.cullingCollider != null) {
        }
        if (r.<none>(reg8)) {
          if (null == null) {
          }
          this.passes.current.next = reg10;
        }
        if (this.passes.discarded == null) {
        }
        reg11.next = reg12;
      }
      if (reg10 != null) {
        reg10.next = null;
      }
      if (reg12 != null) {
        reg12.next = null;
      }
      this.passes.current = reg11;
      this.passes.discarded = reg13;
      this.passes.lastDisc = reg12;
      r.passObjects("Refraction");
      var it = this.passes.current;
      while (it != null) {
        // getShaderByName@3480
        if (it.pass.getShaderByName("hrt.prefab.rfx.RefractionShader") == null) {
          // addShader@3472
        }
        it = it.next;
      }
      if (this.passes.current == null) {
        return;
      }
      // getCurrentTarget@2551
      var ldrMap = r.ctx.engine.getCurrentTarget();
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      this.tex = allocTarget(r.ctx.textures, "refraction", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], null);
      // run@18504
      run(ldrMap, this.tex, null, null, null, null, null);
      this.refractionShader.texture__ = this.tex;
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      r.defaultPass.ctx(this.passes, null);
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
    this.edit2(ctx);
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
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
  }
}

static function <none>(col: h3d.scene.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

