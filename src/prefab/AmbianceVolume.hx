// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$Shape extends hl.Enum {

  dynamic function Sphere(): other {
    return Sphere(reg0);
  }

  dynamic function Box(_: Float, _: Float): other {
    return Box(reg0, reg1, reg2);
  }
}

class prefab.$AmbianceVolumeObject extends hl.Class {

  dynamic function __constructor__(parent: rfx.AmbianceManager, _: h3d.scene.Object) {
    this.factor = 0;
    this.ambianceManager = null;
    // alloc_array@333
    // <none>@334
    this.effects = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.ambianceManager = ambianceManager;
    this.innerShape = Sphere(1);
    this.outerShape = Sphere(1);
  }
}

class prefab.$AmbianceVolume extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.outerShapeDebug = {color: -16716033, mesh: null};
    this.innerShapeDebug = {color: -65281, mesh: null};
    this.debug = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$AmbianceVolume.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "priority", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debug", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$AmbianceVolume.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return prefab.$AmbianceVolume.serializablePropsFields;
  }
}

class prefab.AmbianceVolume extends hrt.prefab.Object3D {
  var priority: Int;
  var innerShape: other;
  var outerShape: other;
  var debug: Bool;
  var innerShapeDebug: other;
  var outerShapeDebug: other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.AmbianceVolume, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.outerShapeDebug = {color: -16716033, mesh: null};
    this.innerShapeDebug = {color: -65281, mesh: null};
    this.debug = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$AmbianceVolume.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "priority", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debug", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$AmbianceVolume.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return prefab.$AmbianceVolume.serializablePropsFields;
  }

  function __newInit(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, contextShared);
    this.innerShape = Sphere(1);
    this.outerShape = Sphere(1);
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(data);
    // closure : <none>@38129
    var loadShape = (shape: Dynamic) -> {
      if (shape == null) {
        return Sphere(1);
      }
      switch (shape["shape"]) {
        default:
          // thrown@23
          throw thrown("not implemented")
          return Sphere(shape["radius"]);
          return Box(shape["x"], shape["y"], shape["z"]);
      }
    };
    this.innerShape = loadShape(data["innerShape"]);
    this.outerShape = loadShape(data["outerShape"]);
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(_tmp_data);
    var s = _tmp_data;
    // save@27930
    // load@27928
    this.load(s.save());
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    // closure : <none>@38130
    var saveShape = (shape: other) -> {
      if (shape == null) {
        return {radius: 1, shape: 0};
      }
      switch (shape.constructorIndex) {
        case 0:
          var radius = shape.0;
          return {radius: radius, shape: 0};
          var x = shape.0;
          var y = shape.1;
          var z = shape.2;
          return {shape: 1, x: x, y: y, z: z};
      }
      return null;
    };
    obj.innerShape = saveShape(this.innerShape);
    obj.outerShape = saveShape(this.outerShape);
    return obj;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var o = new prefab.AmbianceVolumeObject@33049($Game._inst.ambiance, parent3d);
    o.innerShape = this.innerShape;
    o.outerShape = this.outerShape;
    o.priority = this.priority;
    return o;
  }

  function postMakeInstance() {
    var o = this.local3d;
    // closure : <none>@38131
    // findAll@4790
    var rendererFxs = findAll(this, null, (p: hrt.prefab.Prefab) -> {
      // isOfType@387
      if (isOfType(p, hrt.prefab.rfx.$RendererFX)) {
      }
      if (p.enabled) {
      }
      return false;
    }, null, null);
    // alloc_array@333
    // <none>@334
    o.effects = <none>(alloc_array([missing expr], 0));
    while (rendererFxs.length > 0) {
      if (rendererFxs.length <= 0) {
        var r = null;
      }
      r = rendererFxs.array[0];
      0++;
      // push@64
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var volume = this.local3d;
    volume.innerShape = this.innerShape;
    volume.outerShape = this.outerShape;
    volume.priority = this.priority;
    // closure : <none>@38132
    var applyDebug = this.<none>;
    applyDebug(this.innerShapeDebug, this.innerShape);
    applyDebug(this.outerShapeDebug, this.outerShape);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var shapeSelect = null;
    var params = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Spatial Renderer FX");
    element = new hide.kit.Checkbox@16484(element, "debug");
    // set_label@24711
    element.fieldName = "debug";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38133
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.debug = temp.0.get_value();
    };
    // closure : <none>@38134
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "priority", 0, 10);
    element = new hide.kit.Range@16892("Priority");
    element.int = true;
    element.fieldName = "priority";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38135
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.priority = temp.1.get_value();
    };
    // closure : <none>@38136
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    shapeSelect = new hide.kit.Select@16446(element, "shapeSelect", [missing expr]);
    params = new hide.kit.Block@16912(element, "params");
    var _ = true;
    // enumConstructor@16378
    // set_value@24714
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = shapeSelect;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@38137
    shapeSelect.onValueChange = (_: other, _: Bool) -> {
      var prevInner = _.2.innerShape;
      var prevOuter = _.2.outerShape;
      // get_value@24713
      if ("Box" != _.1.get_value()) {
      }
      if ("Sphere" != _.1.get_value()) {
      } else {
        _.2.innerShape = Box(10, 10, 10);
        _.2.outerShape = Box(15, 15, 15);
        _.2.innerShape = Sphere(10);
        _.2.outerShape = Sphere(15);
      }
      var newInner = _.2.innerShape;
      var newOuter = _.2.outerShape;
      // closure capture
      <construct0>().0 = _.0;
      // closure capture
      <construct0>().1 = _.2;
      // closure capture
      <construct0>().2 = prevInner;
      // closure capture
      <construct0>().3 = prevOuter;
      // closure capture
      <construct0>().4 = newInner;
      // closure capture
      <construct0>().5 = newOuter;
      // closure : <none>@38138
      // recordUndo@13399
      _.0.recordUndo((undo: other, _: Bool) -> {
        if (reg1) {
        }
        undo.1.innerShape = undo.4;
        if (reg1) {
        }
        undo.1.outerShape = undo.5;
        // rebuildInspector@13383
        undo.0.rebuildInspector();
      });
      // rebuildInspector@13383
      _.0.rebuildInspector();
    };
    switch (this.innerShape.constructorIndex) {
      case 0:
        if (this.outerShape.constructorIndex == 0) {
          var r2 = this.outerShape.0;
          var r1 = this.innerShape.0;
          var innerRadius = null;
          var outerRadius = null;
          element = new hide.kit.Block@16912(params, "#Block:0");
          innerRadius = new hide.kit.Slider@16839(element, "innerRadius");
          // set_label@24711
          outerRadius = new hide.kit.Slider@16839(element, "outerRadius");
          // set_label@24711
          _ = true;
          // closure capture
          <construct0>().0 = ctx;
          // closure capture
          <construct0>().1 = this;
          // closure capture
          <construct0>().2 = innerRadius;
          // closure capture
          <construct0>().3 = outerRadius;
          // closure : <none>@38139
          var onChange = (_: other) -> {
            var prevInner = reg0.1.innerShape;
            var prevOuter = reg0.1.outerShape;
            // get_value@24713
            reg0.1.innerShape = Sphere(reg0.2.get_value());
            // get_value@24713
            reg0.1.outerShape = Sphere(reg0.3.get_value());
            var newInner = reg0.1.innerShape;
            var newOuter = reg0.1.outerShape;
            // closure capture
            <construct0>().0 = reg0.0;
            // closure capture
            <construct0>().1 = reg0.1;
            // closure capture
            <construct0>().2 = prevInner;
            // closure capture
            <construct0>().3 = prevOuter;
            // closure capture
            <construct0>().4 = newInner;
            // closure capture
            <construct0>().5 = newOuter;
            // closure : <none>@38140
            // recordUndo@13399
            reg0.0.recordUndo((undo: other, _: Bool) -> {
              if (reg1) {
              }
              undo.1.innerShape = undo.4;
              if (reg1) {
              }
              undo.1.outerShape = undo.5;
              // rebuildInspector@13383
              undo.0.rebuildInspector();
            });
          };
          // set_value@24714
          // set_value@24714
          // closure : <none>@38141
          outerRadius.onValueChange = onChange.<none>;
          innerRadius.onValueChange = onChange.<none>;
        } else {
          element = new hide.kit.Block@16912(params, "#Block:0");
          element = new hide.kit.Text@24889(element, "#Text:0", "Not yet implemented!");
          _ = true;
        }
      case 1:
        if (this.outerShape.constructorIndex == 1) {
          var x2 = this.outerShape.0;
          var y2 = this.outerShape.1;
          var z2 = this.outerShape.2;
          var z1 = this.innerShape.2;
          var y1 = this.innerShape.1;
          var x1 = this.innerShape.0;
          var innerX = null;
          var innerY = null;
          var innerZ = null;
          var outerX = null;
          var outerY = null;
          var outerZ = null;
          element = new hide.kit.Block@16912(params, "#Block:0");
          element = new hide.kit.Line@16459(element, "#Line:0");
          innerX = new hide.kit.Slider@16839(element, "innerX");
          innerY = new hide.kit.Slider@16839(element, "innerY");
          innerZ = new hide.kit.Slider@16839(element, "innerZ");
          element = new hide.kit.Line@16459(element, "#Line:1");
          outerX = new hide.kit.Slider@16839(element, "outerX");
          outerY = new hide.kit.Slider@16839(element, "outerY");
          outerZ = new hide.kit.Slider@16839(element, "outerZ");
          _ = true;
          // closure capture
          <construct0>().0 = ctx;
          // closure capture
          <construct0>().1 = this;
          // closure capture
          <construct0>().2 = innerX;
          // closure capture
          <construct0>().3 = innerY;
          // closure capture
          <construct0>().4 = innerZ;
          // closure capture
          <construct0>().5 = outerX;
          // closure capture
          <construct0>().6 = outerY;
          // closure capture
          <construct0>().7 = outerZ;
          // closure : <none>@38142
          onChange = (_: other) -> {
            var prevInner = reg0.1.innerShape;
            var prevOuter = reg0.1.outerShape;
            // get_value@24713
            // get_value@24713
            // get_value@24713
            reg0.1.innerShape = Box(reg0.2.get_value(), reg0.3.get_value(), reg0.4.get_value());
            // get_value@24713
            // get_value@24713
            // get_value@24713
            reg0.1.outerShape = Box(reg0.5.get_value(), reg0.6.get_value(), reg0.7.get_value());
            var newInner = reg0.1.innerShape;
            var newOuter = reg0.1.outerShape;
            // closure capture
            <construct0>().0 = reg0.0;
            // closure capture
            <construct0>().1 = reg0.1;
            // closure capture
            <construct0>().2 = prevInner;
            // closure capture
            <construct0>().3 = prevOuter;
            // closure capture
            <construct0>().4 = newInner;
            // closure capture
            <construct0>().5 = newOuter;
            // closure : <none>@38143
            // recordUndo@13399
            reg0.0.recordUndo((undo: other, _: Bool) -> {
              if (reg1) {
              }
              undo.1.innerShape = undo.4;
              if (reg1) {
              }
              undo.1.outerShape = undo.5;
              // rebuildInspector@13383
              undo.0.rebuildInspector();
            });
          };
          // set_value@24714
          // set_value@24714
          // set_value@24714
          // set_value@24714
          // set_value@24714
          // set_value@24714
          // closure : <none>@38144
          outerZ.onValueChange = onChange.<none>;
          outerY.onValueChange = onChange.<none>;
          outerX.onValueChange = onChange.<none>;
          innerZ.onValueChange = onChange.<none>;
          innerY.onValueChange = onChange.<none>;
          innerX.onValueChange = onChange.<none>;
        } else {
          element = new hide.kit.Block@16912(params, "#Block:0");
          element = new hide.kit.Text@24889(element, "#Text:0", "Not yet implemented!");
          _ = true;
        }
    }
  }

  function createPrim(_: other): h3d.prim.Primitive {
    switch (shape.constructorIndex) {
      case 0:
        var radius = shape.0;
        var prim = new h3d.prim.Sphere@4977(radius, 64, 64, null);
        prim = new h3d.prim.Sphere@4977();
        // addUVs@23885
        prim.addUVs();
        return prim;
        var x = shape.0;
        var y = shape.1;
        var z = shape.2;
        prim = new h3d.prim.Cube@4362(x, y, z, true);
        prim = new h3d.prim.Cube@4362();
        // addUVs@20864
        prim.addUVs();
        return prim;
    }
    return null;
  }

  function getFactor(_: h3d.VectorImpl): Float {
    if (this.local3d == null) {
      return 0;
    }
    return this.local3d.name(pos);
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
    if (obj["priority"] != null) {
    }
    this.priority = 0;
    if (obj["debug"] != null) {
    }
    if (obj["debug"]) {
    }
    this.debug = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.priority = obj.priority;
    this.innerShape = obj.innerShape;
    this.outerShape = obj.outerShape;
    this.debug = obj.debug;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.priority != 0) {
      obj["priority"] = this.priority;
    }
    if (this.debug != false) {
      obj["debug"] = this.debug;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.innerShapeDebug = {color: -65281, mesh: null};
    this.outerShapeDebug = {color: -16716033, mesh: null};
  }
}

class prefab.AmbianceVolumeObject extends h3d.scene.Object {
  var priority: Int;
  var innerShape: other;
  var outerShape: other;
  var effects: hl.types.ArrayObj;
  var ambianceManager: rfx.AmbianceManager;
  var factor: Float;
  var cam: h3d.Camera;

  static function __constructor__(ambianceManager: prefab.AmbianceVolumeObject, parent: rfx.AmbianceManager, _: h3d.scene.Object) {
    this.factor = 0;
    this.ambianceManager = null;
    // alloc_array@333
    // <none>@334
    this.effects = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.ambianceManager = ambianceManager;
    this.innerShape = Sphere(1);
    this.outerShape = Sphere(1);
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.effects != null) {
    }
    if (this.ambianceManager == null) {
      return;
    }
    this.factor = this.getFactor(ctx.camera.pos);
    // contains@73
    if (!this.ambianceManager.ambiances.contains(this)) {
      // push@64
    }
    // contains@73
    if (this.ambianceManager.ambiances.contains(this)) {
      // remove@74
    }
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    if (this.ambianceManager == null) {
      return;
    }
    // remove@74
  }

  function getFactor(_: h3d.VectorImpl): Float {
    switch (this.innerShape.constructorIndex) {
      case 0:
        if (this.outerShape.constructorIndex == 0) {
          var r2 = this.outerShape.0;
          var r1 = this.innerShape.0;
          // getAbsPos@3919
          // math_sqrt@15808
          var distance = math_sqrt(this.getAbsPos()._41 - pos.x * this.getAbsPos()._41 - pos.x + this.getAbsPos()._42 - pos.y * this.getAbsPos()._42 - pos.y + this.getAbsPos()._43 - pos.z * this.getAbsPos()._43 - pos.z);
          return 1;
          return 0;
        }
        return 1 - distance - r1 / r2 - r1;
        return 0;
        if (this.outerShape.constructorIndex == 1) {
          var x2 = this.outerShape.0;
          var y2 = this.outerShape.1;
          var z2 = this.outerShape.2;
          var z1 = this.innerShape.2;
          var y1 = this.innerShape.1;
          var x1 = this.innerShape.0;
          // thrown@23
          throw thrown("Not implemented")
        }
        return 0;
    }
    return 0;
  }
}

static function <none>(shape: Dynamic): other {
  if (shape == null) {
    return Sphere(1);
  }
  switch (shape["shape"]) {
    default:
      // thrown@23
      throw thrown("not implemented")
      return Sphere(shape["radius"]);
      return Box(shape["x"], shape["y"], shape["z"]);
  }
}

static function <none>(shape: other): Dynamic {
  if (shape == null) {
    return {radius: 1, shape: 0};
  }
  switch (shape.constructorIndex) {
    case 0:
      var radius = shape.0;
      return {radius: radius, shape: 0};
      var x = shape.0;
      var y = shape.1;
      var z = shape.2;
      return {shape: 1, x: x, y: y, z: z};
  }
  return null;
}

static function <none>(p: hrt.prefab.Prefab): Bool {
  // isOfType@387
  if (isOfType(p, hrt.prefab.rfx.$RendererFX)) {
  }
  if (p.enabled) {
  }
  return false;
}

static function <none>(sprDebug: prefab.AmbianceVolume, shape: other, _: other) {
  if (shape != null) {
    if (shape.mesh != null) {
      if (shape.mesh.parent != null) {
        // removeChild@3915
        shape.mesh.parent.removeChild(shape.mesh);
      }
    }
    shape.mesh = null;
  }
  if (!sprDebug.debug) {
    return;
  }
  shape.mesh = new h3d.scene.Mesh@794(sprDebug.<field31>(reg2), null, sprDebug.local3d);
  shape.mesh.name = "SpatialRendererFXDebug";
  // depth@3468
  shape.mesh.material.passes.depth(true, [unknown enum variant], null);
  var s = new h3d.shader.AlphaMult@15155();
  s.alpha__ = 0.3;
  // addShader@3472
  // setPassName@3465
  shape.mesh.material.passes.setPassName("overlay");
  if (shape.mesh.flags && 2048 != 0) {
  }
  if (false != false) {
    if (true) {
      shape.mesh.flags = shape.mesh.flags || 1;
    } else {
      shape.mesh.flags = shape.mesh.flags && 1 ^ -1;
    }
    if (true) {
      if (shape.mesh.flags && 131072 != 0) {
        shape.mesh.flags = shape.mesh.flags || 262144;
      }
    }
  }
  shape.mesh.flags = shape.mesh.flags && 2048 ^ -1;
  var c = new hrt.impl.Color@5256(null, null, null, null);
  c = new hrt.impl.Color@5256(shape.color, true);
  // iRGBtofRGB@25701
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.debug = temp.0.get_value();
}

static function <none>(_: prefab.AmbianceVolume): Bool {
  return reg0.debug;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.priority = temp.1.get_value();
}

static function <none>(_: prefab.AmbianceVolume): Int {
  return reg0.priority;
}

static function <none>(undo: other, _: Bool) {
  if (reg1) {
  }
  undo.1.innerShape = undo.4;
  if (reg1) {
  }
  undo.1.outerShape = undo.5;
  // rebuildInspector@13383
  undo.0.rebuildInspector();
}

static function <none>(_: other, _: Bool) {
  var prevInner = _.2.innerShape;
  var prevOuter = _.2.outerShape;
  // get_value@24713
  if ("Box" != _.1.get_value()) {
  }
  if ("Sphere" != _.1.get_value()) {
  } else {
    _.2.innerShape = Box(10, 10, 10);
    _.2.outerShape = Box(15, 15, 15);
    _.2.innerShape = Sphere(10);
    _.2.outerShape = Sphere(15);
  }
  var newInner = _.2.innerShape;
  var newOuter = _.2.outerShape;
  // closure capture
  <construct0>().0 = _.0;
  // closure capture
  <construct0>().1 = _.2;
  // closure capture
  <construct0>().2 = prevInner;
  // closure capture
  <construct0>().3 = prevOuter;
  // closure capture
  <construct0>().4 = newInner;
  // closure capture
  <construct0>().5 = newOuter;
  // closure : <none>@38138
  // recordUndo@13399
  _.0.recordUndo((undo: other, _: Bool) -> {
    if (reg1) {
    }
    undo.1.innerShape = undo.4;
    if (reg1) {
    }
    undo.1.outerShape = undo.5;
    // rebuildInspector@13383
    undo.0.rebuildInspector();
  });
  // rebuildInspector@13383
  _.0.rebuildInspector();
}

static function <none>(undo: other, _: Bool) {
  if (reg1) {
  }
  undo.1.innerShape = undo.4;
  if (reg1) {
  }
  undo.1.outerShape = undo.5;
  // rebuildInspector@13383
  undo.0.rebuildInspector();
}

static function <none>(_: other) {
  var prevInner = reg0.1.innerShape;
  var prevOuter = reg0.1.outerShape;
  // get_value@24713
  reg0.1.innerShape = Sphere(reg0.2.get_value());
  // get_value@24713
  reg0.1.outerShape = Sphere(reg0.3.get_value());
  var newInner = reg0.1.innerShape;
  var newOuter = reg0.1.outerShape;
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.1;
  // closure capture
  <construct0>().2 = prevInner;
  // closure capture
  <construct0>().3 = prevOuter;
  // closure capture
  <construct0>().4 = newInner;
  // closure capture
  <construct0>().5 = newOuter;
  // closure : <none>@38140
  // recordUndo@13399
  reg0.0.recordUndo((undo: other, _: Bool) -> {
    if (reg1) {
    }
    undo.1.innerShape = undo.4;
    if (reg1) {
    }
    undo.1.outerShape = undo.5;
    // rebuildInspector@13383
    undo.0.rebuildInspector();
  });
}

static function <none>(_: Function, _: Bool) {
  _();
}

static function <none>(undo: other, _: Bool) {
  if (reg1) {
  }
  undo.1.innerShape = undo.4;
  if (reg1) {
  }
  undo.1.outerShape = undo.5;
  // rebuildInspector@13383
  undo.0.rebuildInspector();
}

static function <none>(_: other) {
  var prevInner = reg0.1.innerShape;
  var prevOuter = reg0.1.outerShape;
  // get_value@24713
  // get_value@24713
  // get_value@24713
  reg0.1.innerShape = Box(reg0.2.get_value(), reg0.3.get_value(), reg0.4.get_value());
  // get_value@24713
  // get_value@24713
  // get_value@24713
  reg0.1.outerShape = Box(reg0.5.get_value(), reg0.6.get_value(), reg0.7.get_value());
  var newInner = reg0.1.innerShape;
  var newOuter = reg0.1.outerShape;
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.1;
  // closure capture
  <construct0>().2 = prevInner;
  // closure capture
  <construct0>().3 = prevOuter;
  // closure capture
  <construct0>().4 = newInner;
  // closure capture
  <construct0>().5 = newOuter;
  // closure : <none>@38143
  // recordUndo@13399
  reg0.0.recordUndo((undo: other, _: Bool) -> {
    if (reg1) {
    }
    undo.1.innerShape = undo.4;
    if (reg1) {
    }
    undo.1.outerShape = undo.5;
    // rebuildInspector@13383
    undo.0.rebuildInspector();
  });
}

static function <none>(_: Function, _: Bool) {
  _();
}

