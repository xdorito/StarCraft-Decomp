// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$ShaderInstanceDesc extends hl.Class {

  dynamic function __constructor__(bits: hxsl.SharedShader, _: Int) {
    this.shader = shader;
    this.bits = bits;
  }
}

class hxsl.$AllocGlobal extends hl.Class {

  dynamic function __constructor__(path: Int, type: <none>, _: other) {
    this.pos = pos;
    this.path = path;
    // allocID@3732
    this.gid = allocID(path);
    this.type = type;
  }
}

class hxsl.$AllocParam extends hl.Class {

  dynamic function __constructor__(pos: <none>, instance: Int, index: Int, type: Int, _: other) {
    this.name = name;
    this.pos = pos;
    this.instance = instance;
    this.index = index;
    this.type = type;
  }
}

class hxsl.$RuntimeShaderData extends hl.Class {

  dynamic function __constructor__() {}
}

class hxsl.$RuntimeShader extends hl.Class {
  var UID: Int;
  var uidMutex: other;

  dynamic function __constructor__() {
    // mutex_acquire@19305
    mutex_acquire(hxsl.$RuntimeShader.uidMutex);
    reg5++;
    hxsl.$RuntimeShader.UID = reg5;
    this.id = hxsl.$RuntimeShader.UID;
    // mutex_release@19306
    mutex_release(hxsl.$RuntimeShader.uidMutex);
  }
}

class hxsl.RuntimeShader {
  var id: Int;
  var vertex: hxsl.RuntimeShaderData;
  var fragment: hxsl.RuntimeShaderData;
  var globals: haxe.ds.IntMap;
  var signature: <none>;
  var mode: other;
  var spec: other;
  static var UID: Int;
  static var uidMutex: other;

  static function __constructor__(_: hxsl.RuntimeShader) {
    // mutex_acquire@19305
    mutex_acquire(hxsl.$RuntimeShader.uidMutex);
    reg5++;
    hxsl.$RuntimeShader.UID = reg5;
    this.id = hxsl.$RuntimeShader.UID;
    // mutex_release@19306
    mutex_release(hxsl.$RuntimeShader.uidMutex);
  }

  function get_compute(): hxsl.RuntimeShaderData {
    return this.vertex;
  }

  function set_compute(_: hxsl.RuntimeShaderData): hxsl.RuntimeShaderData {
    this.vertex = v;
    return v;
  }

  function hasBindless(): Bool {
    if (!this.vertex.hasBindless) {
      if (this.fragment != null) {
      }
    }
    if (!this.fragment.hasBindless) {
    }
    return true;
  }

  function hasGlobal(_: Int): Bool {
    // exists@2581
    return this.globals.exists(gid);
  }

  function getShaders(): hl.types.ArrayObj {
    if (this.mode == [unknown enum variant]) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.vertex;
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.vertex;
    alloc_array([missing expr], 2)[1] = this.fragment;
    // <none>@334
    return <none>(alloc_array([missing expr], 2));
  }

  function getInputFormat(_: other): hxd.BufferFormat {
    instance = if (instance == null) {
      false;
    } else {
      instance;
    };
    // alloc_array@333
    // <none>@334
    var format = <none>(alloc_array([missing expr], 0));
    while (this.vertex.data.vars.length > 0) {
      if (this.vertex.data.vars.length <= 0) {
        var v = null;
      }
      v = this.vertex.data.vars.array[0];
      0++;
      if (v.kind.constructorIndex == 1) {
        var isInst = false;
        if (v.qualifiers != null) {
          while (v.qualifiers.length > 0) {
            if (v.qualifiers.length <= 0) {
              var q = null;
            }
            q = v.qualifiers.array[0];
            0++;
            if (q.constructorIndex == 9) {
              isInst = true;
              break;
            }
          }
        }
        if (isInst == instance) {
          // push@64
        }
      }
    }
    // make@2726
    return make(format);
  }
}

class hxsl.AllocParam {
  var name: <none>;
  var pos: Int;
  var instance: Int;
  var index: Int;
  var type: other;
  var perObjectGlobal: hxsl.AllocGlobal;
  var next: hxsl.AllocParam;

  static function __constructor__(name: hxsl.AllocParam, pos: <none>, instance: Int, index: Int, type: Int, _: other) {
    this.name = name;
    this.pos = pos;
    this.instance = instance;
    this.index = index;
    this.type = type;
  }

  function clone(_: other): hxsl.AllocParam {
    resetGID = if (resetGID == null) {
      false;
    } else {
      resetGID;
    };
    var p = new hxsl.AllocParam@586(this.name, this.pos, this.instance, this.index, this.type);
    if (this.perObjectGlobal != null) {
    }
    if (this.next != null) {
    }
    return p;
  }
}

class hxsl.AllocGlobal {
  var pos: Int;
  var gid: Int;
  var path: <none>;
  var type: other;
  var next: hxsl.AllocGlobal;

  static function __constructor__(pos: hxsl.AllocGlobal, path: Int, type: <none>, _: other) {
    this.pos = pos;
    this.path = path;
    // allocID@3732
    this.gid = allocID(path);
    this.type = type;
  }

  function clone(_: other): hxsl.AllocGlobal {
    resetGID = if (resetGID == null) {
      false;
    } else {
      resetGID;
    };
    var g = new hxsl.AllocGlobal@587(this.pos, this.path, this.type);
    if (this.next != null) {
      // clone@3565
      g.next = this.next.clone(resetGID);
    }
    if (reg10) {
      g.gid = 0;
    }
    return g;
  }
}

