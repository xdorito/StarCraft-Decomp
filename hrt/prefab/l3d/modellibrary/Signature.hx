// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.$FileSignature extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.path = path;
    // __add__@21
    // getBytes@15993
    var content = getBytes("res/" + path);
    // make@16331
    // toHex@366
    this.hash = make(content).toHex();
  }
}

class hrt.prefab.l3d.modellibrary.$MaterialSignature extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.shaders = <none>(alloc_array([missing expr], 0));
  }
}

class hrt.prefab.l3d.modellibrary.$ModelSignature extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // alloc_array@333
    // <none>@334
    this.materials = <none>(alloc_array([missing expr], 0));
    // __constructor__@33703
    __constructor__(this, path);
  }
}

class hrt.prefab.l3d.modellibrary.$Signature extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.textures = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.models = <none>(alloc_array([missing expr], 0));
  }

  dynamic function getModelsSignature(): other {
    // alloc_array@333
    // <none>@334
    var models = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var textures = <none>(alloc_array([missing expr], 0));
    var modelMap = new haxe.ds.StringMap@137();
    var textureMap = new haxe.ds.StringMap@137();
    while (modelPaths.length > 0) {
      if (modelPaths.length <= 0) {
        var path = null;
      }
      path = modelPaths.array[0];
      0++;
      // exists@534
      if (modelMap.exists(path)) {
        continue;
      }
      // set@533
      modelMap.set(path, true);
      var modelsig = new hrt.prefab.l3d.modellibrary.ModelSignature@27974(path);
      // push@64
      // load@11797
      // toModel@11784
      // toHmd@20306
      var lib = hxd.res.$Loader.currentInstance.load(path).toModel().toHmd();
      while (lib.header.materials.length > 0) {
        if (lib.header.materials.length <= 0) {
          var m = null;
        }
        m = lib.header.materials.array[0];
        0++;
        // getMaterialSignature@33711
        var matsig = getMaterialSignature(lib, m);
        if (matsig == null) {
          continue;
        }
        // push@64
        var matpath = matsig.diffuseMapPath;
        if (matpath != null) {
          // exists@534
          if (!textureMap.exists(matpath)) {
            // push@64
            // set@533
            textureMap.set(matpath, true);
          }
        }
        matpath = matsig.normalMapPath;
        if (matpath != null) {
          // exists@534
          if (!textureMap.exists(matpath)) {
            // push@64
            // set@533
            textureMap.set(matpath, true);
          }
        }
        matpath = matsig.specularMapPath;
        if (matpath != null) {
          // exists@534
          if (!textureMap.exists(matpath)) {
            // push@64
            // set@533
            textureMap.set(matpath, true);
          }
        }
      }
    }
    return {models: models, textures: textures};
  }

  dynamic function fromLib(): hrt.prefab.l3d.modellibrary.Signature {
    var sig = new hrt.prefab.l3d.modellibrary.Signature@6522();
    sig.version = 5;
    sig.rule = lib.meshConvertRule;
    // alloc_array@333
    // <none>@334
    var modelPaths = <none>(alloc_array([missing expr], 0));
    if (null == null) {
    } else {
      // closure : <none>@28712
    }
    // findAll@4790
    while (findAll(lib, hrt.prefab.$Model, null.<none>, true, null).length > 0) {
      if (findAll(lib, hrt.prefab.$Model, null.<none>, true, null).length <= 0) {
        var m = null;
      }
      m = findAll(lib, hrt.prefab.$Model, null.<none>, true, null).array[0];
      0++;
      // push@64
    }
    // getModelsSignature@33710
    m = getModelsSignature(modelPaths);
    sig.models = m.models;
    sig.textures = m.textures;
    return sig;
  }

  dynamic function fromModels(modelPaths: hl.types.ArrayObj): hrt.prefab.l3d.modellibrary.Signature {
    var sig = new hrt.prefab.l3d.modellibrary.Signature@6522();
    sig.version = 5;
    // split@7
    var dirPath = if (targetPath.split(".prefab").length <= 0) {
      null;
    } else {
      targetPath.split(".prefab").array[0];
    };
    // getConvertRuleString@33709
    sig.rule = getConvertRuleString(dirPath, "fbx");
    // getModelsSignature@33710
    var m = getModelsSignature(modelPaths);
    sig.models = m.models;
    sig.textures = m.textures;
    return sig;
  }

  dynamic function formatValue(): <none> {
    // isObject@16408
    if (!isObject(v)) {
      // string@388
      return string(v);
    }
    // isOfType@387
    if (isOfType(v, $String)) {
      return v;
    }
    // isOfType@387
    if (isOfType(v, hl.types.$ArrayBase)) {
      var a = v;
      // alloc_array@333
      // <none>@334
      while (a.get_length() > 0) {
        // get_length@552
        var v1 = a.array(0);
        0++;
        // formatValue@33712
        // push@64
      }
      // toString@70
      return <none>(alloc_array([missing expr], 0)).toString();
    }
    // fields@15986
    var fl = fields(v);
    // closure : dyn_compare@16406
    // sort@68
    fl.sort([Unresolved closure function]);
    // alloc_array@333
    // <none>@334
    while (fl.length > 0) {
      if (fl.length <= 0) {
        var f = null;
      }
      f = fl.array[0];
      0++;
      // __add__@21
      // field@15987
      // formatValue@33712
      // __add__@21
      // push@64
    }
    // join@61
    return <none>(alloc_array([missing expr], 0)).join("_");
  }

  dynamic function load(): hrt.prefab.l3d.modellibrary.Signature {
    // __add__@21
    // getContent@15798
    var content = getContent("res/" + path);
    try {
      // doParse@16689
      var dyn = new haxe.format.JsonParser@10669(content).doParse();
    }
    dyn = null;
    if (dyn != null) {
      var sig = new hrt.prefab.l3d.modellibrary.Signature@6522();
      sig.version = dyn.version;
      sig.rule = dyn.rule;
      sig.models = dyn.models;
      sig.textures = dyn.textures;
      return sig;
    }
    return null;
  }

  dynamic function getMaterialSignature(m: hxd.fmt.hmd.Material): hrt.prefab.l3d.modellibrary.MaterialSignature {
    var sig = new hrt.prefab.l3d.modellibrary.MaterialSignature@6533();
    var mat = h3d.mat.$MaterialSetup.current.database();
    mat.name = m.name;
    mat.model = lib.resource;
    // loadMaterialProps@24697
    var props = h3d.mat.$MaterialSetup.current.loadMaterialProps(mat);
    if (props == null) {
      return null;
    }
    if (props["__ref"] != null) {
      // load@11797
      // toPrefab@11790
      lib = hxd.res.$Loader.currentInstance.load(props["__ref"]).toPrefab().reloadedVersion();
      m = lib.<field11>(hrt.prefab.$Material, props["name"], null);
      sig.diffuseMapPath = m.diffuseMap;
      sig.normalMapPath = m.normalMap;
      sig.specularMapPath = m.specularMap;
      // formatValue@33712
      sig.props = formatValue(m.props);
      if (m._children != null) {
      }
      while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
          var c = null;
        }
        c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
        0++;
        // serialize@4805
        // formatValue@33712
        // push@64
      }
      return sig;
    }
    sig.diffuseMapPath = m.diffuseTexture;
    sig.normalMapPath = m.normalMap;
    sig.specularMapPath = m.specularTexture;
    // formatValue@33712
    sig.props = formatValue(props);
    return sig;
  }

  dynamic function getConvertRuleString(ext: <none>): <none> {
    // check@14
    var fs = if (hxd.fs.$LocalFileSystem.check(hxd.res.$Loader.currentInstance.fs)) {
      hxd.res.$Loader.currentInstance.fs;
    } else {
      null;
    };
    // __add__@21
    // __add__@21
    // getConvertRule@25601
    var convRule = fs.convert.getConvertRule(path + "." + ext);
    return convRule.cmd.paramsStr;
  }
}

class hrt.prefab.l3d.modellibrary.Signature {
  var version: Int;
  var rule: <none>;
  var models: hl.types.ArrayObj;
  var textures: hl.types.ArrayObj;

  static function __constructor__(_: hrt.prefab.l3d.modellibrary.Signature) {
    // alloc_array@333
    // <none>@334
    this.textures = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.models = <none>(alloc_array([missing expr], 0));
  }

  static function getModelsSignature(modelPaths: hl.types.ArrayObj): other {
    // alloc_array@333
    // <none>@334
    var models = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var textures = <none>(alloc_array([missing expr], 0));
    var modelMap = new haxe.ds.StringMap@137();
    var textureMap = new haxe.ds.StringMap@137();
    while (modelPaths.length > 0) {
      if (modelPaths.length <= 0) {
        var path = null;
      }
      path = modelPaths.array[0];
      0++;
      // exists@534
      if (modelMap.exists(path)) {
        continue;
      }
      // set@533
      modelMap.set(path, true);
      var modelsig = new hrt.prefab.l3d.modellibrary.ModelSignature@27974(path);
      // push@64
      // load@11797
      // toModel@11784
      // toHmd@20306
      var lib = hxd.res.$Loader.currentInstance.load(path).toModel().toHmd();
      while (lib.header.materials.length > 0) {
        if (lib.header.materials.length <= 0) {
          var m = null;
        }
        m = lib.header.materials.array[0];
        0++;
        // getMaterialSignature@33711
        var matsig = getMaterialSignature(lib, m);
        if (matsig == null) {
          continue;
        }
        // push@64
        var matpath = matsig.diffuseMapPath;
        if (matpath != null) {
          // exists@534
          if (!textureMap.exists(matpath)) {
            // push@64
            // set@533
            textureMap.set(matpath, true);
          }
        }
        matpath = matsig.normalMapPath;
        if (matpath != null) {
          // exists@534
          if (!textureMap.exists(matpath)) {
            // push@64
            // set@533
            textureMap.set(matpath, true);
          }
        }
        matpath = matsig.specularMapPath;
        if (matpath != null) {
          // exists@534
          if (!textureMap.exists(matpath)) {
            // push@64
            // set@533
            textureMap.set(matpath, true);
          }
        }
      }
    }
    return {models: models, textures: textures};
  }

  static function fromLib(lib: hrt.prefab.l3d.modellibrary.ModelLibrary): hrt.prefab.l3d.modellibrary.Signature {
    var sig = new hrt.prefab.l3d.modellibrary.Signature@6522();
    sig.version = 5;
    sig.rule = lib.meshConvertRule;
    // alloc_array@333
    // <none>@334
    var modelPaths = <none>(alloc_array([missing expr], 0));
    if (null == null) {
    } else {
      // closure : <none>@28712
    }
    // findAll@4790
    while (findAll(lib, hrt.prefab.$Model, null.<none>, true, null).length > 0) {
      if (findAll(lib, hrt.prefab.$Model, null.<none>, true, null).length <= 0) {
        var m = null;
      }
      m = findAll(lib, hrt.prefab.$Model, null.<none>, true, null).array[0];
      0++;
      // push@64
    }
    // getModelsSignature@33710
    m = getModelsSignature(modelPaths);
    sig.models = m.models;
    sig.textures = m.textures;
    return sig;
  }

  static function fromModels(targetPath: <none>, modelPaths: hl.types.ArrayObj): hrt.prefab.l3d.modellibrary.Signature {
    var sig = new hrt.prefab.l3d.modellibrary.Signature@6522();
    sig.version = 5;
    // split@7
    var dirPath = if (targetPath.split(".prefab").length <= 0) {
      null;
    } else {
      targetPath.split(".prefab").array[0];
    };
    // getConvertRuleString@33709
    sig.rule = getConvertRuleString(dirPath, "fbx");
    // getModelsSignature@33710
    var m = getModelsSignature(modelPaths);
    sig.models = m.models;
    sig.textures = m.textures;
    return sig;
  }

  static function formatValue(v: Dynamic): <none> {
    // isObject@16408
    if (!isObject(v)) {
      // string@388
      return string(v);
    }
    // isOfType@387
    if (isOfType(v, $String)) {
      return v;
    }
    // isOfType@387
    if (isOfType(v, hl.types.$ArrayBase)) {
      var a = v;
      // alloc_array@333
      // <none>@334
      while (a.get_length() > 0) {
        // get_length@552
        var v1 = a.array(0);
        0++;
        // formatValue@33712
        // push@64
      }
      // toString@70
      return <none>(alloc_array([missing expr], 0)).toString();
    }
    // fields@15986
    var fl = fields(v);
    // closure : dyn_compare@16406
    // sort@68
    fl.sort([Unresolved closure function]);
    // alloc_array@333
    // <none>@334
    while (fl.length > 0) {
      if (fl.length <= 0) {
        var f = null;
      }
      f = fl.array[0];
      0++;
      // __add__@21
      // field@15987
      // formatValue@33712
      // __add__@21
      // push@64
    }
    // join@61
    return <none>(alloc_array([missing expr], 0)).join("_");
  }

  static function load(path: <none>): hrt.prefab.l3d.modellibrary.Signature {
    // __add__@21
    // getContent@15798
    var content = getContent("res/" + path);
    try {
      // doParse@16689
      var dyn = new haxe.format.JsonParser@10669(content).doParse();
    }
    dyn = null;
    if (dyn != null) {
      var sig = new hrt.prefab.l3d.modellibrary.Signature@6522();
      sig.version = dyn.version;
      sig.rule = dyn.rule;
      sig.models = dyn.models;
      sig.textures = dyn.textures;
      return sig;
    }
    return null;
  }

  static function getMaterialSignature(lib: hxd.fmt.hmd.Library, m: hxd.fmt.hmd.Material): hrt.prefab.l3d.modellibrary.MaterialSignature {
    var sig = new hrt.prefab.l3d.modellibrary.MaterialSignature@6533();
    var mat = h3d.mat.$MaterialSetup.current.database();
    mat.name = m.name;
    mat.model = lib.resource;
    // loadMaterialProps@24697
    var props = h3d.mat.$MaterialSetup.current.loadMaterialProps(mat);
    if (props == null) {
      return null;
    }
    if (props["__ref"] != null) {
      // load@11797
      // toPrefab@11790
      lib = hxd.res.$Loader.currentInstance.load(props["__ref"]).toPrefab().reloadedVersion();
      m = lib.<field11>(hrt.prefab.$Material, props["name"], null);
      sig.diffuseMapPath = m.diffuseMap;
      sig.normalMapPath = m.normalMap;
      sig.specularMapPath = m.specularMap;
      // formatValue@33712
      sig.props = formatValue(m.props);
      if (m._children != null) {
      }
      while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
          var c = null;
        }
        c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
        0++;
        // serialize@4805
        // formatValue@33712
        // push@64
      }
      return sig;
    }
    sig.diffuseMapPath = m.diffuseTexture;
    sig.normalMapPath = m.normalMap;
    sig.specularMapPath = m.specularTexture;
    // formatValue@33712
    sig.props = formatValue(props);
    return sig;
  }

  static function getConvertRuleString(path: <none>, ext: <none>): <none> {
    // check@14
    var fs = if (hxd.fs.$LocalFileSystem.check(hxd.res.$Loader.currentInstance.fs)) {
      hxd.res.$Loader.currentInstance.fs;
    } else {
      null;
    };
    // __add__@21
    // __add__@21
    // getConvertRule@25601
    var convRule = fs.convert.getConvertRule(path + "." + ext);
    return convRule.cmd.paramsStr;
  }

  function computeHash(): <none> {
    // print@16673
    var content = print(this, null, null);
    // ofString@368
    // make@16331
    // toHex@366
    return make(ofString(content, null)).toHex();
  }

  function save(_: <none>) {
    // print@16673
    var content = print(this, null, null);
    // __add__@21
    // saveContent@15991
    saveContent("res/" + path, content);
  }
}

