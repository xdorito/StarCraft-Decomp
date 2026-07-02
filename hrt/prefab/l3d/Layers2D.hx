// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$Layer2DRFX extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.curMatNoJitter = new h3d.MatrixImpl@649();
    this.tmp = new h3d.MatrixImpl@649();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.l3d.LayerView2DRFXShader@27336(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Layer2DRFX.serializablePropsFields == null) {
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
      hrt.prefab.l3d.$Layer2DRFX.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.l3d.$Layer2DRFX.serializablePropsFields;
  }
}

class hrt.prefab.l3d.$Layers2D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tool = null;
    this.keepVisible = false;
    this.highlightColor = 16711935;
    this.layerTextures = new haxe.ds.StringMap@137();
    this.offsetY = 0;
    this.offsetX = 0;
    this.worldSize = 4096;
    this.collideMask = 16711680;
    this.layerScale = 1;
    // alloc_array@333
    // <none>@334
    this.layers = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Layers2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "layers", type: null};
      alloc_array([missing expr], 26)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "layerScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "collidePath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 16711680, hasSetter: false, meta: new dynobj@10325(), name: "collideMask", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: 4096, hasSetter: false, meta: new dynobj@10325(), name: "worldSize", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offsetX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offsetY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: 16711935, hasSetter: false, meta: new dynobj@10325(), name: "highlightColor", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "keepVisible", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Layers2D.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return hrt.prefab.l3d.$Layers2D.serializablePropsFields;
  }
}

class hrt.prefab.l3d.$Layers2DTool extends hl.Class {

  dynamic function __constructor__(layers: hrt.prefab.EditContext2, _: hrt.prefab.l3d.Layers2D) {
    // alloc_array@333
    // <none>@334
    this.brushes = <none>(alloc_array([missing expr], 0));
    this.collideEnable = true;
    this.revertCurrentIdx = 0;
    // alloc_array@333
    // <none>@334
    this.revertList = <none>(alloc_array([missing expr], 0));
    this.highlightNotPaintedPixels = false;
    this.layerAlpha = 0.6;
    this.paintOverride = true;
    this.eraseRadius = 10;
    this.brushRadius = 20;
    this.currentPixels = null;
    this.currentTexture = null;
    // __constructor__@13414
    __constructor__(this, ctx);
    this.layers = layers;
    // set_mouseSupport@13406
  }
}

class hrt.prefab.l3d.Layer2DRFX extends hrt.prefab.rfx.RendererFX {
  var pass: h3d.pass.ScreenFx;
  var tmp: h3d.MatrixImpl;
  var curMatNoJitter: h3d.MatrixImpl;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.Layer2DRFX, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.curMatNoJitter = new h3d.MatrixImpl@649();
    this.tmp = new h3d.MatrixImpl@649();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.l3d.LayerView2DRFXShader@27336(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Layer2DRFX.serializablePropsFields == null) {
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
      hrt.prefab.l3d.$Layer2DRFX.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.l3d.$Layer2DRFX.serializablePropsFields;
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      var ctx = r.ctx;
      var s = this.pass.shader;
      // load@4183
      this.curMatNoJitter.load(ctx.camera.m);
      // initInverse@4176
      s.cameraInverseViewProj__.initInverse(this.curMatNoJitter);
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    var ctx = r.ctx;
    if (step == [unknown enum variant]) {
      r.passObjects("Layers2D");
      // getCurrentTarget@2551
      var output = ctx.engine.getCurrentTarget();
      // get@3727
      var depthMap = ctx.globals.get("depthMap");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var curFrame = allocTarget(r.ctx.textures, "curFrame", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, output.format, null);
      // run@18504
      run(output, curFrame, null, null, null, null, null);
      var s = this.pass.shader;
      s.curFrame__ = curFrame;
      s.constModified = true;
      if (depthMap["packed"] != null) {
      }
      if (depthMap["packed"] == true) {
      }
      s.PACKED_DEPTH__ = false;
      if (s.PACKED_DEPTH__) {
        s.depthTexture__ = depthMap["texture"];
      } else {
        s.constModified = true;
        s.depthChannel__ = depthMap["texture"];
        s.constModified = true;
        if (depthMap["channel"] == null) {
        }
        s.depthChannelChannel__ = depthMap["channel"];
      }
      // setTarget@4315
      r.setTarget(output, null);
      // render@6564
      this.pass.render();
    }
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
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.l3d.LayerView2DRFXShader@27336(), null);
    this.tmp = new h3d.MatrixImpl@649();
    this.curMatNoJitter = new h3d.MatrixImpl@649();
  }
}

class hrt.prefab.l3d.Layers2DTool extends hrt.prefab.editor.Tool {
  var layers: hrt.prefab.l3d.Layers2D;
  var rfx: hrt.prefab.l3d.Layer2DRFX;
  var currentLayer: <none>;
  var currentLayerValue: other;
  var currentTexture: h3d.mat.Texture;
  var currentPixels: hxd.Pixels;
  var brushRadius: Float;
  var eraseRadius: Float;
  var paintOverride: Bool;
  var layerAlpha: Float;
  var highlightNotPaintedPixels: Bool;
  var revertList: hl.types.ArrayObj;
  var revertCurrentIdx: Int;
  var currentRevertData: other;
  var collideEnable: Bool;
  var collideMap: h3d.mat.Texture;
  var collidePixels: hxd.Pixels;
  var colorMap: h3d.mat.Texture;
  var brushes: hl.types.ArrayObj;

  static function __constructor__(ctx: hrt.prefab.l3d.Layers2DTool, layers: hrt.prefab.EditContext2, _: hrt.prefab.l3d.Layers2D) {
    // alloc_array@333
    // <none>@334
    this.brushes = <none>(alloc_array([missing expr], 0));
    this.collideEnable = true;
    this.revertCurrentIdx = 0;
    // alloc_array@333
    // <none>@334
    this.revertList = <none>(alloc_array([missing expr], 0));
    this.highlightNotPaintedPixels = false;
    this.layerAlpha = 0.6;
    this.paintOverride = true;
    this.eraseRadius = 10;
    this.brushRadius = 20;
    this.currentPixels = null;
    this.currentTexture = null;
    // __constructor__@13414
    __constructor__(this, ctx);
    this.layers = layers;
    // set_mouseSupport@13406
  }

  function layerLine(content: hide.kit.Element, item: hide.kit.Element, index: other, _: Int) {
    var element = new hide.kit.Input@16493(header, "item.name");
    // set_label@24711
    element.fieldName = "name";
    // set_value@24714
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33258
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.name = temp.1.get_value();
    };
    // closure : <none>@33259
    element.getFieldValue = item.<none>;
    element = new hide.kit.Button@16460(header, "#Button:1", "Select");
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33260
    element.onClick = (_: other) -> {
      // selectLayer@33240
      reg0.1.selectLayer(reg0.0.name);
      // rebuildInspector@13383
      reg0.1.ctx.rebuildInspector();
    };
    if (this.currentLayer == item.name) {
    }
    // set_highlight@24777
    var _ = true;
    if (item.name == this.currentLayer) {
      // closure : <none>@33261
      var valueLine = this.<none>;
      // closure : <none>@33267
      var valueCreate = item.<none>;
      if (valueLine == null) {
      } else {
        // closure : <none>@33268
      }
      // closure : <none>@33269
      new hide.kit.List@24984("Values").fieldName = "values";
      // set_value@24714
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = new hide.kit.List@24984("Values");
      // closure : <none>@33270
      new hide.kit.List@24984("Values").onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.values = temp.1.get_value();
      };
      // closure : <none>@33271
      new hide.kit.List@24984("Values").getFieldValue = item.<none>;
      _ = true;
    }
  }

  function layerCreate(): other {
    // alloc_array@333
    // <none>@334
    // alloc@626
    return {name: "newLayer", values: alloc(<none>(alloc_array([missing expr], 0)), true)};
  }

  function setup() {
    var element = new hide.kit.Category@16470(this.ctx.root, null, "Layers");
    // closure : <none>@33272
    element.onValueChange = this.<none>;
    element.singleEdit = true;
    element = new hide.kit.Line@16459(element, "Collide");
    element.label = "Collide";
    element = new hide.kit.Checkbox@16484(element, "collideEnable");
    // closure : <none>@33273
    element.onValueChange = this.<none>;
    // set_label@24711
    element.fieldName = "collideEnable";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33274
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.collideEnable = temp.1.get_value();
    };
    // closure : <none>@33275
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "layers.collidePath");
    // closure : <none>@33276
    element.onValueChange = this.<none>;
    element.type = "texture";
    // set_label@24711
    // closure : <none>@33277
    element.onValueChange = this.<none>;
    element.fieldName = "collidePath";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33278
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.layers.collidePath = temp.1.get_value();
    };
    // closure : <none>@33279
    element.getFieldValue = this.<none>;
    element = new hide.kit.Color@16489(element, "layers.collideMask");
    // closure : <none>@33280
    element.onValueChange = this.<none>;
    // set_label@24711
    element.fieldName = "collideMask";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33281
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.layers.collideMask = temp.1.get_value();
    };
    // closure : <none>@33282
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Highlight Unpainted");
    element.label = "Highlight Unpainted";
    element = new hide.kit.Checkbox@16484(element, "highlightNotPaintedPixels");
    // closure : <none>@33283
    element.onValueChange = this.<none>;
    // set_label@24711
    element.fieldName = "highlightNotPaintedPixels";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33284
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.highlightNotPaintedPixels = temp.1.get_value();
    };
    // closure : <none>@33285
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "layers.highlightColor");
    // closure : <none>@33286
    element.onValueChange = this.<none>;
    // set_label@24711
    element.fieldName = "highlightColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33287
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.layers.highlightColor = temp.1.get_value();
    };
    // closure : <none>@33288
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "brushRadius");
    // closure : <none>@33289
    element.onValueChange = this.<none>;
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "brushRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33290
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.brushRadius = temp.1.get_value();
    };
    // closure : <none>@33291
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "eraseRadius");
    // closure : <none>@33292
    element.onValueChange = this.<none>;
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "eraseRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33293
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.eraseRadius = temp.1.get_value();
    };
    // closure : <none>@33294
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "layerAlpha", 0, 1);
    // closure : <none>@33295
    element = new hide.kit.Range@16892("Layer Alpha");
    element.fieldName = "layerAlpha";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33296
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.layerAlpha = temp.1.get_value();
    };
    // closure : <none>@33297
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "paintOverride");
    // closure : <none>@33298
    element.onValueChange = this.<none>;
    // set_label@24711
    element.fieldName = "paintOverride";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33299
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.paintOverride = temp.1.get_value();
    };
    // closure : <none>@33300
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "layers.keepVisible");
    // closure : <none>@33301
    element.onValueChange = this.<none>;
    // set_label@24711
    element.fieldName = "keepVisible";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33302
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.layers.keepVisible = temp.1.get_value();
    };
    // closure : <none>@33303
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Text@24889(element, "#Text:7", "Hold down SHIFT to erase");
    element = new hide.kit.Text@24889(element, "#Text:8", "Hold down CTRL+ Whell to adjust brush radius");
    // closure : layerLine@33230
    if (this.layerLine == null) {
    } else {
      // closure : <none>@33304
    }
    // closure : layerCreate@33231
    // closure : <none>@33305
    new hide.kit.List@24984("Layers").fieldName = "layers";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = new hide.kit.List@24984("Layers");
    // closure : <none>@33306
    new hide.kit.List@24984("Layers").onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.layers.layers = temp.1.get_value();
    };
    // closure : <none>@33307
    new hide.kit.List@24984("Layers").getFieldValue = this.<none>;
    var _ = true;
    // enter@13407
    this.enter();
    // updateVisuals@33241
    this.updateVisuals();
  }

  function clearBrushes() {
    if (this.brushes != null) {
      while (this.brushes.length > 0) {
        if (this.brushes.length <= 0) {
          var brush = null;
        }
        brush = this.brushes.array[0];
        0++;
        if (brush != null) {
          if (brush.parent != null) {
            // removeChild@3915
            brush.parent.removeChild(brush);
          }
        }
      }
      // resize@83
      this.brushes.resize(0);
    }
  }

  function setupRfx(_: Bool) {
    if (this.ctx == null) {
      return;
    }
    if (b) {
      if (this.rfx == null) {
        this.rfx = new hrt.prefab.l3d.Layer2DRFX@27372(null, null);
        // get_s3d@13379
        // check@14
        var renderer = if (h3d.scene.pbr.$Renderer.check(this.ctx.get_s3d().renderer)) {
          this.ctx.get_s3d().renderer;
        } else {
          null;
        };
        // push@64
      }
    } else {
      if (this.rfx != null) {
        // get_s3d@13379
        // check@14
        renderer = if (h3d.scene.pbr.$Renderer.check(this.ctx.get_s3d().renderer)) {
          this.ctx.get_s3d().renderer;
        } else {
          null;
        };
        // remove@74
        this.rfx = null;
      }
    }
  }

  function updateColors() {
    // alloc_array@333
    // <none>@334
    while (this.layers.layers.length > 0) {
      if (this.layers.layers.length <= 0) {
      }
      0++;
      if (this.layers.layers.array[0].name == this.currentLayer) {
        // push@64
      }
    }
    var layer = if (<none>(alloc_array([missing expr], 0)).length <= 0) {
      null;
    } else {
      <none>(alloc_array([missing expr], 0)).array[0];
    };
    var maxIndex = 0;
    while (layer.values.length > 0) {
      if (layer.values.length <= 0) {
        var v = null;
      }
      v = layer.values.array[0];
      0++;
      if (v.index > maxIndex) {
        maxIndex = v.index;
      }
    }
    // alloc@2929
    var pixels = alloc(maxIndex + 1, 1, [unknown enum variant]);
    while (layer.values.length > 0) {
      if (layer.values.length <= 0) {
        v = null;
      }
      v = layer.values.array[0];
      0++;
      // setPixel@2913
      pixels.setPixel(v.index, 0, v.color);
    }
    if (this.colorMap != null) {
      // dispose@2617
      this.colorMap.dispose();
    }
    // fromPixels@2882
    this.colorMap = fromPixels(pixels, null);
    // set_filter@2623
  }

  function onEnter() {
    // setupRfx@33234
    this.setupRfx(true);
  }

  function onQuit() {
    // setupRfx@33234
    this.setupRfx(false);
    // clearBrushes@33233
    this.clearBrushes();
    if (this.collideMap != null) {
      // dispose@2617
      this.collideMap.dispose();
    }
    this.collideMap = null;
  }

  function prepareUploadPixels() {
    if (this.revertList.length == 0) {
      // saveUploadPixels@33239
      this.saveUploadPixels();
    }
  }

  function saveUploadPixels() {
    // uploadPixels@2616
    this.currentTexture.uploadPixels(this.currentPixels, null, null);
    if (this.revertList.length > this.revertCurrentIdx) {
      // resize@83
      this.revertList.resize(this.revertCurrentIdx);
    }
    // clone@2920
    // push@64
    this.revertCurrentIdx = this.revertList.length;
    // closure : <none>@33308
    // recordUndo@13399
    this.ctx.recordUndo(this.<none>);
  }

  function selectLayer(_: <none>) {
    if (this.currentLayer != name) {
      this.currentLayer = name;
      // get@532
      this.currentPixels = this.layers.layerTextures.get(this.currentLayer);
      if (this.currentPixels == null) {
        // math_floor@619
        // math_floor@619
        // alloc@2929
        this.currentPixels = alloc(math_floor(this.layers.worldSize / this.layers.layerScale), math_floor(this.layers.worldSize / this.layers.layerScale), [unknown enum variant]);
        // set@533
        this.layers.layerTextures.set(this.currentLayer, this.currentPixels);
      }
      // fromPixels@2882
      this.currentTexture = fromPixels(this.currentPixels, [unknown enum variant]);
      // set_filter@2623
      // updateColors@33235
      this.updateColors();
      this.currentLayerValue = null;
    } else {
      this.currentPixels = null;
      if (this.currentTexture != null) {
        // dispose@2617
        this.currentTexture.dispose();
      }
      this.currentTexture = null;
      this.currentLayer = null;
      this.currentLayerValue = null;
    }
    // rebuildInspector@13383
    this.ctx.rebuildInspector();
  }

  function updateVisuals() {
    if (this.rfx != null) {
      var sh = this.rfx.pass.shader;
      if (this.collideMap != null) {
        if (this.collideMap.t == null) {
          // isDepth@2619
          if (!this.collideMap.isDepth()) {
          }
        }
        if (this.collideMap.realloc == null) {
        }
      }
      if (true) {
        if (this.layers.collidePath != null) {
          this.collideMap = this.layers.shared.root2d(this.layers.collidePath, null);
          // set_filter@2623
          // loadPixels@33246
          this.collidePixels = this.layers.loadPixels(this.layers.collidePath);
        }
      }
      sh.layerAlpha__ = this.layerAlpha;
      sh.worldSize__ = this.layers.worldSize;
      sh.offsetX__ = this.layers.offsetX;
      sh.offsetY__ = this.layers.offsetY;
      if (this.collideMap != null) {
      }
      sh.collideScale__ = 1;
      sh.collideMap__ = this.collideMap;
      sh.constModified = true;
      if (this.collideEnable) {
      }
      if (this.collideMap != null) {
      }
      sh.collideEnable__ = false;
      if (this.currentTexture != null) {
      }
      if (sh.layerEnable__) {
      }
    }
  }

  function postInitInteractive() {
    // postInitInteractive@13413
    this.postInitInteractive();
    if (this.currentLayerValue != null) {
      // createInteractiveBrush@33243
      this.createInteractiveBrush();
    }
  }

  function createInteractiveBrush() {
    // get_s2d@13380
    var s2d = this.ctx.get_s2d();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var modified = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    while (this.layers.layers.length > 0) {
      if (this.layers.layers.length <= 0) {
      }
      0++;
      if (this.layers.layers.array[0].name == this.currentLayer) {
        // push@64
      }
    }
    var layer = if (<none>(alloc_array([missing expr], 0)).length <= 0) {
      null;
    } else {
      <none>(alloc_array([missing expr], 0)).array[0];
    };
    // alloc_array@333
    // <none>@334
    while (layer.values.length > 0) {
      if (layer.values.length <= 0) {
      }
      0++;
      if (this.currentLayerValue != null) {
        if (this.currentLayerValue == layer.values.array[0].index) {
          // push@64
        }
      }
    }
    var layerValue = if (<none>(alloc_array([missing expr], 0)).length <= 0) {
      null;
    } else {
      <none>(alloc_array([missing expr], 0)).array[0];
    };
    // closure capture
    <construct0>().0 = s2d;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = layerValue;
    // closure : <none>@33309
    var drawBrush = (_: other) -> {
      // get_mouseX@3177
      // get_mouseY@3178
      // screenToGround@13398
      var worldPos = screenToGround(reg0.1.ctx, reg0.0.get_mouseX(), reg0.0.get_mouseY(), null, null);
      if (worldPos == null) {
        // clearBrushes@33233
        reg0.1.clearBrushes();
        return;
      }
      var radius = reg0.1.brushRadius;
      var color = reg0.2.color;
      // isDown@15802
      if (isDown(16)) {
        radius = reg0.1.eraseRadius;
        color = 16711680;
      }
      // drawCircle@33244
      drawCircle(reg0.1, worldPos.x, worldPos.y, worldPos.z, radius, 5, color);
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = drawBrush;
    // closure : <none>@33310
    this.interactive.onWheel = (e: other, _: hxd.Event) -> {
      // isDown@15802
      if (isDown(17)) {
        // isDown@15802
        if (isDown(16)) {
          e.0.eraseRadius = e.0.eraseRadius + reg1.wheelDelta * 2;
          e.0.eraseRadius = 1;
          // getById@13423
          // set_value@24714
        } else {
          e.0.brushRadius = e.0.brushRadius + reg1.wheelDelta * 2;
          e.0.brushRadius = 1;
          // getById@13423
          // set_value@24714
        }
        reg1.propagate = false;
        e.1();
      }
    };
    // closure capture
    <construct0>().0 = s2d;
    // closure capture
    <construct0>().1 = modified;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@33311
    var paint = (_: other) -> {
      // isDown@15802
      var clean = isDown(16);
      // get_mouseX@3177
      // get_mouseY@3178
      // screenToGround@13398
      var worldPos = screenToGround(reg0.2.ctx, reg0.0.get_mouseX(), reg0.0.get_mouseY(), null, null);
      // math_floor@619
      var MAX_X = math_floor(reg0.2.currentPixels.width * reg0.2.layers.layerScale) - 1;
      // math_floor@619
      var MAX_Y = math_floor(reg0.2.currentPixels.height * reg0.2.layers.layerScale) - 1;
      if (reg0.2.collidePixels != null) {
      }
      if (null != null) {
      }
      var collideScale = 4096 / reg0.2.layers.worldSize;
      if (worldPos != null) {
        var startX = worldPos.x - reg0.2.layers.offsetX;
        var startY = worldPos.y - reg0.2.layers.offsetY;
        var brRadius = if (clean) {
          reg0.2.eraseRadius;
        } else {
          reg0.2.brushRadius;
        };
        var radiusSq = brRadius * brRadius;
        // math_floor@619
        var minX = if (0 > math_floor(startX - brRadius)) {
          0;
        } else {
          if (math_floor(startX - brRadius) > MAX_X) {
            MAX_X;
          } else {
            math_floor(startX - brRadius);
          };
        };
        // math_ceil@621
        var maxX = if (0 > math_ceil(startX + brRadius)) {
          0;
        } else {
          if (math_ceil(startX + brRadius) > minX) {
            minX;
          } else {
            math_ceil(startX + brRadius);
          };
        };
        // math_floor@619
        var minY = if (0 > math_floor(startY - brRadius)) {
          0;
        } else {
          if (math_floor(startY - brRadius) > MAX_Y) {
            MAX_Y;
          } else {
            math_floor(startY - brRadius);
          };
        };
        // math_ceil@621
        var maxY = if (0 > math_ceil(startY + brRadius)) {
          0;
        } else {
          if (math_ceil(startY + brRadius) > minY) {
            minY;
          } else {
            math_ceil(startY + brRadius);
          };
        };
        if (clean) {
          while (maxY > minY) {
            var iy = minY;
            iy++;
            while (maxX > minX) {
              var ix = minX;
              ix++;
              var vec.x = ix - startX;
              var vec.y = iy - startY;
              var distSq = vec.x * vec.x + vec.y * vec.y;
              // math_floor@619
              var tx = math_floor(ix / reg0.2.layers.layerScale);
              // math_floor@619
              var ty = math_floor(iy / reg0.2.layers.layerScale);
              // getPixel@2912
              if (reg0.2.currentPixels.getPixel(tx, ty) != 0) {
                // setPixel@2913
                reg0.2.currentPixels.setPixel(tx, ty, 0);
                if (reg0.1.length <= 0) {
                  // __expand@84
                  reg0.1.__expand(0);
                }
                reg0.1.array[0] = true;
              }
            }
          }
        } else {
          // alloc_array@333
          // <none>@334
          var distances = <none>(alloc_array([missing expr], 0));
          // alloc_bytes@14396
          // allocI32@53
          var queue = allocI32(alloc_bytes(0), 0);
          // closure capture
          <construct0>().0 = reg35;
          // closure capture
          <construct0>().1 = reg36;
          // closure capture
          <construct0>().2 = reg32;
          // closure capture
          <construct0>().3 = distances;
          // closure capture
          <construct0>().4 = queue;
          // closure : <none>@33312
          var add = (ix: other, iy: Int, d: Int, _: Int) -> {
            var flagIdx = d - ix.2 * ix.1 - ix.0 + iy;
            var dist = if (ix.3.length <= flagIdx) {
              null;
            } else {
              ix.3.array[flagIdx];
            };
            if (dist != null) {
              if (dist != null) {
                if (dist <= reg3) {
                  return;
                }
              }
            }
            if (ix.3.length <= flagIdx) {
              // __expand@84
              ix.3.__expand(flagIdx);
            }
            ix.3.array[flagIdx] = reg3;
            // push@302
            // push@302
            // push@302
          };
          // closure capture
          <construct0>().0 = reg0.1;
          // closure capture
          <construct0>().1 = reg0.2;
          // closure capture
          <construct0>().2 = maxX;
          // closure capture
          <construct0>().3 = maxY;
          // closure capture
          <construct0>().4 = collideScale;
          // closure capture
          <construct0>().5 = startX;
          // closure capture
          <construct0>().6 = startY;
          // closure capture
          <construct0>().7 = radiusSq;
          // closure capture
          <construct0>().8 = add;
          // closure : <none>@33313
          var process = (ix: other, iy: Int, d: Int, _: Int) -> {
            if (0 <= iy) {
            }
            if (iy > ix.2) {
              return;
            }
            if (0 <= d) {
            }
            if (d > ix.3) {
              return;
            }
            // math_abs@16696
            var dx = math_abs(iy - ix.5);
            // math_abs@16696
            var dy = math_abs(d - ix.6);
            var distSq = dx * dx + dy * dy;
            if (ix.1.collideEnable) {
              if (ix.1.collidePixels != null) {
                // math_floor@619
                // math_floor@619
                // getPixel@2912
              }
            }
            var collide = if (ix.1.collidePixels.getPixel(math_floor(iy * ix.4), math_floor(d * ix.4)) && ix.1.layers.collideMask == ix.1.layers.collideMask) {
              true;
            } else {
              false;
            };
            if (reg3 == 0) {
              if (collide) {
                return;
              }
            }
            // math_floor@619
            var tx = math_floor(iy / ix.1.layers.layerScale);
            // math_floor@619
            var ty = math_floor(d / ix.1.layers.layerScale);
            // getPixel@2912
            var currentColor = ix.1.currentPixels.getPixel(tx, ty);
            if (!ix.1.paintOverride) {
            }
            if (currentColor == 0) {
              if (ix.1.currentLayerValue != null) {
              }
              if (ix.1.currentLayerValue != currentColor) {
                // setPixel@2913
                ix.1.currentPixels.setPixel(tx, ty, ix.1.currentLayerValue);
                if (ix.0.length <= 0) {
                  // __expand@84
                  ix.0.__expand(0);
                }
                ix.0.array[0] = true;
              }
            }
            if (collide) {
              return;
            }
            var newD = reg3 + 1;
            ix.8(iy - ix.1.layers.layerScale, d, newD);
            ix.8(iy + ix.1.layers.layerScale, d, newD);
            ix.8(iy, d - ix.1.layers.layerScale, newD);
            ix.8(iy, d + ix.1.layers.layerScale, newD);
          };
          // math_round@16697
          // math_round@16697
          add(math_round(startX), math_round(startY), 0);
          while (queue.length > 0) {
            // shift@304
            // shift@304
            // shift@304
            process(queue.shift(), queue.shift(), queue.shift());
          }
        }
        // uploadPixels@2616
        reg0.2.currentTexture.uploadPixels(reg0.2.currentPixels, null, null);
      }
    };
    // closure capture
    <construct0>().0 = modified;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = drawBrush;
    // closure capture
    <construct0>().3 = paint;
    // closure : <none>@33314
    this.interactive.onPush = (e: other, _: hxd.Event) -> {
      reg1.propagate = false;
      if (e.0.length <= 0) {
        // __expand@84
        e.0.__expand(0);
      }
      e.0.array[0] = false;
      // prepareUploadPixels@33238
      e.1.prepareUploadPixels();
      e.2();
      e.3();
    };
    // closure capture
    <construct0>().0 = modified;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = drawBrush;
    // closure : <none>@33315
    this.interactive.onRelease = (e: other, _: hxd.Event) -> {
      reg1.propagate = false;
      e.2();
      if (e.0.length <= 0) {
      }
      if (e.0.array[0]) {
        // saveUploadPixels@33239
        e.1.saveUploadPixels();
      }
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var layerChanged = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = layer;
    // closure capture
    <construct0>().2 = drawBrush;
    // closure capture
    <construct0>().3 = layerChanged;
    // closure : <none>@33316
    this.interactive.onKeyDown = (e: other, _: hxd.Event) -> {
      if (e.3.length <= 0) {
      }
      if (e.3.array[0]) {
        return;
      }
      var NB_KEYS = e.1.values.length + 1;
      while (48 + NB_KEYS > 48) {
        var k = 48;
        k++;
        // isPressed@15801
        if (isPressed(k)) {
          if (e.3.length <= 0) {
            // __expand@84
            e.3.__expand(0);
          }
          e.3.array[0] = true;
          if (e.1.values.length <= k - 48 - 1 + NB_KEYS % NB_KEYS) {
          }
          e.0.currentLayerValue = e.1.values.array[k - 48 - 1 + NB_KEYS % NB_KEYS].index;
        }
      }
      e.2();
      if (e.3.length <= 0) {
      }
      if (e.3.array[0]) {
        // closure : <none>@33317
        // delay@2867
      }
    };
    // closure capture
    <construct0>().0 = drawBrush;
    // closure capture
    <construct0>().1 = paint;
    // closure : <none>@33318
    this.interactive.onMove = (e: other, _: hxd.Event) -> {
      e.0();
      // isDown@15802
      if (isDown(0)) {
        reg1.propagate = false;
        e.1();
      }
    };
    // updateVisuals@33241
    reg1.updateVisuals();
  }

  function drawCircle(originY: Float, originZ: Float, radius: Float, thickness: Float, color: Float, _: Int) {
    var newColor = new h3d.Vector4Impl@323(color >> 16 && 255 * 0.00392156862745098, color >> 8 && 255 * 0.00392156862745098, color && 255 * 0.00392156862745098, color >> 24 * 0.00392156862745098);
    if (this.brushes != null) {
      if (this.brushes.length != 0) {
        if (this.brushes.length <= 0) {
        }
        if (this.brushes.array[0].scaleX == radius) {
          if (this.brushes.length <= 0) {
          }
        }
      }
    }
    if (this.brushes.array[0].material.mshader.color__ != newColor) {
      this.brushes = this.brushes;
      var gBrush = new h3d.scene.Mesh@794([missing expr], null, [missing expr]);
      if (gBrush.scaleY != radius) {
        if (true) {
        }
        if (true) {
          if (gBrush.flags && 131072 != 0) {
          }
        }
      }
      if (gBrush.scaleX != radius) {
        if (true) {
        }
        if (true) {
          if (gBrush.flags && 131072 != 0) {
          }
        }
      }
      var pass = gBrush.material.passes;
      pass = [missing expr].material.passes;
    }
    while (this.brushes.length > 0) {
      if (this.brushes.length <= 0) {
        var g = null;
      }
      g = this.brushes.array[0];
      0++;
    }
    while (this.brushes.length > 0) {
      if (this.brushes.length <= 0) {
        g = null;
      }
      g = this.brushes.array[0];
      0++;
      if (g.x != originX) {
        if (true) {
        }
        if (true) {
          if (g.flags && 131072 != 0) {
          }
        }
      }
      if (g.y != originY) {
        if (true) {
        }
        if (true) {
          if (g.flags && 131072 != 0) {
          }
        }
      }
      if (g.z != originZ + 0.025) {
        if (true) {
        }
        if (true) {
          if (g.flags && 131072 != 0) {
          }
        }
      }
    }
  }
}

class hrt.prefab.l3d.Layers2D extends hrt.prefab.Object3D {
  var layers: hl.types.ArrayObj;
  var layerScale: Int;
  var collidePath: <none>;
  var collideMask: Int;
  var worldSize: Int;
  var offsetX: Int;
  var offsetY: Int;
  var layerTextures: haxe.ds.StringMap;
  var highlightColor: Int;
  var keepVisible: Bool;
  var tool: hrt.prefab.l3d.Layers2DTool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.Layers2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tool = null;
    this.keepVisible = false;
    this.highlightColor = 16711935;
    this.layerTextures = new haxe.ds.StringMap@137();
    this.offsetY = 0;
    this.offsetX = 0;
    this.worldSize = 4096;
    this.collideMask = 16711680;
    this.layerScale = 1;
    // alloc_array@333
    // <none>@334
    this.layers = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Layers2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "layers", type: null};
      alloc_array([missing expr], 26)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "layerScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "collidePath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 16711680, hasSetter: false, meta: new dynobj@10325(), name: "collideMask", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: 4096, hasSetter: false, meta: new dynobj@10325(), name: "worldSize", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offsetX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offsetY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: 16711935, hasSetter: false, meta: new dynobj@10325(), name: "highlightColor", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "keepVisible", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Layers2D.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return hrt.prefab.l3d.$Layers2D.serializablePropsFields;
  }

  function makeInstance() {
    // makeInstance@4862
    this.makeInstance();
    while (this.layers.length > 0) {
      if (this.layers.length <= 0) {
        var l = null;
      }
      l = this.layers.array[0];
      0++;
      var path = new haxe.io.Path@10522(this.shared.currentPath);
      path.ext = "dat";
      // toString@16006
      var datDir = path.toString();
      // __add__@21
      // __add__@21
      var fileName = "layer_" + l.name + ".png";
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // loadPixels@33246
      var pixels = this.loadPixels(datDir + "/" + this.name + "/" + fileName);
      if (pixels.innerFormat != [unknown enum variant]) {
        // set_innerFormat@2901
        // convert@2911
        pixels.convert([unknown enum variant]);
      }
      if (pixels != null) {
        // set@533
        this.layerTextures.set(l.name, pixels);
      }
    }
  }

  function loadPixels(_: <none>): hxd.Pixels {
    try {
      // load@11797
      // toImage@11788
      // getPixels@7797
      return hxd.res.$Loader.currentInstance.load(path).toImage().getPixels(null, null);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      return null;
    }
    throw [missing expr]
  }

  function getLayer(_: <none>): hxd.Pixels {
    // get@532
    return this.layerTextures.get(key);
  }

  function getLayerColor(x: hxd.Pixels, y: Float, _: Float): Int {
    if (layer == null) {
      return -1;
    }
    var ix = x - this.offsetX / this.layerScale;
    var iy = y - this.offsetY / this.layerScale;
    if (0 <= ix) {
      if (ix <= layer.width) {
        if (0 <= iy) {
        }
      }
    }
    if (iy > layer.height) {
      return -1;
    }
    // getPixel@2912
    return layer.getPixel(ix, iy);
  }

  function getLayerValue(x: <none>, y: Float, _: Float): <none> {
    // getLayer@33247
    // getLayerColor@33248
    var color = this.getLayerColor(this.getLayer(key), x, y);
    if (color == -1) {
      return null;
    }
    while (this.layers.length > 0) {
      if (this.layers.length <= 0) {
        var layer = null;
      }
      layer = this.layers.array[0];
      0++;
      if (layer.name == key) {
        while (layer.values.length > 0) {
          if (layer.values.length <= 0) {
            var lv = null;
          }
          lv = layer.values.array[0];
          0++;
          if (lv.index == color) {
            return lv.name;
          }
        }
      }
    }
    return null;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    if (this.tool == null) {
      this.tool = new hrt.prefab.l3d.Layers2DTool@27380(ctx, this);
    }
    this.tool.ctx = ctx;
    // setup@33232
    this.tool.setup();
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
    if (obj["layers"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["layers"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        reg12++;
        var idx = 0;
        if (_elem != null) {
          if (_elem["values"] == null) {
            // alloc_array@333
            // <none>@334
            break;
          }
          _a = _elem["values"];
          // alloc_array@333
          // <none>@334
          target = <none>(alloc_array([missing expr], 0));
          // get_length@552
          // resize@83
          target.resize(_a.get_length());
          while (_a.get_length() > 0) {
            // get_length@552
            _elem = _a.array(0);
            idx = 0;
            idx++;
            if (_elem != null) {
            }
            if (target.length <= idx) {
              // __expand@84
              target.__expand(idx);
            }
            target.array[idx] = null;
          }
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.layers = target;
    if (obj["layerScale"] != null) {
    }
    this.layerScale = 1;
    this.collidePath = obj["collidePath"];
    if (obj["collideMask"] != null) {
    }
    this.collideMask = 16711680;
    if (obj["worldSize"] != null) {
    }
    this.worldSize = 4096;
    if (obj["offsetX"] != null) {
    }
    this.offsetX = 0;
    if (obj["offsetY"] != null) {
    }
    this.offsetY = 0;
    if (obj["highlightColor"] != null) {
    }
    this.highlightColor = 16711935;
    if (obj["keepVisible"] != null) {
    }
    if (obj["keepVisible"]) {
    }
    this.keepVisible = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.layers = obj.layers;
    this.layerScale = obj.layerScale;
    this.collidePath = obj.collidePath;
    this.collideMask = obj.collideMask;
    this.worldSize = obj.worldSize;
    this.offsetX = obj.offsetX;
    this.offsetY = obj.offsetY;
    this.highlightColor = obj.highlightColor;
    this.keepVisible = obj.keepVisible;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.layers.length > 0) {
      if (this.layers == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.layers;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          reg7++;
          var idx = 0;
          if (_elem != null) {
            if (_elem["values"] == null) {
              // alloc_array@333
              // <none>@334
              break;
            }
            _a = _elem["values"];
            // alloc_array@333
            // <none>@334
            target = <none>(alloc_array([missing expr], 0));
            // get_length@552
            // resize@83
            target.resize(_a.get_length());
            while (_a.get_length() > 0) {
              // get_length@552
              _elem = _a.array(0);
              idx = 0;
              idx++;
              if (_elem != null) {
              }
              if (target.length <= idx) {
                // __expand@84
                target.__expand(idx);
              }
              target.array[idx] = null;
            }
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["layers"] = target;
    }
    if (this.layerScale != 1) {
      obj["layerScale"] = this.layerScale;
    }
    if (this.collidePath != null) {
      obj["collidePath"] = this.collidePath;
    }
    if (this.collideMask != 16711680) {
      obj["collideMask"] = this.collideMask;
    }
    if (this.worldSize != 4096) {
      obj["worldSize"] = this.worldSize;
    }
    if (this.offsetX != 0) {
      obj["offsetX"] = this.offsetX;
    }
    if (this.offsetY != 0) {
      obj["offsetY"] = this.offsetY;
    }
    if (this.highlightColor != 16711935) {
      obj["highlightColor"] = this.highlightColor;
    }
    if (this.keepVisible != false) {
      obj["keepVisible"] = this.keepVisible;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.layerTextures = new haxe.ds.StringMap@137();
    this.tool = null;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.name = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.name;
}

static function <none>(_: other) {
  // selectLayer@33240
  reg0.1.selectLayer(reg0.0.name);
  // rebuildInspector@13383
  reg0.1.ctx.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.name = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.name;
}

static function <none>(_: other) {
  reg0.0.currentLayerValue = reg0.1.index;
  // rebuildInspector@13383
  reg0.0.ctx.rebuildInspector();
}

static function <none>(header: hrt.prefab.l3d.Layers2DTool, content: hide.kit.Element, item: hide.kit.Element, index: other, _: Int) {
  var element = new hide.kit.Color@16489(content, "item.color");
  // set_label@24711
  element.fieldName = "color";
  // set_value@24714
  // closure capture
  <construct0>().0 = index;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@33262
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.color = temp.1.get_value();
  };
  // closure : <none>@33263
  if (index.<none> == null) {
  } else {
    // closure : <none>@24796
  }
  element.getFieldValue = index.<none>.<none>;
  element = new hide.kit.Input@16493(content, "item.name");
  // set_label@24711
  element.fieldName = "name";
  // set_value@24714
  // closure capture
  <construct0>().0 = index;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@33264
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.name = temp.1.get_value();
  };
  // closure : <none>@33265
  element.getFieldValue = index.<none>;
  element = new hide.kit.Button@16460(content, "#Button:2", "Paint");
  // closure capture
  <construct0>().0 = header;
  // closure capture
  <construct0>().1 = index;
  // closure : <none>@33266
  element.onClick = (_: other) -> {
    reg0.0.currentLayerValue = reg0.1.index;
    // rebuildInspector@13383
    reg0.0.ctx.rebuildInspector();
  };
  if (header.currentLayerValue != null) {
  }
  if (header.currentLayerValue == index.index) {
  }
  // set_highlight@24777
  var _ = true;
}

static function <none>(_: other): other {
  var i = 1;
  var found = true;
  while (found) {
    found = false;
    while (reg0.values.length > 0) {
      if (reg0.values.length <= 0) {
        var value = null;
      }
      value = reg0.values.array[0];
      0++;
      if (value.index == i) {
        i++;
        found = true;
        break;
      }
    }
  }
  return {color: 16711680, index: i, name: "newValue"};
}

static function <none>(_: Function, _: hide.kit.Element, _: hide.kit.Element, _: Dynamic, _: Int) {
  reg0(reg1, reg2, reg3, reg4);
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateColors@33235
  _.updateColors();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.values = temp.1.get_value();
}

static function <none>(_: other): hl.types.ArrayObj {
  return reg0.values;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.collideEnable = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Bool {
  return reg0.collideEnable;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  if (_.collideMap != null) {
    // dispose@2617
    _.collideMap.dispose();
  }
  _.collideMap = null;
  // updateVisuals@33241
  _.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.layers.collidePath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): <none> {
  return reg0.layers.collidePath;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.layers.collideMask = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Int {
  return reg0.layers.collideMask;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.highlightNotPaintedPixels = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Bool {
  return reg0.highlightNotPaintedPixels;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.layers.highlightColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Int {
  return reg0.layers.highlightColor;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.brushRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Float {
  return reg0.brushRadius;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.eraseRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Float {
  return reg0.eraseRadius;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.layerAlpha = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Float {
  return reg0.layerAlpha;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.paintOverride = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Bool {
  return reg0.paintOverride;
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.layers.keepVisible = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): Bool {
  return reg0.layers.keepVisible;
}

static function <none>(_: Function, _: hide.kit.Element, _: hide.kit.Element, _: Dynamic, _: Int) {
  reg0(reg1, reg2, reg3, reg4);
}

static function <none>(isTemp: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  // updateVisuals@33241
  isTemp.updateVisuals();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.layers.layers = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Layers2DTool): hl.types.ArrayObj {
  return reg0.layers.layers;
}

static function <none>(undo: hrt.prefab.l3d.Layers2DTool, _: Bool) {
  var revertDataToApply = if (reg1) {
    undo.revertCurrentIdx--;
    undo.revertCurrentIdx = undo.revertCurrentIdx;
    if (undo.revertList.length <= undo.revertCurrentIdx) {
      null;
    } else {
      undo.revertList.array[undo.revertCurrentIdx];
    };
  } else {
    reg5++;
    undo.revertCurrentIdx = reg5;
    if (undo.revertList.length <= undo.revertCurrentIdx) {
      null;
    } else {
      undo.revertList.array[undo.revertCurrentIdx];
    };
  };
  undo.currentPixels = revertDataToApply.pixels;
  // set@533
  undo.layers.layerTextures.set(revertDataToApply.layer, undo.currentPixels);
  if (undo.currentLayer == revertDataToApply.layer) {
    // uploadPixels@2616
    undo.currentTexture.uploadPixels(undo.currentPixels, null, null);
    // updateVisuals@33241
    undo.updateVisuals();
  }
}

static function <none>(_: other) {
  // get_mouseX@3177
  // get_mouseY@3178
  // screenToGround@13398
  var worldPos = screenToGround(reg0.1.ctx, reg0.0.get_mouseX(), reg0.0.get_mouseY(), null, null);
  if (worldPos == null) {
    // clearBrushes@33233
    reg0.1.clearBrushes();
    return;
  }
  var radius = reg0.1.brushRadius;
  var color = reg0.2.color;
  // isDown@15802
  if (isDown(16)) {
    radius = reg0.1.eraseRadius;
    color = 16711680;
  }
  // drawCircle@33244
  drawCircle(reg0.1, worldPos.x, worldPos.y, worldPos.z, radius, 5, color);
}

static function <none>(e: other, _: hxd.Event) {
  // isDown@15802
  if (isDown(17)) {
    // isDown@15802
    if (isDown(16)) {
      e.0.eraseRadius = e.0.eraseRadius + reg1.wheelDelta * 2;
      e.0.eraseRadius = 1;
      // getById@13423
      // set_value@24714
    } else {
      e.0.brushRadius = e.0.brushRadius + reg1.wheelDelta * 2;
      e.0.brushRadius = 1;
      // getById@13423
      // set_value@24714
    }
    reg1.propagate = false;
    e.1();
  }
}

static function <none>(ix: other, iy: Int, d: Int, _: Int) {
  var flagIdx = d - ix.2 * ix.1 - ix.0 + iy;
  var dist = if (ix.3.length <= flagIdx) {
    null;
  } else {
    ix.3.array[flagIdx];
  };
  if (dist != null) {
    if (dist != null) {
      if (dist <= reg3) {
        return;
      }
    }
  }
  if (ix.3.length <= flagIdx) {
    // __expand@84
    ix.3.__expand(flagIdx);
  }
  ix.3.array[flagIdx] = reg3;
  // push@302
  // push@302
  // push@302
}

static function <none>(ix: other, iy: Int, d: Int, _: Int) {
  if (0 <= iy) {
  }
  if (iy > ix.2) {
    return;
  }
  if (0 <= d) {
  }
  if (d > ix.3) {
    return;
  }
  // math_abs@16696
  var dx = math_abs(iy - ix.5);
  // math_abs@16696
  var dy = math_abs(d - ix.6);
  var distSq = dx * dx + dy * dy;
  if (ix.1.collideEnable) {
    if (ix.1.collidePixels != null) {
      // math_floor@619
      // math_floor@619
      // getPixel@2912
    }
  }
  var collide = if (ix.1.collidePixels.getPixel(math_floor(iy * ix.4), math_floor(d * ix.4)) && ix.1.layers.collideMask == ix.1.layers.collideMask) {
    true;
  } else {
    false;
  };
  if (reg3 == 0) {
    if (collide) {
      return;
    }
  }
  // math_floor@619
  var tx = math_floor(iy / ix.1.layers.layerScale);
  // math_floor@619
  var ty = math_floor(d / ix.1.layers.layerScale);
  // getPixel@2912
  var currentColor = ix.1.currentPixels.getPixel(tx, ty);
  if (!ix.1.paintOverride) {
  }
  if (currentColor == 0) {
    if (ix.1.currentLayerValue != null) {
    }
    if (ix.1.currentLayerValue != currentColor) {
      // setPixel@2913
      ix.1.currentPixels.setPixel(tx, ty, ix.1.currentLayerValue);
      if (ix.0.length <= 0) {
        // __expand@84
        ix.0.__expand(0);
      }
      ix.0.array[0] = true;
    }
  }
  if (collide) {
    return;
  }
  var newD = reg3 + 1;
  ix.8(iy - ix.1.layers.layerScale, d, newD);
  ix.8(iy + ix.1.layers.layerScale, d, newD);
  ix.8(iy, d - ix.1.layers.layerScale, newD);
  ix.8(iy, d + ix.1.layers.layerScale, newD);
}

static function <none>(_: other) {
  // isDown@15802
  var clean = isDown(16);
  // get_mouseX@3177
  // get_mouseY@3178
  // screenToGround@13398
  var worldPos = screenToGround(reg0.2.ctx, reg0.0.get_mouseX(), reg0.0.get_mouseY(), null, null);
  // math_floor@619
  var MAX_X = math_floor(reg0.2.currentPixels.width * reg0.2.layers.layerScale) - 1;
  // math_floor@619
  var MAX_Y = math_floor(reg0.2.currentPixels.height * reg0.2.layers.layerScale) - 1;
  if (reg0.2.collidePixels != null) {
  }
  if (null != null) {
  }
  var collideScale = 4096 / reg0.2.layers.worldSize;
  if (worldPos != null) {
    var startX = worldPos.x - reg0.2.layers.offsetX;
    var startY = worldPos.y - reg0.2.layers.offsetY;
    var brRadius = if (clean) {
      reg0.2.eraseRadius;
    } else {
      reg0.2.brushRadius;
    };
    var radiusSq = brRadius * brRadius;
    // math_floor@619
    var minX = if (0 > math_floor(startX - brRadius)) {
      0;
    } else {
      if (math_floor(startX - brRadius) > MAX_X) {
        MAX_X;
      } else {
        math_floor(startX - brRadius);
      };
    };
    // math_ceil@621
    var maxX = if (0 > math_ceil(startX + brRadius)) {
      0;
    } else {
      if (math_ceil(startX + brRadius) > minX) {
        minX;
      } else {
        math_ceil(startX + brRadius);
      };
    };
    // math_floor@619
    var minY = if (0 > math_floor(startY - brRadius)) {
      0;
    } else {
      if (math_floor(startY - brRadius) > MAX_Y) {
        MAX_Y;
      } else {
        math_floor(startY - brRadius);
      };
    };
    // math_ceil@621
    var maxY = if (0 > math_ceil(startY + brRadius)) {
      0;
    } else {
      if (math_ceil(startY + brRadius) > minY) {
        minY;
      } else {
        math_ceil(startY + brRadius);
      };
    };
    if (clean) {
      while (maxY > minY) {
        var iy = minY;
        iy++;
        while (maxX > minX) {
          var ix = minX;
          ix++;
          var vec.x = ix - startX;
          var vec.y = iy - startY;
          var distSq = vec.x * vec.x + vec.y * vec.y;
          // math_floor@619
          var tx = math_floor(ix / reg0.2.layers.layerScale);
          // math_floor@619
          var ty = math_floor(iy / reg0.2.layers.layerScale);
          // getPixel@2912
          if (reg0.2.currentPixels.getPixel(tx, ty) != 0) {
            // setPixel@2913
            reg0.2.currentPixels.setPixel(tx, ty, 0);
            if (reg0.1.length <= 0) {
              // __expand@84
              reg0.1.__expand(0);
            }
            reg0.1.array[0] = true;
          }
        }
      }
    } else {
      // alloc_array@333
      // <none>@334
      var distances = <none>(alloc_array([missing expr], 0));
      // alloc_bytes@14396
      // allocI32@53
      var queue = allocI32(alloc_bytes(0), 0);
      // closure capture
      <construct0>().0 = reg35;
      // closure capture
      <construct0>().1 = reg36;
      // closure capture
      <construct0>().2 = reg32;
      // closure capture
      <construct0>().3 = distances;
      // closure capture
      <construct0>().4 = queue;
      // closure : <none>@33312
      var add = (ix: other, iy: Int, d: Int, _: Int) -> {
        var flagIdx = d - ix.2 * ix.1 - ix.0 + iy;
        var dist = if (ix.3.length <= flagIdx) {
          null;
        } else {
          ix.3.array[flagIdx];
        };
        if (dist != null) {
          if (dist != null) {
            if (dist <= reg3) {
              return;
            }
          }
        }
        if (ix.3.length <= flagIdx) {
          // __expand@84
          ix.3.__expand(flagIdx);
        }
        ix.3.array[flagIdx] = reg3;
        // push@302
        // push@302
        // push@302
      };
      // closure capture
      <construct0>().0 = reg0.1;
      // closure capture
      <construct0>().1 = reg0.2;
      // closure capture
      <construct0>().2 = maxX;
      // closure capture
      <construct0>().3 = maxY;
      // closure capture
      <construct0>().4 = collideScale;
      // closure capture
      <construct0>().5 = startX;
      // closure capture
      <construct0>().6 = startY;
      // closure capture
      <construct0>().7 = radiusSq;
      // closure capture
      <construct0>().8 = add;
      // closure : <none>@33313
      var process = (ix: other, iy: Int, d: Int, _: Int) -> {
        if (0 <= iy) {
        }
        if (iy > ix.2) {
          return;
        }
        if (0 <= d) {
        }
        if (d > ix.3) {
          return;
        }
        // math_abs@16696
        var dx = math_abs(iy - ix.5);
        // math_abs@16696
        var dy = math_abs(d - ix.6);
        var distSq = dx * dx + dy * dy;
        if (ix.1.collideEnable) {
          if (ix.1.collidePixels != null) {
            // math_floor@619
            // math_floor@619
            // getPixel@2912
          }
        }
        var collide = if (ix.1.collidePixels.getPixel(math_floor(iy * ix.4), math_floor(d * ix.4)) && ix.1.layers.collideMask == ix.1.layers.collideMask) {
          true;
        } else {
          false;
        };
        if (reg3 == 0) {
          if (collide) {
            return;
          }
        }
        // math_floor@619
        var tx = math_floor(iy / ix.1.layers.layerScale);
        // math_floor@619
        var ty = math_floor(d / ix.1.layers.layerScale);
        // getPixel@2912
        var currentColor = ix.1.currentPixels.getPixel(tx, ty);
        if (!ix.1.paintOverride) {
        }
        if (currentColor == 0) {
          if (ix.1.currentLayerValue != null) {
          }
          if (ix.1.currentLayerValue != currentColor) {
            // setPixel@2913
            ix.1.currentPixels.setPixel(tx, ty, ix.1.currentLayerValue);
            if (ix.0.length <= 0) {
              // __expand@84
              ix.0.__expand(0);
            }
            ix.0.array[0] = true;
          }
        }
        if (collide) {
          return;
        }
        var newD = reg3 + 1;
        ix.8(iy - ix.1.layers.layerScale, d, newD);
        ix.8(iy + ix.1.layers.layerScale, d, newD);
        ix.8(iy, d - ix.1.layers.layerScale, newD);
        ix.8(iy, d + ix.1.layers.layerScale, newD);
      };
      // math_round@16697
      // math_round@16697
      add(math_round(startX), math_round(startY), 0);
      while (queue.length > 0) {
        // shift@304
        // shift@304
        // shift@304
        process(queue.shift(), queue.shift(), queue.shift());
      }
    }
    // uploadPixels@2616
    reg0.2.currentTexture.uploadPixels(reg0.2.currentPixels, null, null);
  }
}

static function <none>(e: other, _: hxd.Event) {
  reg1.propagate = false;
  if (e.0.length <= 0) {
    // __expand@84
    e.0.__expand(0);
  }
  e.0.array[0] = false;
  // prepareUploadPixels@33238
  e.1.prepareUploadPixels();
  e.2();
  e.3();
}

static function <none>(e: other, _: hxd.Event) {
  reg1.propagate = false;
  e.2();
  if (e.0.length <= 0) {
  }
  if (e.0.array[0]) {
    // saveUploadPixels@33239
    e.1.saveUploadPixels();
  }
}

static function <none>(_: other) {
  // rebuildInspector@13383
  reg0.0.ctx.rebuildInspector();
}

static function <none>(e: other, _: hxd.Event) {
  if (e.3.length <= 0) {
  }
  if (e.3.array[0]) {
    return;
  }
  var NB_KEYS = e.1.values.length + 1;
  while (48 + NB_KEYS > 48) {
    var k = 48;
    k++;
    // isPressed@15801
    if (isPressed(k)) {
      if (e.3.length <= 0) {
        // __expand@84
        e.3.__expand(0);
      }
      e.3.array[0] = true;
      if (e.1.values.length <= k - 48 - 1 + NB_KEYS % NB_KEYS) {
      }
      e.0.currentLayerValue = e.1.values.array[k - 48 - 1 + NB_KEYS % NB_KEYS].index;
    }
  }
  e.2();
  if (e.3.length <= 0) {
  }
  if (e.3.array[0]) {
    // closure : <none>@33317
    // delay@2867
  }
}

static function <none>(e: other, _: hxd.Event) {
  e.0();
  // isDown@15802
  if (isDown(0)) {
    reg1.propagate = false;
    e.1();
  }
}

