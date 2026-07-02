// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.Environment extends hrt.prefab.Object3D {
  var power: Float;
  var hdrMax: Float;
  var rotation: Float;
  var sampleBits: Int;
  var diffSize: Int;
  var specSize: Int;
  var ignoredSpecLevels: Int;
  var sourceMapPath: <none>;
  var configName: <none>;
  var env: h3d.scene.pbr.Environment;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Environment.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "hdrMax", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "sampleBits", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "diffSize", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "specSize", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ignoredSpecLevels", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sourceMapPath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "configName", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Environment.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return hrt.prefab.l3d.$Environment.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.Environment, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.ignoredSpecLevels = 1;
    this.specSize = 512;
    this.diffSize = 64;
    this.sampleBits = 12;
    this.rotation = 0;
    this.hdrMax = 10;
    this.power = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function loadFromBinary(): Bool {
    try {
      // dispose@14688
      this.env.dispose();
      // getBinaryPath@31793
      // load@11797
      // toImage@11788
      // toTexture@7802
      this.env.diffuse = hxd.res.$Loader.currentInstance.load(this.getBinaryPath(true, null)).toImage().toTexture();
      // getBinaryPath@31793
      // load@11797
      // toImage@11788
      // toTexture@7802
      this.env.specular = hxd.res.$Loader.currentInstance.load(this.getBinaryPath(false, null)).toImage().toTexture();
      // set_mipMap@2622
      // getMipLevels@14693
      this.env.specLevels = this.env.getMipLevels() - this.ignoredSpecLevels;
      return true;
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      return false;
    }
    throw [missing expr]
  }

  function getBinaryPath(sourceMapPath: Bool, _: <none>): <none> {
    if (sourceMapPath == null) {
      sourceMapPath = this.sourceMapPath;
    }
    var path = new haxe.io.Path@10522(sourceMapPath);
    if (this.configName != null) {
      // __add__@21
      // __add__@21
      path.file = path.file + "-" + this.configName;
    }
    if (diffuse) {
    }
    path.ext = "envs";
    // toString@16006
    return path.toString();
  }

  function saveToBinary(specular: h3d.mat.Texture, sourceMapPath: h3d.mat.Texture, _: <none>) {
    var fs = hxd.res.$Loader.currentInstance.fs;
    if (fs == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // toDDSLayers@2930
    var d = toDDSLayers(<none>(alloc_array([missing expr], 0)), true);
    // getBinaryPath@31793
    // __add__@21
    // saveBytes@15995
    saveBytes(fs.baseDir + this.getBinaryPath(true, sourceMapPath), d);
    // alloc_array@333
    // <none>@334
    // getMipLevels@14693
    while (this.env.getMipLevels() > 0) {
      var mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (this.env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (this.env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (this.env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (this.env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (this.env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // toDDSLayers@2930
    var s = toDDSLayers(<none>(alloc_array([missing expr], 0)), true);
    // getBinaryPath@31793
    // __add__@21
    // saveBytes@15995
    saveBytes(fs.baseDir + this.getBinaryPath(false, sourceMapPath), s);
  }

  function compute() {
    // dispose@14688
    this.env.dispose();
    this.env.specular = null;
    this.env.diffuse = null;
    this.env.source = this.shared.root2d(this.sourceMapPath, null);
    // compute@14692
    this.env.compute();
    // saveToBinary@31794
    this.saveToBinary(this.env.diffuse, this.env.specular, this.sourceMapPath);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (this.sourceMapPath == null) {
      return;
    }
    var needLoad = false;
    if (this.env == null) {
      this.env = new h3d.scene.pbr.Environment@2860(null, null, null, null);
      needLoad = true;
    }
    if (this.configName != null) {
      this.configName = this.configName;
      if (this.configName == "") {
        this.configName = null;
      }
    }
    if (this.env.source != null) {
      if (this.env.source.name != this.sourceMapPath) {
        needLoad = true;
      }
    }
    if (propName != "force") {
    }
    if (needLoad) {
      if (!needLoad) {
      }
    }
    if ([missing expr] != null) {
    }
  }

  function applyToRenderer(_: h3d.scene.Renderer) {
    // check@14
    r = if (h3d.scene.pbr.$Renderer.check(r)) {
      r;
    } else {
      null;
    };
    if (r != null) {
      r.env = this.env;
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var setCurrent = null;
    var compute = null;
    var showDiff = null;
    var showSpecular = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Environment");
    setCurrent = new hide.kit.Button@16460(element, "setCurrent", "Set Current");
    setCurrent.singleEdit = true;
    element = new hide.kit.File@16481(element, "sourceMapPath");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "sourceMapPath";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32814
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.sourceMapPath = temp.0.get_value();
    };
    // closure : <none>@32815
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "rotation", 0, 360);
    element = new hide.kit.Range@16892("Rotation");
    element.fieldName = "rotation";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32816
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.rotation = temp.1.get_value();
    };
    // closure : <none>@32817
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "power", 0, 2);
    element = new hide.kit.Range@16892("Power");
    element.fieldName = "power";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32818
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.power = temp.1.get_value();
    };
    // closure : <none>@32819
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Generation");
    element.closed = true;
    element = new hide.kit.Range@16892(element, "diffSize", 1, 512);
    element = new hide.kit.Range@16892("Diffuse");
    element.int = true;
    element.fieldName = "diffSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32820
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.diffSize = temp.1.get_value();
    };
    // closure : <none>@32821
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "specSize", 1, 2048);
    element = new hide.kit.Range@16892("Specular");
    element.int = true;
    element.fieldName = "specSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32822
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specSize = temp.1.get_value();
    };
    // closure : <none>@32823
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "sampleBits", 1, 12);
    element = new hide.kit.Range@16892("Sample Count");
    element.int = true;
    element.fieldName = "sampleBits";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32824
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sampleBits = temp.1.get_value();
    };
    // closure : <none>@32825
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ignoredSpecLevels", 0, 3);
    element = new hide.kit.Range@16892("Ignored Spec Levels");
    element.int = true;
    element.fieldName = "ignoredSpecLevels";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32826
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ignoredSpecLevels = temp.1.get_value();
    };
    // closure : <none>@32827
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "hdrMax", 0, 100);
    element = new hide.kit.Range@16892("HDR Max");
    element.fieldName = "hdrMax";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32828
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.hdrMax = temp.1.get_value();
    };
    // closure : <none>@32829
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Input@16493(element, "configName");
    // set_label@24711
    element.fieldName = "configName";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32830
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.configName = temp.1.get_value();
    };
    // closure : <none>@32831
    element.getFieldValue = this.<none>;
    compute = new hide.kit.Button@16460(element, "compute", "Compute");
    compute.singleEdit = true;
    element = new hide.kit.Line@16459(element, "View");
    element.label = "View";
    showDiff = new hide.kit.Button@16460(element, "showDiff", "Diffuse");
    showDiff.singleEdit = true;
    showSpecular = new hide.kit.Button@16460(element, "showSpecular", "Specular");
    showSpecular.singleEdit = true;
    var _ = true;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32832
    setCurrent.onClick = (_: other) -> {
      // getScene3d@13389
      // applyToRenderer@31797
      reg0.1.applyToRenderer(reg0.0.getScene3d().renderer);
    };
    // closure : <none>@32833
    compute.onClick = this.<none>;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32834
    showDiff.onClick = (_: other) -> {
      // getBinaryPath@31793
      // openFile@13392
      reg0.0.openFile(reg0.1.getBinaryPath(true, null));
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32835
    showSpecular.onClick = (_: other) -> {
      // getBinaryPath@31793
      // openFile@13392
      reg0.0.openFile(reg0.1.getBinaryPath(false, null));
    };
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
    if (obj["power"] != null) {
    }
    this.power = 1;
    if (obj["hdrMax"] != null) {
    }
    this.hdrMax = 10;
    if (obj["rotation"] != null) {
    }
    this.rotation = 0;
    if (obj["sampleBits"] != null) {
    }
    this.sampleBits = 12;
    if (obj["diffSize"] != null) {
    }
    this.diffSize = 64;
    if (obj["specSize"] != null) {
    }
    this.specSize = 512;
    if (obj["ignoredSpecLevels"] != null) {
    }
    this.ignoredSpecLevels = 1;
    this.sourceMapPath = obj["sourceMapPath"];
    this.configName = obj["configName"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.power = obj.power;
    this.hdrMax = obj.hdrMax;
    this.rotation = obj.rotation;
    this.sampleBits = obj.sampleBits;
    this.diffSize = obj.diffSize;
    this.specSize = obj.specSize;
    this.ignoredSpecLevels = obj.ignoredSpecLevels;
    this.sourceMapPath = obj.sourceMapPath;
    this.configName = obj.configName;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.power != 1) {
      obj["power"] = this.power;
    }
    if (this.hdrMax != 10) {
      obj["hdrMax"] = this.hdrMax;
    }
    if (this.rotation != 0) {
      obj["rotation"] = this.rotation;
    }
    if (this.sampleBits != 12) {
      obj["sampleBits"] = this.sampleBits;
    }
    if (this.diffSize != 64) {
      obj["diffSize"] = this.diffSize;
    }
    if (this.specSize != 512) {
      obj["specSize"] = this.specSize;
    }
    if (this.ignoredSpecLevels != 1) {
      obj["ignoredSpecLevels"] = this.ignoredSpecLevels;
    }
    if (this.sourceMapPath != null) {
      obj["sourceMapPath"] = this.sourceMapPath;
    }
    if (this.configName != null) {
      obj["configName"] = this.configName;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.sourceMapPath = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): <none> {
  return reg0.sourceMapPath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Float {
  return reg0.rotation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.power = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Float {
  return reg0.power;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.diffSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Int {
  return reg0.diffSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Int {
  return reg0.specSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sampleBits = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Int {
  return reg0.sampleBits;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ignoredSpecLevels = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Int {
  return reg0.ignoredSpecLevels;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.hdrMax = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): Float {
  return reg0.hdrMax;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.configName = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Environment): <none> {
  return reg0.configName;
}

static function <none>(_: other) {
  // getScene3d@13389
  // applyToRenderer@31797
  reg0.1.applyToRenderer(reg0.0.getScene3d().renderer);
}

static function <none>(_: hrt.prefab.l3d.Environment) {
  // updateInstance@31796
  reg0.updateInstance("force");
}

static function <none>(_: other) {
  // getBinaryPath@31793
  // openFile@13392
  reg0.0.openFile(reg0.1.getBinaryPath(true, null));
}

static function <none>(_: other) {
  // getBinaryPath@31793
  // openFile@13392
  reg0.0.openFile(reg0.1.getBinaryPath(false, null));
}

