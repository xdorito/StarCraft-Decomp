// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hscript.$LiveClass>

class hscript.$LiveClassRuntime extends hl.Class {

  dynamic function log() {
    // println@454
    println(msg);
  }

  dynamic function __constructor__(file: hl.Class, idents: <none>, _: hl.types.ArrayObj) {
    this.version = 0;
    // alloc_array@333
    // <none>@334
    this.newVars = <none>(alloc_array([missing expr], 0));
    this.functions = new haxe.ds.StringMap@137();
    this.cl = cl;
    // getClassName@15770
    this.className = getClassName(cl);
    this.idents = idents;
    // closure : onChange@35967
    // registerFile@27704
    this.path = registerFile(file, this.onChange);
    if (this.path != null) {
      // closure : onChange@35967
      // delay@2867
    }
  }
}

class hscript._LiveClass.$LiveClassInterp extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.functions = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.newVarCount = 0;
    this.version = -1;
    // __constructor__@10000
    __constructor__(this);
  }
}

class hscript.LiveClassRuntime {
  var cl: hl.Class;
  var type: other;
  var className: <none>;
  var idents: hl.types.ArrayObj;
  var functions: haxe.ds.StringMap;
  var newVars: hl.types.ArrayObj;
  var compiledFields: haxe.ds.StringMap;
  var chk: hscript.Checker;
  var version: Int;
  var path: <none>;

  static function log(msg: <none>) {
    // println@454
    println(msg);
  }

  static function __constructor__(cl: hscript.LiveClassRuntime, file: hl.Class, idents: <none>, _: hl.types.ArrayObj) {
    this.version = 0;
    // alloc_array@333
    // <none>@334
    this.newVars = <none>(alloc_array([missing expr], 0));
    this.functions = new haxe.ds.StringMap@137();
    this.cl = cl;
    // getClassName@15770
    this.className = getClassName(cl);
    this.idents = idents;
    // closure : onChange@35967
    // registerFile@27704
    this.path = registerFile(file, this.onChange);
    if (this.path != null) {
      // closure : onChange@35967
      // delay@2867
    }
  }

  function loadType() {
    // resolve@17962
    this.type = getTypes().resolve(this.className, null);
    this.compiledFields = new haxe.ds.StringMap@137();
    if (this.type.constructorIndex == 9) {
      var c = this.type.0;
      // iterator@537
      var f = c.fields.iterator();
      while (f.hasNext()) {
        f = f.next();
        // set@533
        this.compiledFields.set(f.name, true);
      }
    }
  }

  function onChange() {
    if (this.type == null) {
      // loadType@35966
      reg1.loadType();
    }
    try {
      var content = hscript.$LiveClass.getContent(this.path);
      var parser = new hscript.Parser@5530();
      parser.allowTypes = true;
      parser.allowMetadata = true;
      parser.allowJSON = true;
      // parseModule@17996
      var defs = parser.parseModule(content, this.path, null);
      while (defs.length > 0) {
        if (defs.length <= 0) {
          var d = null;
        }
        d = defs.array[0];
        0++;
        if (d.constructorIndex == 2) {
          var c = d.0;
          // split@7
          // pop@63
          if (c.name == this.className.split(".").pop()) {
            // alloc_array@333
            // <none>@334
            var todo = <none>(alloc_array([missing expr], 0));
            // alloc_array@333
            // <none>@334
            var done = <none>(alloc_array([missing expr], 0));
            while (c.fields.length > 0) {
              if (c.fields.length <= 0) {
                var cf = null;
              }
              cf = c.fields.array[0];
              0++;
              // indexOf@75
              if (0 <= cf.access.indexOf([unknown enum variant], null)) {
                continue;
              }
              switch (cf.kind.constructorIndex) {
                case 0:
                  var f = cf.kind.0;
                  // alloc_array@333
                  // get@532
                  alloc_array([missing expr], 1)[0] = this.functions.get(cf.name);
                  // <none>@334
                  var v = <none>(alloc_array([missing expr], 1));
                  // toString@18055
                  var code = toString(f.expr);
                  if (v.length <= 0) {
                  }
                  if (v.array[0] == null) {
                    // indexOf@75
                    if (v.length <= 0) {
                      // __expand@84
                      v.__expand(0);
                    }
                    v.array[0] = {index: this.idents.indexOf(cf.name, null), prev: code, value: null};
                    if (v.length <= 0) {
                    }
                    // set@533
                    this.functions.set(cf.name, v.array[0]);
                  }
                  if (v.length <= 0) {
                  }
                  if (v.array[0].prev != code) {
                    var e = {e: EFunction(f.args, f.expr, cf.name, null), line: f.expr.line, origin: f.expr.origin, pmax: f.expr.pmax, pmin: f.expr.pmin};
                    // push@64
                    // closure capture
                    <construct0>().0 = this;
                    // closure capture
                    <construct0>().1 = v;
                    // closure capture
                    <construct0>().2 = code;
                    // closure capture
                    <construct0>().3 = e;
                    // closure : <none>@35976
                    // push@64
                  }
                case 1:
                  v = cf.kind.0;
                  // exists@534
                  if (!this.compiledFields.exists(cf.name)) {
                    if (v.get == null) {
                    }
                    if (v.set != null) {
                      continue;
                    }
                    // push@64
                    // closure capture
                    <construct0>().0 = this;
                    // closure capture
                    <construct0>().1 = cf;
                    // closure capture
                    <construct0>().2 = v;
                    // closure : <none>@35978
                    // push@64
                  }
              }
            }
            if (todo.length > 0) {
              // checkCode@35968
              reg1.version++;
              reg1.version = reg1.version;
            }
          }
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(v.array[0]).__exceptionMessage(), hscript.$Error)) {
      e = caught(v.array[0]).__exceptionMessage();
      // string@388
      // log@35964
      log(string(e));
    } else {
      throw v.array[0]
    }
  }

  function checkCode(done: other, _: hl.types.ArrayObj): other {
    var chk = new hscript.Checker@5528(getTypes());
    chk.allowNew = true;
    chk.allowPrivateAccess = true;
    chk.allowGlobalTypes = true;
    // setGlobal@17906
    chk.setGlobal("this", this.type);
    while (this.newVars.length > 0) {
      if (this.newVars.length <= 0) {
        var v = null;
      }
      v = this.newVars.array[0];
      0++;
      // setGlobal@17906
      chk.setGlobal(v.name, v.type);
    }
    // check@17910
    while (done.length > 0) {
      if (done.length <= 0) {
        var f = null;
      }
      f = done.array[0];
      0++;
      f(chk);
    }
    return e;
  }

  function call(id: Dynamic, args: Int, _: hl.types.ArrayDyn): Dynamic {
    var interp = obj["__interp_inst"];
    if (interp == null) {
      interp = new hscript._LiveClass.LiveClassInterp@30110();
      // allowTypeResolve@9965
      interp.allowTypeResolve();
      // set@533
      interp.variables.set("this", obj);
      obj["__interp_inst"] = interp;
    }
    if (interp.version != this.version) {
      if (this.functions == null) {
      } else {
        if (this.functions. == null) {
          this.functions. = this.functions;
        }
      }
      while (reg13.keys().hasNext()) {
        var name = reg13.keys().next();
        var v = this.functions.get(name);
        if (v.value == null) {
          continue;
        }
        // execute@9975
        if (0 <= v.index) {
          // get@532
          interp.functions.allowReinterpret(v.index, interp.variables.get(name));
        }
      }
      interp.version = this.version;
      while (this.newVars.length > interp.newVarCount) {
        reg11++;
        interp.newVarCount = reg11;
        if (this.newVars.length <= interp.newVarCount) {
          v = null;
        }
        v = this.newVars.array[interp.newVarCount];
        if (v.expr == null) {
        }
        // execute@9975
        // set@533
        interp.variables.set(v.name, interp.execute(v.expr));
      }
    }
    // callMethod@16370
    return callMethod(null, interp.functions.array(id), args);
  }
}

// <failed to decompile class hscript.LiveClass>

static function <none>(ev: Function, _: Int) {
  ev();
}

static function <none>(chk: other, _: hscript.Checker) {
  if (chk.1.length <= 0) {
  }
  if (chk.1.array[0].value == null) {
    if (chk.1.length <= 0) {
    }
    if (0 <= chk.1.array[0].index) {
      if (chk.1.length <= 0) {
      }
      // dyn_op@35977
      chk.0.cl["__INTERP_BITS"] = dyn_op(9, chk.0.cl["__INTERP_BITS"], 1 << chk.1.array[0].index);
    }
  }
  if (chk.1.length <= 0) {
  }
  chk.1.array[0].value = chk.3;
  if (chk.1.length <= 0) {
  }
  chk.1.array[0].prev = chk.2;
}

static function <none>(chk: other, _: hscript.Checker) {
  // get@532
  // push@64
  // set@533
  chk.0.compiledFields.set(chk.1.name, true);
}

