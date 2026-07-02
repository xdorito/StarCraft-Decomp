// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.$RenderContext extends hl.Class {
  var STRICT: Bool;
  var inst: h3d.impl.RenderContext;

  dynamic function __constructor__() {
    this.shaderBuffers = new h3d.shader.Buffers@456();
    this.engine = h3d.$Engine.CURRENT;
    this.frame = 0;
    this.time = 0;
    this.elapsedTime = 1 / getDefaultFrameRate();
    this.textures = new h3d.impl.TextureCache@454();
    this.globals = new hxsl.Globals@455();
  }

  dynamic function getType(): h3d.impl.RenderContext {
    // check@14
    if (cl.check(h3d.impl.$RenderContext.inst)) {
    }
    return null;
  }

  dynamic function fillIntParam(pos: Int, out: hl.Bytes) {
    // i32ToFloat@22700
    out[pos << 2] = i32ToFloat(v);
  }

  dynamic function get(): h3d.impl.RenderContext {
    return h3d.impl.$RenderContext.inst;
  }

  dynamic function fillRec(type: other, out: hl.Bytes, pos: Int): Int {
    switch (type.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("assert " + string(type))
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(v);
        return 1;
        if (v) {
        }
        out[pos << 2] = 0;
        return 1;
        out[pos << 2] = v;
        return 1;
        var n = type.0;
        if (n == 4) {
          v = v;
          reg12++;
          out[pos << 2] = v.x;
          reg12++;
          out[reg12 << 2] = v.y;
          reg12++;
          out[reg12 << 2] = v.z;
          reg12++;
          out[reg12 << 2] = v.w;
          return 4;
        }
        v = v;
        reg14++;
        out[reg12 << 2] = v.x;
        reg14++;
        out[reg14 << 2] = v.y;
        if (n == 3) {
          reg14++;
          out[reg14 << 2] = v.z;
        }
        return n;
        var m = v;
        reg4++;
        out[reg14 << 2] = m._11;
        reg4++;
        out[reg4 << 2] = m._21;
        reg4++;
        out[reg4 << 2] = m._31;
        reg4++;
        out[reg4 << 2] = 0;
        reg4++;
        out[reg4 << 2] = m._12;
        reg4++;
        out[reg4 << 2] = m._22;
        reg4++;
        out[reg4 << 2] = m._32;
        reg4++;
        out[reg4 << 2] = 0;
        reg4++;
        out[reg4 << 2] = m._13;
        reg4++;
        out[reg4 << 2] = m._23;
        reg4++;
        out[reg4 << 2] = m._33;
        reg4++;
        out[reg4 << 2] = 0;
        return 12;
        m = v;
        reg4++;
        out[reg4 << 2] = m._11;
        reg4++;
        out[reg4 << 2] = m._21;
        reg4++;
        out[reg4 << 2] = m._31;
        reg4++;
        out[reg4 << 2] = m._41;
        reg4++;
        out[reg4 << 2] = m._12;
        reg4++;
        out[reg4 << 2] = m._22;
        reg4++;
        out[reg4 << 2] = m._32;
        reg4++;
        out[reg4 << 2] = m._42;
        reg4++;
        out[reg4 << 2] = m._13;
        reg4++;
        out[reg4 << 2] = m._23;
        reg4++;
        out[reg4 << 2] = m._33;
        reg4++;
        out[reg4 << 2] = m._43;
        reg4++;
        out[reg4 << 2] = m._14;
        reg4++;
        out[reg4 << 2] = m._24;
        reg4++;
        out[reg4 << 2] = m._34;
        reg4++;
        out[reg4 << 2] = m._44;
        return 16;
        m = v;
        reg4++;
        out[reg4 << 2] = m._11;
        reg4++;
        out[reg4 << 2] = m._21;
        reg4++;
        out[reg4 << 2] = m._31;
        reg4++;
        out[reg4 << 2] = m._41;
        reg4++;
        out[reg4 << 2] = m._12;
        reg4++;
        out[reg4 << 2] = m._22;
        reg4++;
        out[reg4 << 2] = m._32;
        reg4++;
        out[reg4 << 2] = m._42;
        reg4++;
        out[reg4 << 2] = m._13;
        reg4++;
        out[reg4 << 2] = m._23;
        reg4++;
        out[reg4 << 2] = m._33;
        reg4++;
        out[reg4 << 2] = m._43;
        return 12;
        var vl = type.0;
        var tot = 0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            var vv = null;
          }
          vv = vl.array[0];
          0++;
          // field@15987
          // fillRec@3242
          tot = tot + fillRec(field(v, vv.name), vv.type, out, reg4 + tot);
        }
        return tot;
        switch (type.0.constructorIndex) {
          default:
            if (type.1.constructorIndex == 0) {
              var t = type.0;
              var len = type.1.0;
              v = v;
              var size = 0;
              while (len > 0) {
                var i = 0;
                i++;
                n = v.array(i);
                if (n == null) {
                  break;
                }
                // fillRec@3242
                size = fillRec(n, t, out, reg4);
                pos = reg4 + size;
              }
              return reg16 * size;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
            if (type.1.constructorIndex == 0) {
              len = type.1.0;
              v = v;
              var count = if (len > v.length) {
                v.length;
              } else {
                len;
              };
              while (count > 0) {
                i = 0;
                i++;
                reg26++;
                if (v.length <= i) {
                }
                out[pos << 2] = v.bytes[i << 3];
              }
              return count;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
            if (t.0 == 4) {
              if (t.1.constructorIndex == 1) {
                if (type.1.constructorIndex == 0) {
                  len = type.1.0;
                  v = v;
                  while (len > 0) {
                    i = 0;
                    i++;
                    if (v.length <= i) {
                      n = null;
                    }
                    n = v.array[i];
                    if (n == null) {
                      break;
                    }
                    reg18++;
                    out[reg26 << 2] = n.x;
                    reg18++;
                    out[reg18 << 2] = n.y;
                    reg18++;
                    out[reg18 << 2] = n.z;
                    reg18++;
                    out[reg18 << 2] = n.w;
                  }
                  return reg14 * 4;
                }
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("assert " + string(type))
              }
              if (type.1.constructorIndex == 0) {
                t = t;
                len = type.1.0;
                v = v;
                size = 0;
                while (len > 0) {
                  i = 0;
                  i++;
                  n = v.array(i);
                  if (n == null) {
                    break;
                  }
                  // fillRec@3242
                  size = fillRec(n, t, out, reg18);
                  pos = reg18 + size;
                }
                return reg16 * size;
              }
              // string@388
              // __add__@21
              // thrown@23
              throw thrown("assert " + string(type))
            }
            if (type.1.constructorIndex == 0) {
              t = t;
              len = type.1.0;
              v = v;
              size = 0;
              while (len > 0) {
                i = 0;
                i++;
                n = v.array(i);
                if (n == null) {
                  break;
                }
                // fillRec@3242
                size = fillRec(n, t, out, pos);
                pos = pos + size;
              }
              return reg16 * size;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
            if (type.1.constructorIndex == 0) {
              len = type.1.0;
              v = v;
              while (len > 0) {
                i = 0;
                i++;
                if (v.length <= i) {
                  m = null;
                }
                m = v.array[i];
                if (m == null) {
                  break;
                }
                reg18++;
                out[pos << 2] = m._11;
                reg18++;
                out[reg18 << 2] = m._21;
                reg18++;
                out[reg18 << 2] = m._31;
                reg18++;
                out[reg18 << 2] = m._41;
                reg18++;
                out[reg18 << 2] = m._12;
                reg18++;
                out[reg18 << 2] = m._22;
                reg18++;
                out[reg18 << 2] = m._32;
                reg18++;
                out[reg18 << 2] = m._42;
                reg18++;
                out[reg18 << 2] = m._13;
                reg18++;
                out[reg18 << 2] = m._23;
                reg18++;
                out[reg18 << 2] = m._33;
                reg18++;
                out[reg18 << 2] = m._43;
              }
              return reg14 * 12;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
        }
        v = v;
        // i32ToFloat@22700
        out[reg18 << 2] = i32ToFloat(v.handle);
        // i32ToFloat@22700
        out[reg18 + 1 << 2] = i32ToFloat(v.handle >> 32);
      case 19:
        v = v;
        // i32ToFloat@22700
        out[reg18 << 2] = i32ToFloat(v.handle);
    }
    return 0;
  }
}

class h3d.impl.RenderContext {
  var engine: h3d.Engine;
  var time: Float;
  var elapsedTime: Float;
  var frame: Int;
  var textures: h3d.impl.TextureCache;
  var globals: hxsl.Globals;
  var shaderBuffers: h3d.shader.Buffers;
  static var STRICT: Bool;
  static var inst: h3d.impl.RenderContext;

  static function __constructor__(_: h3d.impl.RenderContext) {
    this.shaderBuffers = new h3d.shader.Buffers@456();
    this.engine = h3d.$Engine.CURRENT;
    this.frame = 0;
    this.time = 0;
    this.elapsedTime = 1 / getDefaultFrameRate();
    this.textures = new h3d.impl.TextureCache@454();
    this.globals = new hxsl.Globals@455();
  }

  static function getType(cl: hl.Class): h3d.impl.RenderContext {
    // check@14
    if (cl.check(h3d.impl.$RenderContext.inst)) {
    }
    return null;
  }

  static function fillIntParam(v: Int, pos: Int, out: hl.Bytes) {
    // i32ToFloat@22700
    out[pos << 2] = i32ToFloat(v);
  }

  static function get(): h3d.impl.RenderContext {
    return h3d.impl.$RenderContext.inst;
  }

  static function fillRec(v: Dynamic, type: other, out: hl.Bytes, pos: Int): Int {
    switch (type.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("assert " + string(type))
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(v);
        return 1;
        if (v) {
        }
        out[pos << 2] = 0;
        return 1;
        out[pos << 2] = v;
        return 1;
        var n = type.0;
        if (n == 4) {
          v = v;
          reg12++;
          out[pos << 2] = v.x;
          reg12++;
          out[reg12 << 2] = v.y;
          reg12++;
          out[reg12 << 2] = v.z;
          reg12++;
          out[reg12 << 2] = v.w;
          return 4;
        }
        v = v;
        reg14++;
        out[reg12 << 2] = v.x;
        reg14++;
        out[reg14 << 2] = v.y;
        if (n == 3) {
          reg14++;
          out[reg14 << 2] = v.z;
        }
        return n;
        var m = v;
        reg4++;
        out[reg14 << 2] = m._11;
        reg4++;
        out[reg4 << 2] = m._21;
        reg4++;
        out[reg4 << 2] = m._31;
        reg4++;
        out[reg4 << 2] = 0;
        reg4++;
        out[reg4 << 2] = m._12;
        reg4++;
        out[reg4 << 2] = m._22;
        reg4++;
        out[reg4 << 2] = m._32;
        reg4++;
        out[reg4 << 2] = 0;
        reg4++;
        out[reg4 << 2] = m._13;
        reg4++;
        out[reg4 << 2] = m._23;
        reg4++;
        out[reg4 << 2] = m._33;
        reg4++;
        out[reg4 << 2] = 0;
        return 12;
        m = v;
        reg4++;
        out[reg4 << 2] = m._11;
        reg4++;
        out[reg4 << 2] = m._21;
        reg4++;
        out[reg4 << 2] = m._31;
        reg4++;
        out[reg4 << 2] = m._41;
        reg4++;
        out[reg4 << 2] = m._12;
        reg4++;
        out[reg4 << 2] = m._22;
        reg4++;
        out[reg4 << 2] = m._32;
        reg4++;
        out[reg4 << 2] = m._42;
        reg4++;
        out[reg4 << 2] = m._13;
        reg4++;
        out[reg4 << 2] = m._23;
        reg4++;
        out[reg4 << 2] = m._33;
        reg4++;
        out[reg4 << 2] = m._43;
        reg4++;
        out[reg4 << 2] = m._14;
        reg4++;
        out[reg4 << 2] = m._24;
        reg4++;
        out[reg4 << 2] = m._34;
        reg4++;
        out[reg4 << 2] = m._44;
        return 16;
        m = v;
        reg4++;
        out[reg4 << 2] = m._11;
        reg4++;
        out[reg4 << 2] = m._21;
        reg4++;
        out[reg4 << 2] = m._31;
        reg4++;
        out[reg4 << 2] = m._41;
        reg4++;
        out[reg4 << 2] = m._12;
        reg4++;
        out[reg4 << 2] = m._22;
        reg4++;
        out[reg4 << 2] = m._32;
        reg4++;
        out[reg4 << 2] = m._42;
        reg4++;
        out[reg4 << 2] = m._13;
        reg4++;
        out[reg4 << 2] = m._23;
        reg4++;
        out[reg4 << 2] = m._33;
        reg4++;
        out[reg4 << 2] = m._43;
        return 12;
        var vl = type.0;
        var tot = 0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            var vv = null;
          }
          vv = vl.array[0];
          0++;
          // field@15987
          // fillRec@3242
          tot = tot + fillRec(field(v, vv.name), vv.type, out, reg4 + tot);
        }
        return tot;
        switch (type.0.constructorIndex) {
          default:
            if (type.1.constructorIndex == 0) {
              var t = type.0;
              var len = type.1.0;
              v = v;
              var size = 0;
              while (len > 0) {
                var i = 0;
                i++;
                n = v.array(i);
                if (n == null) {
                  break;
                }
                // fillRec@3242
                size = fillRec(n, t, out, reg4);
                pos = reg4 + size;
              }
              return reg16 * size;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
            if (type.1.constructorIndex == 0) {
              len = type.1.0;
              v = v;
              var count = if (len > v.length) {
                v.length;
              } else {
                len;
              };
              while (count > 0) {
                i = 0;
                i++;
                reg26++;
                if (v.length <= i) {
                }
                out[pos << 2] = v.bytes[i << 3];
              }
              return count;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
            if (t.0 == 4) {
              if (t.1.constructorIndex == 1) {
                if (type.1.constructorIndex == 0) {
                  len = type.1.0;
                  v = v;
                  while (len > 0) {
                    i = 0;
                    i++;
                    if (v.length <= i) {
                      n = null;
                    }
                    n = v.array[i];
                    if (n == null) {
                      break;
                    }
                    reg18++;
                    out[reg26 << 2] = n.x;
                    reg18++;
                    out[reg18 << 2] = n.y;
                    reg18++;
                    out[reg18 << 2] = n.z;
                    reg18++;
                    out[reg18 << 2] = n.w;
                  }
                  return reg14 * 4;
                }
                // string@388
                // __add__@21
                // thrown@23
                throw thrown("assert " + string(type))
              }
              if (type.1.constructorIndex == 0) {
                t = t;
                len = type.1.0;
                v = v;
                size = 0;
                while (len > 0) {
                  i = 0;
                  i++;
                  n = v.array(i);
                  if (n == null) {
                    break;
                  }
                  // fillRec@3242
                  size = fillRec(n, t, out, reg18);
                  pos = reg18 + size;
                }
                return reg16 * size;
              }
              // string@388
              // __add__@21
              // thrown@23
              throw thrown("assert " + string(type))
            }
            if (type.1.constructorIndex == 0) {
              t = t;
              len = type.1.0;
              v = v;
              size = 0;
              while (len > 0) {
                i = 0;
                i++;
                n = v.array(i);
                if (n == null) {
                  break;
                }
                // fillRec@3242
                size = fillRec(n, t, out, pos);
                pos = pos + size;
              }
              return reg16 * size;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
            if (type.1.constructorIndex == 0) {
              len = type.1.0;
              v = v;
              while (len > 0) {
                i = 0;
                i++;
                if (v.length <= i) {
                  m = null;
                }
                m = v.array[i];
                if (m == null) {
                  break;
                }
                reg18++;
                out[pos << 2] = m._11;
                reg18++;
                out[reg18 << 2] = m._21;
                reg18++;
                out[reg18 << 2] = m._31;
                reg18++;
                out[reg18 << 2] = m._41;
                reg18++;
                out[reg18 << 2] = m._12;
                reg18++;
                out[reg18 << 2] = m._22;
                reg18++;
                out[reg18 << 2] = m._32;
                reg18++;
                out[reg18 << 2] = m._42;
                reg18++;
                out[reg18 << 2] = m._13;
                reg18++;
                out[reg18 << 2] = m._23;
                reg18++;
                out[reg18 << 2] = m._33;
                reg18++;
                out[reg18 << 2] = m._43;
              }
              return reg14 * 12;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("assert " + string(type))
        }
        v = v;
        // i32ToFloat@22700
        out[reg18 << 2] = i32ToFloat(v.handle);
        // i32ToFloat@22700
        out[reg18 + 1 << 2] = i32ToFloat(v.handle >> 32);
      case 19:
        v = v;
        // i32ToFloat@22700
        out[reg18 << 2] = i32ToFloat(v.handle);
    }
    return 0;
  }

  function setCurrent() {
    h3d.impl.$RenderContext.inst = this;
  }

  function clearCurrent() {
    if (h3d.impl.$RenderContext.inst == this) {
      h3d.impl.$RenderContext.inst = null;
    } else {
      // thrown@23
      throw thrown("Context has changed")
    }
  }

  function dispose() {
    // dispose@3744
    this.textures.dispose();
  }

  function shaderInfo(path: hxsl.ShaderList, _: <none>): <none> {
    // split@7
    // pop@63
    var name = path.split(".").pop();
    while (shaders != null) {
      var inst = shaders.s.instance;
      while (inst.shader.vars.length > 0) {
        if (inst.shader.vars.length <= 0) {
          var v = null;
        }
        v = inst.shader.vars.array[0];
        0++;
        if (v.name == name) {
          return shaders.s.<field7>();
        }
      }
      shaders = shaders.next;
    }
    return "(not found)";
  }

  function getPtr(_: hl.types.ArrayBytes_hl_F32): hl.Bytes {
    return data.bytes;
  }

  function getParamValue(shaders: hxsl.AllocParam, opt: hxsl.ShaderList, _: other): Dynamic {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    if (p.perObjectGlobal != null) {
      // get@2580
      var v = this.globals.map.get(p.perObjectGlobal.gid);
      if (v == null) {
        // __add__@21
        // __add__@21
        // shaderInfo@3236
        // __add__@21
        // thrown@23
        throw thrown("Missing global value " + p.perObjectGlobal.path + " for shader " + this.shaderInfo(shaders, p.perObjectGlobal.path))
      }
      if (p.type.constructorIndex == 17) {
        return v["texture"];
      }
      return v;
    }
    var si = shaders;
    var n = p.instance;
    while (n > 0) {
      n--;
      si = si.next;
    }
    v = si.s.priority(p.index);
    if (v == null) {
      if (!opt) {
        // string@388
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Missing param value " + string(si.s) + "." + p.name)
      }
    }
    return v;
  }

  function fillGlobals(s: h3d.shader.Buffers, _: hxsl.RuntimeShader) {
    while (s.vertex.globals != null) {
      // get@2580
      if (this.globals.map.get(s.vertex.globals.gid) == null) {
        // __add__@21
        // thrown@23
        throw thrown("Missing global value " + s.vertex.globals.path)
      }
      switch (s.vertex.globals.type.constructorIndex) {
        case 18:
          reg16++;
          if (buf.vertex.texHandles.length <= s.vertex.paramsTexHandleCount) {
            // __expand@84
            buf.vertex.texHandles.__expand(s.vertex.paramsTexHandleCount);
          }
          buf.vertex.texHandles.array[s.vertex.paramsTexHandleCount] = this.globals.map.get(s.vertex.globals.gid);
        case 19:
          reg16++;
          if (buf.vertex.bufHandles.length <= s.vertex.paramsBufHandleCount) {
            // __expand@84
            buf.vertex.bufHandles.__expand(s.vertex.paramsBufHandleCount);
          }
          buf.vertex.bufHandles.array[s.vertex.paramsBufHandleCount] = this.globals.map.get(s.vertex.globals.gid);
      }
      // fillRec@3242
    }
    if (s.fragment != null) {
      while (s.fragment.globals != null) {
        // get@2580
        if (this.globals.map.get(s.fragment.globals.gid) == null) {
          // __add__@21
          // thrown@23
          throw thrown("Missing global value " + s.fragment.globals.path)
        }
        switch (s.fragment.globals.type.constructorIndex) {
          case 18:
            reg16++;
            if (buf.fragment.texHandles.length <= s.fragment.paramsTexHandleCount) {
              // __expand@84
              buf.fragment.texHandles.__expand(s.fragment.paramsTexHandleCount);
            }
            buf.fragment.texHandles.array[s.fragment.paramsTexHandleCount] = this.globals.map.get(s.fragment.globals.gid);
          case 19:
            reg16++;
            if (buf.fragment.bufHandles.length <= s.fragment.paramsBufHandleCount) {
              // __expand@84
              buf.fragment.bufHandles.__expand(s.fragment.paramsBufHandleCount);
            }
            buf.fragment.bufHandles.array[s.fragment.paramsBufHandleCount] = this.globals.map.get(s.fragment.globals.gid);
        }
        // fillRec@3242
      }
    }
  }

  function fillParams(s: h3d.shader.Buffers, shaders: hxsl.RuntimeShader, compute: hxsl.ShaderList, _: other) {
    compute = if (compute == null) {
      false;
    } else {
      compute;
    };
    var curInstance = -1;
    var curInstanceValue = null;
    while (s.vertex.params != null) {
      if (s.vertex.params.perObjectGlobal == null) {
        if (curInstance == s.vertex.params.instance) {
        }
        curInstance = s.vertex.params.instance;
        if (compute) {
          curInstance++;
        }
        while (curInstance > 0) {
          curInstance--;
        }
        curInstanceValue = shaders.next.s;
        switch (s.vertex.params.type.constructorIndex) {
          case 18:
            if (curInstanceValue.priority(s.vertex.params.index) == null) {
              // string@388
              // __add__@21
              // __add__@21
              // __add__@21
              // thrown@23
              throw thrown("Missing param value " + string(curInstanceValue) + "." + s.vertex.params.name)
            }
            reg20++;
            if (buf.vertex.texHandles.length <= 0) {
              // __expand@84
              buf.vertex.texHandles.__expand(0);
            }
            buf.vertex.texHandles.array[0] = curInstanceValue.priority(s.vertex.params.index);
          case 19:
            if (curInstanceValue.priority(s.vertex.params.index) == null) {
              // string@388
              // __add__@21
              // __add__@21
              // __add__@21
              // thrown@23
              throw thrown("Missing param value " + string(curInstanceValue) + "." + s.vertex.params.name)
            }
            reg20++;
            if (buf.vertex.bufHandles.length <= 0) {
              // __expand@84
              buf.vertex.bufHandles.__expand(0);
            }
            buf.vertex.bufHandles.array[0] = curInstanceValue.priority(s.vertex.params.index);
        }
        curInstanceValue.constModified(s.vertex.params.index, s.vertex.params.type, buf.vertex.params.bytes, s.vertex.params.pos);
      }
      if (s.vertex.params.perObjectGlobal != null) {
        // get@2580
        if (this.globals.map.get(s.vertex.params.perObjectGlobal.gid) == null) {
          // __add__@21
          // __add__@21
          // shaderInfo@3236
          // __add__@21
          // thrown@23
          throw thrown("Missing global value " + s.vertex.params.perObjectGlobal.path + " for shader " + this.shaderInfo(reg24, s.vertex.params.perObjectGlobal.path))
        }
        if (s.vertex.params.type.constructorIndex == 17) {
        }
      }
      if (curInstance == s.vertex.params.instance) {
      }
      curInstance = s.vertex.params.instance;
      if (compute) {
        curInstance++;
      }
      while (curInstance > 0) {
        curInstance--;
      }
      curInstanceValue = reg24.next.s;
      if (curInstanceValue.priority(s.vertex.params.index) == null) {
        if (!false) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Missing param value " + string(curInstanceValue) + "." + s.vertex.params.name)
        }
      }
      // fillRec@3242
    }
    while (s.vertex.textures != null) {
      if (s.vertex.textures.perObjectGlobal != null) {
        // get@2580
        if (this.globals.map.get(s.vertex.textures.perObjectGlobal.gid) == null) {
          // __add__@21
          // __add__@21
          // shaderInfo@3236
          // __add__@21
          // thrown@23
          throw thrown("Missing global value " + s.vertex.textures.perObjectGlobal.path + " for shader " + this.shaderInfo(reg24, s.vertex.textures.perObjectGlobal.path))
        }
        if (s.vertex.textures.type.constructorIndex == 17) {
        }
      }
      if (curInstance == s.vertex.textures.instance) {
      }
      curInstance = s.vertex.textures.instance;
      if (compute) {
        curInstance++;
      }
      while (curInstance > 0) {
        curInstance--;
      }
      curInstanceValue = reg24.next.s;
      if (curInstanceValue.priority(s.vertex.textures.index) == null) {
        if (h3d.impl.$RenderContext.STRICT) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Missing param value " + string(curInstanceValue) + "." + s.vertex.textures.name)
        }
      }
      if (0 > s.vertex.textures.pos) {
        while (-s.vertex.textures.pos > 0) {
          reg42++;
          reg43++;
          if (curInstanceValue.priority(s.vertex.textures.index).length <= 0) {
          }
          if (buf.vertex.tex.length <= 0) {
            // __expand@84
            buf.vertex.tex.__expand(0);
          }
          buf.vertex.tex.array[0] = curInstanceValue.priority(s.vertex.textures.index).array[0];
        }
      }
      reg20++;
      if (buf.vertex.tex.length <= reg43) {
        // __expand@84
        buf.vertex.tex.__expand(reg43);
      }
      buf.vertex.tex.array[reg43] = curInstanceValue.priority(s.vertex.textures.index);
    }
    while (s.vertex.buffers != null) {
      if (s.vertex.buffers.perObjectGlobal != null) {
        // get@2580
        if (this.globals.map.get(s.vertex.buffers.perObjectGlobal.gid) == null) {
          // __add__@21
          // __add__@21
          // shaderInfo@3236
          // __add__@21
          // thrown@23
          throw thrown("Missing global value " + s.vertex.buffers.perObjectGlobal.path + " for shader " + this.shaderInfo(reg24, s.vertex.buffers.perObjectGlobal.path))
        }
        if (s.vertex.buffers.type.constructorIndex == 17) {
        }
      }
      if (curInstance == s.vertex.buffers.instance) {
      }
      curInstance = s.vertex.buffers.instance;
      if (compute) {
        curInstance++;
      }
      while (curInstance > 0) {
        curInstance--;
      }
      curInstanceValue = reg24.next.s;
      if (curInstanceValue.priority(s.vertex.buffers.index) == null) {
        if (h3d.impl.$RenderContext.STRICT) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Missing param value " + string(curInstanceValue) + "." + s.vertex.buffers.name)
        }
      }
      reg21++;
      if (buf.vertex.buffers.length <= 0) {
        // __expand@84
        buf.vertex.buffers.__expand(0);
      }
      buf.vertex.buffers.array[0] = curInstanceValue.priority(s.vertex.buffers.index);
    }
    if (s.fragment != null) {
      while (s.fragment.params != null) {
        if (s.fragment.params.perObjectGlobal == null) {
          if (curInstance == s.fragment.params.instance) {
          }
          curInstance = s.fragment.params.instance;
          if (compute) {
            curInstance++;
          }
          while (curInstance > 0) {
            curInstance--;
          }
          curInstanceValue = reg24.next.s;
          switch (s.fragment.params.type.constructorIndex) {
            case 18:
              if (curInstanceValue.priority(s.fragment.params.index) == null) {
                // string@388
                // __add__@21
                // __add__@21
                // __add__@21
                // thrown@23
                throw thrown("Missing param value " + string(curInstanceValue) + "." + s.fragment.params.name)
              }
              reg20++;
              if (buf.fragment.texHandles.length <= 0) {
                // __expand@84
                buf.fragment.texHandles.__expand(0);
              }
              buf.fragment.texHandles.array[0] = curInstanceValue.priority(s.fragment.params.index);
            case 19:
              if (curInstanceValue.priority(s.fragment.params.index) == null) {
                // string@388
                // __add__@21
                // __add__@21
                // __add__@21
                // thrown@23
                throw thrown("Missing param value " + string(curInstanceValue) + "." + s.fragment.params.name)
              }
              reg20++;
              if (buf.fragment.bufHandles.length <= 0) {
                // __expand@84
                buf.fragment.bufHandles.__expand(0);
              }
              buf.fragment.bufHandles.array[0] = curInstanceValue.priority(s.fragment.params.index);
          }
          curInstanceValue.constModified(s.fragment.params.index, s.fragment.params.type, buf.fragment.params.bytes, s.fragment.params.pos);
        }
        if (s.fragment.params.perObjectGlobal != null) {
          // get@2580
          if (this.globals.map.get(s.fragment.params.perObjectGlobal.gid) == null) {
            // __add__@21
            // __add__@21
            // shaderInfo@3236
            // __add__@21
            // thrown@23
            throw thrown("Missing global value " + s.fragment.params.perObjectGlobal.path + " for shader " + this.shaderInfo(reg24, s.fragment.params.perObjectGlobal.path))
          }
          if (s.fragment.params.type.constructorIndex == 17) {
          }
        }
        if (curInstance == s.fragment.params.instance) {
        }
        curInstance = s.fragment.params.instance;
        if (compute) {
          curInstance++;
        }
        while (curInstance > 0) {
          curInstance--;
        }
        curInstanceValue = reg24.next.s;
        if (curInstanceValue.priority(s.fragment.params.index) == null) {
          if (!false) {
            // string@388
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Missing param value " + string(curInstanceValue) + "." + s.fragment.params.name)
          }
        }
        // fillRec@3242
      }
      while (s.fragment.textures != null) {
        if (s.fragment.textures.perObjectGlobal != null) {
          // get@2580
          if (this.globals.map.get(s.fragment.textures.perObjectGlobal.gid) == null) {
            // __add__@21
            // __add__@21
            // shaderInfo@3236
            // __add__@21
            // thrown@23
            throw thrown("Missing global value " + s.fragment.textures.perObjectGlobal.path + " for shader " + this.shaderInfo(reg24, s.fragment.textures.perObjectGlobal.path))
          }
          if (s.fragment.textures.type.constructorIndex == 17) {
          }
        }
        if (curInstance == s.fragment.textures.instance) {
        }
        curInstance = s.fragment.textures.instance;
        if (compute) {
          curInstance++;
        }
        while (curInstance > 0) {
          curInstance--;
        }
        curInstanceValue = reg24.next.s;
        if (curInstanceValue.priority(s.fragment.textures.index) == null) {
          if (h3d.impl.$RenderContext.STRICT) {
            // string@388
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Missing param value " + string(curInstanceValue) + "." + s.fragment.textures.name)
          }
        }
        if (0 > s.fragment.textures.pos) {
          while (-s.fragment.textures.pos > 0) {
            reg42++;
            reg43++;
            if (curInstanceValue.priority(s.fragment.textures.index).length <= 0) {
            }
            if (buf.fragment.tex.length <= 0) {
              // __expand@84
              buf.fragment.tex.__expand(0);
            }
            buf.fragment.tex.array[0] = curInstanceValue.priority(s.fragment.textures.index).array[0];
          }
        }
        reg20++;
        if (buf.fragment.tex.length <= reg43) {
          // __expand@84
          buf.fragment.tex.__expand(reg43);
        }
        buf.fragment.tex.array[reg43] = curInstanceValue.priority(s.fragment.textures.index);
      }
      while (s.fragment.buffers != null) {
        if (s.fragment.buffers.perObjectGlobal != null) {
          // get@2580
          if (this.globals.map.get(s.fragment.buffers.perObjectGlobal.gid) == null) {
            // __add__@21
            // __add__@21
            // shaderInfo@3236
            // __add__@21
            // thrown@23
            throw thrown("Missing global value " + s.fragment.buffers.perObjectGlobal.path + " for shader " + this.shaderInfo(reg24, s.fragment.buffers.perObjectGlobal.path))
          }
          if (s.fragment.buffers.type.constructorIndex == 17) {
          }
        }
        if (curInstance == s.fragment.buffers.instance) {
        }
        curInstance = s.fragment.buffers.instance;
        if (compute) {
          curInstance++;
        }
        while (curInstance > 0) {
          curInstance--;
        }
        curInstanceValue = reg24.next.s;
        if (curInstanceValue.priority(s.fragment.buffers.index) == null) {
          if (h3d.impl.$RenderContext.STRICT) {
            // string@388
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Missing param value " + string(curInstanceValue) + "." + s.fragment.buffers.name)
          }
        }
        reg21++;
        if (buf.fragment.buffers.length <= 0) {
          // __expand@84
          buf.fragment.buffers.__expand(0);
        }
        buf.fragment.buffers.array[0] = curInstanceValue.priority(s.fragment.buffers.index);
      }
    }
  }
}

