// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Checker extends hl.Class {
  var vec2: other;
  var vec3: other;
  var vec4: other;
  var ivec2: other;
  var ivec3: other;
  var ivec4: other;
  var GLOBALS: haxe.ds.StringMap;

  dynamic function __constructor__() {
    if (this.warning == null) {
      // closure : warning@36874
      this.warning = this.warning;
    }
    if (this.loadShader == null) {
      // closure : loadShader@36875
      this.loadShader = this.loadShader;
    }
    this.globals = initGlobals();
  }

  dynamic function initGlobals(): haxe.ds.StringMap {
    var globals = hxsl.$Checker.GLOBALS;
    if (hxsl.$Checker.GLOBALS != null) {
      return hxsl.$Checker.GLOBALS;
    }
    globals = new haxe.ds.StringMap@137();
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = hxsl.$Checker.vec2;
    alloc_array([missing expr], 4)[2] = hxsl.$Checker.vec3;
    alloc_array([missing expr], 4)[3] = hxsl.$Checker.vec4;
    // <none>@334
    var genType = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = hxsl.$Checker.ivec2;
    alloc_array([missing expr], 4)[2] = hxsl.$Checker.ivec3;
    alloc_array([missing expr], 4)[3] = hxsl.$Checker.ivec4;
    // <none>@334
    var genIType = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    var baseType = <none>(alloc_array([missing expr], 3));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    var genSqMatType = <none>(alloc_array([missing expr], 3));
    // alloc_array@333
    // <none>@334
    while (genType.length > 0) {
      if (genType.length <= 0) {
        var t = null;
      }
      t = genType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {name: "value", type: t};
      // <none>@334
      // push@64
    }
    var genFloat = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genType.length > 0) {
      if (genType.length <= 0) {
        t = null;
      }
      t = genType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: t};
      // <none>@334
      // push@64
    }
    var genFloat2 = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genType.length > 0) {
      if (genType.length <= 0) {
        t = null;
      }
      t = genType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: [unknown enum variant]};
      // <none>@334
      // push@64
    }
    var genWithFloat = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genIType.length > 0) {
      if (genIType.length <= 0) {
        t = null;
      }
      t = genIType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: t};
      // <none>@334
      // push@64
    }
    var genInt2 = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genIType.length > 0) {
      if (genIType.length <= 0) {
        t = null;
      }
      t = genIType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: [unknown enum variant]};
      // <none>@334
      // push@64
    }
    var genWithInt = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genSqMatType.length > 0) {
      if (genSqMatType.length <= 0) {
        t = null;
      }
      t = genSqMatType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {name: "value", type: t};
      // <none>@334
      // push@64
    }
    var genSqMat = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {arr: false, dim: [unknown enum variant], iuv: [unknown enum variant], uv: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {arr: false, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec2, uv: hxsl.$Checker.vec2};
    alloc_array([missing expr], 7)[2] = {arr: false, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec3, uv: hxsl.$Checker.vec3};
    alloc_array([missing expr], 7)[3] = {arr: false, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec3, uv: hxsl.$Checker.vec3};
    alloc_array([missing expr], 7)[4] = {arr: true, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec2, uv: hxsl.$Checker.vec2};
    alloc_array([missing expr], 7)[5] = {arr: true, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec3, uv: hxsl.$Checker.vec3};
    alloc_array([missing expr], 7)[6] = {arr: true, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec4, uv: hxsl.$Checker.vec4};
    // <none>@334
    var texDefs = <none>(alloc_array([missing expr], 7));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {kind: [unknown enum variant], size: SConst(0), t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {kind: [unknown enum variant], size: SConst(0), t: [unknown enum variant]};
    // <none>@334
    var bindlessBufDef = <none>(alloc_array([missing expr], 2));
    var gvars = new haxe.ds.StringMap@137();
    // allEnums@16382
    while (allEnums(hxsl.$TGlobal).length > 0) {
      if (allEnums(hxsl.$TGlobal).length <= 0) {
        var g = null;
      }
      g = allEnums(hxsl.$TGlobal).array[0];
      0++;
      switch (g.constructorIndex) {
        default:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            var name = enumConstructor(g);
            // indexOf@5
            var idx = name.indexOf("_", null);
            // substr@8
            var vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            var vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                var vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            var fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            var def = null;
          }
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported global " + string(g))
        case 7:
          // concat@60
          def = genFloat.concat(genFloat2);
        case 8:
          def = genFloat2;
        case 20:
          // concat@60
          def = def.concat(genWithFloat);
        case 21:
          // concat@60
          // concat@60
          // concat@60
          def = def.concat(genWithFloat).concat(genInt2).concat(genWithInt);
        case 23:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "value", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[1] = {name: "min", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "max", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // <none>@334
          var r = <none>(alloc_array([missing expr], 1));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "value", type: t};
            alloc_array([missing expr], 3)[1] = {name: "min", type: t};
            alloc_array([missing expr], 3)[2] = {name: "max", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 3)[0] = {name: "value", type: t};
              alloc_array([missing expr], 3)[1] = {name: "min", type: [unknown enum variant]};
              alloc_array([missing expr], 3)[2] = {name: "max", type: [unknown enum variant]};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 24:
          // alloc_array@333
          // <none>@334
          r = <none>(alloc_array([missing expr], 0));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "x", type: t};
            alloc_array([missing expr], 3)[1] = {name: "y", type: t};
            alloc_array([missing expr], 3)[2] = {name: "a", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 3)[0] = {name: "x", type: t};
              alloc_array([missing expr], 3)[1] = {name: "y", type: t};
              alloc_array([missing expr], 3)[2] = {name: "a", type: [unknown enum variant]};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 25:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "a", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[1] = {name: "x", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "y", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 26:
          // alloc_array@333
          // <none>@334
          r = <none>(alloc_array([missing expr], 0));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "edge", type: t};
            alloc_array([missing expr], 2)[1] = {name: "x", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 2)[0] = {name: "edge", type: [unknown enum variant]};
              alloc_array([missing expr], 2)[1] = {name: "x", type: t};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 27:
          // alloc_array@333
          // <none>@334
          r = <none>(alloc_array([missing expr], 0));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "edge0", type: t};
            alloc_array([missing expr], 3)[1] = {name: "edge1", type: t};
            alloc_array([missing expr], 3)[2] = {name: "x", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 3)[0] = {name: "edge0", type: [unknown enum variant]};
              alloc_array([missing expr], 3)[1] = {name: "edge1", type: [unknown enum variant]};
              alloc_array([missing expr], 3)[2] = {name: "x", type: t};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 28:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 29:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "a", type: t};
            alloc_array([missing expr], 2)[1] = {name: "b", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 31:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "a", type: hxsl.$Checker.vec3};
          alloc_array([missing expr], 2)[1] = {name: "b", type: hxsl.$Checker.vec3};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec3};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 32:
          def = genFloat;
        case 33:
          def = def;
        case 34:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 2)[1] = {name: "uv", type: t.uv};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 35:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 3)[1] = {name: "uv", type: t.uv};
            alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 36:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 2)[1] = {name: "pos", type: t.iuv};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 37:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 38:
          // alloc_array@333
          // <none>@334
          while (baseType.length > 0) {
            if (baseType.length <= 0) {
              t = null;
            }
            t = baseType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 39:
          // alloc_array@333
          // <none>@334
          while (baseType.length > 0) {
            if (baseType.length <= 0) {
              t = null;
            }
            t = baseType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 40:
          // alloc_array@333
          // <none>@334
          while (baseType.length > 0) {
            if (baseType.length <= 0) {
              t = null;
            }
            t = baseType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 41:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 0:
          def = def;
        case 55:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 56:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: hxsl.$Checker.vec4};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 57:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: hxsl.$Checker.vec3};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 58:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: hxsl.$Checker.vec4};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec3};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 59:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "screenPos", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 60:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 61:
          def = def;
        case 64:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[0] = {args: <none>(alloc_array([missing expr], 2)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[1] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[2] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[3] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 4));
        case 65:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[1] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[2] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[3] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 4));
        case 66:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[0] = {args: <none>(alloc_array([missing expr], 2)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[1] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[2] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[3] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec4};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[4] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[5] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[6] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[7] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 8));
        case 67:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(1)};
          // <none>@334
          alloc_array([missing expr], 8)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(2)};
          // <none>@334
          alloc_array([missing expr], 8)[1] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(3)};
          // <none>@334
          alloc_array([missing expr], 8)[2] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(4)};
          // <none>@334
          alloc_array([missing expr], 8)[3] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[4] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[5] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[6] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[7] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // <none>@334
          def = <none>(alloc_array([missing expr], 8));
        case 69:
          def = null;
        case 74:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "v", type: t};
            alloc_array([missing expr], 2)[1] = {name: "index", type: [unknown enum variant]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 75:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            var i = 0;
            i++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "x", type: t};
            // <none>@334
            if (genIType.length <= i) {
            }
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 77:
          // alloc_array@333
          // <none>@334
          while (reg58.length > 0) {
            if (reg58.length <= 0) {
              t = null;
            }
            t = reg58.array[0];
            i = 0;
            i++;
            // alloc_array@333
            if (genIType.length <= i) {
            }
            alloc_array([missing expr], 1)[0] = {name: "x", type: genIType.array[i]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 80:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "x", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[1] = {name: "y", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "z", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 3)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "x", type: [unknown enum variant]};
          alloc_array([missing expr], 2)[1] = {name: "y", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 3)[1] = {args: <none>(alloc_array([missing expr], 2)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "x", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 3)[2] = {args: <none>(alloc_array([missing expr], 1)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 3));
        case 81:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 86:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "buf", type: TBuffer([unknown enum variant], SConst(0), [unknown enum variant])};
          alloc_array([missing expr], 3)[1] = {name: "index", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "data", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 68:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 88:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 89:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 90:
          def = genSqMat;
        case 91:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 3)[1] = {name: "pos", type: t.iuv};
            alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 92:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "handle", type: [unknown enum variant]};
            alloc_array([missing expr], 2)[1] = {name: "tex", type: TSampler(t.dim, t.arr)};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 93:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // <none>@334
          while (bindlessBufDef.length > 0) {
            if (bindlessBufDef.length <= 0) {
              var b = null;
            }
            b = bindlessBufDef.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "handle", type: [unknown enum variant]};
            alloc_array([missing expr], 2)[1] = {name: "buf", type: TBuffer(b.t, b.size, b.kind)};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
      }
      if (def != null) {
        // toString@36833
        // set@533
        globals.set(toString(g), {g: g, t: TFun(def)});
      }
    }
    // set@533
    globals.set("vertexID", {g: [unknown enum variant], t: [unknown enum variant]});
    // set@533
    globals.set("instanceID", {g: [unknown enum variant], t: [unknown enum variant]});
    // set@533
    globals.set("fragCoord", {g: [unknown enum variant], t: hxsl.$Checker.vec4});
    // set@533
    globals.set("frontFacing", {g: [unknown enum variant], t: [unknown enum variant]});
    // set@533
    globals.set("barycentrics", {g: [unknown enum variant], t: hxsl.$Checker.vec3});
    if (gvars == null) {
    } else {
      if (gvars. == null) {
        gvars. = gvars;
      }
    }
    while (reg66.keys().hasNext()) {
      var gname = reg66.keys().next();
      vl = gvars.get(reg66.keys().next());
      // alloc_array@333
      // <none>@334
      while (vl.length > 0) {
        if (vl.length <= 0) {
          var v = null;
        }
        v = vl.array[0];
        0++;
      }
    }
    return globals;
  }
}

class hxsl._Checker.$WithType extends hl.Enum {
  var InBlock: other;
  var NoValue: other;
  var Value: other;

  dynamic function With(): other {
    return With(reg0);
  }
}

class hxsl._Checker.$FieldAccess extends hl.Enum {

  dynamic function FField(): other {
    return FField(reg0);
  }

  dynamic function FGlobal(_: hxsl.TExpr, _: hl.types.ArrayObj): other {
    return FGlobal(reg0, reg1, reg2);
  }
}

class hxsl.Checker {
  var vars: haxe.ds.StringMap;
  var globals: haxe.ds.StringMap;
  var curFun: other;
  var inLoop: Bool;
  var inWhile: Bool;
  var inits: hl.types.ArrayObj;
  static var vec2: other;
  static var vec3: other;
  static var vec4: other;
  static var ivec2: other;
  static var ivec3: other;
  static var ivec4: other;
  static var GLOBALS: haxe.ds.StringMap;

  dynamic function warning(pos: <none>, _: other) {}

  dynamic function loadShader(_: <none>): other {
    // thrown@23
    throw thrown("Not implemented")
  }

  static function __constructor__(_: hxsl.Checker) {
    if (this.warning == null) {
      // closure : warning@36874
      this.warning = this.warning;
    }
    if (this.loadShader == null) {
      // closure : loadShader@36875
      this.loadShader = this.loadShader;
    }
    this.globals = initGlobals();
  }

  static function initGlobals(): haxe.ds.StringMap {
    var globals = hxsl.$Checker.GLOBALS;
    if (hxsl.$Checker.GLOBALS != null) {
      return hxsl.$Checker.GLOBALS;
    }
    globals = new haxe.ds.StringMap@137();
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = hxsl.$Checker.vec2;
    alloc_array([missing expr], 4)[2] = hxsl.$Checker.vec3;
    alloc_array([missing expr], 4)[3] = hxsl.$Checker.vec4;
    // <none>@334
    var genType = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = hxsl.$Checker.ivec2;
    alloc_array([missing expr], 4)[2] = hxsl.$Checker.ivec3;
    alloc_array([missing expr], 4)[3] = hxsl.$Checker.ivec4;
    // <none>@334
    var genIType = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    var baseType = <none>(alloc_array([missing expr], 3));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    var genSqMatType = <none>(alloc_array([missing expr], 3));
    // alloc_array@333
    // <none>@334
    while (genType.length > 0) {
      if (genType.length <= 0) {
        var t = null;
      }
      t = genType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {name: "value", type: t};
      // <none>@334
      // push@64
    }
    var genFloat = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genType.length > 0) {
      if (genType.length <= 0) {
        t = null;
      }
      t = genType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: t};
      // <none>@334
      // push@64
    }
    var genFloat2 = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genType.length > 0) {
      if (genType.length <= 0) {
        t = null;
      }
      t = genType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: [unknown enum variant]};
      // <none>@334
      // push@64
    }
    var genWithFloat = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genIType.length > 0) {
      if (genIType.length <= 0) {
        t = null;
      }
      t = genIType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: t};
      // <none>@334
      // push@64
    }
    var genInt2 = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genIType.length > 0) {
      if (genIType.length <= 0) {
        t = null;
      }
      t = genIType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {name: "a", type: t};
      alloc_array([missing expr], 2)[1] = {name: "b", type: [unknown enum variant]};
      // <none>@334
      // push@64
    }
    var genWithInt = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (genSqMatType.length > 0) {
      if (genSqMatType.length <= 0) {
        t = null;
      }
      t = genSqMatType.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {name: "value", type: t};
      // <none>@334
      // push@64
    }
    var genSqMat = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {arr: false, dim: [unknown enum variant], iuv: [unknown enum variant], uv: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {arr: false, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec2, uv: hxsl.$Checker.vec2};
    alloc_array([missing expr], 7)[2] = {arr: false, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec3, uv: hxsl.$Checker.vec3};
    alloc_array([missing expr], 7)[3] = {arr: false, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec3, uv: hxsl.$Checker.vec3};
    alloc_array([missing expr], 7)[4] = {arr: true, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec2, uv: hxsl.$Checker.vec2};
    alloc_array([missing expr], 7)[5] = {arr: true, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec3, uv: hxsl.$Checker.vec3};
    alloc_array([missing expr], 7)[6] = {arr: true, dim: [unknown enum variant], iuv: hxsl.$Checker.ivec4, uv: hxsl.$Checker.vec4};
    // <none>@334
    var texDefs = <none>(alloc_array([missing expr], 7));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {kind: [unknown enum variant], size: SConst(0), t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {kind: [unknown enum variant], size: SConst(0), t: [unknown enum variant]};
    // <none>@334
    var bindlessBufDef = <none>(alloc_array([missing expr], 2));
    var gvars = new haxe.ds.StringMap@137();
    // allEnums@16382
    while (allEnums(hxsl.$TGlobal).length > 0) {
      if (allEnums(hxsl.$TGlobal).length <= 0) {
        var g = null;
      }
      g = allEnums(hxsl.$TGlobal).array[0];
      0++;
      switch (g.constructorIndex) {
        default:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            var name = enumConstructor(g);
            // indexOf@5
            var idx = name.indexOf("_", null);
            // substr@8
            var vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            var vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                var vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            var fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            var def = null;
          }
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported global " + string(g))
        case 7:
          // concat@60
          def = genFloat.concat(genFloat2);
        case 8:
          def = genFloat2;
        case 20:
          // concat@60
          def = def.concat(genWithFloat);
        case 21:
          // concat@60
          // concat@60
          // concat@60
          def = def.concat(genWithFloat).concat(genInt2).concat(genWithInt);
        case 23:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "value", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[1] = {name: "min", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "max", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // <none>@334
          var r = <none>(alloc_array([missing expr], 1));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "value", type: t};
            alloc_array([missing expr], 3)[1] = {name: "min", type: t};
            alloc_array([missing expr], 3)[2] = {name: "max", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 3)[0] = {name: "value", type: t};
              alloc_array([missing expr], 3)[1] = {name: "min", type: [unknown enum variant]};
              alloc_array([missing expr], 3)[2] = {name: "max", type: [unknown enum variant]};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 24:
          // alloc_array@333
          // <none>@334
          r = <none>(alloc_array([missing expr], 0));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "x", type: t};
            alloc_array([missing expr], 3)[1] = {name: "y", type: t};
            alloc_array([missing expr], 3)[2] = {name: "a", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 3)[0] = {name: "x", type: t};
              alloc_array([missing expr], 3)[1] = {name: "y", type: t};
              alloc_array([missing expr], 3)[2] = {name: "a", type: [unknown enum variant]};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 25:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "a", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[1] = {name: "x", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "y", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 26:
          // alloc_array@333
          // <none>@334
          r = <none>(alloc_array([missing expr], 0));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "edge", type: t};
            alloc_array([missing expr], 2)[1] = {name: "x", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 2)[0] = {name: "edge", type: [unknown enum variant]};
              alloc_array([missing expr], 2)[1] = {name: "x", type: t};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 27:
          // alloc_array@333
          // <none>@334
          r = <none>(alloc_array([missing expr], 0));
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "edge0", type: t};
            alloc_array([missing expr], 3)[1] = {name: "edge1", type: t};
            alloc_array([missing expr], 3)[2] = {name: "x", type: t};
            // <none>@334
            // push@64
            if (t != [unknown enum variant]) {
              // alloc_array@333
              alloc_array([missing expr], 3)[0] = {name: "edge0", type: [unknown enum variant]};
              alloc_array([missing expr], 3)[1] = {name: "edge1", type: [unknown enum variant]};
              alloc_array([missing expr], 3)[2] = {name: "x", type: t};
              // <none>@334
              // push@64
            }
          }
          def = r;
        case 28:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 29:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "a", type: t};
            alloc_array([missing expr], 2)[1] = {name: "b", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 31:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "a", type: hxsl.$Checker.vec3};
          alloc_array([missing expr], 2)[1] = {name: "b", type: hxsl.$Checker.vec3};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec3};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 32:
          def = genFloat;
        case 33:
          def = def;
        case 34:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 2)[1] = {name: "uv", type: t.uv};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 35:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 3)[1] = {name: "uv", type: t.uv};
            alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 36:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 2)[1] = {name: "pos", type: t.iuv};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 37:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 38:
          // alloc_array@333
          // <none>@334
          while (baseType.length > 0) {
            if (baseType.length <= 0) {
              t = null;
            }
            t = baseType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 39:
          // alloc_array@333
          // <none>@334
          while (baseType.length > 0) {
            if (baseType.length <= 0) {
              t = null;
            }
            t = baseType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 40:
          // alloc_array@333
          // <none>@334
          while (baseType.length > 0) {
            if (baseType.length <= 0) {
              t = null;
            }
            t = baseType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "value", type: t};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 41:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 0:
          def = def;
        case 55:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 56:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: hxsl.$Checker.vec4};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 57:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: hxsl.$Checker.vec3};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 58:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: hxsl.$Checker.vec4};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec3};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 59:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "screenPos", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 60:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 61:
          def = def;
        case 64:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[0] = {args: <none>(alloc_array([missing expr], 2)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[1] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[2] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 2)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          // <none>@334
          alloc_array([missing expr], 4)[3] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 4));
        case 65:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[1] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[2] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 3)[1] = {name: "uv", type: hxsl.$Checker.vec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 4)[3] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 4));
        case 66:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[0] = {args: <none>(alloc_array([missing expr], 2)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[1] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[2] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 2)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          // <none>@334
          alloc_array([missing expr], 8)[3] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec4};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[4] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[5] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[6] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec3};
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 3)[1] = {name: "pos", type: hxsl.$Checker.ivec2};
          alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[7] = {args: <none>(alloc_array([missing expr], 3)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 8));
        case 67:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(1)};
          // <none>@334
          alloc_array([missing expr], 8)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(2)};
          // <none>@334
          alloc_array([missing expr], 8)[1] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(3)};
          // <none>@334
          alloc_array([missing expr], 8)[2] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "channel", type: TChannel(4)};
          // <none>@334
          alloc_array([missing expr], 8)[3] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(1)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[4] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(2)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[5] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(3)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[6] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "channel", type: TChannel(4)};
          alloc_array([missing expr], 2)[1] = {name: "lod", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 8)[7] = {args: <none>(alloc_array([missing expr], 2)), ret: hxsl.$Checker.vec2};
          // <none>@334
          def = <none>(alloc_array([missing expr], 8));
        case 69:
          def = null;
        case 74:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "v", type: t};
            alloc_array([missing expr], 2)[1] = {name: "index", type: [unknown enum variant]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 75:
          // alloc_array@333
          // <none>@334
          while (genType.length > 0) {
            if (genType.length <= 0) {
              t = null;
            }
            t = genType.array[0];
            var i = 0;
            i++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {name: "x", type: t};
            // <none>@334
            if (genIType.length <= i) {
            }
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 77:
          // alloc_array@333
          // <none>@334
          while (reg58.length > 0) {
            if (reg58.length <= 0) {
              t = null;
            }
            t = reg58.array[0];
            i = 0;
            i++;
            // alloc_array@333
            if (genIType.length <= i) {
            }
            alloc_array([missing expr], 1)[0] = {name: "x", type: genIType.array[i]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 80:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "x", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[1] = {name: "y", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "z", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 3)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = {name: "x", type: [unknown enum variant]};
          alloc_array([missing expr], 2)[1] = {name: "y", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 3)[1] = {args: <none>(alloc_array([missing expr], 2)), ret: [unknown enum variant]};
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "x", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 3)[2] = {args: <none>(alloc_array([missing expr], 1)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 3));
        case 81:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 86:
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = {name: "buf", type: TBuffer([unknown enum variant], SConst(0), [unknown enum variant])};
          alloc_array([missing expr], 3)[1] = {name: "index", type: [unknown enum variant]};
          alloc_array([missing expr], 3)[2] = {name: "data", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 3)), ret: [unknown enum variant]};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 68:
          // alloc_array@333
          // <none>@334
          def = <none>(alloc_array([missing expr], 0));
        case 88:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 89:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = {name: "value", type: [unknown enum variant]};
          // <none>@334
          alloc_array([missing expr], 1)[0] = {args: <none>(alloc_array([missing expr], 1)), ret: hxsl.$Checker.vec4};
          // <none>@334
          def = <none>(alloc_array([missing expr], 1));
        case 90:
          def = genSqMat;
        case 91:
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 3)[0] = {name: "tex", type: TSampler(t.dim, t.arr)};
            alloc_array([missing expr], 3)[1] = {name: "pos", type: t.iuv};
            alloc_array([missing expr], 3)[2] = {name: "lod", type: [unknown enum variant]};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 92:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // <none>@334
          while (texDefs.length > 0) {
            if (texDefs.length <= 0) {
              t = null;
            }
            t = texDefs.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "handle", type: [unknown enum variant]};
            alloc_array([missing expr], 2)[1] = {name: "tex", type: TSampler(t.dim, t.arr)};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
        case 93:
          // enumConstructor@16378
          // indexOf@5
          if (enumConstructor(g).indexOf("_", null) > 0) {
            // enumConstructor@16378
            name = enumConstructor(g);
            // indexOf@5
            idx = name.indexOf("_", null);
            // substr@8
            vname = name.substr(0, idx);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            vname = vname.charAt(0).toLowerCase() + vname.substr(1, null);
            // get@532
            vl = gvars.get(vname);
            if (vl == null) {
              // alloc_array@333
              // <none>@334
              vl = <none>(alloc_array([missing expr], 0));
              // set@533
              gvars.set(vname, vl);
            }
            switch (g.constructorIndex) {
              default:
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("Unknown type for global var " + string(g))
                vt = hxsl.$Checker.ivec3;
              case 85:
                vt = [unknown enum variant];
            }
            // substr@8
            fname = name.substr(idx + 1, null);
            // charAt@2
            // toLowerCase@1
            // substr@8
            // __add__@21
            fname = fname.charAt(0).toLowerCase() + fname.substr(1, null);
            // push@64
            def = null;
          }
          // alloc_array@333
          // <none>@334
          while (bindlessBufDef.length > 0) {
            if (bindlessBufDef.length <= 0) {
              var b = null;
            }
            b = bindlessBufDef.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = {name: "handle", type: [unknown enum variant]};
            alloc_array([missing expr], 2)[1] = {name: "buf", type: TBuffer(b.t, b.size, b.kind)};
            // <none>@334
            // push@64
          }
          def = <none>(alloc_array([missing expr], 0));
      }
      if (def != null) {
        // toString@36833
        // set@533
        globals.set(toString(g), {g: g, t: TFun(def)});
      }
    }
    // set@533
    globals.set("vertexID", {g: [unknown enum variant], t: [unknown enum variant]});
    // set@533
    globals.set("instanceID", {g: [unknown enum variant], t: [unknown enum variant]});
    // set@533
    globals.set("fragCoord", {g: [unknown enum variant], t: hxsl.$Checker.vec4});
    // set@533
    globals.set("frontFacing", {g: [unknown enum variant], t: [unknown enum variant]});
    // set@533
    globals.set("barycentrics", {g: [unknown enum variant], t: hxsl.$Checker.vec3});
    if (gvars == null) {
    } else {
      if (gvars. == null) {
        gvars. = gvars;
      }
    }
    while (reg66.keys().hasNext()) {
      var gname = reg66.keys().next();
      vl = gvars.get(reg66.keys().next());
      // alloc_array@333
      // <none>@334
      while (vl.length > 0) {
        if (vl.length <= 0) {
          var v = null;
        }
        v = vl.array[0];
        0++;
      }
    }
    return globals;
  }

  function error(pos: <none>, _: other): Dynamic {
    // t@24944
    return t(msg, pos);
  }

  function check(shader: <none>, _: other): other {
    this.vars = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.inits = <none>(alloc_array([missing expr], 0));
    this.inLoop = false;
    this.inWhile = false;
    // alloc_array@333
    // <none>@334
    var funs = <none>(alloc_array([missing expr], 0));
    // checkExpr@36886
    checkExpr(this, shader, funs, false, false);
    // alloc_array@333
    // <none>@334
    var tfuns = <none>(alloc_array([missing expr], 0));
    while (funs.length > 0) {
      if (funs.length <= 0) {
        var f = null;
      }
      f = funs.array[0];
      0++;
      var pos = f.p;
      f = f.f;
      // alloc_array@333
      // <none>@334
      while (f.args.length > 0) {
        if (f.args.length <= 0) {
          var a = null;
        }
        a = f.args.array[0];
        0++;
        if (a.type == null) {
          // error@36873
        }
        if (a.expr != null) {
          // error@36873
        }
        if (a.kind == null) {
          a.kind = [unknown enum variant];
        }
        if (a.kind != [unknown enum variant]) {
          // error@36873
        }
        if (a.qualifiers.length != 0) {
          // error@36873
        }
      }
      var args = <none>(alloc_array([missing expr], 0));
      if (f.name != null) {
        if (f.name.length == 8) {
        }
      }
      if (f.name.length != 0) {
        if (f.name != null) {
          if (f.name.length == 4) {
          }
        }
      }
      if (f.name.length != 0) {
        if (f.name != null) {
          if (f.name.length == 6) {
          }
        }
      }
      if (f.name.length != 0) {
        if (false) {
        }
        var kind = [unknown enum variant];
        kind = [unknown enum variant];
        kind = [unknown enum variant];
      }
      kind = [unknown enum variant];
      if (args.length != 0) {
        if (kind != [unknown enum variant]) {
        }
      }
      while (args.length > 0) {
        if (args.length <= 0) {
          a = null;
        }
        a = args.array[0];
        0++;
      }
      if (f.ret == null) {
      }
      alloc_array([missing expr], 0)[0] = {args: a.qualifiers, ret: f.ret};
      if (f.ret == null) {
      }
      if (false) {
      }
    }
    while (tfuns.length > 0) {
      var i = 0;
      i++;
      if (tfuns.length <= i) {
      }
      if (funs.length <= i) {
      }
    }
    while (this.inits.length > 0) {
      if (this.inits.length <= 0) {
        i = null;
      }
      i = this.inits.array[0];
      0++;
      if (i.v.kind == [unknown enum variant]) {
      }
    }
    if (args.length > 0) {
      // alloc_array@333
      // <none>@334
      alloc_array([missing expr], 0)[0] = {args: <none>(alloc_array([missing expr], 0)), ret: [unknown enum variant]};
      var fv = new hxsl.TVar@438(allocVarId(), "__init__consts__", TFun(<none>(alloc_array([missing expr], 0))), [unknown enum variant], null, null);
      if (false) {
        if (args.length <= 0) {
        }
      }
      // alloc_array@333
      // <none>@334
      if (args.length <= 0) {
      }
    }
    var vars = [missing expr];
    // closure : <none>@36897
    if ((v1: hxsl.TVar, v2: hxsl.TVar) -> {
      if (0 > v1.id) {
      }
      if (0 > v2.id) {
      }
      return v1.id - v2.id;
    } == null) {
    } else {
      // closure : <none>@36898
    }
    return {funs: tfuns, name: name, vars: vars};
  }

  function saveVars(): haxe.ds.StringMap {
    var old = new haxe.ds.StringMap@137();
    // keys@536
    var v = this.vars.keys();
    while (v.hasNext()) {
      v = v.next();
      // get@532
      // set@533
      old.set(v, this.vars.get(v));
    }
    return old;
  }

  function typeFun(e: other, _: other) {
    // saveVars@36877
    var old = this.saveVars();
    while (f.args.length > 0) {
      if (f.args.length <= 0) {
        var a = null;
      }
      a = f.args.array[0];
      0++;
      // set@533
      this.vars.set(a.name, a);
    }
    this.curFun = f;
    // typeExpr@36884
    f.expr = this.typeExpr(e, [unknown enum variant]);
    this.vars = old;
  }

  function tryUnify(t2: other, _: other): Bool {
    // type_enum_eq@16377
    if (type_enum_eq(t1, t2)) {
      return true;
    }
    switch (t1.constructorIndex) {
      case 5:
        if (t2.constructorIndex == 5) {
          var s2 = t2.0;
          t2 = t2.1;
          t1 = t1.1;
          var s1 = t1.0;
          if (s1 == s2) {
            if (t1 == t2) {
              return true;
            }
          }
        }
      case 10:
        if (t2.constructorIndex == 10) {
          var dim2 = t2.0;
          var arr2 = t2.1;
          var arr1 = t1.1;
          var dim1 = t1.0;
          if (dim1 == dim2) {
          }
          if (arr1 == arr2) {
          }
          return false;
        }
      case 11:
        if (t2.constructorIndex == 11) {
          dim2 = t2.0;
          arr2 = t2.1;
          var chans2 = t2.2;
          var chans1 = t1.2;
          arr1 = t1.1;
          dim1 = t1.0;
          if (dim1 == dim2) {
            if (arr1 == arr2) {
            }
          }
          if (chans1 == chans2) {
          }
          return false;
        }
      case 15:
        if (t2.constructorIndex == 15) {
          t2 = t2.0;
          var size2 = t2.1;
          var size1 = t1.1;
          t1 = t1.0;
          switch (size1.constructorIndex) {
            default:
              return false;
              if (size2.constructorIndex == 0) {
                var b = size2.0;
                var a = size1.0;
                if (a != b) {
                  return false;
                }
              } else {
                return false;
              }
            case 1:
              if (size2.constructorIndex == 1) {
                var v2 = size2.0;
                var v1 = size1.0;
                if (v1 != v2) {
                  return false;
                }
              } else {
                return false;
              }
          }
          // tryUnify@36879
          return this.tryUnify(t1, t2);
        }
      case 17:
        if (t2.constructorIndex == 17) {
          var n2 = t2.0;
          var n1 = t1.0;
          if (n1 == n2) {
            return true;
          }
        }
    }
    return false;
  }

  function unify(t2: other, p: other, _: other) {
    // tryUnify@36879
    if (!this.tryUnify(t1, t2)) {
      // toString@26438
      // __add__@21
      // toString@26438
      // __add__@21
      // error@36873
    }
  }

  function unifyExpr(t: hxsl.TExpr, _: other) {
    // tryUnify@36879
    if (!this.tryUnify(e.t, t)) {
      if (e.t == [unknown enum variant]) {
        if (t == [unknown enum variant]) {
          // toFloat@36895
          this.toFloat(e);
          return;
        }
      }
      // toString@26438
      // __add__@21
      // toString@26438
      // __add__@21
      // error@36873
    }
  }

  function checkWrite(_: hxsl.TExpr) {
    switch (e.e.constructorIndex) {
      case 1:
        var v = e.e.0;
        switch (v.kind.constructorIndex) {
          case 2:
            switch (v.type.constructorIndex) {
              case 11:
              case 16:
                switch (v.type.2.constructorIndex) {
                  case 2:
                }
            }
            if (true) {
              return;
            }
          case 4:
            if (v.qualifiers != null) {
              // indexOf@75
            }
            if (0 > v.qualifiers.indexOf([unknown enum variant], null)) {
              return;
            }
            switch (v.type.constructorIndex) {
              case 11:
              case 16:
                switch (v.type.2.constructorIndex) {
                  case 2:
                }
            }
            if (true) {
              return;
            }
          case 3:
            return;
        }
      case 9:
        e = e.e.0;
        // checkWrite@36882
        this.checkWrite(e);
        return;
        e = e.e.0;
        // checkWrite@36882
        this.checkWrite(e);
        return;
        e = e.e.0;
        // checkWrite@36882
        this.checkWrite(e);
        return;
    }
    // error@36873
  }

  function typeWith(t: other, _: other): hxsl.TExpr {
    if (t == null) {
      // typeExpr@36884
      return this.typeExpr(e, [unknown enum variant]);
    }
    // typeExpr@36884
    e = this.typeExpr(e, With(t));
    // unifyExpr@36881
    this.unifyExpr(e, t);
    return e;
  }

  function typeExpr(with: other, _: other): hxsl.TExpr {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var type = <none>(alloc_array([missing expr], 1));
    switch (e.expr.constructorIndex) {
      case 0:
        var c = e.expr.0;
        switch (c.constructorIndex) {
          case 0:
          case 1:
          case 2:
            var i = c.0;
            if (with.constructorIndex == 3) {
              if (with.0.constructorIndex == 3) {
                c = CFloat(i);
              }
            }
          case 3:
          case 4:
        }
        if (type.length <= 0) {
          // __expand@84
          type.__expand(0);
        }
        type.array[0] = [unknown enum variant];
        var ed = TConst(c);
      case 1:
        var name = e.expr.0;
        // get@532
        var v = this.vars.get(name);
        ed = if (v != null) {
          if (name != null) {
            if (name.length == 8) {
              // string_compare@2484
            }
          }
          if (string_compare(name.bytes, "fragment", name.length) != 0) {
            if (name != null) {
              if (name.length == 4) {
                // string_compare@2484
              }
            }
            if (string_compare(name.bytes, "main", name.length) != 0) {
              if (name != null) {
                if (name.length == 6) {
                  // string_compare@2484
                }
              }
            }
          }
          var canCall = if (string_compare(name.bytes, "vertex", name.length) != 0) {
            // startsWith@15800
            !startsWith(name, "__init__");
          } else {
            false;
          };
          if (!canCall) {
            // error@36873
          }
          if (type.length <= 0) {
            // __expand@84
            type.__expand(0);
          }
          type.array[0] = v.type;
          TVar(v);
        } else {
          // get@532
          var g = this.globals.get(name);
          if (g != null) {
          }
          if (g.g != null) {
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = g.t;
            TGlobal(g.g);
          } else {
            if (name == "PI") {
              if (type.length <= 0) {
                // __expand@84
                type.__expand(0);
              }
              type.array[0] = [unknown enum variant];
              TConst(CFloat($Math.PI));
            } else {
              // __add__@21
              // __add__@21
              // error@36873
              this.error("Unknown identifier '" + name + "'", e.pos);
            };
          };
        };
      case 2:
        e = e.expr.0;
        // typeExpr@36884
        e = this.typeExpr(e, with);
        if (type.length <= 0) {
          // __expand@84
          type.__expand(0);
        }
        type.array[0] = e.t;
        ed = TParenthesis(e);
      case 3:
        var e1 = e.expr.0;
        var f = e.expr.1;
        if (e1.expr.constructorIndex == 1) {
          name = e1.expr.0;
          f = f;
          // get@532
          if (this.vars.get(name) == null) {
            // get@532
            if (this.globals.get(name) != null) {
              // get@532
            }
          }
          if (this.globals.get(name).g == null) {
            // get@532
            if (this.globals.get(name).t.constructorIndex == 13) {
              var vl = this.globals.get(name).t.0;
              while (vl.length > 0) {
                if (vl.length <= 0) {
                  v = null;
                }
                v = vl.array[0];
                0++;
                if (v.name == f) {
                  // charAt@2
                  // toUpperCase@0
                  // substr@8
                  // __add__@21
                  // __add__@21
                  // charAt@2
                  // toUpperCase@0
                  // __add__@21
                  // substr@8
                  // __add__@21
                  g = name.charAt(0).toUpperCase() + name.substr(1, null) + "_" + f.charAt(0).toUpperCase() + f.substr(1, null);
                  return new hxsl.TExpr@506(TGlobal(vl.array[0]), v.type, e.pos);
                }
              }
              // __add__@21
              // alloc_array@333
              // <none>@334
              while (vl.length > 0) {
                if (vl.length <= 0) {
                  v = null;
                }
                v = vl.array[0];
                0++;
                // push@64
              }
              // join@61
              // __add__@21
              // error@36873
              ed = this.error(name + " field should be " + <none>(alloc_array([missing expr], 0)).join("|"), e.pos);
            } else {
              // thrown@23
              throw thrown("assert")
            }
          } else {
            // typeExpr@36884
            e1 = this.typeExpr(e1, [unknown enum variant]);
            // fieldAccess@36891
            var ef = fieldAccess(this, e1, f, with, e.pos);
            if (ef == null) {
              // toString@26438
              // __add__@21
              // __add__@21
              // __add__@21
              // error@36873
            }
            switch (ef.constructorIndex) {
              case 0:
                ef = ef.0;
                if (type.length <= 0) {
                  // __expand@84
                  type.__expand(0);
                }
                type.array[0] = ef.t;
                ed = ef.e;
              case 1:
                // error@36873
                ed = this.error("Global function must be called immediately", e.pos);
            }
          }
        } else {
          // typeExpr@36884
          e1 = this.typeExpr(e1, [unknown enum variant]);
          // fieldAccess@36891
          ef = fieldAccess(this, e1, f, with, e.pos);
          if (ef == null) {
            // toString@26438
            // __add__@21
            // __add__@21
            // __add__@21
            // error@36873
          }
          switch (ef.constructorIndex) {
            case 0:
              ef = ef.0;
              if (type.length <= 0) {
                // __expand@84
                type.__expand(0);
              }
              type.array[0] = ef.t;
              ed = ef.e;
            case 1:
              // error@36873
              ed = this.error("Global function must be called immediately", e.pos);
          }
        }
      case 4:
        var op = e.expr.0;
        e1 = e.expr.1;
        var e2 = e.expr.2;
        // typeExpr@36884
        e1 = this.typeExpr(e1, [unknown enum variant]);
        // typeExpr@36884
        e2 = this.typeExpr(e2, With(e1.t));
        switch (op.constructorIndex) {
          default:
            // typeBinop@36896
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = typeBinop(this, op, e1, e2, e.pos);
          case 4:
            // checkWrite@36882
            this.checkWrite(e1);
            // unify@36880
            this.unify(e2.t, e1.t, e2.p);
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = e1.t;
          case 20:
            op = op.0;
            // checkWrite@36882
            this.checkWrite(e1);
            // typeBinop@36896
            // unify@36880
            this.unify(typeBinop(this, op, e1, e2, e.pos), e1.t, e2.p);
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = e1.t;
        }
        ed = TBinop(op, e1, e2);
      case 5:
        op = e.expr.0;
        e1 = e.expr.1;
        // typeExpr@36884
        e1 = this.typeExpr(e1, [unknown enum variant]);
        switch (op.constructorIndex) {
          default:
            // error@36873
            ed = this.error("Operation non supported", e.pos);
          case 0:
            switch (e1.t.constructorIndex) {
              default:
                // toString@26438
                // __add__@21
                // error@36873
              case 1:
            }
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = [unknown enum variant];
            if (op == [unknown enum variant]) {
            }
            ed = TBinop(OpAssignOp([unknown enum variant]), e1, new hxsl.TExpr@506(TConst(CInt(1)), [unknown enum variant], e1.p));
          case 2:
            // unifyExpr@36881
            this.unifyExpr(e1, [unknown enum variant]);
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = [unknown enum variant];
            ed = TUnop(op, e1);
          case 3:
            switch (e1.t.constructorIndex) {
              default:
                // toString@26438
                // __add__@21
                // error@36873
              case 1:
              case 5:
                switch (e1.t.1.constructorIndex) {
                  default:
                    // toString@26438
                    // __add__@21
                    // error@36873
                  case 0:
                }
            }
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = e1.t;
            ed = TUnop(op, e1);
        }
      case 6:
        e1 = e.expr.0;
        if (e1.expr.constructorIndex == 3) {
          if (e1.expr.0.expr.constructorIndex == 1) {
            if (e1.expr.0.expr.0 == "Syntax") {
              var target = e1.expr.1;
              var args = e.expr.1;
              if (args.length == 0) {
                // __add__@21
                // __add__@21
                // error@36873
              }
              if (args.length <= 0) {
              }
              code = if (args.array[0].expr.constructorIndex == 0) {
                if (args.array[0].expr.0.constructorIndex == 4) {
                  var code = args.array[0].expr.0.0;
                  code;
                } else {
                  // __add__@21
                  // __add__@21
                  if (args.length <= 0) {
                  }
                  // error@36873
                  this.error("Syntax." + target + " should have a string as first argument", args.array[0].pos);
                };
              } else {
                // __add__@21
                // __add__@21
                if (args.length <= 0) {
                }
                // error@36873
                this.error("Syntax." + target + " should have a string as first argument", args.array[0].pos);
              };
              // alloc_array@333
              // <none>@334
              var sargs = <none>(alloc_array([missing expr], 0));
              while (args.length > 1) {
                i = 1;
                i++;
                if (args.length <= i) {
                  var arg = null;
                }
                arg = args.array[i];
                if (arg.expr.constructorIndex == 20) {
                  var flags = arg.expr.0;
                  var flaggedArg = arg.expr.2;
                  if (flags != null) {
                    if (flags.length == 1) {
                      // string_compare@2484
                    }
                  }
                  if (string_compare(flags.bytes, "r", flags.length) != 0) {
                    if (flags != null) {
                      if (flags.length == 2) {
                        // string_compare@2484
                      }
                    }
                    if (string_compare(flags.bytes, "rw", flags.length) != 0) {
                      if (flags != null) {
                        if (flags.length == 1) {
                          // string_compare@2484
                        }
                      }
                      if (string_compare(flags.bytes, "w", flags.length) != 0) {
                        // __add__@21
                        // __add__@21
                        // error@36873
                      }
                    }
                  }
                  // typeExpr@36884
                  if (flags != null) {
                    if (flags.length == 1) {
                      // string_compare@2484
                    }
                  }
                  if (string_compare(flags.bytes, "r", flags.length) != 0) {
                    if (flags != null) {
                      if (flags.length == 2) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(flags.bytes, "rw", flags.length) != 0) {
                    if (flags != null) {
                      if (flags.length == 1) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(flags.bytes, "w", flags.length) != 0) {
                    // thrown@23
                    throw thrown("assert")
                  }
                  // push@64
                }
                // __add__@21
                // __add__@21
                // error@36873
              }
              return new hxsl.TExpr@506(TSyntax(target, code, sargs), [unknown enum variant], e.pos);
            }
            args = args;
            // closure capture
            <construct0>().0 = e;
            // closure capture
            <construct0>().1 = type;
            // closure capture
            <construct0>().2 = this;
            // closure capture
            <construct0>().3 = args;
            // closure : <none>@36902
            var makeCall = (e1: other, _: hxsl.TExpr) -> {
              if (reg1.t.constructorIndex == 14) {
                var variants = reg1.t.0;
                // unifyCallParams@36894
                var e = unifyCallParams(e1.2, reg1, e1.3, variants, e1.0.pos);
                if (e1.1.length <= 0) {
                  // __expand@84
                  e1.1.__expand(0);
                }
                e1.1.array[0] = e.t;
                return e.e;
              }
              // toString@26438
              // __add__@21
              // error@36873
              return e1.2.error(toString(reg1.t) + " cannot be called", e1.0.pos);
            };
            if (e1.expr.constructorIndex == 3) {
              e1 = e1.expr.0;
              f = e1.expr.1;
              // typeExpr@36884
              e1 = this.typeExpr(e1, [unknown enum variant]);
              // fieldAccess@36891
              ef = fieldAccess(this, e1, f, with, e.pos);
              if (ef == null) {
                // toString@26438
                // __add__@21
                // __add__@21
                // __add__@21
                // error@36873
              }
              switch (ef.constructorIndex) {
                case 0:
                  ef = ef.0;
                  ed = makeCall(ef);
                case 1:
                  g = ef.0;
                  arg = ef.1;
                  var variants = ef.2;
                  var eg = new hxsl.TExpr@506(TGlobal(g), TFun(variants), e1.p);
                  ed = if (variants.length == 0) {
                    // alloc_array@333
                    // <none>@334
                    args = <none>(alloc_array([missing expr], 0));
                    while (args.length > 0) {
                      if (args.length <= 0) {
                        var a = null;
                      }
                      a = args.array[0];
                      0++;
                      // typeExpr@36884
                      // push@64
                    }
                    // unshift@71
                    args.unshift(arg);
                    // specialGlobal@36893
                    e = specialGlobal(this, g, eg, args, e.pos);
                    if (type.length <= 0) {
                      // __expand@84
                      type.__expand(0);
                    }
                    type.array[0] = e.t;
                    e.e;
                  } else {
                    // unifyCallParams@36894
                    e = unifyCallParams(this, eg, args, variants, e.pos);
                    if (e.e.constructorIndex == 8) {
                      if (eg.t.constructorIndex == 14) {
                        if (eg.t.0.length == 1) {
                          f = if (eg.t.0.length <= 0) {
                            null;
                          } else {
                            eg.t.0.array[0];
                          };
                          args = e.e.1;
                          // unshift@71
                          args.unshift(arg);
                          // unshift@71
                          f.args.unshift({name: "_", type: arg.t});
                        } else {
                          // thrown@23
                          throw thrown("assert")
                        }
                      } else {
                        // thrown@23
                        throw thrown("assert")
                      }
                    } else {
                      // thrown@23
                      throw thrown("assert")
                    }
                    if (type.length <= 0) {
                      // __expand@84
                      type.__expand(0);
                    }
                    type.array[0] = e.t;
                    e.e;
                  };
              }
            } else {
              // typeExpr@36884
              ed = makeCall(this.typeExpr(e1, [unknown enum variant]));
            }
          } else {
            args = args;
            // closure capture
            <construct0>().0 = e;
            // closure capture
            <construct0>().1 = type;
            // closure capture
            <construct0>().2 = this;
            // closure capture
            <construct0>().3 = args;
            // closure : <none>@36903
            makeCall = (e1: other, _: hxsl.TExpr) -> {
              if (reg1.t.constructorIndex == 14) {
                var variants = reg1.t.0;
                // unifyCallParams@36894
                var e = unifyCallParams(e1.2, reg1, e1.3, variants, e1.0.pos);
                if (e1.1.length <= 0) {
                  // __expand@84
                  e1.1.__expand(0);
                }
                e1.1.array[0] = e.t;
                return e.e;
              }
              // toString@26438
              // __add__@21
              // error@36873
              return e1.2.error(toString(reg1.t) + " cannot be called", e1.0.pos);
            };
            if (e1.expr.constructorIndex == 3) {
              e1 = e1.expr.0;
              f = e1.expr.1;
              // typeExpr@36884
              e1 = this.typeExpr(e1, [unknown enum variant]);
              // fieldAccess@36891
              ef = fieldAccess(this, e1, f, with, e.pos);
              if (ef == null) {
                // toString@26438
                // __add__@21
                // __add__@21
                // __add__@21
                // error@36873
              }
              switch (ef.constructorIndex) {
                case 0:
                  ef = ef.0;
                  ed = makeCall(ef);
                case 1:
                  g = ef.0;
                  arg = ef.1;
                  variants = ef.2;
                  eg = new hxsl.TExpr@506(TGlobal(g), TFun(variants), e1.p);
                  ed = if (variants.length == 0) {
                    // alloc_array@333
                    // <none>@334
                    args = <none>(alloc_array([missing expr], 0));
                    while (args.length > 0) {
                      if (args.length <= 0) {
                        a = null;
                      }
                      a = args.array[0];
                      0++;
                      // typeExpr@36884
                      // push@64
                    }
                    // unshift@71
                    args.unshift(arg);
                    // specialGlobal@36893
                    e = specialGlobal(this, g, eg, args, e.pos);
                    if (type.length <= 0) {
                      // __expand@84
                      type.__expand(0);
                    }
                    type.array[0] = e.t;
                    e.e;
                  } else {
                    // unifyCallParams@36894
                    e = unifyCallParams(this, eg, args, variants, e.pos);
                    if (e.e.constructorIndex == 8) {
                      if (eg.t.constructorIndex == 14) {
                        if (eg.t.0.length == 1) {
                          f = if (eg.t.0.length <= 0) {
                            null;
                          } else {
                            eg.t.0.array[0];
                          };
                          args = e.e.1;
                          // unshift@71
                          args.unshift(arg);
                          // unshift@71
                          f.args.unshift({name: "_", type: arg.t});
                        } else {
                          // thrown@23
                          throw thrown("assert")
                        }
                      } else {
                        // thrown@23
                        throw thrown("assert")
                      }
                    } else {
                      // thrown@23
                      throw thrown("assert")
                    }
                    if (type.length <= 0) {
                      // __expand@84
                      type.__expand(0);
                    }
                    type.array[0] = e.t;
                    e.e;
                  };
              }
            } else {
              // typeExpr@36884
              ed = makeCall(this.typeExpr(e1, [unknown enum variant]));
            }
          }
        } else {
          args = args;
          // closure capture
          <construct0>().0 = e;
          // closure capture
          <construct0>().1 = type;
          // closure capture
          <construct0>().2 = this;
          // closure capture
          <construct0>().3 = args;
          // closure : <none>@36904
          makeCall = (e1: other, _: hxsl.TExpr) -> {
            if (reg1.t.constructorIndex == 14) {
              var variants = reg1.t.0;
              // unifyCallParams@36894
              var e = unifyCallParams(e1.2, reg1, e1.3, variants, e1.0.pos);
              if (e1.1.length <= 0) {
                // __expand@84
                e1.1.__expand(0);
              }
              e1.1.array[0] = e.t;
              return e.e;
            }
            // toString@26438
            // __add__@21
            // error@36873
            return e1.2.error(toString(reg1.t) + " cannot be called", e1.0.pos);
          };
          if (e1.expr.constructorIndex == 3) {
            e1 = e1.expr.0;
            f = e1.expr.1;
            // typeExpr@36884
            e1 = this.typeExpr(e1, [unknown enum variant]);
            // fieldAccess@36891
            ef = fieldAccess(this, e1, f, with, e.pos);
            if (ef == null) {
              // toString@26438
              // __add__@21
              // __add__@21
              // __add__@21
              // error@36873
            }
            switch (ef.constructorIndex) {
              case 0:
                ef = ef.0;
                ed = makeCall(ef);
              case 1:
                g = ef.0;
                arg = ef.1;
                variants = ef.2;
                eg = new hxsl.TExpr@506(TGlobal(g), TFun(variants), e1.p);
                ed = if (variants.length == 0) {
                  // alloc_array@333
                  // <none>@334
                  args = <none>(alloc_array([missing expr], 0));
                  while (args.length > 0) {
                    if (args.length <= 0) {
                      a = null;
                    }
                    a = args.array[0];
                    0++;
                    // typeExpr@36884
                    // push@64
                  }
                  // unshift@71
                  args.unshift(arg);
                  // specialGlobal@36893
                  e = specialGlobal(this, g, eg, args, e.pos);
                  if (type.length <= 0) {
                    // __expand@84
                    type.__expand(0);
                  }
                  type.array[0] = e.t;
                  e.e;
                } else {
                  // unifyCallParams@36894
                  e = unifyCallParams(this, eg, args, variants, e.pos);
                  if (e.e.constructorIndex == 8) {
                    if (eg.t.constructorIndex == 14) {
                      if (eg.t.0.length == 1) {
                        f = if (eg.t.0.length <= 0) {
                          null;
                        } else {
                          eg.t.0.array[0];
                        };
                        args = e.e.1;
                        // unshift@71
                        args.unshift(arg);
                        // unshift@71
                        f.args.unshift({name: "_", type: arg.t});
                      } else {
                        // thrown@23
                        throw thrown("assert")
                      }
                    } else {
                      // thrown@23
                      throw thrown("assert")
                    }
                  } else {
                    // thrown@23
                    throw thrown("assert")
                  }
                  if (type.length <= 0) {
                    // __expand@84
                    type.__expand(0);
                  }
                  type.array[0] = e.t;
                  e.e;
                };
            }
          } else {
            // typeExpr@36884
            ed = makeCall(this.typeExpr(e1, [unknown enum variant]));
          }
        }
      case 7:
        var el = e.expr.0;
        // saveVars@36877
        var old = this.saveVars();
        // copy@78
        el = el.copy();
        // alloc_array@333
        // <none>@334
        var tl = <none>(alloc_array([missing expr], 0));
        // propagate@36885
        with = this.propagate(with);
        if (el.length == 0) {
          if (with != [unknown enum variant]) {
            // error@36873
          }
        }
        while (true) {
          // shift@66
          e = el.shift();
          if (e == null) {
            break;
          }
          if (e.expr.constructorIndex == 8) {
            vl = e.expr.0;
            if (vl.length > 1) {
              // shift@66
              var v0 = vl.shift();
              // unshift@71
              el.unshift(e);
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = v0;
              // <none>@334
              e = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: e.pos};
            }
          }
          if (e.expr.constructorIndex == 8) {
            var ew = [unknown enum variant];
          }
          if (el.length == 0) {
            ew = with;
          }
          ew = [unknown enum variant];
          // typeExpr@36884
          var et = this.typeExpr(e, ew);
          if (el.length != 0) {
            // hasSideEffect@26440
            if (!hasSideEffect(et)) {
              this.warning("This expression has no side effect", e.pos);
            }
          }
          // push@64
        }
        this.vars = old;
        if (ew == [unknown enum variant]) {
        } else {
          if (tl.length <= tl.length - 1) {
          }
        }
        if (type.length <= 0) {
          // __expand@84
          type.__expand(0);
        }
        type.array[0] = tl.array[tl.length - 1].t;
        ed = TBlock(tl);
      case 8:
        vl = e.expr.0;
        if (ew != [unknown enum variant]) {
          // error@36873
        }
        if (vl.length != 1) {
          // thrown@23
          throw thrown("assert")
        }
        v = if (vl.length <= 0) {
          null;
        } else {
          vl.array[0];
        };
        if (v.kind == null) {
          v.kind = [unknown enum variant];
        }
        if (v.kind != [unknown enum variant]) {
          // error@36873
        }
        if (v.qualifiers.length != 0) {
          // error@36873
        }
        if (vl.length <= 0) {
        }
        // makeVar@36888
        var tv = this.makeVar(vl.array[0], e.pos, null);
        var init = if (v.expr == null) {
          null;
        } else {
          // typeWith@36883
          this.typeWith(v.expr, tv.type);
        };
        if (tv.type == null) {
          if (init == null) {
            // error@36873
          }
          tv.type = init.t;
        }
        // set@533
        this.vars.set(tv.name, tv);
        if (type.length <= 0) {
          // __expand@84
          type.__expand(0);
        }
        type.array[0] = [unknown enum variant];
        ed = TVarDecl(tv, init);
      case 9:
        // error@36873
        ed = this.error("Local functions not supported", e.pos);
      case 10:
        var cond = e.expr.0;
        e1 = e.expr.1;
        e2 = e.expr.2;
        // propagate@36885
        with = this.propagate(ew);
        // typeWith@36883
        cond = this.typeWith(cond, [unknown enum variant]);
        // typeExpr@36884
        e1 = this.typeExpr(e1, with);
        e2 = if (e2 == null) {
          null;
        } else {
          // typeExpr@36884
          this.typeExpr(e2, with);
        };
        ed = if (with == [unknown enum variant]) {
          if (type.length <= 0) {
            // __expand@84
            type.__expand(0);
          }
          type.array[0] = [unknown enum variant];
          TIf(cond, e1, e2);
        } else {
          if (e2 == null) {
            // error@36873
          }
          // tryUnify@36879
          if (this.tryUnify(e1.t, e2.t)) {
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = e1.t;
          } else {
            // unifyExpr@36881
            this.unifyExpr(e2, e1.t);
            if (type.length <= 0) {
              // __expand@84
              type.__expand(0);
            }
            type.array[0] = e2.t;
          }
          TIf(cond, e1, e2);
        };
      case 11:
        if (type.length <= 0) {
          // __expand@84
          type.__expand(0);
        }
        type.array[0] = [unknown enum variant];
        ed = [unknown enum variant];
      case 12:
        v = e.expr.0;
        var it = e.expr.1;
        var block = e.expr.2;
        if (type.length <= 0) {
          // __expand@84
          type.__expand(0);
        }
        type.array[0] = [unknown enum variant];
        // typeExpr@36884
        it = this.typeExpr(it, [unknown enum variant]);
        ed = if (it.t.constructorIndex == 15) {
          var t = it.t.0;
          v = new hxsl.TVar@438(allocVarId(), v, t, [unknown enum variant], null, null);
          old = this.error("Missing else", e.pos);
          var oldL = this.inLoop;
          this.inLoop = true;
          this.inLoop = oldL;
          if (old == null) {
          }
          TFor(v, it, e1);
        } else {
          this.error("Missing else", e.pos);
        };
      case 13:
        e1 = e.expr.0;
        if (e1 == null) {
        }
        if (this.curFun.ret == [unknown enum variant]) {
        }
        if (false != false) {
        }
        if (e1 == null) {
          e = null;
        }
        if (type.length <= 0) {
        }
        type.array[0] = [unknown enum variant];
        ed = TReturn(e);
      case 14:
        if (!this.inLoop) {
        }
        if (type.length <= 0) {
        }
        type.array[0] = [unknown enum variant];
        ed = [unknown enum variant];
      case 15:
        if (!this.inLoop) {
        }
        if (type.length <= 0) {
        }
        type.array[0] = [unknown enum variant];
        ed = [unknown enum variant];
      case 16:
        e1 = e.expr.0;
        e2 = e.expr.1;
        switch (e.t.constructorIndex) {
          case 5:
            t = e.t.1;
            if (type.length <= 0) {
            }
            type.array[0] = e.t;
          case 6:
            if (type.length <= 0) {
            }
            type.array[0] = hxsl.$Checker.vec3;
          case 7:
            if (type.length <= 0) {
            }
            type.array[0] = hxsl.$Checker.vec4;
          case 12:
            if (type.length <= 0) {
            }
            type.array[0] = hxsl.$Checker.vec2;
          case 15:
            t = e.t.0;
            var size = e.t.1;
            if (size.constructorIndex == 0) {
              if (e1.e.constructorIndex == 0) {
                if (e1.e.0.constructorIndex == 2) {
                  i = e1.e.0.0;
                  v = size.0;
                  if (v <= i) {
                  } else {
                    if (0 > i) {
                    }
                  }
                }
              }
            } else {
              if (e1.e.constructorIndex == 0) {
                if (e1.e.0.constructorIndex == 2) {
                  i = e1.e.0.0;
                  if (0 > i) {
                  }
                }
              }
            }
            if (type.length <= 0) {
            }
            type.array[0] = t;
          case 16:
            t = e.t.0;
            size = e.t.1;
            switch (e.t.2.constructorIndex) {
              default:
                if (type.length <= 0) {
                }
                type.array[0] = t;
              case 0:
                if (size.constructorIndex == 0) {
                  if (e1.e.constructorIndex == 0) {
                    if (e1.e.0.constructorIndex == 2) {
                      i = e1.e.0.0;
                      v = size.0;
                      if (v <= i) {
                      } else {
                        if (0 > i) {
                        }
                      }
                    }
                  }
                } else {
                  if (e1.e.constructorIndex == 0) {
                    if (e1.e.0.constructorIndex == 2) {
                      i = e1.e.0.0;
                      if (0 > i) {
                      }
                    }
                  }
                }
                if (type.length <= 0) {
                }
                type.array[0] = t;
            }
        }
        ed = TArray(e, e1);
      case 17:
        el = e.expr.0;
        if (el.length == 0) {
        }
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
        }
        el = v.qualifiers;
        if (el.length <= 0) {
        }
        t = el.array[0].t;
        while (el.length > 1) {
          i = 1;
          i++;
          if (el.length <= i) {
          }
        }
        if (type.length <= 0) {
        }
        type.array[0] = TArray(t, SConst(el.length));
        ed = TArrayDecl(el);
      case 18:
        e = e.expr.0;
        var cases = e.expr.1;
        var def = e.expr.2;
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              v = null;
            }
            v = c.values.array[0];
            0++;
          }
          // typeExpr@36884
        }
        if (def == null) {
          def = null;
        }
        if (type.length <= 0) {
        }
        type.array[0] = [unknown enum variant];
        ed = TSwitch(el.array[i], el, def);
      case 19:
        cond = e.expr.0;
        var loop = e.expr.1;
        var normalWhile = e.expr.2;
        if (type.length <= 0) {
        }
        type.array[0] = [unknown enum variant];
        oldL = this.inLoop;
        var oldW = this.inWhile;
        this.inLoop = true;
        this.inWhile = true;
        this.inLoop = oldL;
        this.inWhile = oldW;
        ed = TWhile(el.array[i], def, normalWhile);
      case 20:
        name = e.expr.0;
        args = e.expr.1;
        e = e.expr.2;
        if (type.length <= 0) {
        }
        type.array[0] = el.array[i].t;
        while (args.length > 0) {
          if (args.length <= 0) {
            c = null;
          }
          c = args.array[0];
          0++;
          switch (c.expr.constructorIndex) {
            case 0:
              c = c.expr.0;
            case 1:
              i = c.expr.0;
          }
        }
        ed = TMeta(name, el, el.array[i]);
    }
    if (type.length <= 0) {
    }
    if (type.array[0] == null) {
      throw type.array[0]
    }
    if (type.length <= 0) {
    }
    return new hxsl.TExpr@506(ed, type.array[0], e.pos);
  }

  function propagate(_: other): other {
    if (with.constructorIndex == 2) {
      return [unknown enum variant];
    }
    return with;
  }

  function checkExpr(funs: other, isImport: hl.types.ArrayObj, isExtends: Bool, _: Bool) {
    switch (e.expr.constructorIndex) {
      default:
        // error@36873
      case 6:
        if (e.expr.0.expr.constructorIndex == 1) {
          if (e.expr.0.expr.0 != null) {
            if (e.expr.0.expr.0.length == 7) {
              // string_compare@2484
            }
          }
          if (string_compare(e.expr.0.expr.0.bytes, "extends", e.expr.0.expr.0.length) != 0) {
            if (e.expr.0.expr.0 != null) {
              if (e.expr.0.expr.0.length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(e.expr.0.expr.0.bytes, "import", e.expr.0.expr.0.length) != 0) {
            // error@36873
          } else {
            if (e.expr.1.length == 1) {
              e = if (e.expr.1.length <= 0) {
                null;
              } else {
                e.expr.1.array[0];
              };
              // alloc_array@333
              // <none>@334
              var path = <none>(alloc_array([missing expr], 0));
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = null;
              // <none>@334
              var loop = <none>(alloc_array([missing expr], 1));
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = path;
              // closure capture
              <construct0>().2 = loop;
              // closure : <none>@36905
              if (loop.length <= 0) {
                // __expand@84
                loop.__expand(0);
              }
              loop.array[0] = (e: other, _: other) -> {
                switch (reg1.expr.constructorIndex) {
                  default:
                    // error@36873
                  case 0:
                    if (reg1.expr.0.constructorIndex == 4) {
                      var s = reg1.expr.0.0;
                      // push@64
                    } else {
                      // error@36873
                    }
                  case 1:
                    var n = reg1.expr.0;
                    // push@64
                  case 3:
                    e = reg1.expr.0;
                    var f = reg1.expr.1;
                    if (e.2.length <= 0) {
                    }
                    e.2.array[0](e);
                    // push@64
                }
              };
              if (loop.length <= 0) {
              }
              loop.array[0](e);
              var sexpr = null;
              try {
                // join@61
                sexpr = this.loadShader(path.join("."));
              }
              // caught@2493
              // isOfType@387
              if (isOfType(caught(loop.array[0]).__exceptionMessage(), hxsl.$Error)) {
                var err = caught(loop.array[0]).__exceptionMessage();
                // string@388
                // error@36873
              } else {
                throw loop.array[0]
              }
              if (sexpr != null) {
                // checkExpr@36886
                checkExpr(this, sexpr, funs, isImport, true);
              }
            } else {
              // error@36873
            }
            if (e.expr.1.length == 1) {
              e = if (e.expr.1.length <= 0) {
                null;
              } else {
                e.expr.1.array[0];
              };
              // alloc_array@333
              // <none>@334
              path = <none>(alloc_array([missing expr], 0));
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = null;
              // <none>@334
              loop = <none>(alloc_array([missing expr], 1));
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = path;
              // closure capture
              <construct0>().2 = loop;
              // closure : <none>@36906
              if (loop.length <= 0) {
                // __expand@84
                loop.__expand(0);
              }
              loop.array[0] = (e: other, _: other) -> {
                switch (reg1.expr.constructorIndex) {
                  default:
                    // error@36873
                  case 1:
                    var n = reg1.expr.0;
                    // push@64
                  case 3:
                    e = reg1.expr.0;
                    var f = reg1.expr.1;
                    if (e.2.length <= 0) {
                    }
                    e.2.array[0](e);
                    // push@64
                }
              };
              if (loop.length <= 0) {
              }
              loop.array[0](e);
              sexpr = null;
              try {
                // join@61
                sexpr = this.loadShader(path.join("."));
              }
              // caught@2493
              err = caught(loop.array[0]).__exceptionMessage();
              // isOfType@387
              if (isOfType(caught(loop.array[0]), haxe.macro.$Error)) {
                err = caught(loop.array[0]);
                throw err
              }
              // string@388
              // error@36873
              if (sexpr != null) {
                // checkExpr@36886
                checkExpr(this, sexpr, funs, true, isExtends);
              }
            } else {
              // error@36873
            }
          }
        } else {
          // error@36873
        }
      case 7:
        var el = e.expr.0;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // checkExpr@36886
          checkExpr(this, e, funs, isImport, isExtends);
        }
      case 8:
        var vl = e.expr.0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            var v = null;
          }
          v = vl.array[0];
          0++;
          if (v.kind == null) {
            v.kind = [unknown enum variant];
            while (v.qualifiers.length > 0) {
              if (v.qualifiers.length <= 0) {
                var q = null;
              }
              q = v.qualifiers.array[0];
              0++;
              if (q.constructorIndex == 0) {
                v.kind = [unknown enum variant];
              }
            }
          }
          var einit = null;
          if (v.expr != null) {
            if (v.kind != [unknown enum variant]) {
              if (v.kind != [unknown enum variant]) {
                // error@36873
              }
            }
            if (v.type == null) {
            }
            // typeExpr@36884
            e = this.typeExpr(v.expr, With(v.type));
            if (v.type == null) {
              v.type = e.t;
            }
            // unify@36880
            this.unify(e.t, v.type, v.expr.pos);
            // checkConst@36887
            this.checkConst(e);
            einit = e;
          }
          if (v.type == null) {
            // error@36873
          }
          if (isImport) {
            if (v.kind == [unknown enum variant]) {
              continue;
            }
          }
          // exists@534
          if (this.vars.exists(v.name)) {
            // __add__@21
            // __add__@21
            // error@36873
          }
          // makeVar@36888
          v = this.makeVar(v, e.pos, null);
          switch (v.type.constructorIndex) {
            case 10:
              if (v.type.0.constructorIndex == 2) {
                if (v.type.1 == true) {
                  // error@36873
                }
              }
            case 11:
              if (v.type.0.constructorIndex == 2) {
                if (v.type.1 == true) {
                  // error@36873
                }
                if (v.type.2 == 3) {
                  // error@36873
                }
              }
              if (v.type.2 == 3) {
                // error@36873
              }
          }
          if (einit != null) {
            // push@64
          }
          if (v.qualifiers != null) {
            // indexOf@75
            if (0 <= v.qualifiers.indexOf([unknown enum variant], null)) {
              // error@36873
            }
          }
          // set@533
          this.vars.set(v.name, v);
        }
      case 9:
        var f = e.expr.0;
        if (isImport) {
          if (f.name != "fragment") {
            if (f.name != "vertex") {
              // startsWith@15800
            }
          }
          if (startsWith(f.name, "__init__")) {
            return;
          }
        }
        // copy@78
        while (funs.copy().length > 0) {
          if (funs.copy().length <= 0) {
            var f2 = null;
          }
          f2 = funs.copy().array[0];
          0++;
          if (f2.f.name == f.name) {
            if (f2.inherit) {
              // remove@74
            }
          }
        }
        if (!isExtends) {
        }
        if (!isImport) {
        }
        // push@64
    }
  }

  function checkConst(_: hxsl.TExpr) {
    switch (e.e.constructorIndex) {
      default:
        // error@36873
      case 0:
      case 3:
        e = e.e.0;
        // checkConst@36887
        this.checkConst(e);
      case 8:
        if (e.e.0.e.constructorIndex == 2) {
          switch (e.e.0.e.0.constructorIndex) {
            default:
              // error@36873
            case 41:
              var args = e.e.1;
              while (args.length > 0) {
                if (args.length <= 0) {
                  var a = null;
                }
                a = args.array[0];
                0++;
                // checkConst@36887
                this.checkConst(a);
              }
          }
        } else {
          // error@36873
        }
      case 17:
        var el = e.e.0;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // checkConst@36887
          this.checkConst(e);
        }
    }
  }

  function makeVar(pos: other, parent: other, _: hxsl.TVar): hxsl.TVar {
    var tv = new hxsl.TVar@438(allocVarId(), v.name, v.type, v.kind, null, v.qualifiers);
    if (parent != null) {
    }
    if (tv.kind == null) {
      if (parent == null) {
      }
    } else {
      if (parent != null) {
        if (tv.kind != parent.kind) {
          if (parent.kind.constructorIndex == 0) {
            if (tv.kind.constructorIndex != 3) {
            }
          }
        }
      }
    }
    if (v.qualifiers.length > 0) {
      while (v.qualifiers.length > 0) {
        if (v.qualifiers.length <= 0) {
          var q = null;
        }
        q = v.qualifiers.array[0];
        0++;
        switch (q.constructorIndex) {
          case 0:
            var p = parent;
            while (p != null) {
              if (![missing expr]) {
              }
              p = p.parent;
            }
            if (tv.kind != [unknown enum variant]) {
              if (tv.kind != [unknown enum variant]) {
              }
            }
          case 1:
          case 2:
            if (tv.kind != [unknown enum variant]) {
            }
          case 3:
            if (tv.kind != [unknown enum variant]) {
            }
          case 4:
            if (p != null) {
            }
            if (tv.kind != [unknown enum variant]) {
            }
          case 5:
            if (p != null) {
            }
            if (tv.kind != [unknown enum variant]) {
            }
          case 6:
            if (v.type == null) {
            }
            switch (v.type.constructorIndex) {
              case 3:
              case 5:
                if (v.type.1.constructorIndex != 1) {
                }
            }
          case 7:
            var min = q.0;
            var max = q.1;
            if (v.type == null) {
            }
            switch (v.type.constructorIndex) {
              case 1:
              case 5:
                if (v.type.1.constructorIndex != 1) {
                }
            }
          case 8:
          case 9:
            if (tv.kind != [unknown enum variant]) {
              if (tv.kind != [unknown enum variant]) {
                if (tv.kind == [unknown enum variant]) {
                }
                if (0 > v.type.1.constructorIndex) {
                }
              }
            }
          case 10:
          case 11:
            var source = q.0;
            if (v.kind != [unknown enum variant]) {
            }
          case 12:
            if (v.type == null) {
            }
            switch (v.type.constructorIndex) {
              case 10:
              case 15:
                if (v.type.0.constructorIndex != 10) {
                }
            }
          case 13:
            if (tv.kind != [unknown enum variant]) {
            }
          case 14:
            if (tv.kind != [unknown enum variant]) {
            }
          case 15:
            if (tv.kind != [unknown enum variant]) {
            }
        }
      }
    }
    if (tv.type != null) {
    }
    return tv;
  }

  function makeVarType(parent: other, pos: hxsl.TVar, _: other): other {
    switch (vt.constructorIndex) {
      default:
        return vt;
        var vl = vt.0;
        // copy@78
        vl = vl.copy();
        parent.type = TStruct(vl);
        while (vl.length > 0) {
          var i = 0;
          i++;
          if (vl.length <= i) {
            var v = null;
          }
          v = vl.array[i];
          // makeVar@36888
          if (vl.length <= i) {
            // __expand@84
            vl.__expand(i);
          }
          vl.array[i] = this.makeVar({expr: null, kind: v.kind, name: v.name, qualifiers: v.qualifiers, type: v.type}, pos, parent);
        }
        return parent.type;
        var t = vt.0;
        var size = vt.1;
        if (t.constructorIndex == 15) {
          // error@36873
        }
        switch (reg24.constructorIndex) {
          case 0:
            var s = reg24;
          case 1:
            v = s.0;
            // split@7
            var path = v.name.split(".");
            var v2 = null;
            while (path.length > 0) {
              if (path.length <= 0) {
                var n = null;
              }
              n = path.array[0];
              0++;
              if (v2 == null) {
                // get@532
                v2 = this.vars.get(n);
                if (v2 == null) {
                  if (parent != null) {
                    var p = parent;
                    while (p.parent != null) {
                      p = p.parent;
                    }
                    if (p.name == n) {
                      v2 = p;
                    }
                  }
                }
              }
              if (v2.type.constructorIndex == 13) {
                vl = v2.type.0;
                var f = null;
                while (vl.length > 0) {
                  if (vl.length <= 0) {
                    v = null;
                  }
                  v = vl.array[0];
                  0++;
                  if (v.name == n) {
                    f = v;
                    break;
                  }
                }
                v2 = f;
              }
              v2 = null;
              if (v2 == null) {
                break;
              }
            }
            if (v2 == null) {
              // __add__@21
              // __add__@21
              // error@36873
            }
            // isConst@26433
            if (!isConst(v2)) {
              // __add__@21
              // __add__@21
              // error@36873
            }
            s = SVar(v2);
        }
        // makeVarType@36889
        t = this.makeVarType(t, p, pos);
        switch (vt.constructorIndex) {
          default:
            // thrown@23
            throw thrown("assert")
            return TArray(t, s);
            var kind = vt.2;
            return TBuffer(t, s, kind);
        }
        t = vt.0;
        size = vt.1;
        if (t.constructorIndex == 15) {
          // error@36873
        }
        switch (reg24.constructorIndex) {
          case 0:
            s = reg24;
          case 1:
            v = s.0;
            // split@7
            path = v.name.split(".");
            v2 = null;
            while (path.length > 0) {
              if (path.length <= 0) {
                n = null;
              }
              n = path.array[0];
              0++;
              if (v2 == null) {
                // get@532
                v2 = this.vars.get(n);
                if (v2 == null) {
                  if (p != null) {
                    p = p;
                    while (p.parent != null) {
                      p = p.parent;
                    }
                    if (p.name == n) {
                      v2 = p;
                    }
                  }
                }
              }
              if (v2.type.constructorIndex == 13) {
                vl = v2.type.0;
                f = null;
                while (vl.length > 0) {
                  if (vl.length <= 0) {
                    v = null;
                  }
                  v = vl.array[0];
                  0++;
                  if (v.name == n) {
                    f = v;
                    break;
                  }
                }
                v2 = f;
              }
              v2 = null;
              if (v2 == null) {
                break;
              }
            }
            if (v2 == null) {
              // __add__@21
              // __add__@21
              // error@36873
            }
            // isConst@26433
            if (!isConst(v2)) {
              // __add__@21
              // __add__@21
              // error@36873
            }
            s = SVar(v2);
        }
        // makeVarType@36889
        t = this.makeVarType(t, p, pos);
        switch (vt.constructorIndex) {
          default:
            // thrown@23
            throw thrown("assert")
            return TArray(t, s);
            kind = vt.2;
            return TBuffer(t, s, kind);
        }
    }
  }

  function isParentArray(_: hxsl.TVar): Bool {
    if (v.parent == null) {
      return false;
    }
    switch (v.parent.type.constructorIndex) {
      default:
        return false;
        // isParentArray@36890
        return this.isParentArray(v.parent);
        return true;
        return true;
    }
  }

  function fieldAccess(f: hxsl.TExpr, with: <none>, pos: other, _: other): other {
    var ef = if (e.t.constructorIndex == 13) {
      var vl = e.t.0;
      var found = null;
      while (vl.length > 0) {
        if (vl.length <= 0) {
          var v = null;
        }
        v = vl.array[0];
        0++;
        if (v.name == f) {
          found = v;
          break;
        }
      }
      if (found == null) {
        null;
      } else {
        // isParentArray@36890
        if (this.isParentArray(found)) {
          new hxsl.TExpr@506(TField(e, f), found.type, pos);
        } else {
          new hxsl.TExpr@506(TVar(found), found.type, pos);
        };
      };
    } else {
      null;
    };
    if (ef != null) {
      return FField(ef);
    }
    // get@532
    var g = this.globals.get(f);
    if (g == null) {
      if (f != null) {
        if (f.length == 5) {
          // string_compare@2484
        }
      }
      if (string_compare(f.bytes, "fetch", f.length) != 0) {
        if (f != null) {
          if (f.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(f.bytes, "fetchLod", f.length) != 0) {
        if (f != null) {
          if (f.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(f.bytes, "get", f.length) != 0) {
        if (f != null) {
          if (f.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(f.bytes, "getLod", f.length) != 0) {
        if (f != null) {
          if (f.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(f.bytes, "size", f.length) != 0) {
        if (f != null) {
          if (f.length == 5) {
            // string_compare@2484
          }
        }
      }
      var gl = if (string_compare(f.bytes, "store", f.length) != 0) {
        null;
      } else {
        switch (e.t.constructorIndex) {
          default:
            gl = null;
          case 10:
            gl = [unknown enum variant];
          case 17:
            gl = [unknown enum variant];
        }
        switch (e.t.constructorIndex) {
          default:
            gl = null;
          case 10:
            gl = [unknown enum variant];
          case 17:
            gl = [unknown enum variant];
        }
        switch (e.t.constructorIndex) {
          default:
            gl = null;
          case 10:
            gl = [unknown enum variant];
          case 17:
            gl = [unknown enum variant];
        }
        switch (e.t.constructorIndex) {
          default:
            gl = null;
          case 10:
            gl = [unknown enum variant];
          case 17:
            gl = [unknown enum variant];
        }
        switch (e.t.constructorIndex) {
          default:
            gl = null;
          case 10:
            gl = [unknown enum variant];
          case 11:
            gl = [unknown enum variant];
          case 17:
            gl = [unknown enum variant];
        }
        if (e.t.constructorIndex == 11) {
          [unknown enum variant];
        } else {
          null;
        };
      };
      if (gl != null) {
        if (f == "get") {
          if (this.inWhile) {
            // error@36873
          }
        }
        // toString@36833
        // get@532
        g = this.globals.get(toString(gl));
      }
    }
    if (g != null) {
      if (g.t.constructorIndex == 14) {
        var variants = g.t.0;
        // alloc_array@333
        // <none>@334
        var sel = <none>(alloc_array([missing expr], 0));
        while (variants.length > 0) {
          if (variants.length <= 0) {
            v = null;
          }
          v = variants.array[0];
          0++;
          if (v.args.length != 0) {
            if (v.args.length <= 0) {
            }
            // tryUnify@36879
          }
          if (!this.tryUnify(e.t, v.args.array[0].type)) {
            continue;
          }
          // copy@78
          var args = v.args.copy();
          // shift@66
          // push@64
        }
        if (sel.length <= 0) {
        }
        if (variants.length == 0) {
          return FGlobal(g.g, e, sel);
        }
      }
      if (g.g.constructorIndex == 28) {
        if (e.t.constructorIndex == 15) {
          alloc_array([missing expr], 0)[0] = e;
          return FField(new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], pos), variants), [unknown enum variant], pos));
        }
      }
    }
    switch (e.t.constructorIndex) {
      default:
        var stype = null;
        var ncomps = 0;
      case 1:
        stype = [unknown enum variant];
        ncomps = 1;
      case 2:
        stype = [unknown enum variant];
        ncomps = 1;
      case 3:
        stype = [unknown enum variant];
        ncomps = 1;
      case 5:
        var size = e.t.0;
        var t = e.t.1;
        stype = t;
        ncomps = size;
      case 9:
        size = e.t.0;
        stype = [unknown enum variant];
        ncomps = size;
    }
    if (ncomps > 0) {
      if (f.length <= 4) {
        var str = "xrsygtzbpwaq";
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = [unknown enum variant];
        alloc_array([missing expr], 4)[1] = [unknown enum variant];
        alloc_array([missing expr], 4)[2] = [unknown enum variant];
        alloc_array([missing expr], 4)[3] = [unknown enum variant];
        // <none>@334
        var comps = <none>(alloc_array([missing expr], 4));
        var cat = -1;
        // alloc_array@333
        // <none>@334
        var out = <none>(alloc_array([missing expr], 0));
        while (f.length > 0) {
          var i = 0;
          i++;
          // charAt@2
          // indexOf@5
          var idx = str.indexOf(f.charAt(i), null);
          if (0 > idx) {
            return null;
          }
          var icat = idx % 3;
          if (0 > cat) {
            cat = icat;
          }
          if (cat != cat) {
            return null;
          }
          var cid = idx / 3;
          if (ncomps <= cid) {
            // toString@26438
            // __add__@21
            // charAt@2
            // __add__@21
            // error@36873
          }
          if (comps.length <= cid) {
          }
          // push@64
        }
        if (out.length == 1) {
        }
        return FField(new hxsl.TExpr@506(TSwiz(e, out), TVec(out.length, stype), pos));
      }
    }
    return null;
  }

  function getSizeType(vtype: Int, _: other): other {
    switch (size) {
      default:
        // thrown@23
        throw thrown("assert")
        if (vtype == [unknown enum variant]) {
          return [unknown enum variant];
        }
        return [unknown enum variant];
        if (vtype == [unknown enum variant]) {
          return hxsl.$Checker.ivec2;
        }
        return hxsl.$Checker.vec2;
        if (vtype == [unknown enum variant]) {
          return hxsl.$Checker.ivec3;
        }
        return hxsl.$Checker.vec3;
        if (vtype == [unknown enum variant]) {
          return hxsl.$Checker.ivec4;
        }
        return hxsl.$Checker.vec4;
    }
  }

  function specialGlobal(e: other, args: hxsl.TExpr, pos: hl.types.ArrayObj, _: other): hxsl.TExpr {
    var type = null;
    switch (g.constructorIndex) {
      case 37:
        if (args.length != 1) {
          // error@36873
        }
        if (args.length <= 0) {
        }
        switch (args.array[0].t.constructorIndex) {
          default:
            if (args.length <= 0) {
            }
            if (args.length <= 0) {
            }
            // unify@36880
            reg5.unify(args.array[0].t, TSampler([unknown enum variant], false), args.array[0].p);
            type = hxsl.$Checker.vec2;
          case 10:
            var dim = args.array[0].t.0;
            var arr = args.array[0].t.1;
            // getDimSize@26430
            // getSizeType@36892
            type = reg5.getSizeType(getDimSize(dim, arr), [unknown enum variant]);
          case 11:
            dim = args.array[0].t.0;
            arr = args.array[0].t.1;
            // getDimSize@26430
            // getSizeType@36892
            type = reg5.getSizeType(getDimSize(dim, arr), [unknown enum variant]);
        }
      case 41:
        if (args.length == 1) {
          if ([unknown enum variant] != [unknown enum variant]) {
          }
          if ([unknown enum variant] == [unknown enum variant]) {
            if (args.length <= 0) {
            }
            if (args.array[0].t.constructorIndex == 5) {
              if (args.array[0].t.1 != [unknown enum variant]) {
              }
              if (args.array[0].t.1 == [unknown enum variant]) {
                if (args.array[0].t.0 == 2) {
                }
              }
            }
          }
        }
        if (!true) {
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            if (args.array[0].t.constructorIndex == 5) {
              // toType@26439
              if (toType(args.array[0].t.1) != [unknown enum variant]) {
                // unify@36880
                this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
              }
            }
            // unifyExpr@36881
            this.unifyExpr(args.array[0], [unknown enum variant]);
            0 + args.array[0].t.0++;
          }
          if (0 + args.array[0].t.0 != 2) {
            if (0 + args.array[0].t.0 > 1) {
              // toString@36833
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // error@36873
            }
          }
        }
        type = TVec(2, [unknown enum variant]);
      case 42:
        if (args.length == 1) {
          if ([unknown enum variant] != [unknown enum variant]) {
          }
          if ([unknown enum variant] == [unknown enum variant]) {
            if (args.length <= 0) {
            }
            if (args.array[0].t.constructorIndex == 5) {
              if (args.array[0].t.1 != [unknown enum variant]) {
              }
              if (args.array[0].t.1 == [unknown enum variant]) {
                if (args.array[0].t.0 == 3) {
                }
              }
            }
          }
        }
        if (!true) {
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            if (args.array[0].t.constructorIndex == 5) {
              // toType@26439
              if (toType(args.array[0].t.1) != [unknown enum variant]) {
                // unify@36880
                this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
              }
            }
            // unifyExpr@36881
            this.unifyExpr(args.array[0], [unknown enum variant]);
            0 + args.array[0].t.0++;
          }
          if (0 + args.array[0].t.0 != 3) {
            if (0 + args.array[0].t.0 > 1) {
              // toString@36833
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // error@36873
            }
          }
        }
        type = TVec(3, [unknown enum variant]);
      case 43:
        if (args.length == 1) {
          if ([unknown enum variant] != [unknown enum variant]) {
          }
          if ([unknown enum variant] == [unknown enum variant]) {
            if (args.length <= 0) {
            }
            if (args.array[0].t.constructorIndex == 5) {
              if (args.array[0].t.1 != [unknown enum variant]) {
              }
              if (args.array[0].t.1 == [unknown enum variant]) {
                if (args.array[0].t.0 == 4) {
                }
              }
            }
          }
        }
        if (!true) {
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            if (args.array[0].t.constructorIndex == 5) {
              // toType@26439
              if (toType(args.array[0].t.1) != [unknown enum variant]) {
                // unify@36880
                this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
              }
            }
            // unifyExpr@36881
            this.unifyExpr(args.array[0], [unknown enum variant]);
            0 + args.array[0].t.0++;
          }
          if (0 + args.array[0].t.0 != 4) {
            if (0 + args.array[0].t.0 > 1) {
              // toString@36833
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // error@36873
            }
          }
        }
        type = TVec(4, [unknown enum variant]);
      case 44:
        switch (g.constructorIndex) {
          default:
            // thrown@23
            throw thrown("assert")
            var k = 2;
          case 45:
            k = 3;
          case 46:
            k = 4;
        }
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          switch (args.array[0].t.constructorIndex) {
            default:
              if (args.length == 1) {
                if ([unknown enum variant] != [unknown enum variant]) {
                }
                if ([unknown enum variant] == [unknown enum variant]) {
                  if (args.length <= 0) {
                  }
                  if (args.array[0].t.constructorIndex == 5) {
                    if (args.array[0].t.1 != [unknown enum variant]) {
                    }
                    if (args.array[0].t.1 == [unknown enum variant]) {
                      if (args.array[0].t.0 == k) {
                      }
                    }
                  }
                }
              }
              if (!true) {
                while (args.length > 0) {
                  if (args.length <= 0) {
                  }
                  0++;
                  if (args.array[0].t.constructorIndex == 5) {
                    // toType@26439
                    if (toType(args.array[0].t.1) != [unknown enum variant]) {
                      // unify@36880
                      this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
                    }
                  }
                  // unifyExpr@36881
                  this.unifyExpr(args.array[0], [unknown enum variant]);
                  0 + args.array[0].t.0++;
                }
                if (0 + args.array[0].t.0 != k) {
                  if (0 + args.array[0].t.0 > 1) {
                    // toString@36833
                    // __add__@21
                    // itos@24
                    // __alloc__@16
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // __add__@21
                    // itos@24
                    // __alloc__@16
                    // __add__@21
                    // error@36873
                  }
                }
              }
            case 1:
          }
        } else {
          if (args.length == 1) {
            if ([unknown enum variant] != [unknown enum variant]) {
            }
            if ([unknown enum variant] == [unknown enum variant]) {
              if (args.length <= 0) {
              }
              if (args.array[0].t.constructorIndex == 5) {
                if (args.array[0].t.1 != [unknown enum variant]) {
                }
                if (args.array[0].t.1 == [unknown enum variant]) {
                  if (args.array[0].t.0 == reg27) {
                  }
                }
              }
            }
          }
          if (!true) {
            while (args.length > 0) {
              if (args.length <= 0) {
              }
              0++;
              if (args.array[0].t.constructorIndex == 5) {
                // toType@26439
                if (toType(args.array[0].t.1) != [unknown enum variant]) {
                  // unify@36880
                  this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
                }
              }
              // unifyExpr@36881
              this.unifyExpr(args.array[0], [unknown enum variant]);
              0 + args.array[0].t.0++;
            }
            if (0 + args.array[0].t.0 != reg27) {
              if (0 + args.array[0].t.0 > 1) {
                // toString@36833
                // __add__@21
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // __add__@21
                // itos@24
                // __alloc__@16
                // __add__@21
                // error@36873
              }
            }
          }
        }
        type = TVec(reg27, [unknown enum variant]);
      case 47:
        if (args.length == 1) {
          if ([unknown enum variant] != [unknown enum variant]) {
          }
          if ([unknown enum variant] == [unknown enum variant]) {
            if (args.length <= 0) {
            }
            if (args.array[0].t.constructorIndex == 5) {
              if (args.array[0].t.1 != [unknown enum variant]) {
              }
              if (args.array[0].t.1 == [unknown enum variant]) {
                if (args.array[0].t.0 == 2) {
                }
              }
            }
          }
        }
        if (!true) {
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            if (args.array[0].t.constructorIndex == 5) {
              // toType@26439
              if (toType(args.array[0].t.1) != [unknown enum variant]) {
                // unify@36880
                this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
              }
            }
            // unifyExpr@36881
            this.unifyExpr(args.array[0], [unknown enum variant]);
            0 + args.array[0].t.0++;
          }
          if (0 + args.array[0].t.0 != 2) {
            if (0 + args.array[0].t.0 > 1) {
              // toString@36833
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // error@36873
            }
          }
        }
        type = TVec(2, [unknown enum variant]);
      case 48:
        if (args.length == 1) {
          if ([unknown enum variant] != [unknown enum variant]) {
          }
          if ([unknown enum variant] == [unknown enum variant]) {
            if (args.length <= 0) {
            }
            if (args.array[0].t.constructorIndex == 5) {
              if (args.array[0].t.1 != [unknown enum variant]) {
              }
              if (args.array[0].t.1 == [unknown enum variant]) {
                if (args.array[0].t.0 == 3) {
                }
              }
            }
          }
        }
        if (!true) {
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            if (args.array[0].t.constructorIndex == 5) {
              // toType@26439
              if (toType(args.array[0].t.1) != [unknown enum variant]) {
                // unify@36880
                this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
              }
            }
            // unifyExpr@36881
            this.unifyExpr(args.array[0], [unknown enum variant]);
            0 + args.array[0].t.0++;
          }
          if (0 + args.array[0].t.0 != 3) {
            if (0 + args.array[0].t.0 > 1) {
              // toString@36833
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // error@36873
            }
          }
        }
        type = TVec(3, [unknown enum variant]);
      case 49:
        if (args.length == 1) {
          if ([unknown enum variant] != [unknown enum variant]) {
          }
          if ([unknown enum variant] == [unknown enum variant]) {
            if (args.length <= 0) {
            }
            if (args.array[0].t.constructorIndex == 5) {
              if (args.array[0].t.1 != [unknown enum variant]) {
              }
              if (args.array[0].t.1 == [unknown enum variant]) {
                if (args.array[0].t.0 == 4) {
                }
              }
            }
          }
        }
        if (!true) {
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            if (args.array[0].t.constructorIndex == 5) {
              // toType@26439
              if (toType(args.array[0].t.1) != [unknown enum variant]) {
                // unify@36880
                this.unify(args.array[0].t, [unknown enum variant], args.array[0].p);
              }
            }
            // unifyExpr@36881
            this.unifyExpr(args.array[0], [unknown enum variant]);
            0 + args.array[0].t.0++;
          }
          if (0 + args.array[0].t.0 != 4) {
            if (0 + args.array[0].t.0 > 1) {
              // toString@36833
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // error@36873
            }
          }
        }
        type = TVec(4, [unknown enum variant]);
      case 50:
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        switch (<none>(alloc_array([missing expr], 0)).length) {
          default:
            // toString@36833
            // __add__@21
            // __add__@21
            // error@36873
          case 1:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 12) {
              type = [unknown enum variant];
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
          case 2:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 1) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 5) {
              if (<none>(alloc_array([missing expr], 0)).array[0].0 == 2) {
                if (<none>(alloc_array([missing expr], 0)).array[0].1.constructorIndex == 1) {
                  if (<none>(alloc_array([missing expr], 0)).array[1].constructorIndex == 5) {
                    if (<none>(alloc_array([missing expr], 0)).array[1].0 == 2) {
                      if (<none>(alloc_array([missing expr], 0)).array[1].1.constructorIndex == 1) {
                        type = [unknown enum variant];
                      } else {
                        // toString@36833
                        // __add__@21
                        // __add__@21
                        // error@36873
                      }
                    } else {
                      // toString@36833
                      // __add__@21
                      // __add__@21
                      // error@36873
                    }
                  } else {
                    // toString@36833
                    // __add__@21
                    // __add__@21
                    // error@36873
                  }
                } else {
                  // toString@36833
                  // __add__@21
                  // __add__@21
                  // error@36873
                }
              } else {
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              }
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
          case 4:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 3) {
              if (<none>(alloc_array([missing expr], 0)).length <= 1) {
              }
              if (<none>(alloc_array([missing expr], 0)).array[1].constructorIndex == 3) {
                if (<none>(alloc_array([missing expr], 0)).length <= 2) {
                }
                if (<none>(alloc_array([missing expr], 0)).array[2].constructorIndex == 3) {
                  if (<none>(alloc_array([missing expr], 0)).length <= 3) {
                  }
                  if (<none>(alloc_array([missing expr], 0)).array[3].constructorIndex == 3) {
                    type = [unknown enum variant];
                  } else {
                    // toString@36833
                    // __add__@21
                    // __add__@21
                    // error@36873
                  }
                } else {
                  // toString@36833
                  // __add__@21
                  // __add__@21
                  // error@36873
                }
              } else {
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              }
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
        }
      case 51:
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        switch (<none>(alloc_array([missing expr], 0)).length) {
          default:
            // toString@36833
            // __add__@21
            // __add__@21
            // error@36873
          case 1:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            switch (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex) {
              default:
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              case 7:
                type = [unknown enum variant];
            }
          case 3:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 1) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 2) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 5) {
              if (<none>(alloc_array([missing expr], 0)).array[0].0 == 3) {
                if (<none>(alloc_array([missing expr], 0)).array[0].1.constructorIndex == 1) {
                  if (<none>(alloc_array([missing expr], 0)).array[1].constructorIndex == 5) {
                    if (<none>(alloc_array([missing expr], 0)).array[1].0 == 3) {
                      if (<none>(alloc_array([missing expr], 0)).array[1].1.constructorIndex == 1) {
                        if (<none>(alloc_array([missing expr], 0)).array[2].constructorIndex == 5) {
                          if (<none>(alloc_array([missing expr], 0)).array[2].0 == 3) {
                            if (<none>(alloc_array([missing expr], 0)).array[2].1.constructorIndex == 1) {
                              type = [unknown enum variant];
                            } else {
                              // toString@36833
                              // __add__@21
                              // __add__@21
                              // error@36873
                            }
                          } else {
                            // toString@36833
                            // __add__@21
                            // __add__@21
                            // error@36873
                          }
                        } else {
                          // toString@36833
                          // __add__@21
                          // __add__@21
                          // error@36873
                        }
                      } else {
                        // toString@36833
                        // __add__@21
                        // __add__@21
                        // error@36873
                      }
                    } else {
                      // toString@36833
                      // __add__@21
                      // __add__@21
                      // error@36873
                    }
                  } else {
                    // toString@36833
                    // __add__@21
                    // __add__@21
                    // error@36873
                  }
                } else {
                  // toString@36833
                  // __add__@21
                  // __add__@21
                  // error@36873
                }
              } else {
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              }
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
          case 9:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 3) {
              if (<none>(alloc_array([missing expr], 0)).length <= 1) {
              }
              if (<none>(alloc_array([missing expr], 0)).array[1].constructorIndex == 3) {
                if (<none>(alloc_array([missing expr], 0)).length <= 2) {
                }
                if (<none>(alloc_array([missing expr], 0)).array[2].constructorIndex == 3) {
                  if (<none>(alloc_array([missing expr], 0)).length <= 3) {
                  }
                  if (<none>(alloc_array([missing expr], 0)).array[3].constructorIndex == 3) {
                    if (<none>(alloc_array([missing expr], 0)).length <= 4) {
                    }
                    if (<none>(alloc_array([missing expr], 0)).array[4].constructorIndex == 3) {
                      if (<none>(alloc_array([missing expr], 0)).length <= 5) {
                      }
                      if (<none>(alloc_array([missing expr], 0)).array[5].constructorIndex == 3) {
                        if (<none>(alloc_array([missing expr], 0)).length <= 6) {
                        }
                        if (<none>(alloc_array([missing expr], 0)).array[6].constructorIndex == 3) {
                          if (<none>(alloc_array([missing expr], 0)).length <= 7) {
                          }
                          if (<none>(alloc_array([missing expr], 0)).array[7].constructorIndex == 3) {
                            if (<none>(alloc_array([missing expr], 0)).length <= 8) {
                            }
                            if (<none>(alloc_array([missing expr], 0)).array[8].constructorIndex == 3) {
                              type = [unknown enum variant];
                            } else {
                              // toString@36833
                              // __add__@21
                              // __add__@21
                              // error@36873
                            }
                          } else {
                            // toString@36833
                            // __add__@21
                            // __add__@21
                            // error@36873
                          }
                        } else {
                          // toString@36833
                          // __add__@21
                          // __add__@21
                          // error@36873
                        }
                      } else {
                        // toString@36833
                        // __add__@21
                        // __add__@21
                        // error@36873
                      }
                    } else {
                      // toString@36833
                      // __add__@21
                      // __add__@21
                      // error@36873
                    }
                  } else {
                    // toString@36833
                    // __add__@21
                    // __add__@21
                    // error@36873
                  }
                } else {
                  // toString@36833
                  // __add__@21
                  // __add__@21
                  // error@36873
                }
              } else {
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              }
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
        }
      case 52:
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        switch (<none>(alloc_array([missing expr], 0)).length) {
          default:
            // toString@36833
            // __add__@21
            // __add__@21
            // error@36873
          case 1:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 7) {
              type = [unknown enum variant];
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
          case 4:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 1) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 2) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 3) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 5) {
              if (<none>(alloc_array([missing expr], 0)).array[0].0 == 4) {
                if (<none>(alloc_array([missing expr], 0)).array[0].1.constructorIndex == 1) {
                  if (<none>(alloc_array([missing expr], 0)).array[1].constructorIndex == 5) {
                    if (<none>(alloc_array([missing expr], 0)).array[1].0 == 4) {
                      if (<none>(alloc_array([missing expr], 0)).array[1].1.constructorIndex == 1) {
                        if (<none>(alloc_array([missing expr], 0)).array[2].constructorIndex == 5) {
                          if (<none>(alloc_array([missing expr], 0)).array[2].0 == 4) {
                            if (<none>(alloc_array([missing expr], 0)).array[2].1.constructorIndex == 1) {
                              if (<none>(alloc_array([missing expr], 0)).array[3].constructorIndex == 5) {
                                if (<none>(alloc_array([missing expr], 0)).array[3].0 == 4) {
                                  if (<none>(alloc_array([missing expr], 0)).array[3].1.constructorIndex == 1) {
                                    type = [unknown enum variant];
                                  } else {
                                    // toString@36833
                                    // __add__@21
                                    // __add__@21
                                    // error@36873
                                  }
                                } else {
                                  // toString@36833
                                  // __add__@21
                                  // __add__@21
                                  // error@36873
                                }
                              } else {
                                // toString@36833
                                // __add__@21
                                // __add__@21
                                // error@36873
                              }
                            } else {
                              // toString@36833
                              // __add__@21
                              // __add__@21
                              // error@36873
                            }
                          } else {
                            // toString@36833
                            // __add__@21
                            // __add__@21
                            // error@36873
                          }
                        } else {
                          // toString@36833
                          // __add__@21
                          // __add__@21
                          // error@36873
                        }
                      } else {
                        // toString@36833
                        // __add__@21
                        // __add__@21
                        // error@36873
                      }
                    } else {
                      // toString@36833
                      // __add__@21
                      // __add__@21
                      // error@36873
                    }
                  } else {
                    // toString@36833
                    // __add__@21
                    // __add__@21
                    // error@36873
                  }
                } else {
                  // toString@36833
                  // __add__@21
                  // __add__@21
                  // error@36873
                }
              } else {
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              }
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
        }
      case 53:
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        switch (<none>(alloc_array([missing expr], 0)).length) {
          default:
            // toString@36833
            // __add__@21
            // __add__@21
            // error@36873
          case 1:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 7) {
              type = [unknown enum variant];
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
          case 3:
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 1) {
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 2) {
            }
            if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 5) {
              if (<none>(alloc_array([missing expr], 0)).array[0].0 == 4) {
                if (<none>(alloc_array([missing expr], 0)).array[0].1.constructorIndex == 1) {
                  if (<none>(alloc_array([missing expr], 0)).array[1].constructorIndex == 5) {
                    if (<none>(alloc_array([missing expr], 0)).array[1].0 == 4) {
                      if (<none>(alloc_array([missing expr], 0)).array[1].1.constructorIndex == 1) {
                        if (<none>(alloc_array([missing expr], 0)).array[2].constructorIndex == 5) {
                          if (<none>(alloc_array([missing expr], 0)).array[2].0 == 4) {
                            if (<none>(alloc_array([missing expr], 0)).array[2].1.constructorIndex == 1) {
                              type = [unknown enum variant];
                            } else {
                              // toString@36833
                              // __add__@21
                              // __add__@21
                              // error@36873
                            }
                          } else {
                            // toString@36833
                            // __add__@21
                            // __add__@21
                            // error@36873
                          }
                        } else {
                          // toString@36833
                          // __add__@21
                          // __add__@21
                          // error@36873
                        }
                      } else {
                        // toString@36833
                        // __add__@21
                        // __add__@21
                        // error@36873
                      }
                    } else {
                      // toString@36833
                      // __add__@21
                      // __add__@21
                      // error@36873
                    }
                  } else {
                    // toString@36833
                    // __add__@21
                    // __add__@21
                    // error@36873
                  }
                } else {
                  // toString@36833
                  // __add__@21
                  // __add__@21
                  // error@36873
                }
              } else {
                // toString@36833
                // __add__@21
                // __add__@21
                // error@36873
              }
            } else {
              // toString@36833
              // __add__@21
              // __add__@21
              // error@36873
            }
        }
      case 68:
        type = [unknown enum variant];
      case 81:
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        if (<none>(alloc_array([missing expr], 0)).length == 3) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          if (<none>(alloc_array([missing expr], 0)).array[0].constructorIndex == 11) {
            dim = <none>(alloc_array([missing expr], 0)).array[0].0;
            arr = <none>(alloc_array([missing expr], 0)).array[0].1;
            var chans = <none>(alloc_array([missing expr], 0)).array[0].2;
            var uv = if (<none>(alloc_array([missing expr], 0)).length <= 1) {
              null;
            } else {
              <none>(alloc_array([missing expr], 0)).array[1];
            };
            var color = if (<none>(alloc_array([missing expr], 0)).length <= 2) {
              null;
            } else {
              <none>(alloc_array([missing expr], 0)).array[2];
            };
            // getDimSize@26430
            // getSizeType@36892
            var szt = reg5.getSizeType(getDimSize(dim, arr), [unknown enum variant]);
            if (args.length <= 1) {
            }
            // unify@36880
            reg5.unify(uv, szt, args.array[1].p);
            if (chans == 1) {
            }
            if (args.length <= 2) {
            }
            // unify@36880
            reg5.unify(color, TVec(chans, [unknown enum variant]), args.array[2].p);
            type = [unknown enum variant];
          } else {
            // toString@36833
            // __add__@21
            // __add__@21
            // error@36873
          }
        } else {
          // toString@36833
          // __add__@21
          // __add__@21
          // error@36873
        }
    }
    if (type == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Custom Global not supported " + string(g))
    }
    return new hxsl.TExpr@506(TCall(e, args), type, pos);
  }

  function unifyCallParams(args: hxsl.TExpr, variants: hl.types.ArrayObj, pos: hl.types.ArrayObj, _: other): hxsl.TExpr {
    var minArgs = 1000;
    var maxArgs = -1000;
    // alloc_array@333
    // <none>@334
    var sel = <none>(alloc_array([missing expr], 0));
    while (variants.length > 0) {
      if (variants.length <= 0) {
        var v = null;
      }
      v = variants.array[0];
      0++;
      var n = v.args.length;
      if (minArgs > n) {
        minArgs = n;
      }
      if (minArgs > maxArgs) {
        maxArgs = minArgs;
      }
      if (maxArgs == args.length) {
        // push@64
      }
    }
    switch (sel.length) {
      default:
        var bestMatch = null;
        var mcount = -1;
        while (sel.length > 0) {
          if (sel.length <= 0) {
            var f = null;
          }
          f = sel.array[0];
          0++;
          // alloc_array@333
          // <none>@334
          var outArgs = <none>(alloc_array([missing expr], 0));
          while (args.length > 0) {
            var i = 0;
            i++;
            if (args.length <= i) {
            }
            if (f.args.length <= i) {
            }
            // typeExpr@36884
            var a = this.typeExpr(args.array[i], With(f.args.array[i].type));
            if (f.args.length <= i) {
            }
            // tryUnify@36879
            if (!this.tryUnify(a.t, f.args.array[i].type)) {
              break;
            }
            // push@64
          }
          if (outArgs.length > mcount) {
            bestMatch = f;
            mcount = outArgs.length;
            if (mcount == args.length) {
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = bestMatch;
              // <none>@334
              efun.t = TFun(<none>(alloc_array([missing expr], 1)));
              return new hxsl.TExpr@506(TCall(efun, outArgs), bestMatch.ret, pos);
            }
          }
        }
        while (args.length > 0) {
          i = 0;
          i++;
          try {
            if (args.length <= i) {
            }
            // typeExpr@36884
            var e = this.typeExpr(args.array[i], [unknown enum variant]);
            if (bestMatch.args.length <= i) {
            }
            // unify@36880
            this.unify(e.t, bestMatch.args.array[i].type, e.p);
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(bestMatch.args.array[i]).__exceptionMessage(), hxsl.$Error)) {
            e = caught(bestMatch.args.array[i]).__exceptionMessage();
            if (bestMatch.args.length <= i) {
            }
            // __add__@21
            // __add__@21
            // __add__@21
            e.msg = e.msg + " for argument '" + bestMatch.args.array[i].name + "'";
            // thrown@23
            throw thrown(e)
          }
          throw bestMatch.args.array[i]
        }
        // thrown@23
        throw thrown("assert")
        if (variants.length == 0) {
          if (efun.e.constructorIndex == 2) {
            var g = efun.e.0;
            // alloc_array@333
            // <none>@334
            while (args.length > 0) {
              if (args.length <= 0) {
                a = null;
              }
              a = args.array[0];
              0++;
              // typeExpr@36884
              // push@64
            }
            // specialGlobal@36893
            return specialGlobal(this, g, efun, <none>(alloc_array([missing expr], 0)), pos);
          }
          // thrown@23
          throw thrown("assert")
        }
        if (minArgs == maxArgs) {
          // itos@24
          // __alloc__@16
          // __add__@21
        } else {
          // itos@24
          // __alloc__@16
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
        }
        // __add__@21
        // __add__@21
        // error@36873
        return this.error("Function expects " + reg9 + "-" + maxArgs + " arguments", pos);
        f = if (sel.length <= 0) {
          null;
        } else {
          sel.array[0];
        };
        // alloc_array@333
        // <none>@334
        var targs = <none>(alloc_array([missing expr], 0));
        while (args.length > 0) {
          i = 0;
          i++;
          if (f.args.length <= i) {
          }
          var ft = f.args.array[i].type;
          if (args.length <= i) {
          }
          // typeExpr@36884
          a = this.typeExpr(args.array[i], With(ft));
          try {
            // unifyExpr@36881
            this.unifyExpr(a, ft);
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(args.array[i]).__exceptionMessage(), hxsl.$Error)) {
            e = caught(args.array[i]).__exceptionMessage();
            if (f.args.length <= i) {
            }
            // __add__@21
            // __add__@21
            // __add__@21
            e.msg = e.msg + " for argument '" + f.args.array[i].name + "'";
            // thrown@23
            throw thrown(e)
          }
          throw args.array[i]
          // push@64
        }
        if (variants.length > 1) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = f;
          // <none>@334
          efun.t = TFun(<none>(alloc_array([missing expr], 1)));
        }
        return new hxsl.TExpr@506(TCall(efun, targs), f.ret, pos);
    }
  }

  function toFloat(_: hxsl.TExpr) {
    if (e.t != [unknown enum variant]) {
      // thrown@23
      throw thrown("assert")
    }
    if (e.e.constructorIndex == 0) {
      if (e.e.0.constructorIndex == 2) {
        var v = e.e.0.0;
        e.e = TConst(CFloat(v));
        e.t = [unknown enum variant];
      } else {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = new hxsl.TExpr@506(e.e, e.t, e.p);
        // <none>@334
        e.e = TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun([missing expr]), e.p), <none>(alloc_array([missing expr], 1)));
        e.t = [unknown enum variant];
      }
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxsl.TExpr@506(e.e, e.t, e.p);
      // <none>@334
      e.e = TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(<none>(alloc_array([missing expr], 1))), e.p), <none>(alloc_array([missing expr], 1)));
      e.t = [unknown enum variant];
    }
  }

  function typeBinop(e1: other, e2: hxsl.TExpr, pos: hxsl.TExpr, _: other): other {
    switch (op.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // error@36873
        return this.error("Unsupported operator " + string(op), pos);
        // thrown@23
        throw thrown("assert")
        switch (e1.t.constructorIndex) {
          default:
            switch (e1.e.constructorIndex) {
              default:
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e1.e.0.constructorIndex == 0) {
                  if (e2.e.constructorIndex == 1) {
                    var v = e2.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e2.e.constructorIndex == 0) {
                  if (e2.e.0.constructorIndex == 0) {
                    v = e1.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
            }
            if (op != [unknown enum variant]) {
            }
            if (op == [unknown enum variant]) {
              if (e2.t != [unknown enum variant]) {
                // unifyExpr@36881
                this.unifyExpr(e2, e1.t);
                return [unknown enum variant];
              }
            }
            switch (e1.e.constructorIndex) {
              default:
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e1.e.0.constructorIndex == 0) {
                  if (e2.e.constructorIndex == 1) {
                    v = e2.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e2.e.constructorIndex == 0) {
                  if (e2.e.0.constructorIndex == 0) {
                    v = e1.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
            }
            if (e2.t != [unknown enum variant]) {
              // unifyExpr@36881
              this.unifyExpr(e2, e1.t);
              return [unknown enum variant];
            }
            switch (e1.e.constructorIndex) {
              default:
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e1.e.0.constructorIndex == 0) {
                  if (e2.e.constructorIndex == 1) {
                    v = e2.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e2.e.constructorIndex == 0) {
                  if (e2.e.0.constructorIndex == 0) {
                    v = e1.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
            }
            if (e2.t != [unknown enum variant]) {
              // unifyExpr@36881
              this.unifyExpr(e2, e1.t);
              return e1.t;
            }
            switch (e1.e.constructorIndex) {
              default:
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e1.e.0.constructorIndex == 0) {
                  if (e2.e.constructorIndex == 1) {
                    v = e2.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                if (e2.e.constructorIndex == 0) {
                  if (e2.e.0.constructorIndex == 0) {
                    v = e1.e.0;
                    // hasQualifier@26436
                    if (!hasQualifier(v, [unknown enum variant])) {
                      // error@36873
                    }
                    return [unknown enum variant];
                  }
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot compare " + toString(e1.t) + " and " + toString(e2.t), pos);
            }
        }
        // unifyExpr@36881
        this.unifyExpr(e1, [unknown enum variant]);
        // unifyExpr@36881
        this.unifyExpr(e2, [unknown enum variant]);
        return [unknown enum variant];
        // unifyExpr@36881
        this.unifyExpr(e1, [unknown enum variant]);
        // unifyExpr@36881
        this.unifyExpr(e2, [unknown enum variant]);
        return [unknown enum variant];
        if (op.constructorIndex == 1) {
          switch (e1.t.constructorIndex) {
            default:
              switch (op.constructorIndex) {
                default:
                  // string@388
                  // __add__@21
                  var opName = "" + string(op);
                case 0:
                  opName = "add";
                case 1:
                  opName = "multiply";
                case 2:
                  opName = "divide";
                case 3:
                  opName = "subtract";
              }
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // error@36873
              return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
              switch (e2.t.constructorIndex) {
                default:
                  switch (op.constructorIndex) {
                    default:
                      // string@388
                      // __add__@21
                      opName = "" + string(op);
                    case 0:
                      opName = "add";
                    case 1:
                      opName = "multiply";
                    case 2:
                      opName = "divide";
                    case 3:
                      opName = "subtract";
                  }
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                  return [unknown enum variant];
                  // toFloat@36895
                  this.toFloat(e1);
                  return [unknown enum variant];
                  switch (e2.t.1.constructorIndex) {
                    default:
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      return e2.t;
                      // toFloat@36895
                      this.toFloat(e1);
                      return e2.t;
                  }
              }
              switch (e2.t.constructorIndex) {
                default:
                  switch (op.constructorIndex) {
                    default:
                      // string@388
                      // __add__@21
                      opName = "" + string(op);
                    case 0:
                      opName = "add";
                    case 1:
                      opName = "multiply";
                    case 2:
                      opName = "divide";
                    case 3:
                      opName = "subtract";
                  }
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                  // toFloat@36895
                  this.toFloat(e2);
                  return [unknown enum variant];
                  return [unknown enum variant];
                  if (e2.t.1.constructorIndex == 1) {
                    return e2.t;
                  }
                  switch (op.constructorIndex) {
                    default:
                      // string@388
                      // __add__@21
                      opName = "" + string(op);
                    case 0:
                      opName = "add";
                    case 1:
                      opName = "multiply";
                    case 2:
                      opName = "divide";
                    case 3:
                      opName = "subtract";
                  }
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // error@36873
                  return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
              }
              var a = e1.t.0;
              switch (a) {
                default:
                  switch (e1.t.1.constructorIndex) {
                    default:
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return e1.t;
                          if (e2.t.1.constructorIndex == 0) {
                            var b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      }
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          // toFloat@36895
                          this.toFloat(e2);
                          return e1.t;
                          return e1.t;
                          if (e2.t.1.constructorIndex == 1) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      }
                  }
                  switch (e1.t.1.constructorIndex) {
                    default:
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return e1.t;
                          if (e2.t.1.constructorIndex == 0) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      }
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          // toFloat@36895
                          this.toFloat(e2);
                          return e1.t;
                          return e1.t;
                          if (e2.t.1.constructorIndex == 1) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return hxsl.$Checker.vec2;
                      }
                  }
                  switch (e1.t.1.constructorIndex) {
                    default:
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return e1.t;
                          if (e2.t.1.constructorIndex == 0) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      }
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          // toFloat@36895
                          this.toFloat(e2);
                          return e1.t;
                          return e1.t;
                          if (e2.t.1.constructorIndex == 1) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return hxsl.$Checker.vec3;
                          return hxsl.$Checker.vec3;
                      }
                  }
                  switch (e1.t.1.constructorIndex) {
                    default:
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return e1.t;
                          if (e2.t.1.constructorIndex == 0) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                      }
                      switch (e2.t.constructorIndex) {
                        default:
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          // toFloat@36895
                          this.toFloat(e2);
                          return e1.t;
                          return e1.t;
                          if (e2.t.1.constructorIndex == 1) {
                            b = e2.t.0;
                            if (a == b) {
                              return TVec(a, [unknown enum variant]);
                            }
                            switch (op.constructorIndex) {
                              default:
                                // string@388
                                // __add__@21
                                opName = "" + string(op);
                              case 0:
                                opName = "add";
                              case 1:
                                opName = "multiply";
                              case 2:
                                opName = "divide";
                              case 3:
                                opName = "subtract";
                            }
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // __add__@21
                            // toString@26438
                            // __add__@21
                            // error@36873
                            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          }
                          switch (op.constructorIndex) {
                            default:
                              // string@388
                              // __add__@21
                              opName = "" + string(op);
                            case 0:
                              opName = "add";
                            case 1:
                              opName = "multiply";
                            case 2:
                              opName = "divide";
                            case 3:
                              opName = "subtract";
                          }
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // __add__@21
                          // toString@26438
                          // __add__@21
                          // error@36873
                          return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                          return hxsl.$Checker.vec4;
                      }
                  }
              }
              if (e2.t.constructorIndex == 7) {
                return [unknown enum variant];
              }
              switch (op.constructorIndex) {
                default:
                  // string@388
                  // __add__@21
                  opName = "" + string(op);
                case 0:
                  opName = "add";
                case 1:
                  opName = "multiply";
                case 2:
                  opName = "divide";
                case 3:
                  opName = "subtract";
              }
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // __add__@21
              // toString@26438
              // __add__@21
              // error@36873
              return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
          }
        }
        switch (e1.t.constructorIndex) {
          default:
            switch (op.constructorIndex) {
              default:
                // string@388
                // __add__@21
                opName = "" + string(op);
              case 0:
                opName = "add";
              case 1:
                opName = "multiply";
              case 2:
                opName = "divide";
              case 3:
                opName = "subtract";
            }
            // __add__@21
            // __add__@21
            // toString@26438
            // __add__@21
            // __add__@21
            // toString@26438
            // __add__@21
            // error@36873
            return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
            switch (e2.t.constructorIndex) {
              default:
                switch (op.constructorIndex) {
                  default:
                    // string@388
                    // __add__@21
                    opName = "" + string(op);
                  case 0:
                    opName = "add";
                  case 1:
                    opName = "multiply";
                  case 2:
                    opName = "divide";
                  case 3:
                    opName = "subtract";
                }
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                return [unknown enum variant];
                // toFloat@36895
                this.toFloat(e1);
                return [unknown enum variant];
                switch (e2.t.1.constructorIndex) {
                  default:
                    switch (op.constructorIndex) {
                      default:
                        // string@388
                        // __add__@21
                        opName = "" + string(op);
                      case 0:
                        opName = "add";
                      case 1:
                        opName = "multiply";
                      case 2:
                        opName = "divide";
                      case 3:
                        opName = "subtract";
                    }
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // error@36873
                    return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                    return e2.t;
                    // toFloat@36895
                    this.toFloat(e1);
                    return e2.t;
                }
            }
            switch (e2.t.constructorIndex) {
              default:
                switch (op.constructorIndex) {
                  default:
                    // string@388
                    // __add__@21
                    opName = "" + string(op);
                  case 0:
                    opName = "add";
                  case 1:
                    opName = "multiply";
                  case 2:
                    opName = "divide";
                  case 3:
                    opName = "subtract";
                }
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                // toFloat@36895
                this.toFloat(e2);
                return [unknown enum variant];
                return [unknown enum variant];
                if (e2.t.1.constructorIndex == 1) {
                  return e2.t;
                }
                switch (op.constructorIndex) {
                  default:
                    // string@388
                    // __add__@21
                    opName = "" + string(op);
                  case 0:
                    opName = "add";
                  case 1:
                    opName = "multiply";
                  case 2:
                    opName = "divide";
                  case 3:
                    opName = "subtract";
                }
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
            }
            a = e1.t.0;
            switch (e1.t.1.constructorIndex) {
              default:
                switch (op.constructorIndex) {
                  default:
                    // string@388
                    // __add__@21
                    opName = "" + string(op);
                  case 0:
                    opName = "add";
                  case 1:
                    opName = "multiply";
                  case 2:
                    opName = "divide";
                  case 3:
                    opName = "subtract";
                }
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // __add__@21
                // toString@26438
                // __add__@21
                // error@36873
                return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                switch (e2.t.constructorIndex) {
                  default:
                    switch (op.constructorIndex) {
                      default:
                        // string@388
                        // __add__@21
                        opName = "" + string(op);
                      case 0:
                        opName = "add";
                      case 1:
                        opName = "multiply";
                      case 2:
                        opName = "divide";
                      case 3:
                        opName = "subtract";
                    }
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // error@36873
                    return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                    return e1.t;
                    if (e2.t.1.constructorIndex == 0) {
                      b = e2.t.0;
                      if (a == b) {
                        return TVec(a, [unknown enum variant]);
                      }
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                    }
                    switch (op.constructorIndex) {
                      default:
                        // string@388
                        // __add__@21
                        opName = "" + string(op);
                      case 0:
                        opName = "add";
                      case 1:
                        opName = "multiply";
                      case 2:
                        opName = "divide";
                      case 3:
                        opName = "subtract";
                    }
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // error@36873
                    return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
                switch (e2.t.constructorIndex) {
                  default:
                    switch (op.constructorIndex) {
                      default:
                        // string@388
                        // __add__@21
                        opName = "" + string(op);
                      case 0:
                        opName = "add";
                      case 1:
                        opName = "multiply";
                      case 2:
                        opName = "divide";
                      case 3:
                        opName = "subtract";
                    }
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // error@36873
                    return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                    // toFloat@36895
                    this.toFloat(e2);
                    return e1.t;
                    return e1.t;
                    if (e2.t.1.constructorIndex == 1) {
                      b = e2.t.0;
                      if (a == b) {
                        return TVec(a, [unknown enum variant]);
                      }
                      switch (op.constructorIndex) {
                        default:
                          // string@388
                          // __add__@21
                          opName = "" + string(op);
                        case 0:
                          opName = "add";
                        case 1:
                          opName = "multiply";
                        case 2:
                          opName = "divide";
                        case 3:
                          opName = "subtract";
                      }
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // __add__@21
                      // toString@26438
                      // __add__@21
                      // error@36873
                      return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                    }
                    switch (op.constructorIndex) {
                      default:
                        // string@388
                        // __add__@21
                        opName = "" + string(op);
                      case 0:
                        opName = "add";
                      case 1:
                        opName = "multiply";
                      case 2:
                        opName = "divide";
                      case 3:
                        opName = "subtract";
                    }
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // __add__@21
                    // toString@26438
                    // __add__@21
                    // error@36873
                    return this.error("Cannot " + opName + " " + toString(e1.t) + " and " + toString(e2.t), pos);
                }
            }
        }
        // thrown@23
        throw thrown("assert")
        // unifyExpr@36881
        this.unifyExpr(e1, [unknown enum variant]);
        // unifyExpr@36881
        this.unifyExpr(e2, [unknown enum variant]);
        return TArray([unknown enum variant], SConst(0));
    }
  }
}

static function <none>(v1: hxsl.TVar, v2: hxsl.TVar): Int {
  if (0 > v1.id) {
  }
  if (0 > v2.id) {
  }
  return v1.id - v2.id;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(e1: other, _: hxsl.TExpr): other {
  if (reg1.t.constructorIndex == 14) {
    var variants = reg1.t.0;
    // unifyCallParams@36894
    var e = unifyCallParams(e1.2, reg1, e1.3, variants, e1.0.pos);
    if (e1.1.length <= 0) {
      // __expand@84
      e1.1.__expand(0);
    }
    e1.1.array[0] = e.t;
    return e.e;
  }
  // toString@26438
  // __add__@21
  // error@36873
  return e1.2.error(toString(reg1.t) + " cannot be called", e1.0.pos);
}

static function <none>(e1: other, _: hxsl.TExpr): other {
  if (reg1.t.constructorIndex == 14) {
    var variants = reg1.t.0;
    // unifyCallParams@36894
    var e = unifyCallParams(e1.2, reg1, e1.3, variants, e1.0.pos);
    if (e1.1.length <= 0) {
      // __expand@84
      e1.1.__expand(0);
    }
    e1.1.array[0] = e.t;
    return e.e;
  }
  // toString@26438
  // __add__@21
  // error@36873
  return e1.2.error(toString(reg1.t) + " cannot be called", e1.0.pos);
}

static function <none>(e1: other, _: hxsl.TExpr): other {
  if (reg1.t.constructorIndex == 14) {
    var variants = reg1.t.0;
    // unifyCallParams@36894
    var e = unifyCallParams(e1.2, reg1, e1.3, variants, e1.0.pos);
    if (e1.1.length <= 0) {
      // __expand@84
      e1.1.__expand(0);
    }
    e1.1.array[0] = e.t;
    return e.e;
  }
  // toString@26438
  // __add__@21
  // error@36873
  return e1.2.error(toString(reg1.t) + " cannot be called", e1.0.pos);
}

static function <none>(e: other, _: other) {
  switch (reg1.expr.constructorIndex) {
    default:
      // error@36873
    case 0:
      if (reg1.expr.0.constructorIndex == 4) {
        var s = reg1.expr.0.0;
        // push@64
      } else {
        // error@36873
      }
    case 1:
      var n = reg1.expr.0;
      // push@64
    case 3:
      e = reg1.expr.0;
      var f = reg1.expr.1;
      if (e.2.length <= 0) {
      }
      e.2.array[0](e);
      // push@64
  }
}

static function <none>(e: other, _: other) {
  switch (reg1.expr.constructorIndex) {
    default:
      // error@36873
    case 1:
      var n = reg1.expr.0;
      // push@64
    case 3:
      e = reg1.expr.0;
      var f = reg1.expr.1;
      if (e.2.length <= 0) {
      }
      e.2.array[0](e);
      // push@64
  }
}

