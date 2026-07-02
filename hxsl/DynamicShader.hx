// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._DynamicShader.$Access extends hl.Class {

  dynamic function __constructor__(index: Int, fields: Int, _: hl.types.ArrayObj) {
    this.kind = kind;
    this.index = index;
    this.fields = fields;
  }
}

class hxsl.$DynamicShader extends hl.Class {

  dynamic function __constructor__(name: hxsl.SharedShader, _: <none>) {
    this.varNames = new haxe.ds.StringMap@137();
    this.varIndexes = new haxe.ds.IntMap@344();
    this.accesses = new hl.types.ArrayObj@45();
    this.floats = new hl.types.ArrayBytes_Float@36();
    this.values = new hl.types.ArrayDyn@122();
    this.shader = s;
    this.instanceName = name;
    // __constructor__@3459
    __constructor__(this);
    while (s.data.vars.length > 0) {
      if (s.data.vars.length <= 0) {
        var v = null;
      }
      v = s.data.vars.array[0];
      0++;
      // addVarIndex@21650
      this.addVarIndex(v, null, null);
    }
  }
}

class hxsl.DynamicShader extends hxsl.Shader {
  var instanceName: <none>;
  var values: hl.types.ArrayDyn;
  var floats: hl.types.ArrayBytes_Float;
  var accesses: hl.types.ArrayObj;
  var varIndexes: haxe.ds.IntMap;
  var varNames: haxe.ds.StringMap;

  static function __constructor__(s: hxsl.DynamicShader, name: hxsl.SharedShader, _: <none>) {
    this.varNames = new haxe.ds.StringMap@137();
    this.varIndexes = new haxe.ds.IntMap@344();
    this.accesses = new hl.types.ArrayObj@45();
    this.floats = new hl.types.ArrayBytes_Float@36();
    this.values = new hl.types.ArrayDyn@122();
    this.shader = s;
    this.instanceName = name;
    // __constructor__@3459
    __constructor__(this);
    while (s.data.vars.length > 0) {
      if (s.data.vars.length <= 0) {
        var v = null;
      }
      v = s.data.vars.array[0];
      0++;
      // addVarIndex@21650
      this.addVarIndex(v, null, null);
    }
  }

  function addVarIndex(access: hxsl.TVar, defObj: hxsl._DynamicShader.Access, _: Dynamic) {
    if (v.kind != [unknown enum variant]) {
      return;
    }
    switch (v.type.constructorIndex) {
      default:
        var isFloat = false;
      case 1:
        if (access == null) {
        }
        isFloat = false;
    }
    var vid = if (isFloat) {
      this.floats.length;
    } else {
      // get_length@552
      this.values.get_length();
    };
    if (access != null) {
      access = new hxsl._DynamicShader.Access@17176(2, access.index, access.fields);
    }
    if (v.type.constructorIndex == 13) {
      var vl = v.type.0;
      var vobj = new dynobj@10325();
      if (access == null) {
        // push@559
        access = new hxsl._DynamicShader.Access@17176(2, vid, [missing expr]);
        // set@533
        this.varNames.set(v.name, vid);
      } else {
        // setField@15989
        setField(defObj, v.name, vobj);
      }
      while (vl.length > 0) {
        if (vl.length <= 0) {
          v = null;
        }
        v = vl.array[0];
        0++;
        // push@64
        // addVarIndex@21650
        this.addVarIndex(v, access, vobj);
        // pop@63
      }
      return;
    }
    var value = null;
    switch (v.type.constructorIndex) {
      case 2:
        value = false;
      case 1:
        value = 0;
      case 5:
        value = if (v.type.0 == 4) {
          new h3d.Vector4Impl@323(0, 0, 0, 1);
        } else {
          new h3d.VectorImpl@664(0, 0, 0);
        };
      case 6:
        var m = new h3d.MatrixImpl@649();
        value = m;
    }
    if (access == null) {
      if (isFloat) {
      }
    }
    var vidx = this.accesses.length;
    if (access == null) {
      if (isFloat) {
      }
    }
  }

  function getParamIndex(_: hxsl.TVar): Int {
    // get@2580
    return this.varIndexes.get(p.id);
  }

  function getParamValue(_: Int): Dynamic {
    var a = if (this.accesses.length <= index) {
      null;
    } else {
      this.accesses.array[index];
    };
    switch (a.kind) {
      case 0:
        return this.values.array(a.index);
        if (this.floats.length <= a.index) {
        }
        return this.floats.bytes[a.index << 3];
        var v = this.values.array(a.index);
        while (a.fields.length > 0) {
          if (a.fields.length <= 0) {
            var f = null;
          }
          f = a.fields.array[0];
          0++;
          // field@15987
          v = field(v, f);
        }
        return v;
    }
    return null;
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    var a = if (this.accesses.length <= index) {
      null;
    } else {
      this.accesses.array[index];
    };
    if (a.kind == 1) {
      var v = if (this.floats.length <= a.index) {
        0;
      } else {
        this.floats.bytes[a.index << 3];
      };
      switch (type.constructorIndex) {
        default:
          // thrown@23
          throw thrown("invalid number value")
          // i32ToFloat@22700
          out[pos << 2] = i32ToFloat(v);
        case 3:
          out[pos << 2] = v;
      }
    } else {
      // getParamValue@21652
      // fillRec@3242
    }
  }

  function getParamFloatValue(_: Int): Float {
    var a = if (this.accesses.length <= index) {
      null;
    } else {
      this.accesses.array[index];
    };
    if (a.kind != 1) {
      // getParamValue@21652
      return this.getParamValue(index);
    }
    if (this.floats.length <= a.index) {
    }
    return this.floats.bytes[a.index << 3];
  }

  function setParamValue(value: hxsl.TVar, _: Dynamic) {
    // get@2580
    var vidx = this.varIndexes.get(p.id);
    var a = if (this.accesses.length <= vidx) {
      null;
    } else {
      this.accesses.array[vidx];
    };
    switch (a.kind) {
      case 0:
        this.values.allowReinterpret(a.index, value);
      case 1:
        if (this.floats.length <= a.index) {
          // __expand@196
          this.floats.__expand(a.index);
        }
        this.floats.bytes[a.index << 3] = value;
      case 2:
        var obj = this.values.array(a.index);
        while (a.fields.length - 1 > 0) {
          var i = 0;
          i++;
          if (a.fields.length <= i) {
          }
          // field@15987
          obj = field(obj, a.fields.array[i]);
        }
        if (a.fields.length <= a.fields.length - 1) {
        }
        // setField@15989
        setField(obj, a.fields.array[a.fields.length - 1], value);
    }
  }

  function setParamFloatValue(value: hxsl.TVar, _: Float) {
    // get@2580
    var vidx = this.varIndexes.get(p.id);
    var a = if (this.accesses.length <= vidx) {
      null;
    } else {
      this.accesses.array[vidx];
    };
    if (a.kind != 1) {
      // setParamValue@21655
      this.setParamValue(p, value);
      return;
    }
    if (this.floats.length <= a.index) {
      // __expand@196
      this.floats.__expand(a.index);
    }
    this.floats.bytes[a.index << 3] = value;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    var c = this.shader.consts;
    while (c != null) {
      if (c.globalId != 0) {
        c = c.next;
        continue;
      }
      // get@2580
      // getParamValue@21652
      var v = this.getParamValue(this.varIndexes.get(c.v.id));
      switch (c.v.type.constructorIndex) {
        default:
          // thrown@23
          throw thrown("assert")
          v = v;
          if (v >> c.bits != 0) {
            // thrown@23
            throw thrown("Constant outside range")
          }
          this.constBits = this.constBits || v << c.pos;
        case 2:
          if (v) {
            this.constBits = this.constBits || 1 << c.pos;
          }
        case 17:
          var n = c.v.type.0;
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("TODO:" + string(c.v.type))
      }
      c = c.next;
    }
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getVariable(_: <none>): Dynamic {
    // get@532
    var vid = this.varNames.get(name);
    if (vid == null) {
      return null;
    }
    if (vid != null) {
      if (0 > vid) {
        if (this.floats.length <= -vid - 1) {
        }
        return this.floats.bytes[-vid - 1 << 3];
      }
    }
    return this.values.array(vid);
  }

  function setVariable(value: <none>, _: Dynamic): Bool {
    // get@532
    var vid = this.varNames.get(name);
    if (vid == null) {
      return false;
    }
    if (vid != null) {
    }
    if (0 > vid) {
      if (this.floats.length <= -vid - 1) {
        // __expand@196
        this.floats.__expand(-vid - 1);
      }
      this.floats.bytes[-vid - 1 << 3] = value;
    } else {
      this.values.allowReinterpret(vid, value);
    }
    return true;
  }

  function hscriptGet(_: <none>): Dynamic {
    // get@532
    var vid = this.varNames.get(field);
    if (vid == null) {
      // getProperty@16404
      return getProperty(this, field);
    }
    if (vid != null) {
      if (0 > vid) {
        if (this.floats.length <= -vid - 1) {
        }
        return this.floats.bytes[-vid - 1 << 3];
      }
    }
    return this.values.array(vid);
  }

  function hscriptSet(value: <none>, _: Dynamic): Dynamic {
    // get@532
    var vid = this.varNames.get(field);
    if (vid == null) {
      // setProperty@16405
      setProperty(this, field, value);
      return value;
    }
    if (vid != null) {
    }
    if (0 > vid) {
      if (this.floats.length <= -vid - 1) {
        // __expand@196
        this.floats.__expand(-vid - 1);
      }
      this.floats.bytes[-vid - 1 << 3] = value;
    } else {
      this.values.allowReinterpret(vid, value);
    }
    return value;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    return "DynamicShader<" + this.shader.data.name + ">";
  }
}

