// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.DecalSelection extends ui.win.editor.UIElement {
  var decal: ui.input.editor.Decal;
  var content: h2d.Flow;
  var title: ui.comp.FmtText;
  var btDelete: ui.comp.Button;
  var sliderScale: ui.comp.SliderElt;
  var sliderRatio: ui.comp.SliderElt;
  var sliderThickness: ui.comp.SliderElt;
  var sliderRotation: ui.comp.SliderElt;
  var sliderAlpha: ui.comp.SliderElt;
  var sliderLayer: ui.comp.SliderElt;
  var colorContainer: h2d.Flow;
  var color: ui.comp.ColorBox;
  var palette: ui.win.editor.comp.ColorPalette;
  static var ref: domkit.CompDecalSelection;

  static function __constructor__(decal: ui.win.editor.DecalSelection, parent: ui.input.editor.Decal, _: h2d.Object) {
    this.decal = decal;
    // __constructor__@15450
    __constructor__(reg3, parent);
    this.content = null;
    this.title = null;
    this.btDelete = null;
    this.sliderScale = null;
    this.sliderRatio = null;
    this.sliderThickness = null;
    this.sliderRotation = null;
    this.sliderAlpha = null;
    this.sliderLayer = null;
    this.colorContainer = null;
    this.color = null;
    this.palette = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("decal-selection", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("decal-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow subwin";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "RemoveDecal";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-delete"});
    this.btDelete = tmp.obj;
    // closure : removeDecal@15618
    tmp.obj.onClick = reg3.removeDecal;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_scale;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-scale"});
    this.sliderScale = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_stretch;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-ratio"});
    this.sliderRatio = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_thickness;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-thickness"});
    this.sliderThickness = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_rotate;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-rotation"});
    this.sliderRotation = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_alpha;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-alpha"});
    this.sliderAlpha = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_priority;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-layer"});
    this.sliderLayer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-container";
    new dynobj@10325()["id"] = "color-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.colorContainer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "wide";
    new dynobj@10325()["id"] = "color";
    // createNew@3842
    tmp = createNew("color-box", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.color = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("color-palette", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "palette"});
    this.palette = tmp.obj;
    // closure : onColorChanged@15615
    this.palette.onColorChanged = reg3.onColorChanged;
    // closure : onColorOver@15616
    this.palette.onColorOver = reg3.onColorOver;
    // closure : onColorOut@15617
    this.palette.onColorOut = reg3.onColorOut;
    // init@15577
    this.palette.init(null);
    // set_visible@3102
    // get_name@15087
    if (decal.get_name() != null) {
    }
    // set_text@8414
    // get_colorizable@15085
    // set_value@15597
    // closure : <none>@22356
    this.color.onClick = reg3.<none>;
    var RATIO_MAX = $Const.ScaleRatioMax;
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderScale.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22357
    this.sliderScale.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // scaleDecal@14876
      scaleDecal(reg0.1.get_editor(), reg0.0, reg0.1.sliderScale.get_value(), reg0.0.scale.y, reg0.0.scale.z);
    };
    // get_stretchable@15086
    // set_enable@15628
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderRatio.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure capture
    <construct0>().2 = RATIO_MAX;
    // closure : <none>@22358
    this.sliderRatio.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // scaleDecal@14876
      scaleDecal(reg0.1.get_editor(), reg0.0, reg0.0.scale.x, reg0.1.sliderRatio.get_value() / reg0.2, reg0.0.scale.z);
    };
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderThickness.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22359
    this.sliderThickness.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // scaleDecal@14876
      scaleDecal(reg0.1.get_editor(), reg0.0, reg0.0.scale.x, reg0.0.scale.y, reg0.1.sliderThickness.get_value());
    };
    this.sliderRotation.intValues = true;
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderRotation.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22360
    this.sliderRotation.onChange = (_: other) -> {
      // get_value@15620
      var v = reg0.1.sliderRotation.get_value() * 3.141592653589793 / 180;
      // get_editor@15445
      // rotateDecal@14875
      reg0.1.get_editor().rotateDecal(reg0.0, v);
    };
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderAlpha.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22361
    this.sliderAlpha.onChange = (_: other) -> {
      // get_value@15620
      reg0.0.shader.albedoStrength__ = reg0.1.sliderAlpha.get_value();
    };
    var count = 0;
    // get_editor@15445
    // get_decals@14821
    // iterator@2584
    var d = reg3.get_editor().get_decals().iterator();
    while (d.hasNext()) {
      d = d.next();
      count++;
    }
    this.sliderLayer.intValues = true;
    if (count > 1) {
    }
    // set_visible@3102
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderLayer.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22362
    this.sliderLayer.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // setDecalLayer@14877
      reg0.1.get_editor().setDecalLayer(reg0.0, reg0.1.sliderLayer.get_value());
    };
  }

  function onColorChanged(_: other) {
    if (c != null) {
    }
    // set_value@15597
    // onColorOver@15616
    this.onColorOver(this.color.value);
    // get_editor@15445
    // rebuildList@15358
    this.get_editor().ui.rebuildList();
    // get_editor@15445
    // update@15168
    this.get_editor().history.update();
    // set_visible@3102
  }

  function onColorOver(_: other) {
    if (c != null) {
    }
    // set_color@15084
  }

  function onColorOut() {
    if (this.color.value != null) {
    }
    // set_color@15084
  }

  function removeDecal() {
    // get_editor@15445
    // removeDecal@14864
    this.get_editor().removeDecal(this.decal);
  }

  function update(_: Float) {
    // update@15583
    this.palette.update(dt);
  }
}

class ui.win.editor.$DecalSelection extends hl.Class {
  var ref: domkit.CompDecalSelection;

  dynamic function __constructor__(parent: ui.input.editor.Decal, _: h2d.Object) {
    this.decal = decal;
    // __constructor__@15450
    __constructor__(reg3, parent);
    this.content = null;
    this.title = null;
    this.btDelete = null;
    this.sliderScale = null;
    this.sliderRatio = null;
    this.sliderThickness = null;
    this.sliderRotation = null;
    this.sliderAlpha = null;
    this.sliderLayer = null;
    this.colorContainer = null;
    this.color = null;
    this.palette = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("decal-selection", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("decal-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow subwin";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "RemoveDecal";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-delete"});
    this.btDelete = tmp.obj;
    // closure : removeDecal@15618
    tmp.obj.onClick = reg3.removeDecal;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_scale;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-scale"});
    this.sliderScale = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_stretch;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-ratio"});
    this.sliderRatio = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_thickness;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-thickness"});
    this.sliderThickness = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_rotate;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-rotation"});
    this.sliderRotation = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_alpha;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-alpha"});
    this.sliderAlpha = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.ship_editor_label_priority;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "slider-layer"});
    this.sliderLayer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-container";
    new dynobj@10325()["id"] = "color-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.colorContainer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "wide";
    new dynobj@10325()["id"] = "color";
    // createNew@3842
    tmp = createNew("color-box", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.color = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("color-palette", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "palette"});
    this.palette = tmp.obj;
    // closure : onColorChanged@15615
    this.palette.onColorChanged = reg3.onColorChanged;
    // closure : onColorOver@15616
    this.palette.onColorOver = reg3.onColorOver;
    // closure : onColorOut@15617
    this.palette.onColorOut = reg3.onColorOut;
    // init@15577
    this.palette.init(null);
    // set_visible@3102
    // get_name@15087
    if (decal.get_name() != null) {
    }
    // set_text@8414
    // get_colorizable@15085
    // set_value@15597
    // closure : <none>@22356
    this.color.onClick = reg3.<none>;
    var RATIO_MAX = $Const.ScaleRatioMax;
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderScale.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22357
    this.sliderScale.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // scaleDecal@14876
      scaleDecal(reg0.1.get_editor(), reg0.0, reg0.1.sliderScale.get_value(), reg0.0.scale.y, reg0.0.scale.z);
    };
    // get_stretchable@15086
    // set_enable@15628
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderRatio.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure capture
    <construct0>().2 = RATIO_MAX;
    // closure : <none>@22358
    this.sliderRatio.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // scaleDecal@14876
      scaleDecal(reg0.1.get_editor(), reg0.0, reg0.0.scale.x, reg0.1.sliderRatio.get_value() / reg0.2, reg0.0.scale.z);
    };
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderThickness.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22359
    this.sliderThickness.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // scaleDecal@14876
      scaleDecal(reg0.1.get_editor(), reg0.0, reg0.0.scale.x, reg0.0.scale.y, reg0.1.sliderThickness.get_value());
    };
    this.sliderRotation.intValues = true;
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderRotation.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22360
    this.sliderRotation.onChange = (_: other) -> {
      // get_value@15620
      var v = reg0.1.sliderRotation.get_value() * 3.141592653589793 / 180;
      // get_editor@15445
      // rotateDecal@14875
      reg0.1.get_editor().rotateDecal(reg0.0, v);
    };
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderAlpha.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@22361
    this.sliderAlpha.onChange = (_: other) -> {
      // get_value@15620
      reg0.0.shader.albedoStrength__ = reg0.1.sliderAlpha.get_value();
    };
    var count = 0;
    // get_editor@15445
    // get_decals@14821
    // iterator@2584
    var d = reg3.get_editor().get_decals().iterator();
    while (d.hasNext()) {
      d = d.next();
      count++;
    }
    this.sliderLayer.intValues = true;
    if (count > 1) {
    }
    // set_visible@3102
    // set_minValue@15624
    // set_maxValue@15626
    // set_value@15621
    // get_editor@15445
    // closure : update@15168
    this.sliderLayer.onSync = reg3.get_editor().history.update;
    // closure capture
    <construct0>().0 = decal;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22362
    this.sliderLayer.onChange = (_: other) -> {
      // get_editor@15445
      // get_value@15620
      // setDecalLayer@14877
      reg0.1.get_editor().setDecalLayer(reg0.0, reg0.1.sliderLayer.get_value());
    };
  }
}

static function <none>(_: ui.win.editor.DecalSelection) {
  // set_visible@3102
}

static function <none>(_: other) {
  // get_editor@15445
  // get_value@15620
  // scaleDecal@14876
  scaleDecal(reg0.1.get_editor(), reg0.0, reg0.1.sliderScale.get_value(), reg0.0.scale.y, reg0.0.scale.z);
}

static function <none>(_: other) {
  // get_editor@15445
  // get_value@15620
  // scaleDecal@14876
  scaleDecal(reg0.1.get_editor(), reg0.0, reg0.0.scale.x, reg0.1.sliderRatio.get_value() / reg0.2, reg0.0.scale.z);
}

static function <none>(_: other) {
  // get_editor@15445
  // get_value@15620
  // scaleDecal@14876
  scaleDecal(reg0.1.get_editor(), reg0.0, reg0.0.scale.x, reg0.0.scale.y, reg0.1.sliderThickness.get_value());
}

static function <none>(_: other) {
  // get_value@15620
  var v = reg0.1.sliderRotation.get_value() * 3.141592653589793 / 180;
  // get_editor@15445
  // rotateDecal@14875
  reg0.1.get_editor().rotateDecal(reg0.0, v);
}

static function <none>(_: other) {
  // get_value@15620
  reg0.0.shader.albedoStrength__ = reg0.1.sliderAlpha.get_value();
}

static function <none>(_: other) {
  // get_editor@15445
  // get_value@15620
  // setDecalLayer@14877
  reg0.1.get_editor().setDecalLayer(reg0.0, reg0.1.sliderLayer.get_value());
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.DecalSelection {
  return new ui.win.editor.DecalSelection@2920(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

