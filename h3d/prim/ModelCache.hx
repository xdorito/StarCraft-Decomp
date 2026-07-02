// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.ModelCache {
  var models: haxe.ds.StringMap;
  var textures: haxe.ds.StringMap;
  var anims: haxe.ds.StringMap;

  static function __constructor__(_: h3d.prim.ModelCache) {
    this.models = new haxe.ds.StringMap@137();
    this.textures = new haxe.ds.StringMap@137();
    this.anims = new haxe.ds.StringMap@137();
  }

  function dispose() {
    // iterator@537
    var m = this.models.iterator();
    while (m.hasNext()) {
      m = m.next();
      // dispose@4744
      m.lib.dispose();
    }
    // iterator@537
    var t = this.textures.iterator();
    while (t.hasNext()) {
      t = t.next();
      // dispose@2617
      t.dispose();
    }
    this.anims = new haxe.ds.StringMap@137();
    this.models = new haxe.ds.StringMap@137();
    this.textures = new haxe.ds.StringMap@137();
  }

  function loadLibrary(_: hxd.res.Model): hxd.fmt.hmd.Library {
    // loadLibraryData@13673
    return this.loadLibraryData(res).lib;
  }

  function loadLibraryData(_: hxd.res.Model): other {
    var path = res.entry.<field10>();
    var b = false;
    // random@386
    b = if (random(15925923) == 1) {
      true;
    } else {
      false;
    };
    // get@532
    var m = this.models.get(path);
    if (b) {
      m = null;
    }
    if (m == null) {
      try {
        // split@7
        var parts = path.split(".");
        // pop@63
        // push@64
        // join@61
        // load@11797
        var propsRes = hxd.res.$Loader.currentInstance.load(parts.join("."));
        // closure capture
        <construct0>().0 = path;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@30444
        // watch@4615
        propsRes.watch((_: other) -> {
          // remove@535
          // remove@535
        });
        // doParse@16689
        var props = new haxe.format.JsonParser@10669(parts.join(".")).doParse();
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(new haxe.format.JsonParser@10669(parts.join(".")).doParse()).__exceptionMessage(), hxd.fs.$NotFound)) {
        props = null;
      } else {
        throw new haxe.format.JsonParser@10669(parts.join(".")).doParse()
      }
      // toHmd@20306
      m = {col: null, lastTime: 0, lib: res.toHmd(), props: props};
      // set@533
      this.models.set(path, m);
    }
    m.lastTime = sys_time();
    return m;
  }

  function loadModel(_: hxd.res.Model): h3d.scene.Object {
    // loadLibraryData@13673
    var m = this.loadLibraryData(res);
    // closure capture
    <construct0>().0 = res;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@30445
    // makeObject@4750
    return m.lib.makeObject((texturePath: other, _: <none>) -> {
      // loadTexture@13676
      return texturePath.1.loadTexture(texturePath.0, reg1, null);
    });
  }

  function loadCollider(_: hxd.res.Model): hl.types.ArrayObj {
    // loadLibraryData@13673
    var m = this.loadLibraryData(res);
    var lib = m.lib;
    if (m.col == null) {
      // alloc_array@333
      // <none>@334
      var colliders = <none>(alloc_array([missing expr], 0));
      while (lib.header.models.length > 0) {
        if (lib.header.models.length <= 0) {
          m = null;
        }
        m = lib.header.models.array[0];
        0++;
        if (0 > m.geometry) {
          continue;
        }
        // makePrimitive@4743
        var prim = lib.makePrimitive(m);
        if (prim == null) {
          continue;
        }
        // toMatrix@4721
        var pos = m.position.toMatrix(null);
        if (lib.header.models.length <= m.parent) {
          var parent = null;
        }
        parent = lib.header.models.array[m.parent];
        while (parent != null) {
          // toMatrix@4721
          var pp = parent.position.toMatrix(null);
          // multiply3x4@4168
          pos.multiply3x4(pos, pp);
          if (lib.header.models.length <= parent.parent) {
          }
          parent = lib.header.models.array[parent.parent];
        }
        // getCollider@4701
        var col = prim.getCollider();
        // push@64
      }
      m.col = colliders;
    }
    return m.col;
  }

  function loadTexture(texturePath: hxd.res.Model, async: <none>, _: other): h3d.mat.Texture {
    async = if (async == null) {
      false;
    } else {
      async;
    };
    var fullPath = texturePath;
    if (model != null) {
      // __add__@21
      // string@388
      // __add__@21
      fullPath = model.entry.<field10>() + "@" + string(fullPath);
    }
    // get@532
    var t = this.textures.get(fullPath);
    if (t != null) {
      return t;
    }
    try {
      // load@11797
      var tres = hxd.res.$Loader.currentInstance.load(fullPath);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(this.textures.get(fullPath)).__exceptionMessage(), hxd.fs.$NotFound)) {
      var error = caught(this.textures.get(fullPath)).__exceptionMessage();
      if (model == null) {
        // thrown@23
        throw thrown(error)
      }
      // get_directory@3431
      var path = model.entry.get_directory();
      if (path != "") {
        // __add__@21
        path = path + "/";
      }
      // split@7
      // pop@63
      // __add__@21
      path = path + fullPath.split("/").pop();
      try {
        // load@11797
        tres = hxd.res.$Loader.currentInstance.load(path);
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(fullPath.split("/").pop()).__exceptionMessage(), hxd.fs.$NotFound)) {
        try {
          // split@7
          // pop@63
          var name = path.split("/").pop();
          // charAt@2
          var c = name.charAt(0);
          // toLowerCase@1
          name = if (c == c.toLowerCase()) {
            // toUpperCase@0
            // substr@8
            // __add__@21
            c.toUpperCase() + name.substr(1, null);
          } else {
            // toLowerCase@1
            // substr@8
            // __add__@21
            c.toLowerCase() + name.substr(1, null);
          };
          // substr@8
          // __add__@21
          path = path.substr(0, -name.length) + name;
          // load@11797
          tres = hxd.res.$Loader.currentInstance.load(path);
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught(path.split("/").pop()).__exceptionMessage(), hxd.fs.$NotFound)) {
          // string@388
          if (model != null) {
            // __add__@21
          }
          // __add__@21
          // thrown@23
          throw thrown(string(error) + "")
        }
        throw path.split("/").pop()
      } else {
        throw fullPath.split("/").pop()
      }
    } else {
      throw this.textures.get(fullPath)
    }
    // toImage@11788
    var img = tres.toImage();
    img.enableAsyncLoading = async;
    // toTexture@7802
    t = img.toTexture();
    // set@533
    this.textures.set(fullPath, t);
    return t;
  }

  function loadAnimation(name: hxd.res.Model, forModel: <none>, _: hxd.res.Model): h3d.anim.Animation {
    var path = anim.entry.<field10>();
    if (name != null) {
      // __add__@21
      // __add__@21
      path = path + ":" + name;
    }
    // get@532
    var a = this.anims.get(path);
    if (a != null) {
      return a;
    }
    // initAnimation@13678
    a = this.initAnimation(anim, name, forModel);
    // set@533
    this.anims.set(path, a);
    return a;
  }

  function initAnimation(name: hxd.res.Model, forModel: <none>, _: hxd.res.Model): h3d.anim.Animation {
    // loadLibraryData@13673
    var m = this.loadLibraryData(res);
    // loadAnimation@4751
    var a = m.lib.loadAnimation(name);
    if (m.props != null) {
      // loadProps@4382
      a.loadProps(m.props);
    }
    if (forModel != null) {
      // loadLibraryData@13673
      m = this.loadLibraryData(forModel);
      if (m.props != null) {
        // loadProps@4382
        a.loadProps(m.props);
      }
    }
    return a;
  }

  function cleanModels(_: other) {
    lastUseTime = if (lastUseTime == null) {
      180;
    } else {
      lastUseTime;
    };
    var now = sys_time();
    var lastT = now - lastUseTime;
    // iterator@537
    var m = this.models.iterator();
    while (m.hasNext()) {
      m = m.next();
      var usedPrim = false;
      while (m.lib.cachedPrimitives.length > 0) {
        if (m.lib.cachedPrimitives.length <= 0) {
          var p = null;
        }
        p = m.lib.cachedPrimitives.array[0];
        0++;
        if (p != null) {
          if (p.refCount > 1) {
            usedPrim = true;
            break;
          }
        }
      }
      if (usedPrim) {
        m.lastTime = now;
      }
      // remove@535
      // dispose@4744
      m.lib.dispose();
    }
  }

  function refreshLodConfig() {
    // iterator@537
    var model = this.models.iterator();
    while (model.hasNext()) {
      model = model.next();
      while (model.lib.cachedPrimitives.length > 0) {
        if (model.lib.cachedPrimitives.length <= 0) {
          var p = null;
        }
        p = model.lib.cachedPrimitives.array[0];
        0++;
        if (p == null) {
          continue;
        }
        p.lodConfig = null;
      }
    }
  }

  function loadPrefab(p: hrt.prefab.Resource, parent: hrt.prefab.Prefab, _: h3d.scene.Object): h3d.scene.Object {
    if (p == null) {
      p = res.reloadedVersion();
    }
    var prevChild = 0;
    var local3d = null;
    local3d = if (parent != null) {
      prevChild = parent.children.length;
      parent;
    } else {
      new h3d.scene.Object@653(null);
    };
    if (p != null) {
    }
    var ctx2 = p.<field23>(new hrt.prefab.ContextShared@775(res.entry.<field10>(), null, local3d, null));
    if (local3d != null) {
      if (local3d.children.length == prevChild + 1) {
        if (local3d.children.length <= prevChild) {
        }
        return local3d.children.array[prevChild];
      }
      return null;
    }
    if (local3d.children.length == 1) {
      var obj = if (local3d.children.length <= 0) {
        null;
      } else {
        local3d.children.array[0];
      };
      if ([missing expr]) {
        return obj;
      }
    }
    return local3d;
  }
}

class h3d.prim.$ModelCache extends hl.Class {

  dynamic function __constructor__() {
    this.models = new haxe.ds.StringMap@137();
    this.textures = new haxe.ds.StringMap@137();
    this.anims = new haxe.ds.StringMap@137();
  }
}

static function <none>(_: other) {
  // remove@535
  // remove@535
}

static function <none>(texturePath: other, _: <none>): h3d.mat.Texture {
  // loadTexture@13676
  return texturePath.1.loadTexture(texturePath.0, reg1, null);
}

