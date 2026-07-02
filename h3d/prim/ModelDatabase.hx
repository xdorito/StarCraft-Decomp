// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$ModelDatabase extends hl.Class {
  var FILE_NAME: <none>;
  var DEFAULT_CONFIG_ENTRY: <none>;
  var LOD_CONFIG: <none>;
  var DYN_BONES_CONFIG: <none>;
  var COLLIDE_CONFIG: <none>;
  var db: haxe.ds.StringMap;
  var current: h3d.prim.ModelDatabase;

  dynamic function __constructor__() {
    // alloc_bytes@14396
    alloc_bytes(24)[0 << 3] = 0.5;
    0++;
    alloc_bytes(24)[0 << 3] = 0.2;
    0++;
    alloc_bytes(24)[0 << 3] = 0.01;
    0++;
    // allocF64@57
    this.defaultProps = {dynamicBones: null, lodConfig: allocF64(alloc_bytes(24), 3)};
    this.fileConfig = new hxd.fs.FileConfig@5231("", h3d.prim.$ModelDatabase.FILE_NAME, this.defaultProps);
    // closure : <none>@30446
    if (this.<none> == null) {
    } else {
      // closure : <none>@30447
    }
    this.fileConfig.loadConfig = this.<none>.<none>;
  }
}

class h3d.prim.ModelDatabase {
  var defaultProps: other;
  var fileConfig: hxd.fs.FileConfig;
  static var FILE_NAME: <none>;
  static var DEFAULT_CONFIG_ENTRY: <none>;
  static var LOD_CONFIG: <none>;
  static var DYN_BONES_CONFIG: <none>;
  static var COLLIDE_CONFIG: <none>;
  static var db: haxe.ds.StringMap;
  static var current: h3d.prim.ModelDatabase;

  static function __constructor__(_: h3d.prim.ModelDatabase) {
    // alloc_bytes@14396
    alloc_bytes(24)[0 << 3] = 0.5;
    0++;
    alloc_bytes(24)[0 << 3] = 0.2;
    0++;
    alloc_bytes(24)[0 << 3] = 0.01;
    0++;
    // allocF64@57
    this.defaultProps = {dynamicBones: null, lodConfig: allocF64(alloc_bytes(24), 3)};
    this.fileConfig = new hxd.fs.FileConfig@5231("", h3d.prim.$ModelDatabase.FILE_NAME, this.defaultProps);
    // closure : <none>@30446
    if (this.<none> == null) {
    } else {
      // closure : <none>@30447
    }
    this.fileConfig.loadConfig = this.<none>.<none>;
  }

  function get_baseDir(): <none> {
    return "";
  }

  function getFilePath(_: <none>): <none> {
    if (directory != null) {
    }
    if (directory == "") {
      return h3d.prim.$ModelDatabase.FILE_NAME;
    }
    // __add__@21
    // __add__@21
    return directory + "/" + h3d.prim.$ModelDatabase.FILE_NAME;
  }

  function getRootData(_: <none>): Dynamic {
    if (directory == null) {
      return null;
    }
    // get@532
    var cached = h3d.prim.$ModelDatabase.db.get(directory);
    if (cached != null) {
      return cached;
    }
    // getFilePath@25533
    var file = this.getFilePath(directory);
    // check@14
    var fs = if (hxd.fs.$LocalFileSystem.check(hxd.res.$Loader.currentInstance.fs)) {
      hxd.res.$Loader.currentInstance.fs;
    } else {
      null;
    };
    if (fs != null) {
      // isAbsolute@439
      if (isAbsolute(file)) {
        // substr@8
        file = file.substr(fs.baseDir.length, null);
      }
    }
    try {
      // doParse@16689
      var value = new haxe.format.JsonParser@10669(file).doParse();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(value).__exceptionMessage(), hxd.fs.$NotFound)) {
      value = new dynobj@10325();
    } else {
      throw value
    }
    // set@533
    h3d.prim.$ModelDatabase.db.set(directory, value);
    return value;
  }

  function getModelData(resourceName: <none>, modelName: <none>, _: <none>): Dynamic {
    // __add__@21
    // __add__@21
    var key = resourceName + "/" + modelName;
    // getRootData@25534
    var rootData = this.getRootData(directory);
    // cleanOldModelData@25536
    this.cleanOldModelData(rootData, key);
    // field@15987
    return field(rootData, key);
  }

  function cleanOldModelData(key: Dynamic, _: <none>) {
    // __add__@21
    // __add__@21
    var oldKey = "" + key + "_LOD0";
    // field@15987
    var oldLodConfig = field(rootData, h3d.prim.$ModelDatabase.LOD_CONFIG);
    if (oldLodConfig != null) {
      // fields@15986
      while (fields(oldLodConfig).length > 0) {
        if (fields(oldLodConfig).length <= 0) {
          var f = null;
        }
        f = fields(oldLodConfig).array[0];
        0++;
        // indexOf@5
        if (0 > key.indexOf(f, null)) {
          // indexOf@5
          if (0 > oldKey.indexOf(f, null)) {
            continue;
          }
        }
        // field@15987
        var c = field(oldLodConfig, f);
        var newData = {lodConfig: c};
        // setField@15989
        setField(rootData, key, newData);
        // deleteField@16410
        // setField@15989
        setField(rootData, h3d.prim.$ModelDatabase.LOD_CONFIG, oldLodConfig);
      }
      if (oldLodConfig != null) {
        // fields@15986
      }
      if (fields(oldLodConfig).length == 0) {
        // deleteField@16410
      }
    }
    // field@15987
    oldLodConfig = field(rootData, oldKey);
    if (oldLodConfig != null) {
      // deleteField@16410
      // setField@15989
      setField(rootData, key, oldLodConfig);
    }
  }

  function saveModelData(resourceName: <none>, modelName: <none>, data: <none>, _: Dynamic) {
    // getFilePath@25533
    var file = this.getFilePath(directory);
    // getRootData@25534
    var rootData = this.getRootData(directory);
    // __add__@21
    // __add__@21
    var key = resourceName + "/" + modelName;
    if (data != null) {
      // fields@15986
    }
    if (fields(data).length == 0) {
      // deleteField@16410
    } else {
      // setField@15989
      setField(rootData, key, data);
    }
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
    if (rootData != null) {
      // fields@15986
    }
    if (fields(rootData).length == 0) {
      try {
        // deleteFile@447
        deleteFile(file);
      }
    } else {
      // print@16673
      // saveContent@15991
      saveContent(file, print(rootData, null, "	"));
    }
  }

  function loadLodConfig(data: other, _: Dynamic) {
    // field@15987
    var c = field(data, h3d.prim.$ModelDatabase.LOD_CONFIG);
    if (c != null) {
    }
    if (input.hmd == null) {
      return;
    }
    input.hmd.lodConfig = c;
  }

  function loadDynamicBonesConfig(data: other, _: Dynamic) {
    // field@15987
    var c = field(data, h3d.prim.$ModelDatabase.DYN_BONES_CONFIG);
    if (c != null) {
    }
    if (input.skin == null) {
      return;
    }
    // closure : <none>@30448
    var getJointConf = c.<none>;
    // getSkinData@4429
    var skinData = input.skin.getSkinData();
    while (skinData.allJoints.length > 0) {
      if (skinData.allJoints.length <= 0) {
        var j = null;
      }
      j = skinData.allJoints.array[0];
      0++;
      var jConf = getJointConf(j);
      if (jConf == null) {
        continue;
      }
      var newJ = new h3d.anim.DynamicJoint@22319();
      newJ.index = j.index;
      newJ.name = j.name;
      newJ.bindIndex = j.bindIndex;
      newJ.splitIndex = j.splitIndex;
      newJ.defMat = j.defMat;
      newJ.transPos = j.transPos;
      newJ.parent = j.parent;
      newJ.follow = j.follow;
      newJ.subs = j.subs;
      newJ.offsets = j.offsets;
      newJ.offsetRay = j.offsetRay;
      newJ.retargetAnim = j.retargetAnim;
      newJ.damping = jConf["damping"];
      newJ.resistance = jConf["resistance"];
      newJ.slackness = jConf["slackness"];
      newJ.stiffness = jConf["stiffness"];
      newJ.additive = jConf["additive"];
      if (jConf["lockAxis"] == null) {
      }
      if (jConf["lockAxis"] != null) {
      }
      if (jConf["lockAxis"] != null) {
      }
      if (jConf["lockAxis"] != null) {
      }
      newJ.lockAxis = new h3d.VectorImpl@664(null, null, null);
      newJ.globalForce = new h3d.VectorImpl@664(jConf["globalForce"]["x"], jConf["globalForce"]["y"], jConf["globalForce"]["z"]);
      if (skinData.allJoints.length <= j.index) {
        // __expand@84
        skinData.allJoints.__expand(j.index);
      }
      skinData.allJoints.array[j.index] = newJ;
      if (j.parent != null) {
        // push@64
      }
      if (j.parent != null) {
        // remove@74
      }
      if (newJ.subs != null) {
        while (newJ.subs.length > 0) {
          if (newJ.subs.length <= 0) {
            var s = null;
          }
          s = newJ.subs.array[0];
          0++;
          s.parent = newJ;
        }
      }
    }
    input.skin.material(skinData, null);
  }

  function saveLodConfig(data: other, _: Dynamic) {
    var isDefaultConfig = true;
    // getDefaultLodConfig@25543
    var defaultConfig = this.getDefaultLodConfig(input.resourceDirectory);
    if (input.hmd.lodConfig != null) {
      if (defaultConfig.length != input.hmd.lodConfig.length) {
        isDefaultConfig = false;
      }
      while (input.hmd.lodConfig.length > 0) {
        var idx = 0;
        idx++;
        if (defaultConfig.length <= idx) {
        }
        if (input.hmd.lodConfig.length <= idx) {
        }
        if (defaultConfig.bytes[idx << 3] != input.hmd.lodConfig.bytes[idx << 3]) {
          isDefaultConfig = false;
          break;
        }
      }
    }
    if (!isDefaultConfig) {
      // alloc_bytes@14396
      // allocF64@57
      var c = allocF64(alloc_bytes(0), 0);
      // lodCount@4702
      while (input.hmd.lodCount() > 0) {
        idx = 0;
        idx++;
        if (input.hmd.lodConfig.length <= idx) {
          if (c.length <= idx) {
            // __expand@196
            c.__expand(idx);
          }
          c.bytes[idx << 3] = 0;
        }
        if (input.hmd.lodConfig.length <= idx) {
        }
        if (c.length <= idx) {
          // __expand@196
          c.__expand(idx);
        }
        c.bytes[idx << 3] = input.hmd.lodConfig.bytes[idx << 3];
      }
      // setField@15989
      setField(data, h3d.prim.$ModelDatabase.LOD_CONFIG, c);
    } else {
      // deleteField@16410
    }
  }

  function saveDynamicBonesConfig(data: other, _: Dynamic) {
    if (input.skin == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var dynamicJoints = <none>(alloc_array([missing expr], 0));
    // getSkinData@4429
    while (input.skin.getSkinData().allJoints.length > 0) {
      if (input.skin.getSkinData().allJoints.length <= 0) {
        var j = null;
      }
      j = input.skin.getSkinData().allJoints.array[0];
      0++;
      // check@14
      if (h3d.anim.$DynamicJoint.check(j)) {
        var dynJ = j;
      }
      dynJ = null;
      if (dynJ == null) {
        continue;
      }
      // push@64
    }
    var isDefaultConfig = true;
    if (dynamicJoints.length > 0) {
      // getDefaultDynamicBonesConfig@25544
      var defaultConfig = this.getDefaultDynamicBonesConfig(input.resourceDirectory);
      if (defaultConfig == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        defaultConfig = alloc(<none>(alloc_array([missing expr], 0)), true);
      }
      var tmpMap = new haxe.ds.StringMap@137();
      while (defaultConfig.get_length() > 0) {
        // get_length@552
        j = defaultConfig.array(0);
        0++;
        // set@533
        tmpMap.set(j["name"], j);
      }
      while (dynamicJoints.length > 0) {
        if (dynamicJoints.length <= 0) {
          var jConf = null;
        }
        jConf = dynamicJoints.array[0];
        0++;
        // get@532
        var def = tmpMap.get(jConf.name);
        if (def != null) {
          // print@16673
          // print@16673
        }
        if (print(def, null, null) != print(jConf, null, null)) {
          // set@533
          tmpMap.set(jConf.name, jConf);
          isDefaultConfig = false;
        }
      }
      // alloc_array@333
      // <none>@334
      // keys@536
      var k = tmpMap.keys();
      while (k.hasNext()) {
        k = k.next();
        // get@532
        // push@64
      }
      dynamicJoints = <none>(alloc_array([missing expr], 0));
    }
    if (!isDefaultConfig) {
    }
    if (dynamicJoints.length == 0) {
      // deleteField@16410
      return;
    }
    // setField@15989
    setField(data, h3d.prim.$ModelDatabase.DYN_BONES_CONFIG, dynamicJoints);
  }

  function saveCollideConfig(data: other, _: Dynamic) {
    // hasField@15988
    if (!hasField(input.collide, h3d.prim.$ModelDatabase.COLLIDE_CONFIG)) {
      // deleteField@16410
    } else {
      // field@15987
      // setField@15989
      setField(data, h3d.prim.$ModelDatabase.COLLIDE_CONFIG, field(input.collide, h3d.prim.$ModelDatabase.COLLIDE_CONFIG));
    }
  }

  function getDefaultLodConfig(_: <none>): hl.types.ArrayBytes_Float {
    // getConfig@25547
    return this.fileConfig.getConfig(dir)["lodConfig"];
  }

  function getDefaultDynamicBonesConfig(_: <none>): hl.types.ArrayDyn {
    // getConfig@25547
    return this.fileConfig.getConfig(dir)["dynamicBones"];
  }

  function loadModelProps(_: other) {
    // getModelData@25535
    var data = this.getModelData(input.resourceDirectory, input.resourceName, input.objectName);
    if (data == null) {
      return;
    }
    // loadLodConfig@25538
    this.loadLodConfig(input, data);
    // loadDynamicBonesConfig@25539
    this.loadDynamicBonesConfig(input, data);
  }

  function saveModelProps(_: other) {
    // getModelData@25535
    var data = this.getModelData(input.resourceDirectory, input.resourceName, input.objectName);
    if (data == null) {
      data = new dynobj@10325();
    }
    // saveLodConfig@25540
    this.saveLodConfig(input, data);
    // saveDynamicBonesConfig@25541
    this.saveDynamicBonesConfig(input, data);
    // saveCollideConfig@25542
    this.saveCollideConfig(input, data);
    // saveModelData@25537
    saveModelData(this, input.resourceDirectory, input.resourceName, input.objectName, data);
  }
}

static function <none>(parent: h3d.prim.ModelDatabase, obj: other, _: other): other {
  // field@15987
  obj = field(reg2, h3d.prim.$ModelDatabase.DEFAULT_CONFIG_ENTRY);
  // mergeRec@25548
  var res = parent.fileConfig.mergeRec(obj, obj);
  if (obj != null) {
  }
  if (null != null) {
    if (obj != null) {
    }
    if (null != null) {
      var tmpMap = new haxe.ds.StringMap@137();
      while (obj.dynamicBones.get_length() > 0) {
        // get_length@552
        var j = obj.dynamicBones.array(0);
        0++;
        // set@533
        tmpMap.set(j["name"], j);
      }
      while (obj.dynamicBones.get_length() > 0) {
        // get_length@552
        j = obj.dynamicBones.array(0);
        0++;
        // set@533
        tmpMap.set(j["name"], j);
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // keys@536
      var k = tmpMap.keys();
      while (k.hasNext()) {
        var k1 = k.next();
        // get@532
        // push@559
      }
      res.dynamicBones = alloc(<none>(alloc_array([missing expr], 0)), true);
    }
  }
  return res;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(j: hl.types.ArrayDyn, _: h3d.anim.Joint): Dynamic {
  while (j.get_length() > 0) {
    // get_length@552
    var jConf = j.array(0);
    0++;
    if (jConf["name"] == reg1.name) {
      return jConf;
    }
  }
  return null;
}

