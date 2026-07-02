// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxsl.SharedShader>

class hxsl.$ShaderInstance extends hl.Class {
  var UID: Int;

  dynamic function __constructor__(_: other) {
    hxsl.$ShaderInstance.UID++;
    hxsl.$ShaderInstance.UID = hxsl.$ShaderInstance.UID;
    this.id = hxsl.$ShaderInstance.UID;
    this.shader = shader;
    this.params = new haxe.ds.IntMap@344();
  }
}

class hxsl.$ShaderConst extends hl.Class {

  dynamic function __constructor__(pos: hxsl.TVar, bits: Int, _: Int) {
    this.v = v;
    this.pos = pos;
    this.bits = bits;
  }
}

class hxsl.$ShaderGlobal extends hl.Class {

  dynamic function __constructor__(gid: hxsl.TVar, _: Int) {
    this.v = v;
    this.globalId = gid;
  }
}

class hxsl.$SharedShader extends hl.Class {
  var UNROLL_LOOPS: Bool;
  var SHADER_RESOLVE: haxe.ds.StringMap;

  dynamic function loadShader(name: <none>): other {
    // getText@3419
    var text = fs.getText();
    var parser = new hscript.Parser@5530();
    try {
      // parseModule@17996
      var m = parser.parseModule(text, fs.<field10>(), null);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hscript.$Error)) {
      var e = caught([missing expr]).__exceptionMessage();
      // errorToString@34212
      // println@454
      println(errorToString(e));
      return null;
    }
    throw [missing expr]
    // split@7
    // pop@63
    var clName = name.split(".").pop();
    var found = null;
    while (m.length > 0) {
      if (m.length <= 0) {
        var def = null;
      }
      def = m.array[0];
      0++;
      if (def.constructorIndex == 2) {
        var c = def.0;
        if (c.name == clName) {
          while (c.fields.length > 0) {
            if (c.fields.length <= 0) {
              var f = null;
            }
            f = c.fields.array[0];
            0++;
            if (f.name == "SRC") {
              if (f.kind.constructorIndex == 1) {
                var v = f.kind.0;
                found = v.expr;
              }
              break;
            }
          }
        }
      }
    }
    if (found == null) {
      return null;
    }
    // convert@35983
    var expr = new hscript.Macro@30113({file: fs.<field10>(), max: 0, min: 0}).convert(found);
    // parseExpr@37004
    expr = new hxsl.MacroParser@31554().parseExpr(expr);
    return expr;
  }

  dynamic function compactMem(): Dynamic {
    // mem_compact@16396
    mem = mem_compact(mem, null, 0, null);
    return mem;
  }

  dynamic function mergeVars(vl2: hl.types.ArrayObj): Bool {
    if (vl.length != vl2.length) {
      return false;
    }
    while (vl.length > 0) {
      if (vl.length <= 0) {
        var v = null;
      }
      v = vl.array[0];
      var i = 0;
      i++;
      if (vl2.length <= i) {
        var v2 = null;
      }
      v2 = vl2.array[i];
      if (v.name != v2.name) {
        return false;
      }
      v2.id = v.id;
      if (v.type.constructorIndex == 13) {
        if (v2.type.constructorIndex == 13) {
          vl2 = v2.type.0;
          vl = v.type.0;
          if (vl.length != vl2.length) {
            return false;
          }
          // mergeVars@3437
          if (!mergeVars(vl, vl2)) {
            return false;
          }
        }
      }
    }
    return true;
  }

  dynamic function __constructor__(module: <none>, _: <none>) {
    this.lastBits = -1;
    this.instanceCache = new haxe.ds.IntMap@344();
    this.consts = null;
    // alloc_array@333
    // <none>@334
    this.globals = <none>(alloc_array([missing expr], 0));
    if (src == "") {
      return;
    }
    this.module = module;
    // unserialize@29151
    this.data = new hxsl.Serializer@21849().unserialize(src);
    while (this.data.vars.length > 0) {
      if (this.data.vars.length <= 0) {
        var v = null;
      }
      v = this.data.vars.array[0];
      0++;
      // initVarId@3408
      this.initVarId(v);
    }
    // compactMem@3439
    this.data = compactMem(this.data);
    // initialize@3402
    this.initialize();
    // initLiveReload@3410
    this.initLiveReload();
  }
}

static function <none>(name: <none>): other {
  // get@532
  var sh = hxsl.$SharedShader.SHADER_RESOLVE.get(name);
  if (sh == null) {
    // __add__@21
    // thrown@23
    throw thrown("Could not resolve shader " + name)
  }
  if (sh.file == null) {
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown("Shader " + name + " can't be live reload because of missing live path")
  }
  // loadShader@3438
  return loadShader(sh.file, sh.data.name);
}

