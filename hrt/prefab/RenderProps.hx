// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.RenderProps extends hrt.prefab.Object3D {
  var isDefault: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$RenderProps.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isDefault", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.$RenderProps.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.$RenderProps.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.RenderProps, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.isDefault = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.props = new dynobj@10325();
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new hrt.prefab.RenderPropsObject@25929(parent3d);
  }

  function getProps(_: h3d.scene.Renderer): Dynamic {
    // field@15987
    var p = field(this.props, h3d.mat.$MaterialSetup.current.name);
    var defaults = renderer.props(null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var loadProps = <none>(alloc_array([missing expr], 1));
    // closure : <none>@31789
    if (loadProps.length <= 0) {
      // __expand@84
      loadProps.__expand(0);
    }
    loadProps.array[0] = loadProps.<none>;
    if (p == null) {
      p = new dynobj@10325();
      // setField@15989
      setField(this.props, h3d.mat.$MaterialSetup.current.name, p);
    }
    if (loadProps.length <= 0) {
    }
    loadProps.array[0](defaults, p);
    return p;
  }

  function setProps(_: Dynamic) {
    var name = h3d.mat.$MaterialSetup.current.name;
    if (props == null) {
      // deleteField@16410
    } else {
      // setField@15989
      setField(this.props, name, props);
    }
  }

  function applyProps(_: h3d.scene.Renderer): Bool {
    // getProps@13138
    var props = this.getProps(renderer);
    if (props == null) {
      return false;
    }
    // set_props@4298
    while (renderer.effects.length > 0) {
      if (renderer.effects.length <= 0) {
        var fx = null;
      }
      fx = renderer.effects.array[0];
      0++;
      if (fx != null) {
      }
    }
    // alloc_array@333
    // <none>@334
    renderer.effects = <none>(alloc_array([missing expr], 0));
    if (null == null) {
    } else {
      // closure : <none>@31790
    }
    // findAll@4790
    while (findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, true, null).length > 0) {
      if (findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, true, null).length <= 0) {
        var v = null;
      }
      v = findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, true, null).array[0];
      0++;
      if (!v.enabled) {
        continue;
      }
      if (v.instance != null) {
        // push@64
        continue;
      }
      // push@64
    }
    if (this.shared.root3d != null) {
      // getScene@3918
      var scene = this.shared.root3d.getScene();
      if (scene != null) {
        // closure : <none>@31791
        // findAll@3898
        var fxAnims = scene.findAll((f: h3d.scene.Object) -> {
          // check@14
          if (hrt.prefab.fx.$FXAnimation.check(f)) {
          }
          return null;
        }, null);
        while (fxAnims.length > 0) {
          if (fxAnims.length <= 0) {
            var fxAnim = null;
          }
          fxAnim = fxAnims.array[0];
          0++;
          var visible = true;
          var p = fxAnim;
          while (p != null) {
            if (p.flags && 2 == 0) {
              visible = false;
              break;
            }
            p = p.parent;
          }
          if (p.effects != null) {
          }
          if (visible == false) {
            continue;
          }
          while (p.effects.length > 0) {
            if (p.effects.length <= 0) {
              var e = null;
            }
            e = p.effects.array[0];
            0++;
            if (e.instance == null) {
              continue;
            }
            if (e.instance == null) {
            }
            if (e.instance. == null) {
              e.instance. = e.instance;
            }
            // push@64
          }
        }
      }
    }
    // getOpt@4783
    var env = this.getOpt(hrt.prefab.l3d.$Environment, null, null);
    if (env != null) {
      // applyToRenderer@31797
      env.applyToRenderer(renderer);
    }
    renderer.defaultPass();
    return true;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    // get_s3d@13379
    var renderer = ctx.get_s3d().renderer;
    // getProps@13138
    var props = this.getProps(renderer);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var needSet = <none>(alloc_array([missing expr], 1));
    if (props == null) {
      // doParse@16689
      props = new haxe.format.JsonParser@10669(null).doParse();
      if (needSet.length <= 0) {
        // __expand@84
        needSet.__expand(0);
      }
      needSet.array[0] = true;
    }
    var rendererCat = null;
    rendererCat = new hide.kit.Category@16470(ctx.root, "rendererCat", "Renderer");
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = props;
    // closure capture
    <construct0>().2 = needSet;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@31806
    rendererCat.onValueChange = (isTemp: other, _: Bool) -> {
      if (isTemp.2.length <= 0) {
      }
      if (isTemp.2.array[0]) {
        // setProps@13139
        isTemp.3.setProps(isTemp.1);
        if (isTemp.2.length <= 0) {
          // __expand@84
          isTemp.2.__expand(0);
        }
        isTemp.2.array[0] = false;
      }
      // rebuildRenderProps@13387
      isTemp.0.rebuildRenderProps();
    };
    var _ = true;
    // makeEditor@24769
    var editor = makeEditor(renderer);
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = props;
    // closure capture
    <construct0>().2 = needSet;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@31807
    // edit2@24768
    edit2(editor, ctx, rendererCat, props, (isTemp: other, _: Bool) -> {
      if (isTemp.2.length <= 0) {
      }
      if (isTemp.2.array[0]) {
        // setProps@13139
        isTemp.3.setProps(isTemp.1);
        if (isTemp.2.length <= 0) {
          // __expand@84
          isTemp.2.__expand(0);
        }
        isTemp.2.array[0] = false;
      }
      // rebuildRenderProps@13387
      isTemp.0.rebuildRenderProps();
    });
    // rebuildRenderProps@13387
    ctx.rebuildRenderProps();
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
    if (obj["isDefault"] != null) {
    }
    if (obj["isDefault"]) {
    }
    this.isDefault = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.isDefault = obj.isDefault;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.isDefault != false) {
      obj["isDefault"] = this.isDefault;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.$RenderPropsObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

static function <none>(from: hl.types.ArrayObj, to: Dynamic, _: Dynamic) {
  // fields@15986
  while (fields(to).length > 0) {
    if (fields(to).length <= 0) {
      var field = null;
    }
    field = fields(to).array[0];
    0++;
    // field@15987
    var fromVal = field(to, field);
    if (fromVal == null) {
      continue;
    }
    // field@15987
    var toVal = field(reg2, field);
    // typeof@15985
    if (typeof(fromVal) == [unknown enum variant]) {
      if (toVal == null) {
        toVal = new dynobj@10325();
        // setField@15989
        setField(reg2, field, toVal);
      }
      // typeof@15985
      if (typeof(toVal) == [unknown enum variant]) {
        if (from.length <= 0) {
        }
        from.array[0](fromVal, toVal);
      }
    }
    if (toVal == null) {
      // setField@15989
      setField(reg2, field, fromVal);
    }
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(f: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
  // check@14
  if (hrt.prefab.fx.$FXAnimation.check(f)) {
  }
  return null;
}

static function <none>(isTemp: other, _: Bool) {
  if (isTemp.2.length <= 0) {
  }
  if (isTemp.2.array[0]) {
    // setProps@13139
    isTemp.3.setProps(isTemp.1);
    if (isTemp.2.length <= 0) {
      // __expand@84
      isTemp.2.__expand(0);
    }
    isTemp.2.array[0] = false;
  }
  // rebuildRenderProps@13387
  isTemp.0.rebuildRenderProps();
}

static function <none>(isTemp: other, _: Bool) {
  if (isTemp.2.length <= 0) {
  }
  if (isTemp.2.array[0]) {
    // setProps@13139
    isTemp.3.setProps(isTemp.1);
    if (isTemp.2.length <= 0) {
      // __expand@84
      isTemp.2.__expand(0);
    }
    isTemp.2.array[0] = false;
  }
  // rebuildRenderProps@13387
  isTemp.0.rebuildRenderProps();
}

