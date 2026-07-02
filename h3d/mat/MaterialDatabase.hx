// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$MaterialDatabase extends hl.Class {

  dynamic function __constructor__() {
    this.db = new haxe.ds.StringMap@137();
  }
}

class h3d.mat.MaterialDatabase {
  var db: haxe.ds.StringMap;

  static function __constructor__(_: h3d.mat.MaterialDatabase) {
    this.db = new haxe.ds.StringMap@137();
  }

  function getFilePath(_: hxd.res.Resource): <none> {
    // get_directory@3431
    var dir = model.entry.get_directory();
    var filename = "materials.props";
    if (dir != null) {
    }
    if (dir == "") {
      return filename;
    }
    // get_directory@3431
    // __add__@21
    // __add__@21
    return model.entry.get_directory() + "/" + filename;
  }

  function getModelData(_: hxd.res.Resource): Dynamic {
    if (model == null) {
      return null;
    }
    // get_directory@3431
    // get@532
    var cached = this.db.get(model.entry.get_directory());
    if (cached != null) {
      return cached.v;
    }
    // getFilePath@24700
    var file = this.getFilePath(model);
    try {
      // load@11797
      var res = hxd.res.$Loader.currentInstance.load(file);
      // doParse@16689
      var value = new haxe.format.JsonParser@10669([missing expr]).doParse();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(value).__exceptionMessage(), hxd.fs.$NotFound)) {
      value = new dynobj@10325();
    } else {
      throw value
    }
    // get_directory@3431
    // set@533
    this.db.set(model.entry.get_directory(), {v: value});
    return value;
  }

  function saveData(data: hxd.res.Resource, _: Dynamic) {
    // getFilePath@24700
    var file = this.getFilePath(model);
    // check@14
    var fs = if (hxd.fs.$LocalFileSystem.check(hxd.res.$Loader.currentInstance.fs)) {
      hxd.res.$Loader.currentInstance.fs;
    } else {
      null;
    };
    if (fs != null) {
      // isAbsolute@439
      if (!isAbsolute(file)) {
        // __add__@21
        file = fs.baseDir + file;
      }
    }
    if (data == null) {
      try {
        // deleteFile@447
        deleteFile(file);
      }
    } else {
      // print@16673
      // saveContent@15991
      saveContent(file, print(data, null, "	"));
    }
  }

  function loadMatProps(setup: h3d.mat.Material, _: h3d.mat.MaterialSetup): Dynamic {
    // getModelData@24701
    var p = this.getModelData(material.model);
    if (p == null) {
      return p;
    }
    p = p["materials"];
    if (p == null) {
      return p;
    }
    // field@15987
    p = field(p, setup.name);
    if (p == null) {
      return p;
    }
    if (material.model != null) {
      // __add__@21
      // __add__@21
      // field@15987
      var specData = field(p, material.name + "/" + material.model.entry.name);
      if (specData != null) {
        return specData;
      }
    }
    // field@15987
    return field(p, material.name);
  }

  function saveMatProps(setup: h3d.mat.Material, defaultProps: h3d.mat.MaterialSetup, _: Dynamic) {
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "materials";
    alloc_array([missing expr], 3)[1] = setup.name;
    alloc_array([missing expr], 3)[2] = material.name;
    // <none>@334
    var path = <none>(alloc_array([missing expr], 3));
    // getModelData@24701
    var root = this.getModelData(material.model);
    if (root == null) {
      return;
    }
    var realRoot = root;
    // alloc_array@333
    // <none>@334
    // alloc@626
    var prevs = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (path.length - 1 > 0) {
      var i = 0;
      i++;
      if (path.length <= i) {
      }
      // field@15987
      var next = field(realRoot, path.array[i]);
      if (next == null) {
        next = new dynobj@10325();
        if (path.length <= i) {
        }
        // setField@15989
        setField(realRoot, path.array[i], next);
      }
      // push@559
      root = next;
    }
    var currentProps = material.props;
    var modelSpec = if (currentProps["__refMode"] == "modelSpec") {
      true;
    } else {
      false;
    };
    // pop@63
    var name = path.pop();
    if (!modelSpec) {
      // deleteField@16410
    }
    // __add__@21
    if (material.model != null) {
    }
    // __add__@21
    var specName = name + "/" + "";
    // deleteField@16410
    if (defaultProps == null) {
      defaultProps = material.props(null);
    }
    if (currentProps != null) {
      if (defaultProps == null) {
      } else {
        // string@388
      }
      if (currentProps == null) {
      } else {
        // string@388
      }
    }
    if (string(defaultProps) == string(currentProps)) {
      while (path.length > 0) {
        // pop@63
        name = path.pop();
        // pop@558
        root = prevs.pop();
        // field@15987
        // fields@15986
        if (fields(field(root, name)).length != 0) {
          break;
        }
        // deleteField@16410
      }
    } else {
      if (modelSpec) {
      }
      // setField@15989
      setField(root, name, currentProps);
    }
    // getFilePath@24700
    var file = this.getFilePath(material.model);
    // fields@15986
    if (fields(realRoot).length == 0) {
      realRoot = null;
    }
    // saveData@24702
    this.saveData(material.model, realRoot);
  }
}

