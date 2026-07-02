// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$SearchMap extends hl.Class {

  dynamic function __constructor__() {
    this.firstId = -1;
  }
}

class hxsl.$Cache extends hl.Class {
  var INST: hxsl.Cache;

  dynamic function clear() {
    hxsl.$Cache.INST = null;
  }

  dynamic function __constructor__() {
    this.linkCache = new hxsl.SearchMap@583();
    this.linkShaders = new haxe.ds.StringMap@137();
    this.batchShaders = new haxe.ds.ObjectMap@347();
    this.batchShadersParams = new haxe.ds.StringMap@137();
    this.byID = new haxe.ds.StringMap@137();
    this.linkMutex = _hx_new();
  }

  dynamic function set() {
    hxsl.$Cache.INST = c;
  }

  dynamic function get(): hxsl.Cache {
    var c = hxsl.$Cache.INST;
    if (c == null) {
      c = new hxsl.Cache@582();
      hxsl.$Cache.INST = c;
    }
    return c;
  }
}

// <failed to decompile class hxsl.Cache>

class hxsl.SearchMap {
  var linked: hxsl.RuntimeShader;
  var nexts: haxe.ds.IntMap;
  var firstId: Int;
  var firstNext: hxsl.SearchMap;

  static function __constructor__(_: hxsl.SearchMap) {
    this.firstId = -1;
  }

  function set(s: Int, _: hxsl.SearchMap) {
    if (this.nexts != null) {
      // set@2579
      this.nexts.set(id, s);
      return;
    }
    if (0 > this.firstId) {
      this.firstId = id;
      this.firstNext = s;
    } else {
      if (id == this.firstId) {
        this.firstNext = s;
      } else {
        this.nexts = new haxe.ds.IntMap@344();
        // set@2579
        this.nexts.set(this.firstId, this.firstNext);
        // set@2579
        this.nexts.set(id, s);
      }
    }
  }

  function get(_: Int): hxsl.SearchMap {
    if (0 > this.firstId) {
      return null;
    }
    if (id == this.firstId) {
      return this.firstNext;
    }
    if (this.nexts == null) {
      return null;
    }
    // get@2580
    return this.nexts.get(id);
  }
}

class hxsl.$BatchInstanceParams extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.forcedPerInstance = forcedPerInstance;
  }
}

class hxsl.BatchInstanceParams {
  var forcedPerInstance: hl.types.ArrayObj;
  var cachedSignature: <none>;

  static function __constructor__(forcedPerInstance: hxsl.BatchInstanceParams, _: hl.types.ArrayObj) {
    this.forcedPerInstance = forcedPerInstance;
  }

  function getSignature(): <none> {
    if (this.cachedSignature == null) {
      while (this.forcedPerInstance.length > 0) {
        if (this.forcedPerInstance.length <= 0) {
          var fp = null;
        }
        fp = this.forcedPerInstance.array[0];
        0++;
        // closure : dyn_compare@16406
        // sort@68
        fp.params.sort([Unresolved closure function]);
      }
      // alloc_array@333
      // <none>@334
      while (this.forcedPerInstance.length > 0) {
        if (this.forcedPerInstance.length <= 0) {
          var s = null;
        }
        s = this.forcedPerInstance.array[0];
        0++;
        // __add__@21
        // join@61
        // __add__@21
        // push@64
      }
      // join@61
      // encode@403
      // substr@8
      this.cachedSignature = encode(<none>(alloc_array([missing expr], 0)).join(";")).substr(0, 8);
    }
    return this.cachedSignature;
  }
}

class hxsl._Cache.$ParamVar extends hl.Class {

  dynamic function __constructor__(index: Int, _: Int) {
    this.instance = instance;
    this.index = index;
  }
}

static function <none>(g: other, size: other, args: Int, makeOutExpr: hl.types.ArrayObj, _: Function): hxsl.TExpr {
  // alloc_array@333
  // <none>@334
  var out = <none>(alloc_array([missing expr], 0));
  var rem = args;
  while (makeOutExpr.length > 0) {
    var i = 0;
    i++;
    if (makeOutExpr.length <= makeOutExpr.length - 1 - i) {
    }
    var e = reg4(makeOutExpr.array[makeOutExpr.length - 1 - i], rem - makeOutExpr.length - 1 - i);
    // size@24919
    rem = rem - size(e.t);
    // unshift@71
    out.unshift(e);
  }
  return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(size), [unknown enum variant], g), out), TVec(rem, [unknown enum variant]), g);
}

static function <none>(name: other, t: <none>, parent: other, _: hxsl.TVar): hxsl.TVar {
  var path = if (reg3 == null) {
    t;
  } else {
    // getName@24921
    // __add__@21
    // __add__@21
    getName(reg3) + "." + path;
  };
  // get@532
  var v = name.1.get(path);
  if (v != null) {
    return v;
  }
  v = new hxsl.TVar@438(allocVarId(), path, parent, [unknown enum variant], reg3, null);
  if (reg3 == null) {
  } else {
    if (reg3.type.constructorIndex == 13) {
      var vl = reg3.type.0;
    } else {
      throw name.1.get(path)
    }
  }
  return v;
}

static function <none>(v: other, rem: other, _: Int): hxsl.TExpr {
  switch (rem.constructorIndex) {
    case 0:
      v = rem.0;
      return new hxsl.TExpr@506(TConst(CFloat(v)), [unknown enum variant], v.0);
      var vname = rem.0;
      var size = rem.1;
      // get@532
      v = v.1.get(vname);
      if (v != null) {
        return new hxsl.TExpr@506(TVar(v), v.type, v.0);
      }
      // split@7
      var path = vname.split(".");
      var parent = null;
      while (path.length > 1) {
        // shift@66
        // alloc_array@333
        // <none>@334
        parent = v.4(path.shift(), TStruct(<none>(alloc_array([missing expr], 0))), parent);
      }
      if (size != null) {
        rem = size;
      }
      // shift@66
      if (rem == 1) {
      }
      v = v.4(path.shift(), TVec(rem, [unknown enum variant]), parent);
      return new hxsl.TExpr@506(TVar(v), v.type, v.0);
      v = rem.0;
      if (v.5.length <= 0) {
      }
      alloc_array([missing expr], 0)[0] = v.5.array[0](v, 3);
      return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], v.0), v.5), v.2, v.0);
      v = rem.0;
      if (v.5.length <= 0) {
      }
      alloc_array([missing expr], 0)[0] = v.5.array[0](v, 1);
      return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], v.0), v.5), v.2, v.0);
      var args = rem.0;
      if (v.5.length <= 0) {
      }
      return v.3([unknown enum variant], 2, args, v.5.array[0]);
      args = rem.0;
      if (v.5.length <= 0) {
      }
      return v.3([unknown enum variant], 3, args, v.5.array[0]);
      args = rem.0;
      if (v.5.length <= 0) {
      }
      return v.3([unknown enum variant], 4, args, v.5.array[0]);
      v = rem.0;
      var comps = rem.1;
      if (v.5.length <= 0) {
      }
      return new hxsl.TExpr@506(TSwiz(v.5.array[0](v, 4), comps), TVec(comps.length, [unknown enum variant]), v.0);
  }
  return null;
}

static function <none>(v: other, _: other): hxsl.TExpr {
  if (v.2.length <= 0) {
  }
  reg13++;
  v.2.bytes[0 << 2] = reg13;
  if (v.4.length <= 0) {
  }
  return new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(new hxsl.TVar@438(allocVarId(), "OUTPUT", v.3, [unknown enum variant], null, null)), v.3, v.1), v.4.array[0](reg1, 4)), [unknown enum variant], v.1);
}

static function <none>(kind: other, vars: other, _: hl.types.ArrayObj) {
  var fv = new hxsl.TVar@438(allocVarId(), "", TFun([missing expr]), [unknown enum variant], null, null);
  while (reg2.length > 0) {
    if (reg2.length <= 0) {
      var v = null;
    }
    v = reg2.array[0];
    0++;
  }
  // alloc_array@333
  // <none>@334
  var f = {args: <none>(alloc_array([missing expr], 0)), expr: new hxsl.TExpr@506(TBlock(null), [unknown enum variant], kind.1), kind: vars, ref: fv, ret: [unknown enum variant]};
}

static function <none>(s1: other, s2: other): Int {
  return s2.p - s1.p;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(v: hl.types.ArrayObj, _: hxsl.TVar) {
  if (reg1.qualifiers != null) {
    // indexOf@75
    if (0 <= reg1.qualifiers.indexOf([unknown enum variant], null)) {
      if (reg1.qualifiers.length == 1) {
        reg1.qualifiers = null;
      } else {
        // copy@78
        reg1.qualifiers = reg1.qualifiers.copy();
        // remove@74
      }
      if (reg1.kind != [unknown enum variant]) {
        reg1.kind = [unknown enum variant];
      }
    }
  }
  if (reg1.type.constructorIndex == 13) {
    var vl = reg1.type.0;
    while (vl.length > 0) {
      if (vl.length <= 0) {
        v = null;
      }
      v = vl.array[0];
      0++;
      if (v.length <= 0) {
      }
      v.array[0](v);
    }
  }
}

static function <none>(t1: other, t2: other): Int {
  switch (t1.t.constructorIndex) {
    default:
      return t1.t.constructorIndex - t2.t.constructorIndex;
      if (t2.t.constructorIndex == 10) {
        t2 = t2.t.0;
        var a2 = t2.t.1;
        var a1 = t1.t.1;
        t1 = t1.t.0;
        if (a1 != a2) {
          if (a1) {
            return 1;
          }
          return -1;
        }
        return t1.constructorIndex - t2.constructorIndex;
      }
      return t1.t.constructorIndex - t2.t.constructorIndex;
      if (t2.t.constructorIndex == 11) {
        t2 = t2.t.0;
        a2 = t2.t.1;
        var c2 = t2.t.2;
        var c1 = t1.t.2;
        a1 = t1.t.1;
        t1 = t1.t.0;
        if (a1 != a2) {
          if (a1) {
            return 1;
          }
          return -1;
        }
        if (c1 != c2) {
          return c1 - c2;
        }
        return t1.constructorIndex - t2.constructorIndex;
      }
      return t1.t.constructorIndex - t2.t.constructorIndex;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(b1: hxsl.AllocParam, b2: hxsl.AllocParam): Int {
  if (b1.type.constructorIndex == 16) {
    if (b2.type.constructorIndex == 16) {
      var k2 = b2.type.2;
      var k1 = b1.type.2;
      return k1.constructorIndex - k2.constructorIndex;
    }
    return b1.type.constructorIndex - b2.type.constructorIndex;
  }
  return b1.type.constructorIndex - b2.type.constructorIndex;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(name: <none>, t: other, kind: other): hxsl.TVar {
  return new hxsl.TVar@438(allocVarId(), name, t, kind, null, null);
}

static function <none>(v: hl.types.ArrayObj, name: hxsl.TVar, kind: <none>, _: other): hxsl.TVar {
  if (name.kind == reg3) {
    if (name.name == kind) {
      return name;
    }
  }
  if (name.type.constructorIndex == 13) {
    var vl = name.type.0;
    while (vl.length > 0) {
      if (vl.length <= 0) {
        v = null;
      }
      v = vl.array[0];
      0++;
      if (v.length <= 0) {
      }
      v = v.array[0](v, kind, reg3);
      if (v != null) {
        return v;
      }
    }
  }
  return null;
}

static function <none>(p: other, _: hxsl.AllocParam): hxsl.TVar {
  var s = p.0;
  if (reg1.perObjectGlobal != null) {
    // split@7
    var path = reg1.perObjectGlobal.path.split(".");
    while (s != null) {
      while (s.s.shader.data.vars.length > 0) {
        if (s.s.shader.data.vars.length <= 0) {
          var v = null;
        }
        v = s.s.shader.data.vars.array[0];
        0++;
        if (path.length <= 0) {
        }
        if (v.name != path.array[0]) {
          continue;
        }
        if (p.1.length <= 0) {
        }
        v = p.1.array[0](v, reg1.name, [unknown enum variant]);
        if (v != null) {
          return v;
        }
      }
      s = s.next;
    }
  } else {
    var i = reg1.instance - 1;
    while (i > 0) {
      i--;
      s = s.next;
    }
    var name = reg1.name;
    while (true) {
      while (s.s.shader.data.vars.length > 0) {
        if (s.s.shader.data.vars.length <= 0) {
          v = null;
        }
        v = s.s.shader.data.vars.array[0];
        0++;
        if (p.1.length <= 0) {
        }
        v = p.1.array[0](v, name, [unknown enum variant]);
        if (v != null) {
          return v;
        }
      }
      // charCodeAt@3
      var cc = name.charCodeAt(name.length - 1);
      if (cc != null) {
        if (48 <= cc) {
          if (cc != null) {
            if (cc <= 57) {
              // substr@8
              name = name.substr(0, -1);
            }
          }
        }
      }
      break;
    }
  }
  // __add__@21
  // thrown@23
  throw thrown("Var not found " + reg1.name)
}

static function <none>(p: other, _: hxsl.AllocParam) {
  var pid = if (reg1.perObjectGlobal != null) {
    -reg1.perObjectGlobal.gid;
  } else {
    reg1.instance * 1024 + reg1.index;
  };
  // indexOf@314
  if (0 <= p.2.indexOf(pid, null)) {
    return;
  }
  // push@302
  switch (reg1.type.constructorIndex) {
    default:
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Unsupported batch var type " + string(reg1.type))
      if (reg1.type.1.constructorIndex == 1) {
        var n = reg1.type.0;
        var size = n;
      } else {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported batch var type " + string(reg1.type))
      }
    case 7:
      size = 16;
    case 10:
      size = 2;
    case 16:
      size = 1;
    case 18:
      size = 2;
    case 1:
      size = 1;
  }
  if (4 <= size) {
    var index = p.1.length << 2;
    var i = 0;
    while (size >> 2 > i) {
      i++;
      // push@302
    }
  } else {
    if (index == 1) {
      var best = -1;
      while (p.1.length > 0) {
        i = 0;
        i++;
        if (p.1.length <= i) {
        }
        if (p.1.bytes[i << 2] != 15) {
          if (0 <= best) {
            if (p.1.length <= best) {
            }
            if (p.1.length <= i) {
            }
          }
          if (p.1.bytes[i << 2] > p.1.bytes[best << 2]) {
            best = i;
          }
        }
      }
      if (0 > best) {
        best = p.1.length;
        // push@302
      }
      index = best << 2;
      while (4 > 0) {
        var k = 0;
        k++;
        var bit = 3 - k;
        if (p.1.length <= best) {
        }
        if (p.1.bytes[best << 2] && 1 << bit == 0) {
          if (p.1.length <= best) {
            // __expand@332
            p.1.__expand(best);
          }
          p.1.bytes[best << 2] = p.1.bytes[best << 2] || 1 << bit;
          index = index + bit;
          break;
        }
      }
    } else {
      k = if (index == 2) {
        3;
      } else {
        7;
      };
      best = -1;
      while (p.1.length > 0) {
        i = 0;
        i++;
        if (p.1.length <= i) {
        }
        if (p.1.bytes[i << 2] && k == 0) {
          if (p.1.length <= i) {
            // __expand@332
            p.1.__expand(i);
          }
          p.1.bytes[i << 2] = p.1.bytes[i << 2] || k;
          best = i;
          break;
        }
      }
      if (0 > best) {
        best = p.1.length;
        // push@302
      }
      index = best << 2;
    }
  }
  var p2 = new hxsl.AllocParam@586(reg1.name, index, reg1.instance, reg1.index, reg1.type);
  if (p.0.length <= 0) {
  }
  if (p.0.length <= 0) {
  }
  p.0.array[0] = p2;
}

static function <none>(ebuffer: other, index: hxsl.TExpr, _: Int): hxsl.TExpr {
  return new hxsl.TExpr@506(TArray(index, new hxsl.TExpr@506(TBinop([unknown enum variant], ebuffer.1, new hxsl.TExpr@506(TConst(CInt(reg2)), [unknown enum variant], ebuffer.0)), [unknown enum variant], ebuffer.0)), ebuffer.2, ebuffer.0);
}

static function <none>(v: other, _: hxsl.AllocParam): hxsl.TVar {
  var vreal = v.1(reg1.name, reg1.type, [unknown enum variant]);
  if (reg1.perObjectGlobal != null) {
    // split@7
    var path = reg1.perObjectGlobal.path.split(".");
    // pop@63
    var cur = vreal;
    while (path.length > 0) {
      // join@61
      var key = path.join(".");
      // pop@63
      var name = path.pop();
      // get@2568
      var vp = v.2.get(path);
      if (vp == null) {
        // alloc_array@333
        // <none>@334
        vp = v.1(name, TStruct(<none>(alloc_array([missing expr], 0))), [unknown enum variant]);
        // set@2567
        v.2.set(path, vp);
      }
      if (vp.type.constructorIndex == 13) {
        var vl = vp.type.0;
        // push@64
      }
      cur.parent = vp;
      cur = vp;
    }
  }
  // push@64
  return cur;
}

static function <none>(vreal: other, ebuffer: hxsl.TVar, v: hxsl.TExpr, _: hxsl.AllocParam): hxsl.TExpr {
  var index = reg3.pos >> 2;
  switch (reg3.type.constructorIndex) {
    default:
      // thrown@23
      throw thrown("assert")
      if (vreal.1.length <= reg3.pos && 3) {
      }
      var extract = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), reg3.type, vreal.0);
    case 5:
      switch (reg3.type.0) {
        default:
          // thrown@23
          throw thrown("assert")
          if (reg3.type.1.constructorIndex == 1) {
            switch (reg3.pos && 3) {
              default:
                // alloc_array@333
                alloc_array([missing expr], 2)[0] = [unknown enum variant];
                alloc_array([missing expr], 2)[1] = [unknown enum variant];
                // <none>@334
                var swiz = <none>(alloc_array([missing expr], 2));
              case 0:
                // alloc_array@333
                alloc_array([missing expr], 2)[0] = [unknown enum variant];
                alloc_array([missing expr], 2)[1] = [unknown enum variant];
                // <none>@334
                swiz = <none>(alloc_array([missing expr], 2));
              case 1:
                // alloc_array@333
                alloc_array([missing expr], 2)[0] = [unknown enum variant];
                alloc_array([missing expr], 2)[1] = [unknown enum variant];
                // <none>@334
                swiz = <none>(alloc_array([missing expr], 2));
            }
            extract = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), reg3.type, vreal.0);
          } else {
            // thrown@23
            throw thrown("assert")
          }
        case 3:
          if (reg3.type.1.constructorIndex == 1) {
            if (reg3.pos && 3 == 0) {
              alloc_array([missing expr], 2)[0] = [unknown enum variant];
              alloc_array([missing expr], 2)[1] = [unknown enum variant];
              alloc_array([missing expr], 2)[2] = [unknown enum variant];
            } else {
              alloc_array([missing expr], 2)[0] = [unknown enum variant];
              alloc_array([missing expr], 2)[1] = [unknown enum variant];
              alloc_array([missing expr], 2)[2] = [unknown enum variant];
            }
            extract = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), reg3.type, vreal.0);
          } else {
            // thrown@23
            throw thrown("assert")
          }
        case 4:
          if (reg3.type.1.constructorIndex == 1) {
            extract = vreal.2(v, index);
          } else {
            // thrown@23
            throw thrown("assert")
          }
      }
    case 7:
      alloc_array([missing expr], 2)[0] = vreal.2(v, index);
      alloc_array([missing expr], 2)[1] = vreal.2(v, index + 1);
      alloc_array([missing expr], 2)[2] = vreal.2(v, index + 2);
      alloc_array([missing expr], 2)[3] = vreal.2(v, index + 3);
      extract = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], vreal.0), null.array[reg3.pos && 3]), reg3.type, vreal.0);
    case 10:
      var vh = new hxsl.AllocParam@586(reg3.name, reg3.pos, reg3.instance, reg3.index, [unknown enum variant]);
      var vhreal = vreal.3(vh);
      switch (vh.pos && 3) {
        default:
          alloc_array([missing expr], 2)[0] = [unknown enum variant];
          alloc_array([missing expr], 2)[1] = [unknown enum variant];
        case 0:
          alloc_array([missing expr], 2)[0] = [unknown enum variant];
          alloc_array([missing expr], 2)[1] = [unknown enum variant];
        case 1:
          alloc_array([missing expr], 2)[0] = [unknown enum variant];
          alloc_array([missing expr], 2)[1] = [unknown enum variant];
      }
      alloc_array([missing expr], 2)[0] = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), vh.type, vreal.0);
      extract = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(swiz), new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), vh.type, vreal.0).p), swiz), [unknown enum variant], new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), vh.type, vreal.0).p);
      var einitHandle = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(vhreal), vh.type, vreal.0), extract), [unknown enum variant], vreal.0);
      alloc_array([missing expr], 2)[0] = new hxsl.TExpr@506(TVar(vhreal), vh.type, vreal.0);
      alloc_array([missing expr], 2)[1] = new hxsl.TExpr@506(TVar(ebuffer), reg3.type, vreal.0);
      var eresolveTex = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(swiz), vreal.0), swiz), [unknown enum variant], vreal.0);
      alloc_array([missing expr], 2)[0] = einitHandle;
      alloc_array([missing expr], 2)[1] = eresolveTex;
      return new hxsl.TExpr@506(TBlock(swiz), [unknown enum variant], vreal.0);
      vh = new hxsl.AllocParam@586(reg3.name, reg3.pos, reg3.instance, reg3.index, [unknown enum variant]);
      vhreal = vreal.3(vh);
      if (vreal.1.length <= reg3.pos && 3) {
      }
      alloc_array([missing expr], 2)[0] = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), vh.type, vreal.0);
      extract = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(null.array[reg3.pos && 3]), new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), vh.type, vreal.0).p), null.array[reg3.pos && 3]), [unknown enum variant], new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), vh.type, vreal.0).p);
      einitHandle = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(vhreal), vh.type, vreal.0), extract), [unknown enum variant], vreal.0);
      alloc_array([missing expr], 2)[0] = new hxsl.TExpr@506(TVar(vhreal), vh.type, vreal.0);
      alloc_array([missing expr], 2)[1] = new hxsl.TExpr@506(TVar(ebuffer), reg3.type, vreal.0);
      eresolveTex = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(null.array[reg3.pos && 3]), vreal.0), null.array[reg3.pos && 3]), [unknown enum variant], vreal.0);
      alloc_array([missing expr], 2)[0] = einitHandle;
      alloc_array([missing expr], 2)[1] = eresolveTex;
      return new hxsl.TExpr@506(TBlock(null.array[reg3.pos && 3]), [unknown enum variant], vreal.0);
      switch (reg3.pos && 3) {
        default:
          alloc_array([missing expr], 2)[0] = [unknown enum variant];
          alloc_array([missing expr], 2)[1] = [unknown enum variant];
        case 0:
          alloc_array([missing expr], 2)[0] = [unknown enum variant];
          alloc_array([missing expr], 2)[1] = [unknown enum variant];
        case 1:
          alloc_array([missing expr], 2)[0] = [unknown enum variant];
          alloc_array([missing expr], 2)[1] = [unknown enum variant];
      }
      alloc_array([missing expr], 2)[0] = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), reg3.type, vreal.0);
      extract = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(swiz), new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), reg3.type, vreal.0).p), swiz), [unknown enum variant], new hxsl.TExpr@506(TSwiz(vreal.2(v, index), swiz), reg3.type, vreal.0).p);
    case 1:
      if (vreal.1.length <= reg3.pos && 3) {
      }
      alloc_array([missing expr], 2)[0] = new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), reg3.type, vreal.0);
      extract = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(null.array[reg3.pos && 3]), new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), reg3.type, vreal.0).p), null.array[reg3.pos && 3]), [unknown enum variant], new hxsl.TExpr@506(TSwiz(vreal.2(v, index), null.array[reg3.pos && 3]), reg3.type, vreal.0).p);
  }
  return new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(ebuffer), reg3.type, vreal.0), extract), [unknown enum variant], vreal.0);
}

