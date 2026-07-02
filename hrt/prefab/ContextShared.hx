// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$ContextShared extends hl.Class {

  dynamic function __constructor__(root2d: <none>, root3d: h2d.Object, isInstance: h3d.scene.Object, _: other) {
    isInstance = if (isInstance == null) {
      true;
    } else {
      isInstance;
    };
    this.isInstance = false;
    this.findCache = null;
    this.parentPrefab = null;
    this.current2d = null;
    this.current3d = null;
    this.prefabSource = "";
    if (path != null) {
      this.currentPath = path;
      this.prefabSource = path;
    }
    this.isInstance = isInstance;
    this.root2d = root2d;
    this.root3d = root3d;
    this.current2d = this.root2d;
    this.current3d = this.root3d;
  }
}

class hrt.prefab.ContextShared {
  var root2d: h2d.Object;
  var root3d: h3d.scene.Object;
  var currentPath: <none>;
  var prefabSource: <none>;
  var customMake: Function;
  var current3d: h3d.scene.Object;
  var current2d: h2d.Object;
  var parentPrefab: hrt.prefab.Prefab;
  var findCache: haxe.ds.ObjectMap;
  var isInstance: Bool;
  var bakedData: haxe.ds.StringMap;

  static function __constructor__(path: hrt.prefab.ContextShared, root2d: <none>, root3d: h2d.Object, isInstance: h3d.scene.Object, _: other) {
    isInstance = if (isInstance == null) {
      true;
    } else {
      isInstance;
    };
    this.isInstance = false;
    this.findCache = null;
    this.parentPrefab = null;
    this.current2d = null;
    this.current3d = null;
    this.prefabSource = "";
    if (path != null) {
      this.currentPath = path;
      this.prefabSource = path;
    }
    this.isInstance = isInstance;
    this.root2d = root2d;
    this.root3d = root3d;
    this.current2d = this.root2d;
    this.current3d = this.root3d;
  }

  function onError(_: Dynamic) {
    // thrown@23
    throw thrown(e)
  }

  function getFolderDatPath(): <none> {
    var datPath = new haxe.io.Path@10522(this.currentPath);
    datPath.ext = "dat";
    // toString@16006
    // __add__@21
    return datPath.toString() + "/";
  }

  function loadDir(dir: <none>, _: <none>): hl.types.ArrayObj {
    // getFolderDatPath@4822
    // __add__@21
    var path = this.getFolderDatPath() + p;
    if (dir != null) {
      // __add__@21
      // __add__@21
      path = path + "/" + dir;
    }
    try {
      // dir@11795
      return hxd.res.$Loader.currentInstance.dir(path);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      return null;
    }
    throw [missing expr]
  }

  function loadPrefabDat(ext: <none>, prefab: <none>, _: <none>): hxd.res.Any {
    try {
      // getPrefabDatPath@4825
      // load@11797
      return hxd.res.$Loader.currentInstance.load(this.getPrefabDatPath(file, ext, prefab));
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      return null;
    }
    throw [missing expr]
  }

  function getPrefabDatPath(ext: <none>, prefab: <none>, _: <none>): <none> {
    var path = new haxe.io.Path@10522([missing expr]);
    path.ext = ext;
    // toString@16006
    return path.toString();
  }

  function savePrefabDat(ext: <none>, prefab: <none>, bytes: <none>, _: haxe.io.Bytes) {
    // getFolderDatPath@4822
    var datDir = this.getFolderDatPath();
    // __add__@21
    // __add__@21
    var instanceDir = datDir + "/" + prefab;
    var prefix = "res/";
    // __add__@21
    // isDirectory@442
    if (!isDirectory(prefix + datDir)) {
      // __add__@21
      // createDirectory@444
      createDirectory(prefix + datDir);
    }
    // __add__@21
    // isDirectory@442
    if (!isDirectory(prefix + instanceDir)) {
      // __add__@21
      // createDirectory@444
      createDirectory(prefix + instanceDir);
    }
    var path = new haxe.io.Path@10522("");
    path.dir = instanceDir;
    path.file = file;
    path.ext = ext;
    // toString@16006
    // __add__@21
    file = prefix + path.toString();
    if (bytes == null) {
      try {
        // deleteFile@447
        deleteFile(file);
      }
      // __add__@21
      var p = prefix + instanceDir;
      // isDirectory@442
      if (isDirectory(p)) {
        // readDirectory@451
        var dir = readDirectory(p);
        if (dir.length == 0) {
          // deleteDirectory@449
          deleteDirectory(p);
        }
      }
      // __add__@21
      p = prefix + datDir;
      // isDirectory@442
      if (isDirectory(p)) {
        // readDirectory@451
        dir = readDirectory(p);
        if (dir.length == 0) {
          // deleteDirectory@449
          deleteDirectory(p);
        }
      }
      return;
    }
    // saveBytes@15995
    saveBytes(file, bytes);
  }

  function loadShader(_: <none>): other {
    // get@532
    var r = get().shaderDefCache.get(path);
    if (r != null) {
      return r;
    }
    // split@7
    // join@61
    // resolveClass@16335
    var cl = resolveClass(path.split("/").join("."));
    if (cl == null) {
      return null;
    }
    // createEmptyInstance@16346
    var shaderInst = createEmptyInstance(cl);
    // initialize@3342
    shaderInst.initialize();
    var shader = shaderInst.shader;
    // alloc_array@333
    // <none>@334
    r = {inits: <none>(alloc_array([missing expr], 0)), shader: shader};
    // set@533
    get().shaderDefCache.set(path, r);
    return r;
  }

  function loadModel(opt: <none>, _: other): h3d.scene.Object {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // load@11797
    // toModel@11784
    // loadModel@13674
    return get().modelCache.loadModel(hxd.res.$Loader.currentInstance.load(path).toModel());
  }

  function loadAnimation(_: <none>): h3d.anim.Animation {
    // load@11797
    // toModel@11784
    // loadAnimation@13677
    return get().modelCache.loadAnimation(hxd.res.$Loader.currentInstance.load(path).toModel(), null, null);
  }

  function loadTexture(async: <none>, _: other): h3d.mat.Texture {
    async = if (async == null) {
      false;
    } else {
      async;
    };
    // loadTexture@13676
    return get().modelCache.loadTexture(null, path, async);
  }

  function loadBytes(_: <none>): haxe.io.Bytes {
    try {
      // load@11797
      return hxd.res.$Loader.currentInstance.load(file).entry.name();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      return null;
    }
    throw [missing expr]
  }

  function loadBakedBytes(_: <none>): haxe.io.Bytes {
    if (this.bakedData == null) {
      // loadBakedData@4837
      this.loadBakedData();
    }
    // get@532
    return this.bakedData.get(file);
  }

  function saveBakedBytes(bytes: <none>, _: haxe.io.Bytes) {
    if (this.bakedData == null) {
      // loadBakedData@4837
      this.loadBakedData();
    }
    if (bytes == null) {
      // remove@535
      if (!this.bakedData.remove(file)) {
        return;
      }
    } else {
      // set@533
      this.bakedData.set(file, bytes);
    }
    // closure : <none>@25689
    new dynobj@10325()["iterator"] = this.bakedData.<none>;
    // array@15952
    var keys = array(new dynobj@10325());
    if (keys.length == 0) {
      // saveBakedFile@4835
      this.saveBakedFile(null);
      return;
    }
    bytes = new haxe.io.BytesOutput@6880();
    // writeString@476
    bytes.writeString("BAKE", null);
    // writeInt32@473
    bytes.writeInt32(keys.length);
    var headerSize = 8;
    while (keys.length > 0) {
      if (keys.length <= 0) {
        var name = null;
      }
      name = keys.array[0];
      0++;
      headerSize = headerSize + 2 + name.length + 8;
    }
    while (keys.length > 0) {
      if (keys.length <= 0) {
        name = null;
      }
      name = keys.array[0];
      0++;
      // writeUInt16@471
      bytes.writeUInt16(name.length);
      // writeString@476
      bytes.writeString(name, null);
      // writeInt32@473
      bytes.writeInt32(headerSize);
      // get@532
      var len = this.bakedData.get(name).length;
      // writeInt32@473
      bytes.writeInt32(len);
      headerSize = headerSize + len + 1;
    }
    while (keys.length > 0) {
      if (keys.length <= 0) {
        name = null;
      }
      name = keys.array[0];
      0++;
      // get@532
      // write@466
      bytes.write(this.bakedData.get(name));
      // writeByte@16674
      bytes.writeByte(254);
    }
    // getBytes@16676
    // saveBakedFile@4835
    this.saveBakedFile(bytes.getBytes());
  }

  function saveTexture(bytes: <none>, dir: haxe.io.Bytes, ext: <none>, _: <none>) {
    // thrown@23
    throw thrown("Don't know how to save texture")
  }

  function saveBakedFile(_: haxe.io.Bytes) {
    // thrown@23
    throw thrown("Don't know how to save baked file")
  }

  function loadBakedFile(): haxe.io.Bytes {
    var path = new haxe.io.Path@10522(this.currentPath);
    path.ext = "bake";
    try {
      // toString@16006
      // load@11797
      return hxd.res.$Loader.currentInstance.load(path.toString()).entry.name();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      return null;
    }
    throw [missing expr]
  }

  function loadBakedData() {
    this.bakedData = new haxe.ds.StringMap@137();
    // loadBakedFile@4836
    var data = this.loadBakedFile();
    if (data == null) {
      return;
    }
    // getString@364
    if (data.getString(0, 4, null) != "BAKE") {
      // thrown@23
      throw thrown("Invalid bake file")
    }
    // getInt32@361
    var count = data.getInt32(4);
    var pos = 8;
    var i = 0;
    while (count > i) {
      i++;
      if (data.length <= pos + 1) {
        var len = 0;
      }
      len = len;
      pos = pos + 2;
      // getString@364
      var name = data.getString(pos, len, null);
      pos = pos + len;
      // getInt32@361
      var bytesPos = data.getInt32(pos);
      pos = pos + 4;
      // getInt32@361
      var bytesLen = data.getInt32(pos);
      pos = pos + 4;
      // sub@355
      // set@533
      this.bakedData.set(name, data.sub(bytesPos, bytesLen));
      // get@351
      if (data.get(bytesPos + bytesLen) != 254) {
        // thrown@23
        throw thrown("Corrupted bake file")
      }
    }
  }

  function getObjects(c: hrt.prefab.Prefab, filter: hl.Class, _: Function): hl.types.ArrayObj {
    // to@4787
    var root = if (p.to(hrt.prefab.$Object3D) != null) {
      p.to(hrt.prefab.$Object3D).local3d;
    } else {
      null;
    };
    if (root == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    // getChildrenRoots@4839
    var childObjs = this.getChildrenRoots(root, p, <none>(alloc_array([missing expr], 0)));
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var rec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = c;
    // closure capture
    <construct0>().1 = filter;
    // closure capture
    <construct0>().2 = childObjs;
    // closure capture
    <construct0>().3 = ret;
    // closure capture
    <construct0>().4 = rec;
    // closure : <none>@25690
    if (rec.length <= 0) {
      // __expand@84
      rec.__expand(0);
    }
    rec.array[0] = (o: other, _: h3d.scene.Object) -> {
      if (o.1 != null) {
        if (!o.1(reg1)) {
          return;
        }
      }
      // check@14
      var m = if (o.0.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (m != null) {
        // contains@73
        if (o.3.contains(m)) {
          // thrown@23
          throw thrown("?!")
        }
        // push@64
      }
      while (m.children.length > 0) {
        reg13++;
        if (m.children.length <= 0) {
          var child = null;
        }
        child = m.children.array[0];
        // indexOf@75
        if (0 > o.2.indexOf(child, null)) {
          if (o.4.length <= 0) {
          }
          o.4.array[0](child);
        }
      }
    };
    if (rec.length <= 0) {
    }
    rec.array[0](root);
    return ret;
  }

  function getChildrenRoots(p: h3d.scene.Object, out: hrt.prefab.Prefab, _: hl.types.ArrayObj): hl.types.ArrayObj {
    if (p._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // to@4787
      var o3d = c.to(hrt.prefab.$Object3D);
      if (o3d == null) {
        return out;
      }
      if (o3d.local3d == base) {
        // getChildrenRoots@4839
      }
      // push@64
    }
    return out;
  }
}

static function <none>(_: haxe.ds.StringMap): other {
  // keys@536
  return reg0.keys();
}

static function <none>(o: other, _: h3d.scene.Object) {
  if (o.1 != null) {
    if (!o.1(reg1)) {
      return;
    }
  }
  // check@14
  var m = if (o.0.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (m != null) {
    // contains@73
    if (o.3.contains(m)) {
      // thrown@23
      throw thrown("?!")
    }
    // push@64
  }
  while (m.children.length > 0) {
    reg13++;
    if (m.children.length <= 0) {
      var child = null;
    }
    child = m.children.array[0];
    // indexOf@75
    if (0 > o.2.indexOf(child, null)) {
      if (o.4.length <= 0) {
      }
      o.4.array[0](child);
    }
  }
}

