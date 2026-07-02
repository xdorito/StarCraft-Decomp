// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.$Text extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    if (this.loadFont == null) {
      // closure : loadFont@32675
      this.loadFont = this.loadFont;
    }
    this.dsSmoothColor = true;
    this.dsQuality = 1;
    this.dsGain = 1;
    this.dsRadius = 0;
    this.dsAlpha = 1;
    this.dsAngle = 0;
    this.dsDistance = 0;
    this.enableDropShadow = false;
    this.tsAlpha = 1;
    this.tsDy = 0;
    this.tsDx = 0;
    this.enableTextShadow = false;
    this.maxWidth = 0;
    this.align = 0;
    this.smoothing = 0.03125;
    this.cutoff = 0.5;
    this.size = 12;
    this.color = 16777215;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Text.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 35)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[1] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "cutoff", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[3] = {defaultValue: 0.03125, hasSetter: false, meta: new dynobj@10325(), name: "smoothing", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "align", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxWidth", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pathFont", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "enableTextShadow", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "tsDx", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "tsDy", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tsColor", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tsAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "enableDropShadow", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dsDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dsAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dsColor", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "dsAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dsRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "dsGain", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "dsQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "dsSmoothColor", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 35)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 35)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 35)[28] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 35)[29] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 35)[34] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Text.serializablePropsFields = <none>(alloc_array([missing expr], 35));
    }
    return hrt.prefab.l2d.$Text.serializablePropsFields;
  }

  dynamic function defaultLoadFont(size: Int, cutoff: Float, smoothing: Float): h2d.Font {
    return null;
  }
}

class hrt.prefab.l2d.Text extends hrt.prefab.Object2D {
  var color: Int;
  var size: Int;
  var cutoff: Float;
  var smoothing: Float;
  var align: Int;
  var maxWidth: Float;
  var pathFont: <none>;
  var enableTextShadow: Bool;
  var tsDx: Float;
  var tsDy: Float;
  var tsColor: Int;
  var tsAlpha: Float;
  var enableDropShadow: Bool;
  var dsDistance: Float;
  var dsAngle: Float;
  var dsColor: Int;
  var dsAlpha: Float;
  var dsRadius: Float;
  var dsGain: Float;
  var dsQuality: Float;
  var dsSmoothColor: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  dynamic function loadFont(): h2d.Font {
    var f = hrt.prefab.l2d.$Text.defaultLoadFont(this.pathFont, this.size, this.cutoff, this.smoothing);
    if (f == null) {
      if (this.pathFont != null) {
        if (this.pathFont.length > 0) {
          // load@11797
          // to@11792
          var font = hxd.res.$Loader.currentInstance.load(this.pathFont).to(hxd.res.$BitmapFont);
          // toSdfFont@18290
          return toSdfFont(font, this.size, 4, this.cutoff, this.smoothing);
        }
      }
      return null;
    }
    return f;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Text, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    if (this.loadFont == null) {
      // closure : loadFont@32675
      this.loadFont = this.loadFont;
    }
    this.dsSmoothColor = true;
    this.dsQuality = 1;
    this.dsGain = 1;
    this.dsRadius = 0;
    this.dsAlpha = 1;
    this.dsAngle = 0;
    this.dsDistance = 0;
    this.enableDropShadow = false;
    this.tsAlpha = 1;
    this.tsDy = 0;
    this.tsDx = 0;
    this.enableTextShadow = false;
    this.maxWidth = 0;
    this.align = 0;
    this.smoothing = 0.03125;
    this.cutoff = 0.5;
    this.size = 12;
    this.color = 16777215;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Text.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 35)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[1] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "cutoff", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[3] = {defaultValue: 0.03125, hasSetter: false, meta: new dynobj@10325(), name: "smoothing", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "align", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxWidth", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pathFont", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "enableTextShadow", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "tsDx", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "tsDy", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tsColor", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tsAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "enableDropShadow", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dsDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dsAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dsColor", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "dsAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dsRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "dsGain", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "dsQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "dsSmoothColor", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 35)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 35)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 35)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 35)[28] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 35)[29] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 35)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 35)[34] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Text.serializablePropsFields = <none>(alloc_array([missing expr], 35));
    }
    return hrt.prefab.l2d.$Text.serializablePropsFields;
  }

  static function defaultLoadFont(pathFont: <none>, size: Int, cutoff: Float, smoothing: Float): h2d.Font {
    return null;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(v);
    if (v["blendMode"] == null) {
      this.blendMode = [unknown enum variant];
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(other);
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    var h2dText = this.local2d;
    // set_visible@3102
    // set_textColor@8428
    // set_maxWidth@8397
    if (this.enableTextShadow) {
      h2dText.dropShadow = {alpha: this.tsAlpha, color: this.tsColor, dx: this.tsDx, dy: this.tsDy};
    } else {
      h2dText.dropShadow = null;
    }
    if (this.enableDropShadow) {
    }
    switch (this.align) {
      case 1:
      case 2:
    }
    var font = this.loadFont();
    if (font != null) {
    }
  }

  function makeObject(_: h2d.Object): h2d.Object {
    var h2dText = new h2d.HtmlText@1117(get(), parent2d);
    // set_text@8414
    h2dText.smooth = true;
    return h2dText;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6468
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Parameters");
    new dynobj@10325()["value"] = 0;
    new dynobj@10325()["label"] = "Left";
    [missing expr][0] = new dynobj@10325();
    [missing expr][1] = {label: "Center", value: 1};
    [missing expr][2] = {label: "Right", value: 2};
    element = new hide.kit.Select@16446(element, "align", [missing expr]);
    // set_label@24711
    element.fieldName = "align";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32683
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.align = temp.0.get_value();
    };
    // closure : <none>@32684
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "pathFont");
    // set_label@24711
    element.type = "font";
    element.fieldName = "pathFont";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32685
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pathFont = temp.1.get_value();
    };
    // closure : <none>@32686
    element.getFieldValue = this.<none>;
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32687
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@32688
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "size", 1, 50);
    element = new hide.kit.Range@16892("Size");
    element.int = true;
    element.fieldName = "size";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32689
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.size = temp.1.get_value();
    };
    // closure : <none>@32690
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "cutoff", 0, 1);
    element = new hide.kit.Range@16892("Cutoff");
    element.fieldName = "cutoff";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32691
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.cutoff = temp.1.get_value();
    };
    // closure : <none>@32692
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "smoothing", 0, 1);
    element = new hide.kit.Range@16892("Smoothing");
    element.fieldName = "smoothing";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32693
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.smoothing = temp.1.get_value();
    };
    // closure : <none>@32694
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxWidth", 0, 500);
    element = new hide.kit.Range@16892("Max Width");
    element.fieldName = "maxWidth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32695
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxWidth = temp.1.get_value();
    };
    // closure : <none>@32696
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, "enableTextShadow", "Text Shadow (double render)");
    // set_label@24711
    element.fieldName = "enableTextShadow";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32697
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.enableTextShadow = temp.1.get_value();
    };
    // closure : <none>@32698
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "tsDx", -50, 50);
    element = new hide.kit.Range@16892("DX");
    element.fieldName = "tsDx";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32699
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.tsDx = temp.1.get_value();
    };
    // closure : <none>@32700
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "tsDy", -50, 50);
    element = new hide.kit.Range@16892("DY");
    element.fieldName = "tsDy";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32701
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.tsDy = temp.1.get_value();
    };
    // closure : <none>@32702
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "tsColor");
    // set_label@24711
    element.fieldName = "tsColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32703
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.tsColor = temp.1.get_value();
    };
    // closure : <none>@32704
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "tsAlpha", 0, 1);
    element = new hide.kit.Range@16892("Alpha");
    element.fieldName = "tsAlpha";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32705
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.tsAlpha = temp.1.get_value();
    };
    // closure : <none>@32706
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, "enableDropShadow", "Drop Shadow");
    // set_label@24711
    element.fieldName = "enableDropShadow";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32707
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.enableDropShadow = temp.1.get_value();
    };
    // closure : <none>@32708
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "dsDistance", -50, 50);
    element = new hide.kit.Range@16892("Distance");
    element.fieldName = "dsDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32709
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsDistance = temp.1.get_value();
    };
    // closure : <none>@32710
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "dsAngle", -1.571, 1.571);
    element = new hide.kit.Range@16892("Angle");
    element.step = 0.0524;
    element.fieldName = "dsAngle";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32711
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsAngle = temp.1.get_value();
    };
    // closure : <none>@32712
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "dsColor");
    // set_label@24711
    element.fieldName = "dsColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32713
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsColor = temp.1.get_value();
    };
    // closure : <none>@32714
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "dsAlpha", 0, 1);
    element = new hide.kit.Range@16892("Alpha");
    element.fieldName = "dsAlpha";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32715
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsAlpha = temp.1.get_value();
    };
    // closure : <none>@32716
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "dsRadius", 0, 50);
    element = new hide.kit.Range@16892("Radius");
    element.fieldName = "dsRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32717
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsRadius = temp.1.get_value();
    };
    // closure : <none>@32718
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "dsGain", 0.1, 50);
    element = new hide.kit.Range@16892("Gain");
    element.fieldName = "dsGain";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32719
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsGain = temp.1.get_value();
    };
    // closure : <none>@32720
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "dsQuality", 0, 1);
    element = new hide.kit.Range@16892("Quality");
    element.fieldName = "dsQuality";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32721
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsQuality = temp.1.get_value();
    };
    // closure : <none>@32722
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "dsSmoothColor");
    // set_label@24711
    element.fieldName = "dsSmoothColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32723
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dsSmoothColor = temp.1.get_value();
    };
    // closure : <none>@32724
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
  }

  function makeInteractive(): other {
    if (this.local2d == null) {
      if (null == null) {
      } else {
        if (null. == null) {
          null. = null;
        }
      }
      return null;
    }
    var text = this.local2d;
    // rebuild@8388
    text.rebuild();
    if (text.textChanged) {
      if (text.text != text.currentText) {
        text.textChanged = false;
        text.currentText = text.text;
        text.calcDone = false;
        text.needsRebuild = true;
      }
    }
    if (!text.calcDone) {
      text.maxWidth(text.text, text.needsRebuild);
    }
    var int = new h2d.Interactive@1075(text.calcWidth, text.calcHeight, null, null);
    if (int == null) {
    } else {
      if (int. == null) {
      }
    }
    return int;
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
    if (this.shared.root2d == null) {
      this.shared.current2d = new h2d.Object@425(null);
      this.shared.root2d = new h2d.Object@425(null);
    }
    // __makeInternal@6459
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6471
    this.copyFromDynamic(obj);
    if (obj["color"] != null) {
    }
    this.color = 16777215;
    if (obj["size"] != null) {
    }
    this.size = 12;
    if (obj["cutoff"] != null) {
    }
    this.cutoff = 0.5;
    if (obj["smoothing"] != null) {
    }
    this.smoothing = 0.03125;
    if (obj["align"] != null) {
    }
    this.align = 0;
    if (obj["maxWidth"] != null) {
    }
    this.maxWidth = 0;
    this.pathFont = obj["pathFont"];
    if (obj["enableTextShadow"] != null) {
    }
    if (obj["enableTextShadow"]) {
    }
    this.enableTextShadow = false;
    if (obj["tsDx"] != null) {
    }
    this.tsDx = 0;
    if (obj["tsDy"] != null) {
    }
    this.tsDy = 0;
    if (obj["tsColor"] != null) {
    }
    this.tsColor = 0;
    if (obj["tsAlpha"] != null) {
    }
    this.tsAlpha = 1;
    if (obj["enableDropShadow"] != null) {
    }
    if (obj["enableDropShadow"]) {
    }
    this.enableDropShadow = false;
    if (obj["dsDistance"] != null) {
    }
    this.dsDistance = 0;
    if (obj["dsAngle"] != null) {
    }
    this.dsAngle = 0;
    if (obj["dsColor"] != null) {
    }
    this.dsColor = 0;
    if (obj["dsAlpha"] != null) {
    }
    this.dsAlpha = 1;
    if (obj["dsRadius"] != null) {
    }
    this.dsRadius = 0;
    if (obj["dsGain"] != null) {
    }
    this.dsGain = 1;
    if (obj["dsQuality"] != null) {
    }
    this.dsQuality = 1;
    if (obj["dsSmoothColor"] != null) {
    }
    this.dsSmoothColor = true;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.color = obj.color;
    this.size = obj.size;
    this.cutoff = obj.cutoff;
    this.smoothing = obj.smoothing;
    this.align = obj.align;
    this.maxWidth = obj.maxWidth;
    this.pathFont = obj.pathFont;
    this.enableTextShadow = obj.enableTextShadow;
    this.tsDx = obj.tsDx;
    this.tsDy = obj.tsDy;
    this.tsColor = obj.tsColor;
    this.tsAlpha = obj.tsAlpha;
    this.enableDropShadow = obj.enableDropShadow;
    this.dsDistance = obj.dsDistance;
    this.dsAngle = obj.dsAngle;
    this.dsColor = obj.dsColor;
    this.dsAlpha = obj.dsAlpha;
    this.dsRadius = obj.dsRadius;
    this.dsGain = obj.dsGain;
    this.dsQuality = obj.dsQuality;
    this.dsSmoothColor = obj.dsSmoothColor;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.color != 16777215) {
      obj["color"] = this.color;
    }
    if (this.size != 12) {
      obj["size"] = this.size;
    }
    if (this.cutoff != 0.5) {
      obj["cutoff"] = this.cutoff;
    }
    if (this.smoothing != 0.03125) {
      obj["smoothing"] = this.smoothing;
    }
    if (this.align != 0) {
      obj["align"] = this.align;
    }
    if (this.maxWidth != 0) {
      obj["maxWidth"] = this.maxWidth;
    }
    if (this.pathFont != null) {
      obj["pathFont"] = this.pathFont;
    }
    if (this.enableTextShadow != false) {
      obj["enableTextShadow"] = this.enableTextShadow;
    }
    if (this.tsDx != 0) {
      obj["tsDx"] = this.tsDx;
    }
    if (this.tsDy != 0) {
      obj["tsDy"] = this.tsDy;
    }
    if (this.tsColor != 0) {
      obj["tsColor"] = this.tsColor;
    }
    if (this.tsAlpha != 1) {
      obj["tsAlpha"] = this.tsAlpha;
    }
    if (this.enableDropShadow != false) {
      obj["enableDropShadow"] = this.enableDropShadow;
    }
    if (this.dsDistance != 0) {
      obj["dsDistance"] = this.dsDistance;
    }
    if (this.dsAngle != 0) {
      obj["dsAngle"] = this.dsAngle;
    }
    if (this.dsColor != 0) {
      obj["dsColor"] = this.dsColor;
    }
    if (this.dsAlpha != 1) {
      obj["dsAlpha"] = this.dsAlpha;
    }
    if (this.dsRadius != 0) {
      obj["dsRadius"] = this.dsRadius;
    }
    if (this.dsGain != 1) {
      obj["dsGain"] = this.dsGain;
    }
    if (this.dsQuality != 1) {
      obj["dsQuality"] = this.dsQuality;
    }
    if (this.dsSmoothColor != true) {
      obj["dsSmoothColor"] = this.dsSmoothColor;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6474
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.align = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Int {
  return reg0.align;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pathFont = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): <none> {
  return reg0.pathFont;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Int {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cutoff = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.cutoff;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.smoothing = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.smoothing;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxWidth = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.maxWidth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.enableTextShadow = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): other {
  return reg0.enableTextShadow;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.tsDx = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.tsDx;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.tsDy = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.tsDy;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.tsColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Int {
  return reg0.tsColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.tsAlpha = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.tsAlpha;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.enableDropShadow = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): other {
  return reg0.enableDropShadow;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.dsDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsAngle = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.dsAngle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Int {
  return reg0.dsColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsAlpha = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.dsAlpha;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.dsRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsGain = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.dsGain;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsQuality = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Float {
  return reg0.dsQuality;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dsSmoothColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Text): Bool {
  return reg0.dsSmoothColor;
}

