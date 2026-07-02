// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$HlslOut extends hl.Class {
  var KWD_LIST: hl.types.ArrayObj;
  var KWDS: haxe.ds.StringMap;
  var GLOBALS: haxe.ds.EnumValueMap;

  dynamic function varName(varNames: haxe.ds.IntMap, allNames: haxe.ds.StringMap): <none> {
    // get@2580
    var n = varNames.get(v.id);
    if (n != null) {
      return n;
    }
    n = v.name;
    while (hxsl.$HlslOut.KWDS.exists(n)) {
      // exists@534
      // __add__@21
      n = "_" + n;
    }
    // exists@534
    if (allNames.exists(n)) {
      var k = 2;
      // __add__@21
      n = n + "_";
      while (allNames.exists(n + k)) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // exists@534
        reg12++;
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      n = n + reg12;
    }
    // set@2579
    varNames.set(v.id, n);
    // set@533
    allNames.set(n, v.id);
    return n;
  }

  dynamic function __constructor__() {
    this.assignedTexture = null;
    this.isAssigningTexture = false;
    this.exprIds = 0;
    this.CONST = "const ";
    this.STATIC = "static ";
    this.SV_TARGET = "SV_TARGET";
    this.SV_POSITION = "SV_POSITION";
    this.varNames = new haxe.ds.IntMap@344();
    this.allNames = new haxe.ds.StringMap@137();
  }

  dynamic function semanticName(): <none> {
    if (name.length != 0) {
      // charCodeAt@3
    }
    if (name.charCodeAt(name.length - 1) != null) {
      if (48 <= name.charCodeAt(name.length - 1)) {
        // charCodeAt@3
        if (name.charCodeAt(name.length - 1) != null) {
          if (name.charCodeAt(name.length - 1) <= 57) {
            // __add__@21
            name = name + "_";
          }
        }
      }
    }
    return name;
  }
}

class hxsl.$Samplers extends hl.Class {

  dynamic function __constructor__() {
    this.count = 0;
    this.named = new haxe.ds.StringMap@137();
  }
}

class hxsl._HlslOut.$GlobalsCollect extends hl.Class {

  dynamic function __constructor__() {
    this.gtypes = new haxe.ds.IntMap@344();
    // alloc_bytes@14396
    alloc_bytes(12)[0 << 2] = 1;
    0++;
    alloc_bytes(12)[0 << 2] = 1;
    0++;
    alloc_bytes(12)[0 << 2] = 1;
    0++;
    // allocI32@53
    this.computeLayout = allocI32(alloc_bytes(12), 3);
    // alloc_array@333
    // <none>@334
    this.globals = <none>(alloc_array([missing expr], 0));
  }
}

class hxsl.HlslOut {
  var SV_POSITION: <none>;
  var SV_TARGET: <none>;
  var STATIC: <none>;
  var CONST: <none>;
  var buf: StringBuf;
  var exprIds: Int;
  var exprValues: hl.types.ArrayObj;
  var locals: haxe.ds.IntMap;
  var decls: hl.types.ArrayObj;
  var kind: other;
  var allNames: haxe.ds.StringMap;
  var bindlessSamplersCount: Int;
  var bindlessSamplers: haxe.ds.IntMap;
  var samplers: haxe.ds.IntMap;
  var computeLayout: hl.types.ArrayBytes_Int;
  var varNames: haxe.ds.IntMap;
  var isAssigningTexture: Bool;
  var assignedTexture: hxsl.TVar;
  var varAccess: haxe.ds.IntMap;
  static var KWD_LIST: hl.types.ArrayObj;
  static var KWDS: haxe.ds.StringMap;
  static var GLOBALS: haxe.ds.EnumValueMap;

  static function varName(v: hxsl.TVar, varNames: haxe.ds.IntMap, allNames: haxe.ds.StringMap): <none> {
    // get@2580
    var n = varNames.get(v.id);
    if (n != null) {
      return n;
    }
    n = v.name;
    while (hxsl.$HlslOut.KWDS.exists(n)) {
      // exists@534
      // __add__@21
      n = "_" + n;
    }
    // exists@534
    if (allNames.exists(n)) {
      var k = 2;
      // __add__@21
      n = n + "_";
      while (allNames.exists(n + k)) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // exists@534
        reg12++;
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      n = n + reg12;
    }
    // set@2579
    varNames.set(v.id, n);
    // set@533
    allNames.set(n, v.id);
    return n;
  }

  static function __constructor__(_: hxsl.HlslOut) {
    this.assignedTexture = null;
    this.isAssigningTexture = false;
    this.exprIds = 0;
    this.CONST = "const ";
    this.STATIC = "static ";
    this.SV_TARGET = "SV_TARGET";
    this.SV_POSITION = "SV_POSITION";
    this.varNames = new haxe.ds.IntMap@344();
    this.allNames = new haxe.ds.StringMap@137();
  }

  static function semanticName(name: <none>): <none> {
    if (name.length != 0) {
      // charCodeAt@3
    }
    if (name.charCodeAt(name.length - 1) != null) {
      if (48 <= name.charCodeAt(name.length - 1)) {
        // charCodeAt@3
        if (name.charCodeAt(name.length - 1) != null) {
          if (name.charCodeAt(name.length - 1) <= 57) {
            // __add__@21
            name = name + "_";
          }
        }
      }
    }
    return name;
  }

  function get_isCompute(): Bool {
    if (this.kind == [unknown enum variant]) {
    }
    return false;
  }

  function get_isVertex(): Bool {
    if (this.kind == [unknown enum variant]) {
    }
    return false;
  }

  function getSVName(_: other): <none> {
    switch (g.constructorIndex) {
      default:
        return null;
        return "SV_VertexID";
        return "SV_InstanceID";
        return "SV_IsFrontFace";
        return "SV_Barycentrics";
        return "SV_DispatchThreadID";
        return "SV_GroupThreadID";
        return "SV_GroupID";
        return "SV_GroupIndex";
    }
  }

  function add(_: Dynamic) {
    // add@377
    this.buf.add(v);
  }

  function ident(_: hxsl.TVar) {
    // varName@29902
    // add@377
    this.buf.add(varName(v, this.varNames, this.allNames));
  }

  function decl(_: <none>) {
    while (this.decls.length > 0) {
      if (this.decls.length <= 0) {
        var d = null;
      }
      d = this.decls.array[0];
      0++;
      if (d == s) {
        return;
      }
    }
    // charCodeAt@3
    if (s.charCodeAt(0) != null) {
    }
    if (s.charCodeAt(0) == 35) {
      // unshift@71
      this.decls.unshift(s);
    } else {
      // push@64
    }
  }

  function addType(_: other) {
    switch (t.constructorIndex) {
      case 0:
        // add@377
        this.buf.add("void");
      case 1:
        // add@377
        this.buf.add("int");
      case 2:
        // add@377
        this.buf.add("bool");
      case 3:
        // add@377
        this.buf.add("float");
      case 4:
        // add@377
        this.buf.add("string");
      case 5:
        var size = t.0;
        var k = t.1;
        switch (k.constructorIndex) {
          case 0:
            // add@377
            this.buf.add("int");
          case 1:
            // add@377
            this.buf.add("float");
          case 2:
            // add@377
            this.buf.add("bool");
        }
        // add@377
        this.buf.add(size);
      case 6:
        // add@377
        this.buf.add("float3x3");
      case 7:
        // add@377
        this.buf.add("float4x4");
      case 8:
        // add@377
        this.buf.add("float4x3");
      case 9:
        var n = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        // add@377
        this.buf.add("uint" + n);
      case 10:
        // getTexType@29889
        // add@377
        this.buf.add(this.getTexType(t));
      case 11:
        // getTexType@29889
        // add@377
        this.buf.add(this.getTexType(t));
      case 12:
        // add@377
        this.buf.add("float2x2");
      case 13:
        var vl = t.0;
        // add@377
        this.buf.add("struct { ");
        while (vl.length > 0) {
          if (vl.length <= 0) {
            var v = null;
          }
          v = vl.array[0];
          0++;
          // addVar@29884
          this.addVar(v);
          // add@377
          this.buf.add(";");
        }
        // add@377
        this.buf.add(" }");
      case 14:
        // add@377
        this.buf.add("function");
      case 15:
        t = t.0;
        size = t.1;
        // addType@29882
        this.addType(t);
        // addArraySize@29883
        this.addArraySize(size);
      case 16:
        t = t.0;
        size = t.1;
        // addType@29882
        this.addType(t);
        // addArraySize@29883
        this.addArraySize(size);
      case 17:
        n = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        // add@377
        this.buf.add("channel" + n);
      case 18:
        // add@377
        this.buf.add("uint2");
      case 19:
        // add@377
        this.buf.add("uint");
    }
  }

  function addArraySize(_: other) {
    // add@377
    this.buf.add("[");
    switch (size.constructorIndex) {
      case 0:
        var n = size.0;
        if (n != 0) {
          // add@377
          this.buf.add(n);
        }
      case 1:
        var v = size.0;
        // varName@29902
        // add@377
        this.buf.add(varName(v, this.varNames, this.allNames));
    }
    // add@377
    this.buf.add("]");
  }

  function addVar(_: hxsl.TVar) {
    switch (v.type.constructorIndex) {
      default:
        if (v.type == [unknown enum variant]) {
          if (v.kind == [unknown enum variant]) {
            // isConst@26433
          }
        }
        if (!isConst(v)) {
          // add@377
          this.buf.add("float");
        } else {
          // addType@29882
          this.addType(v.type);
        }
        // add@377
        this.buf.add(" ");
        // varName@29902
        // add@377
        this.buf.add(varName(v, this.varNames, this.allNames));
      case 15:
        var t = v.type.0;
        var size = v.type.1;
      case 16:
        t = v.type.0;
        size = v.type.1;
        switch (v.type.2.constructorIndex) {
          default:
            if (v.type == [unknown enum variant]) {
              if (v.kind == [unknown enum variant]) {
              }
            }
            if (!isConst(v)) {
            }
          case 0:
          case 1:
          case 2:
        }
    }
  }

  function addValue(tabs: hxsl.TExpr, _: <none>) {
    switch (e.e.constructorIndex) {
      default:
        // addExpr@29892
        this.addExpr(e, tabs);
      case 4:
        var el = e.e.0;
        reg10++;
        this.exprIds = reg10;
        // itos@24
        // __alloc__@16
        // __add__@21
        var name = "_val" + this.exprIds;
        var tmp = this.buf;
        this.buf = new StringBuf@3665();
        // addType@29882
        this.addType(e.t);
        // add@377
        this.buf.add(" ");
        // add@377
        this.buf.add(name);
        // add@377
        this.buf.add("(void)");
        // copy@78
        var el2 = el.copy();
        var last = if (el2.length <= el2.length - 1) {
          null;
        } else {
          el2.array[el2.length - 1];
        };
        if (el2.length <= el2.length - 1) {
          // __expand@84
          el2.__expand(el2.length - 1);
        }
        el2.array[el2.length - 1] = new hxsl.TExpr@506(TReturn(last), e.t, last.p);
        var e2 = new hxsl.TExpr@506(TBlock(el2), [unknown enum variant], e.p);
        // addExpr@29892
        this.addExpr(e2, "");
        // toString@380
        // push@64
        this.buf = tmp;
        // add@377
        this.buf.add(name);
        // add@377
        this.buf.add("()");
        if (this.isAssigningTexture) {
          if (last.e.constructorIndex == 1) {
            var v = last.e.0;
          } else {
            // thrown@23
            throw thrown("assert")
          }
          this.assignedTexture = v;
        }
      case 10:
        var econd = e.e.0;
        var eif = e.e.1;
        var eelse = e.e.2;
        // add@377
        this.buf.add("( ");
        // addValue@29885
        this.addValue(econd, tabs);
        // add@377
        this.buf.add(" ) ? ");
        // addValue@29885
        this.addValue(eif, tabs);
        // add@377
        this.buf.add(" : ");
        // addValue@29885
        this.addValue(eelse, tabs);
      case 20:
        var m = e.e.0;
        var args = e.e.1;
        e = e.e.2;
        // closure : addValue@29885
        // handleMeta@29886
        handleMeta(this, m, args, this.addValue, e, tabs);
    }
  }

  function handleMeta(args: <none>, callb: hl.types.ArrayObj, e: Function, tabs: hxsl.TExpr, _: <none>) {
    callb(e, tabs);
  }

  function addBlock(tabs: hxsl.TExpr, _: <none>) {
    if (e.e.constructorIndex == 4) {
      // addExpr@29892
      this.addExpr(e, tabs);
    } else {
      // add@377
      this.buf.add("{");
      // addExpr@29892
      this.addExpr(e, tabs);
      // isBlock@29894
      if (!this.isBlock(e)) {
        // add@377
        this.buf.add(";");
      }
      // add@377
      this.buf.add("}");
    }
  }

  function declMods() {
    // decl@29881
    this.decl("float mod(float x, float y) { return x - y * floor(x/y); }");
    // decl@29881
    this.decl("float2 mod(float2 x, float2 y) { return x - y * floor(x/y); }");
    // decl@29881
    this.decl("float3 mod(float3 x, float3 y) { return x - y * floor(x/y); }");
    // decl@29881
    this.decl("float4 mod(float4 x, float4 y) { return x - y * floor(x/y); }");
  }

  function getTexType(_: other): <none> {
    switch (t.constructorIndex) {
      default:
        // thrown@23
        throw thrown("assert")
        var dim = t.0;
        var arr = t.1;
        // enumConstructor@16378
        // substr@8
        // __add__@21
        if (arr) {
        }
        // __add__@21
        return "Texture" + enumConstructor(dim).substr(1, null) + "";
        dim = t.0;
        arr = t.1;
        var chans = t.2;
        // enumConstructor@16378
        // substr@8
        // __add__@21
        if (arr) {
        }
        // __add__@21
        // __add__@21
        if (chans == 1) {
        } else {
          // itos@24
          // __alloc__@16
          // __add__@21
        }
        // __add__@21
        // __add__@21
        return "RWTexture" + enumConstructor(dim).substr(1, null) + "" + "<" + "float" + chans + ">";
    }
  }

  function declGlobal(args: other, _: hl.types.ArrayObj) {
    switch (g.constructorIndex) {
      case 7:
        // decl@29881
        this.decl("float atan( float y, float x ) { return atan2(y,x); }");
      case 8:
        // decl@29881
        this.decl("#pragma warning(disable:3571)");
      case 20:
        // declMods@29888
        this.declMods();
      case 25:
        // decl@29881
        this.decl("float invLerp(float v, float a, float b) { return saturate((v - a) / (b - a)); }");
      case 37:
        if (args.length <= 0) {
        }
        var tt = args.array[0].t;
        // getTexType@29889
        var tstr = this.getTexType(tt);
        switch (tt.constructorIndex) {
          default:
            // thrown@23
            throw thrown("assert")
            var dim = tt.0;
            var arr = tt.1;
            if (args.length > 1) {
              // getDimSize@26430
              var size = getDimSize(dim, arr);
              switch (size) {
                case 1:
                  // __add__@21
                  // __add__@21
                  // decl@29881
                  this.decl("float textureSize(" + tstr + " tex, int lod) { float w; float levels; tex.GetDimensions((uint)lod,w,levels); return w; }");
                case 2:
                  // __add__@21
                  // __add__@21
                  // decl@29881
                  this.decl("float2 textureSize(" + tstr + " tex, int lod) { float w; float h; float levels; tex.GetDimensions((uint)lod,w,h,levels); return float2(w, h); }");
                case 3:
                  // __add__@21
                  // __add__@21
                  // decl@29881
                  this.decl("float3 textureSize(" + tstr + " tex, int lod) { float w; float h; float els; float levels; tex.GetDimensions((uint)lod,w,h,els,levels); return float3(w, h, els); }");
              }
            } else {
              // getDimSize@26430
              size = getDimSize(dim, reg16);
              switch (size) {
                case 1:
                  // __add__@21
                  // __add__@21
                  // decl@29881
                  this.decl("float textureSize(" + tstr + " tex) { float w; tex.GetDimensions(w); return w; }");
                case 2:
                  // __add__@21
                  // __add__@21
                  // decl@29881
                  this.decl("float2 textureSize(" + tstr + " tex) { float w; float h; tex.GetDimensions(w,h); return float2(w, h); }");
                case 3:
                  // __add__@21
                  // __add__@21
                  // decl@29881
                  this.decl("float3 textureSize(" + tstr + " tex) { float w; float h; float els; tex.GetDimensions(w,h,els); return float3(w, h, els); }");
              }
            }
          case 11:
            dim = tt.0;
            arr = tt.1;
            // getDimSize@26430
            size = getDimSize(dim, arr);
            switch (size) {
              case 1:
                // __add__@21
                // __add__@21
                // decl@29881
                this.decl("float textureSize(" + tstr + " tex) { float w; tex.GetDimensions(w); return w; }");
              case 2:
                // __add__@21
                // __add__@21
                // decl@29881
                this.decl("float2 textureSize(" + tstr + " tex) { float w; float h; tex.GetDimensions(w,h); return float2(w, h); }");
              case 3:
                // __add__@21
                // __add__@21
                // decl@29881
                this.decl("float3 textureSize(" + tstr + " tex) { float w; float h; float els; tex.GetDimensions(w,h,els); return float3(w, h, els); }");
            }
        }
      case 41:
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          if (args.array[0].t == [unknown enum variant]) {
            // decl@29881
            this.decl("float2 vec2( float v ) { return float2(v,v); }");
          }
        }
      case 42:
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          if (args.array[0].t == [unknown enum variant]) {
            // decl@29881
            this.decl("float3 vec3( float v ) { return float3(v,v,v); }");
          }
        }
      case 43:
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          if (args.array[0].t == [unknown enum variant]) {
            // decl@29881
            this.decl("float4 vec4( float v ) { return float4(v,v,v,v); }");
          }
        }
      case 44:
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          switch (args.array[0].t.constructorIndex) {
            case 1:
          }
        }
        if (false) {
          // decl@29881
          this.decl("int2 ivec2( int v ) { return int2(v,v); }");
        }
      case 45:
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          switch (args.array[0].t.constructorIndex) {
            case 1:
          }
        }
        if (false) {
          // decl@29881
          this.decl("int3 ivec3( int v ) { return int3(v,v,v); }");
        }
      case 46:
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          switch (args.array[0].t.constructorIndex) {
            case 1:
          }
        }
        if (false) {
          // decl@29881
          this.decl("int4 ivec4( int v ) { return int4(v,v,v,v); }");
        }
      case 50:
        // decl@29881
        this.decl("float2x2 mat2( float4x4 m ) { return (float2x2)m; }");
        // decl@29881
        this.decl("float2x2 mat2( float4x3 m ) { return (float2x2)m; }");
        // decl@29881
        this.decl("float2x2 mat2( float3x3 m ) { return (float2x2)m; }");
        // decl@29881
        this.decl("float2x2 mat2( float2 a, float2 b ) { float2x2 m; m._m00_m10 = a; m._m01_m11 = b; return m; }");
        // decl@29881
        this.decl("float2x2 mat2( float c00, float c01, float c10, float c11 ) { float2x2 m = { c00, c10, c01, c11 }; return m; }");
      case 51:
        // decl@29881
        this.decl("float3x3 mat3( float4x4 m ) { return (float3x3)m; }");
        // decl@29881
        this.decl("float3x3 mat3( float4x3 m ) { return (float3x3)m; }");
        // decl@29881
        this.decl("float3x3 mat3( float3 a, float3 b, float3 c ) { float3x3 m; m._m00_m10_m20 = a; m._m01_m11_m21 = b; m._m02_m12_m22 = c; return m; }");
        // decl@29881
        this.decl("float3x3 mat3( float c00, float c01, float c02, float c10, float c11, float c12, float c20, float c21, float c22 ) { float3x3 m = { c00, c10, c20, c01, c11, c21, c02, c12, c22 }; return m; }");
      case 52:
        // decl@29881
        this.decl("float4x4 mat4( float4 a, float4 b, float4 c, float4 d ) { float4x4 m; m._m00_m10_m20_m30 = a; m._m01_m11_m21_m31 = b; m._m02_m12_m22_m32 = c; m._m03_m13_m23_m33 = d; return m; }");
      case 53:
        // decl@29881
        this.decl("float4x3 mat3x4( float4 a, float4 b, float4 c ) { float4x3 m; m._m00_m10_m20_m30 = a; m._m01_m11_m21_m31 = b; m._m02_m12_m22_m32 = c; return m; }");
        // decl@29881
        this.decl("float4x3 mat3x4( float4x4 m ) { float4x3 m2; m2._m00_m10_m20_m30 = m._m00_m10_m20_m30; m2._m01_m11_m21_m31 = m._m01_m11_m21_m31; m2._m02_m12_m22_m32 = m._m02_m12_m22_m32; return m2; }");
      case 55:
        // decl@29881
        this.decl("float4 pack( float v ) { float4 color = frac(v * float4(1, 255, 255.*255., 255.*255.*255.)); return color - color.yzww * float4(1. / 255., 1. / 255., 1. / 255., 0.); }");
      case 56:
        // decl@29881
        this.decl("float unpack( float4 color ) { return dot(color,float4(1., 1. / 255., 1. / (255. * 255.), 1. / (255. * 255. * 255.))); }");
      case 57:
        // decl@29881
        this.decl("float4 packNormal( float3 n ) { return float4((n + 1.) * 0.5,1.); }");
      case 58:
        // decl@29881
        this.decl("float3 unpackNormal( float4 p ) { float2 normalXY = p.xy * 2. - 1.; return float3(normalXY, sqrt(1.0 - saturate(dot(normalXY,normalXY)))); }");
      case 59:
        // decl@29881
        this.decl("float2 screenToUv( float2 v ) { return v * float2(0.5, -0.5) + float2(0.5,0.5); }");
      case 60:
        // decl@29881
        this.decl("float2 uvToScreen( float2 v ) { return v * float2(2.,-2.) + float2(-1., 1.); }");
      case 61:
        // decl@29881
        this.decl("float dFdx( float v ) { return ddx(v); }");
        // decl@29881
        this.decl("float2 dFdx( float2 v ) { return ddx(v); }");
        // decl@29881
        this.decl("float3 dFdx( float3 v ) { return ddx(v); }");
      case 62:
        // decl@29881
        this.decl("float dFdy( float v ) { return ddy(v); }");
        // decl@29881
        this.decl("float2 dFdy( float2 v ) { return ddy(v); }");
        // decl@29881
        this.decl("float3 dFdy( float3 v ) { return ddy(v); }");
      case 78:
        // decl@29881
        this.decl("float _uintBitsToFloat( int v ) { return asfloat(asuint(v)); }");
        // decl@29881
        this.decl("float2 _uintBitsToFloat( int2 v ) { return asfloat(asuint(v)); }");
        // decl@29881
        this.decl("float3 _uintBitsToFloat( int3 v ) { return asfloat(asuint(v)); }");
        // decl@29881
        this.decl("float4 _uintBitsToFloat( int4 v ) { return asfloat(asuint(v)); }");
      case 86:
        // decl@29881
        this.decl("int atomicAdd( RWStructuredBuffer<int> buf, int index, int data ) { int val; InterlockedAdd(buf[index], data, val); return val; }");
      case 88:
        // decl@29881
        this.decl("float4 unpackSnorm4x8( int v ) {
				float4 unpack;
				unpack.x = clamp(((asuint(v) & asuint(0xff000000)) >> 24) / 127.0, -1.0, 1.0);
				unpack.y = clamp(((asuint(v) & asuint(0x00ff0000)) >> 16) / 127.0, -1.0, 1.0);
				unpack.z = clamp(((asuint(v) & asuint(0x0000ff00)) >> 8) / 127.0, -1.0, 1.0);
				unpack.w = clamp(((asuint(v) & asuint(0x000000ff)) >> 0) / 127.0, -1.0, 1.0);
				return unpack;
			 }");
      case 89:
        // decl@29881
        this.decl("float4 unpackUnorm4x8( int v ) {
				float4 unpack;
				unpack.x = ((asuint(v) & asuint(0xff000000)) >> 24) / 255.0;
				unpack.y = ((asuint(v) & asuint(0x00ff0000)) >> 16) / 255.0;
				unpack.z = ((asuint(v) & asuint(0x0000ff00)) >> 8) / 255.0;
				unpack.w = ((asuint(v) & asuint(0x000000ff)) >> 0) / 255.0;
				return unpack;
			 }");
      case 92:
        if (args.length <= 1) {
        }
        tt = args.array[1].t;
        // getTexType@29889
        tstr = this.getTexType(tt);
        // __add__@21
        // __add__@21
        // decl@29881
        this.decl("void resolveSampler( uint2 id, " + tstr + " tex, SamplerState sampler ) { tex = ResourceDescriptorHeap[id.x]; sampler = SamplerDescriptorHeap[id.y]; }");
      case 93:
        if (args.length <= 1) {
        }
        if (args.array[1].t.constructorIndex == 16) {
        }
        if (args.array[1].t.0.constructorIndex == 1) {
        }
        // __add__@21
        // __add__@21
        // decl@29881
        this.decl("void resolveBuffer( uint id, StructuredBuffer<" + "float" + "> buf) { buf = ResourceDescriptorHeap[id]; }");
    }
  }

  function transferSampler(to: Int, _: Int) {
    // get@2580
    var sampler = this.bindlessSamplers.get(from);
    if (sampler != null) {
      // set@2579
      this.bindlessSamplers.set(to, sampler);
    } else {
      // get@2580
      // set@2579
      this.samplers.set(to, this.samplers.get(from));
    }
  }

  function addExpr(tabs: hxsl.TExpr, _: <none>) {
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        switch (c.constructorIndex) {
          case 0:
            // add@377
            this.buf.add("null");
          case 1:
            var b = c.0;
            // add@377
            this.buf.add(b);
          case 2:
            var v = c.0;
            // add@377
            this.buf.add(v);
          case 3:
            var f = c.0;
            // ftos@618
            // __alloc__@16
            // __add__@21
            var str = "" + __alloc__(ftos(f, v), v);
            // add@377
            this.buf.add(str);
            // indexOf@5
            if (str.indexOf(".", null) == -1) {
              // indexOf@5
              if (str.indexOf("e", null) == -1) {
                // add@377
                this.buf.add(".");
              }
            }
          case 4:
            v = c.0;
            // __add__@21
            // __add__@21
            // add@377
            this.buf.add(""" + v + """);
        }
      case 1:
        v = e.e.0;
        // get@2580
        var acc = this.varAccess.get(v.id);
        if (acc != null) {
          // add@377
          this.buf.add(acc);
        }
        // varName@29902
        // add@377
        this.buf.add(varName(v, this.varNames, this.allNames));
        if (this.isAssigningTexture) {
          this.assignedTexture = v;
        }
      case 2:
        var g = e.e.0;
        // get@13570
        // add@377
        this.buf.add(hxsl.$HlslOut.GLOBALS.get(g));
      case 3:
        e = e.e.0;
        // add@377
        this.buf.add("(");
        // addValue@29885
        this.addValue(e, tabs);
        // add@377
        this.buf.add(")");
      case 4:
        var el = e.e.0;
        // add@377
        this.buf.add("{
");
        // __add__@21
        var t2 = tabs + "	";
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // add@377
          this.buf.add(t2);
          // addExpr@29892
          this.addExpr(e, t2);
          // newLine@29893
          this.newLine(e);
        }
        // add@377
        this.buf.add(tabs);
        // add@377
        this.buf.add("}");
      case 5:
        var op = e.e.0;
        var e1 = e.e.1;
        var e2 = e.e.2;
        if (op.constructorIndex == 4) {
          if (e1.e.constructorIndex == 1) {
            if (e2.e.constructorIndex == 17) {
              var evar = e1;
              el = e2.e.0;
              while (el.length > 0) {
                var i = 0;
                i++;
                // addExpr@29892
                this.addExpr(evar, tabs);
                // add@377
                this.buf.add("[");
                // add@377
                this.buf.add(i);
                // add@377
                this.buf.add("] = ");
                if (el.length <= i) {
                }
                // addExpr@29892
                this.addExpr(el.array[i], tabs);
                if (el.length - 1 > i) {
                  if (el.length <= i) {
                  }
                  // newLine@29893
                  this.newLine(el.array[i]);
                  // add@377
                  this.buf.add(tabs);
                }
              }
            } else {
              switch (op.constructorIndex) {
                default:
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" ");
                  // opStr@36850
                  // add@377
                  this.buf.add(opStr(op));
                  // add@377
                  this.buf.add(" ");
                  // addValue@29885
                  this.addValue(e2, tabs);
                case 1:
                  switch (evar.t.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" ");
                      // opStr@36850
                      // add@377
                      this.buf.add(opStr(op));
                      // add@377
                      this.buf.add(" ");
                      // addValue@29885
                      this.addValue(e2, tabs);
                    case 5:
                      switch (e2.t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(" ");
                          // opStr@36850
                          // add@377
                          this.buf.add(opStr(op));
                          // add@377
                          this.buf.add(" ");
                          // addValue@29885
                          this.addValue(e2, tabs);
                        case 6:
                          // add@377
                          this.buf.add("mul(");
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(",");
                          // addValue@29885
                          this.addValue(e2, tabs);
                          // add@377
                          this.buf.add(")");
                        case 8:
                          // add@377
                          this.buf.add("mul(float4(");
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(",1.),");
                          // addValue@29885
                          this.addValue(e2, tabs);
                          // add@377
                          this.buf.add(")");
                      }
                    case 6:
                      switch (e2.t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(" ");
                          // opStr@36850
                          // add@377
                          this.buf.add(opStr(op));
                          // add@377
                          this.buf.add(" ");
                          // addValue@29885
                          this.addValue(e2, tabs);
                        case 6:
                          // add@377
                          this.buf.add("mul(");
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(",");
                          // addValue@29885
                          this.addValue(e2, tabs);
                          // add@377
                          this.buf.add(")");
                      }
                  }
                case 4:
                  if (evar.t.constructorIndex == 10) {
                    if (evar.e.constructorIndex == 1) {
                      v = evar.e.0;
                      v = v;
                    } else {
                      // thrown@23
                      throw thrown("assert")
                    }
                    var prevAssigningTexture = this.isAssigningTexture;
                    this.isAssigningTexture = true;
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(" = ");
                    // addValue@29885
                    this.addValue(e2, tabs);
                    // transferSampler@29891
                    this.transferSampler(this.assignedTexture.id, v.id);
                    this.isAssigningTexture = prevAssigningTexture;
                    this.assignedTexture = null;
                  } else {
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(" ");
                    // opStr@36850
                    // add@377
                    this.buf.add(opStr(op));
                    // add@377
                    this.buf.add(" ");
                    // addValue@29885
                    this.addValue(e2, tabs);
                  }
                case 18:
                  // decl@29881
                  this.decl("int _ushr( int a, int b) { return (int)(((unsigned int)a) >> b); }");
                  // add@377
                  this.buf.add("_ushr(");
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(",");
                  // addValue@29885
                  this.addValue(e2, tabs);
                  // add@377
                  this.buf.add(")");
                case 19:
                  if (op.constructorIndex == 20) {
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(" = ");
                  }
                  // declMods@29888
                  this.declMods();
                  // add@377
                  this.buf.add("mod(");
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(",");
                  // addValue@29885
                  this.addValue(e2, tabs);
                  // add@377
                  this.buf.add(")");
                case 20:
                  op = op.0;
                  if (op.constructorIndex == 19) {
                    if (op.constructorIndex == 20) {
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" = ");
                    }
                    // declMods@29888
                    this.declMods();
                    // add@377
                    this.buf.add("mod(");
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(",");
                    // addValue@29885
                    this.addValue(e2, tabs);
                    // add@377
                    this.buf.add(")");
                  } else {
                    if (evar.t.constructorIndex == 5) {
                      switch (e2.t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(" ");
                          // opStr@36850
                          // add@377
                          this.buf.add(opStr(op));
                          // add@377
                          this.buf.add(" ");
                          // addValue@29885
                          this.addValue(e2, tabs);
                        case 6:
                          // addValue@29885
                          this.addValue(evar, tabs);
                          // add@377
                          this.buf.add(" = ");
                          // addValue@29885
                          this.addValue(new hxsl.TExpr@506(TBinop(op, evar, e2), e.t, e.p), tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" ");
                      // opStr@36850
                      // add@377
                      this.buf.add(opStr(op));
                      // add@377
                      this.buf.add(" ");
                      // addValue@29885
                      this.addValue(e2, tabs);
                    }
                  }
              }
            }
          } else {
            switch (op.constructorIndex) {
              default:
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(" ");
                // opStr@36850
                // add@377
                this.buf.add(opStr(op));
                // add@377
                this.buf.add(" ");
                // addValue@29885
                this.addValue(e2, tabs);
              case 1:
                switch (evar.t.constructorIndex) {
                  default:
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(" ");
                    // opStr@36850
                    // add@377
                    this.buf.add(opStr(op));
                    // add@377
                    this.buf.add(" ");
                    // addValue@29885
                    this.addValue(e2, tabs);
                  case 5:
                    switch (e2.t.constructorIndex) {
                      default:
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(" ");
                        // opStr@36850
                        // add@377
                        this.buf.add(opStr(op));
                        // add@377
                        this.buf.add(" ");
                        // addValue@29885
                        this.addValue(e2, tabs);
                      case 6:
                        // add@377
                        this.buf.add("mul(");
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(",");
                        // addValue@29885
                        this.addValue(e2, tabs);
                        // add@377
                        this.buf.add(")");
                      case 8:
                        // add@377
                        this.buf.add("mul(float4(");
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(",1.),");
                        // addValue@29885
                        this.addValue(e2, tabs);
                        // add@377
                        this.buf.add(")");
                    }
                  case 6:
                    switch (e2.t.constructorIndex) {
                      default:
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(" ");
                        // opStr@36850
                        // add@377
                        this.buf.add(opStr(op));
                        // add@377
                        this.buf.add(" ");
                        // addValue@29885
                        this.addValue(e2, tabs);
                      case 6:
                        // add@377
                        this.buf.add("mul(");
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(",");
                        // addValue@29885
                        this.addValue(e2, tabs);
                        // add@377
                        this.buf.add(")");
                    }
                }
              case 4:
                if (evar.t.constructorIndex == 10) {
                  if (evar.e.constructorIndex == 1) {
                    v = evar.e.0;
                    v = v;
                  } else {
                    // thrown@23
                    throw thrown("assert")
                  }
                  prevAssigningTexture = this.isAssigningTexture;
                  this.isAssigningTexture = true;
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" = ");
                  // addValue@29885
                  this.addValue(e2, tabs);
                  // transferSampler@29891
                  this.transferSampler(this.assignedTexture.id, v.id);
                  this.isAssigningTexture = prevAssigningTexture;
                  this.assignedTexture = null;
                } else {
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" ");
                  // opStr@36850
                  // add@377
                  this.buf.add(opStr(op));
                  // add@377
                  this.buf.add(" ");
                  // addValue@29885
                  this.addValue(e2, tabs);
                }
              case 18:
                // decl@29881
                this.decl("int _ushr( int a, int b) { return (int)(((unsigned int)a) >> b); }");
                // add@377
                this.buf.add("_ushr(");
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(",");
                // addValue@29885
                this.addValue(e2, tabs);
                // add@377
                this.buf.add(")");
              case 19:
                if (op.constructorIndex == 20) {
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" = ");
                }
                // declMods@29888
                this.declMods();
                // add@377
                this.buf.add("mod(");
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(",");
                // addValue@29885
                this.addValue(e2, tabs);
                // add@377
                this.buf.add(")");
              case 20:
                op = op.0;
                if (op.constructorIndex == 19) {
                  if (op.constructorIndex == 20) {
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(" = ");
                  }
                  // declMods@29888
                  this.declMods();
                  // add@377
                  this.buf.add("mod(");
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(",");
                  // addValue@29885
                  this.addValue(e2, tabs);
                  // add@377
                  this.buf.add(")");
                } else {
                  if (evar.t.constructorIndex == 5) {
                    switch (e2.t.constructorIndex) {
                      default:
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(" ");
                        // opStr@36850
                        // add@377
                        this.buf.add(opStr(op));
                        // add@377
                        this.buf.add(" ");
                        // addValue@29885
                        this.addValue(e2, tabs);
                      case 6:
                        // addValue@29885
                        this.addValue(evar, tabs);
                        // add@377
                        this.buf.add(" = ");
                        // addValue@29885
                        this.addValue(new hxsl.TExpr@506(TBinop(op, evar, e2), e.t, e.p), tabs);
                    }
                  } else {
                    // addValue@29885
                    this.addValue(evar, tabs);
                    // add@377
                    this.buf.add(" ");
                    // opStr@36850
                    // add@377
                    this.buf.add(opStr(op));
                    // add@377
                    this.buf.add(" ");
                    // addValue@29885
                    this.addValue(e2, tabs);
                  }
                }
            }
          }
        } else {
          switch (op.constructorIndex) {
            default:
              // addValue@29885
              this.addValue(evar, tabs);
              // add@377
              this.buf.add(" ");
              // opStr@36850
              // add@377
              this.buf.add(opStr(op));
              // add@377
              this.buf.add(" ");
              // addValue@29885
              this.addValue(e2, tabs);
            case 1:
              switch (evar.t.constructorIndex) {
                default:
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" ");
                  // opStr@36850
                  // add@377
                  this.buf.add(opStr(op));
                  // add@377
                  this.buf.add(" ");
                  // addValue@29885
                  this.addValue(e2, tabs);
                case 5:
                  switch (e2.t.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" ");
                      // opStr@36850
                      // add@377
                      this.buf.add(opStr(op));
                      // add@377
                      this.buf.add(" ");
                      // addValue@29885
                      this.addValue(e2, tabs);
                    case 6:
                      // add@377
                      this.buf.add("mul(");
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(",");
                      // addValue@29885
                      this.addValue(e2, tabs);
                      // add@377
                      this.buf.add(")");
                    case 8:
                      // add@377
                      this.buf.add("mul(float4(");
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(",1.),");
                      // addValue@29885
                      this.addValue(e2, tabs);
                      // add@377
                      this.buf.add(")");
                  }
                case 6:
                  switch (e2.t.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" ");
                      // opStr@36850
                      // add@377
                      this.buf.add(opStr(op));
                      // add@377
                      this.buf.add(" ");
                      // addValue@29885
                      this.addValue(e2, tabs);
                    case 6:
                      // add@377
                      this.buf.add("mul(");
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(",");
                      // addValue@29885
                      this.addValue(e2, tabs);
                      // add@377
                      this.buf.add(")");
                  }
              }
            case 4:
              if (evar.t.constructorIndex == 10) {
                if (evar.e.constructorIndex == 1) {
                  v = evar.e.0;
                  v = v;
                } else {
                  // thrown@23
                  throw thrown("assert")
                }
                prevAssigningTexture = this.isAssigningTexture;
                this.isAssigningTexture = true;
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(" = ");
                // addValue@29885
                this.addValue(e2, tabs);
                // transferSampler@29891
                this.transferSampler(this.assignedTexture.id, v.id);
                this.isAssigningTexture = prevAssigningTexture;
                this.assignedTexture = null;
              } else {
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(" ");
                // opStr@36850
                // add@377
                this.buf.add(opStr(op));
                // add@377
                this.buf.add(" ");
                // addValue@29885
                this.addValue(e2, tabs);
              }
            case 18:
              // decl@29881
              this.decl("int _ushr( int a, int b) { return (int)(((unsigned int)a) >> b); }");
              // add@377
              this.buf.add("_ushr(");
              // addValue@29885
              this.addValue(evar, tabs);
              // add@377
              this.buf.add(",");
              // addValue@29885
              this.addValue(e2, tabs);
              // add@377
              this.buf.add(")");
            case 19:
              if (op.constructorIndex == 20) {
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(" = ");
              }
              // declMods@29888
              this.declMods();
              // add@377
              this.buf.add("mod(");
              // addValue@29885
              this.addValue(evar, tabs);
              // add@377
              this.buf.add(",");
              // addValue@29885
              this.addValue(e2, tabs);
              // add@377
              this.buf.add(")");
            case 20:
              op = op.0;
              if (op.constructorIndex == 19) {
                if (op.constructorIndex == 20) {
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" = ");
                }
                // declMods@29888
                this.declMods();
                // add@377
                this.buf.add("mod(");
                // addValue@29885
                this.addValue(evar, tabs);
                // add@377
                this.buf.add(",");
                // addValue@29885
                this.addValue(e2, tabs);
                // add@377
                this.buf.add(")");
              } else {
                if (evar.t.constructorIndex == 5) {
                  switch (e2.t.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" ");
                      // opStr@36850
                      // add@377
                      this.buf.add(opStr(op));
                      // add@377
                      this.buf.add(" ");
                      // addValue@29885
                      this.addValue(e2, tabs);
                    case 6:
                      // addValue@29885
                      this.addValue(evar, tabs);
                      // add@377
                      this.buf.add(" = ");
                      // addValue@29885
                      this.addValue(new hxsl.TExpr@506(TBinop(op, evar, e2), e.t, e.p), tabs);
                  }
                } else {
                  // addValue@29885
                  this.addValue(evar, tabs);
                  // add@377
                  this.buf.add(" ");
                  // opStr@36850
                  // add@377
                  this.buf.add(opStr(op));
                  // add@377
                  this.buf.add(" ");
                  // addValue@29885
                  this.addValue(e2, tabs);
                }
              }
          }
        }
      case 6:
        op = e.e.0;
        e1 = e.e.1;
        switch (op.constructorIndex) {
          default:
            // thrown@23
            throw thrown("assert")
          case 1:
          case 2:
          case 3:
          case 4:
        }
        // add@377
        this.buf.add("~");
        // addValue@29885
        this.addValue(e1, tabs);
      case 7:
        v = e.e.0;
        var init = e.e.1;
        if (init == null) {
          // set@2579
          this.locals.set(v.id, v);
          if (init != null) {
            prevAssigningTexture = this.isAssigningTexture;
            if (v.type.constructorIndex == 10) {
            }
            this.isAssigningTexture = false;
            // varName@29902
            // add@377
            this.buf.add(varName(v, this.varNames, this.allNames));
            // add@377
            this.buf.add(" = ");
            // addValue@29885
            this.addValue(init, tabs);
            if (this.isAssigningTexture) {
              // transferSampler@29891
              this.transferSampler(this.assignedTexture.id, v.id);
              this.assignedTexture = null;
            }
            this.isAssigningTexture = prevAssigningTexture;
          } else {
            // add@377
            this.buf.add("/*var*/");
          }
        } else {
          if (init.e.constructorIndex == 17) {
            el = init.e.0;
            v = v;
            // set@2579
            this.locals.set(v.id, v);
            while (el.length > 0) {
              i = 0;
              i++;
              // varName@29902
              // add@377
              this.buf.add(varName(v, this.varNames, this.allNames));
              // add@377
              this.buf.add("[");
              // add@377
              this.buf.add(i);
              // add@377
              this.buf.add("] = ");
              if (el.length <= i) {
              }
              // addExpr@29892
              this.addExpr(el.array[i], tabs);
              if (el.length - 1 > i) {
                if (el.length <= i) {
                }
                // newLine@29893
                this.newLine(el.array[i]);
                // add@377
                this.buf.add(tabs);
              }
            }
          } else {
            // set@2579
            this.locals.set(v.id, v);
            if (init != null) {
              prevAssigningTexture = this.isAssigningTexture;
              if (v.type.constructorIndex == 10) {
              }
              this.isAssigningTexture = false;
              // varName@29902
              // add@377
              this.buf.add(varName(v, this.varNames, this.allNames));
              // add@377
              this.buf.add(" = ");
              // addValue@29885
              this.addValue(init, tabs);
              if (this.isAssigningTexture) {
                // transferSampler@29891
                this.transferSampler(this.assignedTexture.id, v.id);
                this.assignedTexture = null;
              }
              this.isAssigningTexture = prevAssigningTexture;
            } else {
              // add@377
              this.buf.add("/*var*/");
            }
          }
        }
      case 8:
        e = e.e.0;
        var args = e.e.1;
        if (e.e.constructorIndex == 2) {
          g = e.e.0;
          switch (g.constructorIndex) {
            default:
              args = args;
              // declGlobal@29890
              this.declGlobal(g, args);
              switch (g.constructorIndex) {
                default:
                  // addValue@29885
                  this.addValue(e, tabs);
                case 41:
                  if (args.length == 1) {
                    if (args.length <= 0) {
                    }
                    if (args.array[0].t.constructorIndex == 3) {
                      // enumConstructor@16378
                      // toLowerCase@1
                      // add@377
                      this.buf.add(enumConstructor(g).toLowerCase());
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  } else {
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                case 42:
                  if (args.length == 1) {
                    if (args.length <= 0) {
                    }
                    if (args.array[0].t.constructorIndex == 3) {
                      // enumConstructor@16378
                      // toLowerCase@1
                      // add@377
                      this.buf.add(enumConstructor(g).toLowerCase());
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  } else {
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                case 43:
                  if (args.length == 1) {
                    if (args.length <= 0) {
                    }
                    if (args.array[0].t.constructorIndex == 3) {
                      // enumConstructor@16378
                      // toLowerCase@1
                      // add@377
                      this.buf.add(enumConstructor(g).toLowerCase());
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  } else {
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                case 44:
                  if (args.length == 1) {
                    if (args.length <= 0) {
                    }
                    switch (args.array[0].t.constructorIndex) {
                      default:
                        // addValue@29885
                        this.addValue(e, tabs);
                      case 1:
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                    }
                  } else {
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                case 45:
                  if (args.length == 1) {
                    if (args.length <= 0) {
                    }
                    switch (args.array[0].t.constructorIndex) {
                      default:
                        // addValue@29885
                        this.addValue(e, tabs);
                      case 1:
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                    }
                  } else {
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                case 46:
                  if (args.length == 1) {
                    if (args.length <= 0) {
                    }
                    switch (args.array[0].t.constructorIndex) {
                      default:
                        // addValue@29885
                        this.addValue(e, tabs);
                      case 1:
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                    }
                  } else {
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
              }
              // add@377
              this.buf.add("(");
              var first = true;
              while (args.length > 0) {
                if (args.length <= 0) {
                  e = null;
                }
                e = args.array[0];
                0++;
                if (first) {
                  first = false;
                }
                // add@377
                this.buf.add(", ");
                // addValue@29885
                this.addValue(e, tabs);
              }
              // add@377
              this.buf.add(")");
            case 34:
              g = g;
              args = args;
              if (args.length <= 0) {
              }
              // addValue@29885
              this.addValue(args.array[0], tabs);
              switch (g.constructorIndex) {
                default:
                  // thrown@23
                  throw thrown("assert")
                  if (this.kind == [unknown enum variant]) {
                  }
                  // add@377
                  this.buf.add(".Sample(");
                case 35:
                  // add@377
                  this.buf.add(".SampleLevel(");
              }
              var offset = 0;
              var dynOffset = null;
              if (args.length <= 0) {
              }
              if (args.array[0].e.constructorIndex == 16) {
                e = args.array[0].e.0;
                var idx = args.array[0].e.1;
                if (idx.e.constructorIndex == 0) {
                  if (idx.e.0.constructorIndex == 2) {
                    i = idx.e.0.0;
                    offset = i;
                  } else {
                    dynOffset = idx;
                  }
                } else {
                  dynOffset = dynOffset;
                }
              } else {
                var expr = if (args.length <= 0) {
                  null;
                } else {
                  args.array[0];
                };
              }
              if (expr.e.constructorIndex == 1) {
                v = expr.e.0;
                if (v.kind == [unknown enum variant]) {
                  // get@2580
                  var sampler = this.bindlessSamplers.get(v.id);
                  if (sampler != null) {
                    if (sampler == null) {
                    } else {
                      // string@388
                    }
                    // __add__@21
                    // __add__@21
                    // add@377
                    this.buf.add("__BindlessSamplers[" + string(sampler) + "]");
                  } else {
                    // get@2580
                    var samplers = this.samplers.get(v.id);
                    if (samplers == null) {
                      // thrown@23
                      throw thrown("assert")
                    }
                    if (dynOffset != null) {
                      if (samplers.length <= 0) {
                      }
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // __add__@21
                      // add@377
                      this.buf.add("__Samplers[" + samplers.bytes[0 << 2] + "+");
                      // addValue@29885
                      this.addValue(dynOffset, tabs);
                      // add@377
                      this.buf.add("]");
                    } else {
                      if (samplers.length <= offset) {
                      }
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // __add__@21
                      // add@377
                      this.buf.add("__Samplers[" + samplers.bytes[offset << 2] + "]");
                    }
                  }
                } else {
                  // get@2580
                  samplers = this.samplers.get(v.id);
                  if (samplers == null) {
                    // thrown@23
                    throw thrown("assert")
                  }
                  if (dynOffset != null) {
                    if (samplers.length <= 0) {
                    }
                    // itos@24
                    // __alloc__@16
                    // __add__@21
                    // __add__@21
                    // add@377
                    this.buf.add("__Samplers[" + samplers.bytes[0 << 2] + "+");
                    // addValue@29885
                    this.addValue(dynOffset, tabs);
                    // add@377
                    this.buf.add("]");
                  } else {
                    if (samplers.length <= offset) {
                    }
                    // itos@24
                    // __alloc__@16
                    // __add__@21
                    // __add__@21
                    // add@377
                    this.buf.add("__Samplers[" + samplers.bytes[offset << 2] + "]");
                  }
                }
              } else {
                // thrown@23
                throw thrown("assert")
              }
              while (args.length > 1) {
                i = 1;
                i++;
                // add@377
                this.buf.add(",");
                if (args.length <= i) {
                }
                // addValue@29885
                this.addValue(args.array[i], tabs);
              }
              if (g == [unknown enum variant]) {
                if (this.kind == [unknown enum variant]) {
                  // add@377
                  this.buf.add(",0");
                }
              }
              // add@377
              this.buf.add(")");
            case 36:
              if (args.length <= 0) {
              }
              // addValue@29885
              this.addValue(args.array[0], tabs);
              // add@377
              this.buf.add(".Load(");
              if (args.length <= 0) {
              }
              if (args.array[0].t.constructorIndex == 10) {
                var dim = args.array[0].t.0;
                var arr = args.array[0].t.1;
                // getDimSize@26430
                var size = getDimSize(dim, arr) + 1;
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // add@377
                this.buf.add("int" + size + "(");
              } else {
                // thrown@23
                throw thrown("assert")
              }
              if (args.length <= 1) {
              }
              // addValue@29885
              this.addValue(args.array[1], tabs);
              // add@377
              this.buf.add(", 0))");
            case 74:
              if (args.length == 2) {
                if (args.length <= 0) {
                }
                if (args.array[0].e.constructorIndex == 1) {
                  v = args.array[0].e.0;
                  var index = if (args.length <= 1) {
                    null;
                  } else {
                    args.array[1];
                  };
                  // add@377
                  this.buf.add("GetAttributeAtVertex(");
                  // get@2580
                  acc = this.varAccess.get(v.id);
                  if (acc != null) {
                    // add@377
                    this.buf.add(acc);
                  }
                  // varName@29902
                  // add@377
                  this.buf.add(varName(v, this.varNames, this.allNames));
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(index, tabs);
                  // add@377
                  this.buf.add(")");
                } else {
                  args = args;
                  // declGlobal@29890
                  this.declGlobal(g, args);
                  switch (g.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(e, tabs);
                    case 41:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 42:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 43:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 44:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 45:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 46:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                  }
                  // add@377
                  this.buf.add("(");
                  first = true;
                  while (args.length > 0) {
                    if (args.length <= 0) {
                      e = null;
                    }
                    e = args.array[0];
                    0++;
                    if (first) {
                      first = false;
                    }
                    // add@377
                    this.buf.add(", ");
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                  // add@377
                  this.buf.add(")");
                }
              } else {
                args = args;
                // declGlobal@29890
                this.declGlobal(g, args);
                switch (g.constructorIndex) {
                  default:
                    // addValue@29885
                    this.addValue(e, tabs);
                  case 41:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 42:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 43:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 44:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 45:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 46:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                }
                // add@377
                this.buf.add("(");
                first = true;
                while (args.length > 0) {
                  if (args.length <= 0) {
                    e = null;
                  }
                  e = args.array[0];
                  0++;
                  if (first) {
                    first = false;
                  }
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(e, tabs);
                }
                // add@377
                this.buf.add(")");
              }
            case 80:
            case 81:
              if (args.length == 3) {
                var tex = if (args.length <= 0) {
                  null;
                } else {
                  args.array[0];
                };
                var uv = if (args.length <= 1) {
                  null;
                } else {
                  args.array[1];
                };
                var color = if (args.length <= 2) {
                  null;
                } else {
                  args.array[2];
                };
                // addValue@29885
                this.addValue(tex, tabs);
                // add@377
                this.buf.add("[");
                // addValue@29885
                this.addValue(uv, tabs);
                // add@377
                this.buf.add("] = ");
                // addValue@29885
                this.addValue(color, tabs);
              } else {
                args = args;
                // declGlobal@29890
                this.declGlobal(g, args);
                switch (g.constructorIndex) {
                  default:
                    // addValue@29885
                    this.addValue(e, tabs);
                  case 41:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 42:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 43:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 44:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 45:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 46:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                }
                // add@377
                this.buf.add("(");
                first = true;
                while (args.length > 0) {
                  if (args.length <= 0) {
                    e = null;
                  }
                  e = args.array[0];
                  0++;
                  if (first) {
                    first = false;
                  }
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(e, tabs);
                }
                // add@377
                this.buf.add(")");
              }
            case 91:
              if (args.length <= 0) {
              }
              // addValue@29885
              this.addValue(args.array[0], tabs);
              // add@377
              this.buf.add(".Load(");
              if (args.length <= 0) {
              }
              if (args.array[0].t.constructorIndex == 10) {
                dim = args.array[0].t.0;
                arr = args.array[0].t.1;
                // getDimSize@26430
                size = getDimSize(dim, arr) + 1;
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // add@377
                this.buf.add("int" + size + "(");
              } else {
                // thrown@23
                throw thrown("assert")
              }
              if (args.length <= 1) {
              }
              // addValue@29885
              this.addValue(args.array[1], tabs);
              // add@377
              this.buf.add(", ");
              if (args.length <= 2) {
              }
              // addValue@29885
              this.addValue(args.array[2], tabs);
              // add@377
              this.buf.add("))");
            case 92:
              if (args.length == 2) {
                tex = if (args.length <= 1) {
                  null;
                } else {
                  args.array[1];
                };
                if (tex.e.constructorIndex == 1) {
                  v = tex.e.0;
                  var handle = if (args.length <= 0) {
                    null;
                  } else {
                    args.array[0];
                  };
                  // declGlobal@29890
                  this.declGlobal(g, args);
                  // add@377
                  this.buf.add("resolveSampler");
                  // add@377
                  this.buf.add("(");
                  // addValue@29885
                  this.addValue(handle, tabs);
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(tex, tabs);
                  // add@377
                  this.buf.add(", ");
                  // itos@24
                  // __alloc__@16
                  // __add__@21
                  // __add__@21
                  // add@377
                  this.buf.add("__BindlessSamplers[" + this.bindlessSamplersCount + "]");
                  // add@377
                  this.buf.add(")");
                  reg31++;
                  this.bindlessSamplersCount = reg31;
                  // set@2579
                  this.bindlessSamplers.set(v.id, this.bindlessSamplersCount);
                } else {
                  args = args;
                  // declGlobal@29890
                  this.declGlobal(g, args);
                  switch (g.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(e, tabs);
                    case 41:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 42:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 43:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 44:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 45:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 46:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                  }
                  // add@377
                  this.buf.add("(");
                  first = true;
                  while (args.length > 0) {
                    if (args.length <= 0) {
                      e = null;
                    }
                    e = args.array[0];
                    0++;
                    if (first) {
                      first = false;
                    }
                    // add@377
                    this.buf.add(", ");
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                  // add@377
                  this.buf.add(")");
                }
              } else {
                args = args;
                // declGlobal@29890
                this.declGlobal(g, args);
                switch (g.constructorIndex) {
                  default:
                    // addValue@29885
                    this.addValue(e, tabs);
                  case 41:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 42:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 43:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 44:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 45:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 46:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                }
                // add@377
                this.buf.add("(");
                first = true;
                while (args.length > 0) {
                  if (args.length <= 0) {
                    e = null;
                  }
                  e = args.array[0];
                  0++;
                  if (first) {
                    first = false;
                  }
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(e, tabs);
                }
                // add@377
                this.buf.add(")");
              }
            case 93:
              if (args.length == 2) {
                var buf = if (args.length <= 1) {
                  null;
                } else {
                  args.array[1];
                };
                if (buf.e.constructorIndex == 1) {
                  v = buf.e.0;
                  handle = if (args.length <= 0) {
                    null;
                  } else {
                    args.array[0];
                  };
                  // declGlobal@29890
                  this.declGlobal(g, args);
                  // add@377
                  this.buf.add("resolveBuffer");
                  // add@377
                  this.buf.add("(");
                  // addValue@29885
                  this.addValue(handle, tabs);
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(buf, tabs);
                  // add@377
                  this.buf.add(")");
                } else {
                  args = args;
                  // declGlobal@29890
                  this.declGlobal(g, args);
                  switch (g.constructorIndex) {
                    default:
                      // addValue@29885
                      this.addValue(e, tabs);
                    case 41:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 42:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 43:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        if (args.array[0].t.constructorIndex == 3) {
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                        } else {
                          // addValue@29885
                          this.addValue(e, tabs);
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 44:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 45:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    case 46:
                      if (args.length == 1) {
                        if (args.length <= 0) {
                        }
                        switch (args.array[0].t.constructorIndex) {
                          default:
                            // addValue@29885
                            this.addValue(e, tabs);
                          case 1:
                            // enumConstructor@16378
                            // toLowerCase@1
                            // add@377
                            this.buf.add(enumConstructor(g).toLowerCase());
                        }
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                  }
                  // add@377
                  this.buf.add("(");
                  first = true;
                  while (args.length > 0) {
                    if (args.length <= 0) {
                      e = null;
                    }
                    e = args.array[0];
                    0++;
                    if (first) {
                      first = false;
                    }
                    // add@377
                    this.buf.add(", ");
                    // addValue@29885
                    this.addValue(e, tabs);
                  }
                  // add@377
                  this.buf.add(")");
                }
              } else {
                args = args;
                // declGlobal@29890
                this.declGlobal(g, args);
                switch (g.constructorIndex) {
                  default:
                    // addValue@29885
                    this.addValue(e, tabs);
                  case 41:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 42:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 43:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      if (args.array[0].t.constructorIndex == 3) {
                        // enumConstructor@16378
                        // toLowerCase@1
                        // add@377
                        this.buf.add(enumConstructor(g).toLowerCase());
                      } else {
                        // addValue@29885
                        this.addValue(e, tabs);
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 44:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 45:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                  case 46:
                    if (args.length == 1) {
                      if (args.length <= 0) {
                      }
                      switch (args.array[0].t.constructorIndex) {
                        default:
                          // addValue@29885
                          this.addValue(e, tabs);
                        case 1:
                          // enumConstructor@16378
                          // toLowerCase@1
                          // add@377
                          this.buf.add(enumConstructor(g).toLowerCase());
                      }
                    } else {
                      // addValue@29885
                      this.addValue(e, tabs);
                    }
                }
                // add@377
                this.buf.add("(");
                first = true;
                while (args.length > 0) {
                  if (args.length <= 0) {
                    e = null;
                  }
                  e = args.array[0];
                  0++;
                  if (first) {
                    first = false;
                  }
                  // add@377
                  this.buf.add(", ");
                  // addValue@29885
                  this.addValue(e, tabs);
                }
                // add@377
                this.buf.add(")");
              }
          }
        } else {
          args = args;
          // addValue@29885
          this.addValue(e, tabs);
          // add@377
          this.buf.add("(");
          first = true;
          while (args.length > 0) {
            if (args.length <= 0) {
              e = null;
            }
            e = args.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            this.buf.add(", ");
            // addValue@29885
            this.addValue(e, tabs);
          }
          // add@377
          this.buf.add(")");
        }
      case 9:
        e = e.e.0;
        var regs = e.e.1;
        // addValue@29885
        this.addValue(e, tabs);
        // add@377
        this.buf.add(".");
        while (regs.length > 0) {
          if (regs.length <= 0) {
            var r = null;
          }
          r = regs.array[0];
          0++;
          switch (r.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
          }
          // add@377
          this.buf.add("w");
        }
      case 10:
        var econd = e.e.0;
        var eif = e.e.1;
        var eelse = e.e.2;
        // add@377
        this.buf.add("if( ");
        // addValue@29885
        this.addValue(econd, tabs);
        // add@377
        this.buf.add(") ");
        // addBlock@29887
        this.addBlock(eif, tabs);
        if (eelse != null) {
          // add@377
          this.buf.add(" else ");
          // addBlock@29887
          this.addBlock(eelse, tabs);
        }
      case 11:
        // add@377
        this.buf.add("discard");
      case 12:
        e = e.e.0;
        if (e == null) {
          if (this.kind == [unknown enum variant]) {
            // add@377
            this.buf.add("return");
          } else {
            // add@377
            this.buf.add("return _out");
          }
        } else {
          // add@377
          this.buf.add("return ");
          // addValue@29885
          this.addValue(e, tabs);
        }
      case 13:
        v = e.e.0;
        var it = e.e.1;
        var loop = e.e.2;
        // set@2579
        this.locals.set(v.id, v);
        if (it.e.constructorIndex == 5) {
          if (it.e.0.constructorIndex == 21) {
            e1 = it.e.1;
            e2 = it.e.2;
            // add@377
            this.buf.add("[loop] for(");
            // __add__@21
            // add@377
            this.buf.add(v.name + "=");
            // addValue@29885
            this.addValue(e1, tabs);
            // __add__@21
            // __add__@21
            // add@377
            this.buf.add(";" + v.name + "<");
            // addValue@29885
            this.addValue(e2, tabs);
            // __add__@21
            // __add__@21
            // add@377
            this.buf.add(";" + v.name + "++) ");
            // addBlock@29887
            this.addBlock(loop, tabs);
          } else {
            // thrown@23
            throw thrown("assert")
          }
        } else {
          // thrown@23
          throw thrown("assert")
        }
      case 14:
        // add@377
        this.buf.add("continue");
      case 15:
        // add@377
        this.buf.add("break");
      case 16:
        e = e.e.0;
        index = e.e.1;
        switch (e.t.constructorIndex) {
          default:
            // addValue@29885
            this.addValue(e, tabs);
            // add@377
            this.buf.add("[");
            // addValue@29885
            this.addValue(index, tabs);
            // add@377
            this.buf.add("]");
          case 6:
            switch (e.t.constructorIndex) {
              case 6:
                // decl@29881
                this.decl("float3 _matarr( float3x3 m, int idx ) { return float3(m[0][idx],m[1][idx],m[2][idx]); }");
              case 7:
                // decl@29881
                this.decl("float4 _matarr( float4x4 m, int idx ) { return float4(m[0][idx],m[1][idx],m[2][idx],m[3][idx]); }");
              case 8:
                // decl@29881
                this.decl("float4 _matarr( float3x4 m, int idx ) { return float4(m[0][idx],m[1][idx],m[2][idx],m[3][idx]); }");
              case 12:
                // decl@29881
                this.decl("float2 _matarr( float2x2 m, int idx ) { return float2(m[0][idx],m[1][idx]); }");
            }
            // add@377
            this.buf.add("_matarr(");
            // addValue@29885
            this.addValue(e, tabs);
            // add@377
            this.buf.add(",");
            // addValue@29885
            this.addValue(index, tabs);
            // add@377
            this.buf.add(")");
        }
      case 17:
        el = e.e.0;
        // add@377
        this.buf.add("{");
        first = true;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          if (first) {
            first = false;
          }
          // add@377
          this.buf.add(", ");
          // addValue@29885
          this.addValue(e, tabs);
        }
        // add@377
        this.buf.add("}");
      case 18:
        // add@377
        this.buf.add("switch(...)");
      case 19:
        e = e.e.0;
        loop = e.e.1;
        if (e.e.2 == false) {
          // __add__@21
          tabs = tabs + "	";
          // add@377
          this.buf.add("[loop] do ");
          // addBlock@29887
          this.addBlock(loop, tabs);
          // add@377
          this.buf.add(" while( ");
          // addValue@29885
          this.addValue(e, tabs);
          // add@377
          this.buf.add(" )");
        } else {
          // add@377
          this.buf.add("[loop] while( ");
          // addValue@29885
          this.addValue(e, tabs);
          // add@377
          this.buf.add(" ) ");
          // addBlock@29887
          this.addBlock(loop, tabs);
        }
      case 20:
        var m = e.e.0;
        args = e.e.1;
        e = e.e.2;
        // closure : addExpr@29892
        // handleMeta@29886
        handleMeta(this, m, args, this.addExpr, e, tabs);
      case 21:
        e = e.e.0;
        f = e.e.1;
        // addValue@29885
        this.addValue(e, tabs);
        // add@377
        this.buf.add(".");
        // add@377
        this.buf.add(f);
      case 22:
        if (e.e.0 != null) {
          if (e.e.0.length == 4) {
            // string_compare@2484
          }
        }
        if (string_compare(e.e.0.bytes, "code", e.e.0.length) != 0) {
          if (e.e.0 != null) {
            if (e.e.0.length == 4) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(e.e.0.bytes, "hlsl", e.e.0.length) != 0) {
        } else {
          var code = e.e.1;
          args = e.e.2;
          var pos = 0;
          var argRegex = new EReg@256("{(\d+)}", "g");
          while (argRegex.matchSub(code, pos, null)) {
            // matchSub@612
            // matchedPos@611
            var matchPos = argRegex.matchedPos();
            // substring@9
            // add@377
            this.buf.add(code.substring(pos, matchPos.pos));
            // matched@608
            // parseInt@389
            index = parseInt(argRegex.matched(1));
            if (index != null) {
              if (args.length > index) {
                if (args.length <= index) {
                }
                // addValue@29885
                this.addValue(args.array[index].e, tabs);
              }
            }
            pos = matchPos.pos + matchPos.len;
          }
          // substr@8
          // add@377
          this.buf.add(code.substr(pos, null));
        }
    }
  }

  function newLine(_: hxsl.TExpr) {
    // isBlock@29894
    if (this.isBlock(e)) {
      // add@377
      this.buf.add("
");
    } else {
      // add@377
      this.buf.add(";
");
    }
  }

  function isBlock(_: hxsl.TExpr): Bool {
    switch (e.e.constructorIndex) {
      default:
        return false;
        return true;
        var eif = e.e.1;
        var eelse = e.e.2;
        if (eelse == null) {
        }
        // isBlock@29894
        return this.isBlock(eelse);
        var loop = e.e.2;
        // isBlock@29894
        return this.isBlock(loop);
        if (e.e.2 == true) {
          loop = e.e.1;
          // isBlock@29894
          return this.isBlock(loop);
        }
        return false;
    }
  }

  function initVars(_: other) {
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var index = allocI32(alloc_bytes(4), 1);
    // closure capture
    <construct0>().0 = index;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@36993
    var declVar = (prefix: other, v: <none>, _: hxsl.TVar) -> {
      // add@377
      prefix.1.buf.add("	");
      // hasQualifier@26436
      if (hasQualifier(reg2, [unknown enum variant])) {
        // add@377
        prefix.1.buf.add("nointerpolation ");
      }
      // addVar@29884
      prefix.1.addVar(reg2);
      if (reg2.kind == [unknown enum variant]) {
        if (prefix.1.kind == [unknown enum variant]) {
        } else {
          if (prefix.0.length <= 0) {
            // __expand@332
            prefix.0.__expand(0);
          }
          reg18++;
          prefix.0.bytes[0 << 2] = reg18;
          // itos@24
          // __alloc__@16
          // __add__@21
        }
        // __add__@21
        // add@377
        prefix.1.buf.add(" : " + prefix.1.SV_TARGET + prefix.0.bytes[0 << 2]);
      } else {
        // get@2580
        // semanticName@29903
        // __add__@21
        // add@377
        prefix.1.buf.add(" : " + semanticName(prefix.1.varNames.get(reg2.id)));
      }
      // add@377
      prefix.1.buf.add(";
");
      // set@2579
      prefix.1.varAccess.set(reg2.id, v);
    };
    var collect = new hxsl._HlslOut.GlobalsCollect@31502();
    while (s.funs.length > 0) {
      if (s.funs.length <= 0) {
        var f = null;
      }
      f = s.funs.array[0];
      0++;
      // collect@36992
      collect.collect(f.expr);
    }
    this.computeLayout = collect.computeLayout;
    var oldAllNames = this.allNames;
    this.allNames = new haxe.ds.StringMap@137();
    // add@377
    this.buf.add("struct s_input {
");
    if (this.kind == [unknown enum variant]) {
      // __add__@21
      // __add__@21
      // add@377
      this.buf.add("	float4 __pos__ : " + this.SV_POSITION + ";
");
    }
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      if (v.kind != [unknown enum variant]) {
      }
      if (v.kind == [unknown enum variant]) {
        if (this.kind != [unknown enum variant]) {
          declVar("_in.", v);
        }
      }
    }
    while (collect.globals.length > 0) {
      if (collect.globals.length <= 0) {
        var g = null;
      }
      g = collect.globals.array[0];
      0++;
      // getSVName@29878
      var sv = this.getSVName(g);
      if (sv == null) {
        continue;
      }
      // add@377
      this.buf.add("	");
      switch (g.constructorIndex) {
        default:
          // get@2580
          // addType@29882
          this.addType(collect.gtypes.get(g.constructorIndex));
        case 69:
          // add@377
          this.buf.add("uint");
      }
      // enumConstructor@16378
      // split@7
      // pop@63
      var name = enumConstructor(g).split("_").pop();
      // charAt@2
      // toLowerCase@1
      // substr@8
      // __add__@21
      name = name.charAt(0).toLowerCase() + name.substr(1, null);
      // __add__@21
      // add@377
      this.buf.add(" " + name);
      // add@377
      this.buf.add(" : ");
      // add@377
      this.buf.add(sv);
      // add@377
      this.buf.add(";
");
      // __add__@21
      // set@13569
      hxsl.$HlslOut.GLOBALS.set(g, "_in." + name);
    }
    // add@377
    this.buf.add("};

");
    if (this.kind != [unknown enum variant]) {
      this.allNames = new haxe.ds.StringMap@137();
      // add@377
      this.buf.add("struct s_output {
");
      while (s.vars.length > 0) {
        if (s.vars.length <= 0) {
          v = null;
        }
        v = s.vars.array[0];
        0++;
        if (v.kind == [unknown enum variant]) {
          declVar("_out.", v);
        }
      }
      while (s.vars.length > 0) {
        if (s.vars.length <= 0) {
          v = null;
        }
        v = s.vars.array[0];
        0++;
        if (v.kind == [unknown enum variant]) {
          if (this.kind == [unknown enum variant]) {
            declVar("_out.", v);
          }
        }
      }
      // add@377
      this.buf.add("};

");
    }
    this.allNames = oldAllNames;
  }

  function initGlobals(_: other) {
    // add@377
    this.buf.add("cbuffer _globals : register(b0) {
");
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      if (v.kind == [unknown enum variant]) {
        // add@377
        this.buf.add("	");
        // addVar@29884
        this.addVar(v);
        // add@377
        this.buf.add(";
");
      }
    }
    // add@377
    this.buf.add("};

");
  }

  function initParams(_: other) {
    // alloc_array@333
    // <none>@334
    var textures = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var buffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var uavs = <none>(alloc_array([missing expr], 0));
    // add@377
    this.buf.add("cbuffer _params : register(b1) {
");
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      if (v.kind == [unknown enum variant]) {
        switch (v.type.constructorIndex) {
          default:
            // isTexture@24995
            if (isTexture(v.type)) {
              // push@64
              continue;
            }
          case 15:
            var t = v.type.0;
            if (t.constructorIndex == 11) {
              // push@64
              continue;
            }
            // isTexture@24995
            if (isTexture(t)) {
              // push@64
              continue;
            }
            // isTexture@24995
            if (isTexture(v.type)) {
              // push@64
              continue;
            }
          case 16:
            // push@64
            continue;
        }
        // add@377
        this.buf.add("	");
        // addVar@29884
        this.addVar(v);
        // add@377
        this.buf.add(";
");
      }
    }
    // add@377
    this.buf.add("};

");
    var bufRegister = 2;
    var texRegister = 0;
    var uavRegister = 0;
    // concat@60
    while (buffers.concat(uavs).length > 0) {
      if (buffers.concat(uavs).length <= 0) {
        var b = null;
      }
      b = buffers.concat(uavs).array[0];
      0++;
      switch (b.type.constructorIndex) {
        default:
          // addVar@29884
          this.addVar(b);
          reg24++;
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // add@377
          this.buf.add(" : register(u" + uavRegister + ");
");
        case 15:
          if (b.type.0.constructorIndex == 11) {
            if (b.type.1.constructorIndex == 0) {
              var n = b.type.1.0;
              // addVar@29884
              this.addVar(b);
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // add@377
              this.buf.add(" : register(u" + reg24 + ");
");
              uavRegister = reg25 + n;
              continue;
            }
            // addVar@29884
            this.addVar(b);
            reg24++;
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // add@377
            this.buf.add(" : register(u" + uavRegister + ");
");
          }
          // addVar@29884
          this.addVar(b);
          reg24++;
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // add@377
          this.buf.add(" : register(u" + reg24 + ");
");
        case 16:
          t = b.type.0;
          var size = b.type.1;
          switch (b.type.2.constructorIndex) {
            default:
              // addVar@29884
              this.addVar(b);
              reg24++;
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // add@377
              this.buf.add(" : register(u" + reg24 + ");
");
            case 0:
              reg24++;
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // add@377
              this.buf.add("cbuffer _buffer" + bufRegister + " : register(b" + reg24 - 1 + ") { ");
              // addVar@29884
              this.addVar(b);
              // add@377
              this.buf.add("; };
");
            case 1:
              // addVar@29884
              this.addVar(b);
              reg24++;
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // add@377
              this.buf.add(" : register(t" + texRegister + ");
");
          }
      }
    }
    if (buffers.length + uavs.length > 0) {
      // add@377
      this.buf.add("
");
    }
    var ctx = new hxsl.Samplers@31499();
    while (textures.length > 0) {
      if (textures.length <= 0) {
        v = null;
      }
      v = textures.array[0];
      0++;
      // addVar@29884
      this.addVar(v);
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // add@377
      this.buf.add(" : register(t" + reg24 + ");
");
      if (v.type.constructorIndex == 15) {
        if (v.type.1.constructorIndex == 0) {
          n = v.type.1.0;
          texRegister = reg24 + n;
        }
        texRegister++;
      }
      texRegister++;
      // alloc_bytes@14396
      // allocI32@53
      // make@36990
      // set@2579
      this.samplers.set(v.id, ctx.make(v, allocI32(alloc_bytes(0), 0)));
    }
    if (ctx.count > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // add@377
      this.buf.add("SamplerState __Samplers[" + ctx.count + "] : register(s0);
");
    }
  }

  function initStatics(_: other) {
    // __add__@21
    // add@377
    this.buf.add(this.STATIC + "s_input _in;
");
    if (this.kind != [unknown enum variant]) {
      // __add__@21
      // add@377
      this.buf.add(this.STATIC + "s_output _out;
");
    }
    // add@377
    this.buf.add("
");
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      if (v.kind == [unknown enum variant]) {
        if (v.qualifiers != null) {
          // indexOf@75
          if (0 <= v.qualifiers.indexOf([unknown enum variant], null)) {
            var isConst = true;
          }
        }
        isConst = false;
        // add@377
        this.buf.add(this.STATIC);
        if (isConst) {
          // add@377
          this.buf.add(this.CONST);
        }
        // addVar@29884
        this.addVar(v);
        if (isConst) {
          var found = null;
          while (s.funs.length > 0) {
            if (s.funs.length <= 0) {
              var f = null;
            }
            f = s.funs.array[0];
            0++;
            if (f.expr.e.constructorIndex == 4) {
              var el = f.expr.e.0;
              while (el.length > 0) {
                if (el.length <= 0) {
                  var e = null;
                }
                e = el.array[0];
                0++;
                if (e.e.constructorIndex == 5) {
                  if (e.e.0.constructorIndex == 4) {
                    if (e.e.1.e.constructorIndex == 1) {
                      var v2 = e.e.1.e.0;
                      var einit = e.e.2;
                      if (v2 == v) {
                        found = einit;
                        break;
                      }
                    }
                  }
                }
              }
            }
          }
          if (found == null) {
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Constant variable " + v.name + " is missing initializer")
          }
          // add@377
          this.buf.add(" = ");
          // addExpr@29892
          this.addExpr(found, "");
        }
        // add@377
        this.buf.add(";
");
      }
    }
    // add@377
    this.buf.add("
");
  }

  function emitMain(_: hxsl.TExpr) {
    if (this.kind == [unknown enum variant]) {
      if (this.computeLayout.length <= 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      if (this.computeLayout.length <= 1) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      if (this.computeLayout.length <= 2) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // add@377
      this.buf.add("[numthreads(" + this.computeLayout.bytes[0 << 2] + "," + this.computeLayout.bytes[0 << 2] + "," + this.computeLayout.bytes[0 << 2] + ")] void ");
    } else {
      // add@377
      this.buf.add("s_output ");
    }
    // add@377
    this.buf.add("main( s_input __in ) {
");
    // add@377
    this.buf.add("	_in = __in;
");
    if (expr.e.constructorIndex == 4) {
      var el = expr.e.0;
      while (el.length > 0) {
        if (el.length <= 0) {
          var e = null;
        }
        e = el.array[0];
        0++;
        if (e.e.constructorIndex == 5) {
          var evar = e.e.1;
          if (e.e.0.constructorIndex == 4) {
            if (evar.e.constructorIndex == 1) {
              var v = evar.e.0;
              if (v.qualifiers != null) {
                // indexOf@75
                if (0 <= v.qualifiers.indexOf([unknown enum variant], null)) {
                  continue;
                }
              }
            }
          }
        }
        // add@377
        this.buf.add("	");
        // addExpr@29892
        this.addExpr(e, "	");
        // newLine@29893
        this.newLine(e);
      }
    } else {
      // addExpr@29892
      this.addExpr(expr, "");
    }
    if (this.kind != [unknown enum variant]) {
      // add@377
      this.buf.add("	return _out;
");
    }
    // add@377
    this.buf.add("}");
  }

  function initLocals() {
    // array@15952
    var locals = array(this.locals);
    // closure : <none>@36994
    if ((v1: hxsl.TVar, v2: hxsl.TVar) -> {
      // dyn_compare@16406
      return dyn_compare(v1.name, v2.name);
    } == null) {
    } else {
      // closure : <none>@36898
    }
    // sort@68
    locals.sort((v1: hxsl.TVar, v2: hxsl.TVar) -> {
      // dyn_compare@16406
      return dyn_compare(v1.name, v2.name);
    }.<none>);
    while (locals.length > 0) {
      if (locals.length <= 0) {
        var v = null;
      }
      v = locals.array[0];
      0++;
      // add@377
      this.buf.add(this.STATIC);
      // addVar@29884
      this.addVar(v);
      // add@377
      this.buf.add(";
");
    }
    if (this.bindlessSamplersCount > 0) {
      // add@377
      this.buf.add(this.STATIC);
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // add@377
      this.buf.add("SamplerState __BindlessSamplers[" + this.bindlessSamplersCount + "];
");
    }
    while (this.exprValues.length > 0) {
      if (this.exprValues.length <= 0) {
        var e = null;
      }
      e = this.exprValues.array[0];
      0++;
      // add@377
      this.buf.add(e);
      // add@377
      this.buf.add("

");
    }
  }

  function run(_: other): <none> {
    this.locals = new haxe.ds.IntMap@344();
    this.bindlessSamplers = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.decls = <none>(alloc_array([missing expr], 0));
    this.buf = new StringBuf@3665();
    // alloc_array@333
    // <none>@334
    this.exprValues = <none>(alloc_array([missing expr], 0));
    if (s.funs.length != 1) {
      // thrown@23
      throw thrown("assert")
    }
    var f = if (s.funs.length <= 0) {
      null;
    } else {
      s.funs.array[0];
    };
    this.kind = f.kind;
    this.varAccess = new haxe.ds.IntMap@344();
    this.samplers = new haxe.ds.IntMap@344();
    // initVars@29895
    this.initVars(s);
    // initGlobals@29896
    this.initGlobals(s);
    // initParams@29897
    this.initParams(s);
    // initStatics@29898
    this.initStatics(s);
    var tmp = this.buf;
    this.buf = new StringBuf@3665();
    // emitMain@29899
    this.emitMain(f.expr);
    // toString@380
    // push@64
    this.buf = tmp;
    // initLocals@29900
    this.initLocals();
    // toString@380
    // push@64
    this.buf = null;
    // join@61
    return this.decls.join("
");
  }
}

class hxsl.Samplers {
  var count: Int;
  var named: haxe.ds.StringMap;

  static function __constructor__(_: hxsl.Samplers) {
    this.count = 0;
    this.named = new haxe.ds.StringMap@137();
  }

  function make(arr: hxsl.TVar, _: hl.types.ArrayBytes_Int): hl.types.ArrayBytes_Int {
    var t = v.type;
    if (t.constructorIndex == 15) {
      if (t.1.constructorIndex == 0) {
        var k = t.1.0;
        t = t.0;
        // isTexture@24995
        if (isTexture(t)) {
          var ntex = k;
        } else {
          // isTexture@24995
          if (isTexture(t)) {
            ntex = 1;
          } else {
            return null;
          }
        }
      } else {
        // isTexture@24995
        if (isTexture(t)) {
          ntex = 1;
        } else {
          return null;
        }
      }
    } else {
      // isTexture@24995
      if (isTexture(t)) {
        ntex = 1;
      } else {
        return null;
      }
    }
    var names = null;
    if (v.qualifiers != null) {
      while (v.qualifiers.length > 0) {
        if (v.qualifiers.length <= 0) {
          var q = null;
        }
        q = v.qualifiers.array[0];
        0++;
        if (q.constructorIndex == 12) {
          var nl = q.0;
          // split@7
          names = nl.split(",");
        }
      }
    }
    while (ntex > 0) {
      var i = 0;
      i++;
      if (names != null) {
        if (names.length <= i) {
        }
      }
      if (names.array[i] == "") {
        reg23++;
        this.count = reg23;
        // push@302
      }
      if (names.length <= i) {
      }
      // get@532
      var idx = this.named.get(names.array[i]);
      if (idx == null) {
        reg23++;
        this.count = reg23;
        idx = this.count;
        if (names.length <= i) {
        }
        // set@533
        this.named.set(names.array[i], idx);
      }
      // push@302
    }
    return arr;
  }
}

class hxsl._HlslOut.GlobalsCollect {
  var globals: hl.types.ArrayObj;
  var computeLayout: hl.types.ArrayBytes_Int;
  var gtypes: haxe.ds.IntMap;

  static function __constructor__(_: hxsl._HlslOut.GlobalsCollect) {
    this.gtypes = new haxe.ds.IntMap@344();
    // alloc_bytes@14396
    alloc_bytes(12)[0 << 2] = 1;
    0++;
    alloc_bytes(12)[0 << 2] = 1;
    0++;
    alloc_bytes(12)[0 << 2] = 1;
    0++;
    // allocI32@53
    this.computeLayout = allocI32(alloc_bytes(12), 3);
    // alloc_array@333
    // <none>@334
    this.globals = <none>(alloc_array([missing expr], 0));
  }

  function collect(_: hxsl.TExpr) {
    switch (e.e.constructorIndex) {
      default:
        // closure : collect@36992
        // iter@26441
        iter(e, this.collect);
      case 2:
        var g = e.e.0;
        var idx = g.constructorIndex;
        // exists@2581
        if (!this.gtypes.exists(idx)) {
          // push@64
          // set@2579
          this.gtypes.set(idx, e.t);
        }
      case 8:
        if (e.e.0.e.constructorIndex == 2) {
          if (e.e.0.e.0.constructorIndex == 80) {
            switch (e.e.1.length) {
              default:
                // closure : collect@36992
                // iter@26441
                iter(e, this.collect);
              case 1:
                if (e.e.1.length <= 0) {
                }
                if (e.e.1.array[0].e.constructorIndex == 0) {
                  if (e.e.1.array[0].e.0.constructorIndex == 2) {
                    var x = e.e.1.array[0].e.0.0;
                    // alloc_bytes@14396
                    alloc_bytes(12)[0 << 2] = x;
                    0++;
                    alloc_bytes(12)[0 << 2] = 1;
                    0++;
                    alloc_bytes(12)[0 << 2] = 1;
                    0++;
                    // allocI32@53
                    this.computeLayout = allocI32(alloc_bytes(12), 3);
                  } else {
                    // closure : collect@36992
                    // iter@26441
                    iter(e, this.collect);
                  }
                } else {
                  // closure : collect@36992
                  // iter@26441
                  iter(e, this.collect);
                }
              case 2:
                if (e.e.1.length <= 0) {
                }
                if (e.e.1.array[0].e.constructorIndex == 0) {
                  if (e.e.1.array[0].e.0.constructorIndex == 2) {
                    if (e.e.1.length <= 1) {
                    }
                    if (e.e.1.array[1].e.constructorIndex == 0) {
                      if (e.e.1.array[1].e.0.constructorIndex == 2) {
                        var y = e.e.1.array[1].e.0.0;
                        x = e.e.1.array[0].e.0.0;
                        // alloc_bytes@14396
                        alloc_bytes(12)[0 << 2] = x;
                        0++;
                        alloc_bytes(12)[0 << 2] = y;
                        0++;
                        alloc_bytes(12)[0 << 2] = 1;
                        0++;
                        // allocI32@53
                        this.computeLayout = allocI32(alloc_bytes(12), 3);
                      } else {
                        // closure : collect@36992
                        // iter@26441
                        iter(e, this.collect);
                      }
                    } else {
                      // closure : collect@36992
                      // iter@26441
                      iter(e, this.collect);
                    }
                  } else {
                    // closure : collect@36992
                    // iter@26441
                    iter(e, this.collect);
                  }
                } else {
                  // closure : collect@36992
                  // iter@26441
                  iter(e, this.collect);
                }
              case 3:
                if (e.e.1.length <= 0) {
                }
                if (e.e.1.array[0].e.constructorIndex == 0) {
                  if (e.e.1.array[0].e.0.constructorIndex == 2) {
                    if (e.e.1.length <= 1) {
                    }
                    if (e.e.1.array[1].e.constructorIndex == 0) {
                      if (e.e.1.array[1].e.0.constructorIndex == 2) {
                        if (e.e.1.length <= 2) {
                        }
                        if (e.e.1.array[2].e.constructorIndex == 0) {
                          if (e.e.1.array[2].e.0.constructorIndex == 2) {
                            var z = e.e.1.array[2].e.0.0;
                            x = e.e.1.array[0].e.0.0;
                            y = e.e.1.array[1].e.0.0;
                            // alloc_bytes@14396
                            alloc_bytes(12)[0 << 2] = x;
                            0++;
                            alloc_bytes(12)[0 << 2] = y;
                            0++;
                            alloc_bytes(12)[0 << 2] = z;
                            0++;
                            // allocI32@53
                            this.computeLayout = allocI32(alloc_bytes(12), 3);
                          } else {
                            // closure : collect@36992
                            // iter@26441
                            iter(e, this.collect);
                          }
                        } else {
                          // closure : collect@36992
                          // iter@26441
                          iter(e, this.collect);
                        }
                      } else {
                        // closure : collect@36992
                        // iter@26441
                        iter(e, this.collect);
                      }
                    } else {
                      // closure : collect@36992
                      // iter@26441
                      iter(e, this.collect);
                    }
                  } else {
                    // closure : collect@36992
                    // iter@26441
                    iter(e, this.collect);
                  }
                } else {
                  // closure : collect@36992
                  // iter@26441
                  iter(e, this.collect);
                }
            }
          } else {
            // closure : collect@36992
            // iter@26441
            iter(e, this.collect);
          }
        } else {
          // closure : collect@36992
          // iter@26441
          iter(e, this.collect);
        }
    }
  }
}

static function <none>(prefix: other, v: <none>, _: hxsl.TVar) {
  // add@377
  prefix.1.buf.add("	");
  // hasQualifier@26436
  if (hasQualifier(reg2, [unknown enum variant])) {
    // add@377
    prefix.1.buf.add("nointerpolation ");
  }
  // addVar@29884
  prefix.1.addVar(reg2);
  if (reg2.kind == [unknown enum variant]) {
    if (prefix.1.kind == [unknown enum variant]) {
    } else {
      if (prefix.0.length <= 0) {
        // __expand@332
        prefix.0.__expand(0);
      }
      reg18++;
      prefix.0.bytes[0 << 2] = reg18;
      // itos@24
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    // add@377
    prefix.1.buf.add(" : " + prefix.1.SV_TARGET + prefix.0.bytes[0 << 2]);
  } else {
    // get@2580
    // semanticName@29903
    // __add__@21
    // add@377
    prefix.1.buf.add(" : " + semanticName(prefix.1.varNames.get(reg2.id)));
  }
  // add@377
  prefix.1.buf.add(";
");
  // set@2579
  prefix.1.varAccess.set(reg2.id, v);
}

static function <none>(v1: hxsl.TVar, v2: hxsl.TVar): Int {
  // dyn_compare@16406
  return dyn_compare(v1.name, v2.name);
}

static function <none>(): haxe.ds.StringMap {
  while (hxsl.$HlslOut.KWD_LIST.length > 0) {
    if (hxsl.$HlslOut.KWD_LIST.length <= 0) {
      var k = null;
    }
    k = hxsl.$HlslOut.KWD_LIST.array[0];
    0++;
    // set@533
    new haxe.ds.StringMap@137().set(k, true);
  }
  return new haxe.ds.StringMap@137();
}

static function <none>(): haxe.ds.EnumValueMap {
  var m = new haxe.ds.EnumValueMap@2251();
  // allEnums@16382
  while (allEnums(hxsl.$TGlobal).length > 0) {
    if (allEnums(hxsl.$TGlobal).length <= 0) {
      var g = null;
    }
    g = allEnums(hxsl.$TGlobal).array[0];
    0++;
    // string@388
    // __add__@21
    var n = "" + string(g);
    // charAt@2
    // toLowerCase@1
    // substr@8
    // __add__@21
    n = n.charAt(0).toLowerCase() + n.substr(1, null);
    // set@13569
    m.set(g, n);
  }
  // set@13569
  m.set([unknown enum variant], "(int)");
  // set@13569
  m.set([unknown enum variant], "(float)");
  // set@13569
  m.set([unknown enum variant], "(bool)");
  // set@13569
  m.set([unknown enum variant], "float2");
  // set@13569
  m.set([unknown enum variant], "float3");
  // set@13569
  m.set([unknown enum variant], "float4");
  // set@13569
  m.set([unknown enum variant], "reflect");
  // set@13569
  m.set([unknown enum variant], "frac");
  // set@13569
  m.set([unknown enum variant], "lerp");
  // set@13569
  m.set([unknown enum variant], "rsqrt");
  // set@13569
  m.set([unknown enum variant], "int2");
  // set@13569
  m.set([unknown enum variant], "int3");
  // set@13569
  m.set([unknown enum variant], "int4");
  // set@13569
  m.set([unknown enum variant], "bool2");
  // set@13569
  m.set([unknown enum variant], "bool3");
  // set@13569
  m.set([unknown enum variant], "bool4");
  // set@13569
  m.set([unknown enum variant], "_in.__pos__");
  // set@13569
  m.set([unknown enum variant], "_in.__bary__");
  // set@13569
  m.set([unknown enum variant], "asint");
  // set@13569
  m.set([unknown enum variant], "asuint");
  // set@13569
  m.set([unknown enum variant], "asfloat");
  // set@13569
  m.set([unknown enum variant], "_uintBitsToFloat");
  // set@13569
  m.set([unknown enum variant], "round");
  // set@13569
  m.set([unknown enum variant], "GroupMemoryBarrier");
  // iterator@13573
  g = m.iterator();
  while (g.hasNext()) {
    g = g.next();
    // set@533
    hxsl.$HlslOut.KWDS.set(g, true);
  }
  return m;
}

