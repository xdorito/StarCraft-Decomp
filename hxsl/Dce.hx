// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Dce extends hl.Class {

  dynamic function __constructor__() {
    // closure : checkBranches@24969
    this.checkBranchesFun = this.checkBranches;
  }
}

class hxsl._Dce.$Exit extends hl.Class {

  dynamic function __constructor__() {}
}

class hxsl._Dce.$VarDeps extends hl.Class {

  dynamic function __constructor__(_: hxsl.TVar) {
    this.used = 0;
    this.keep = 0;
    this.v = v;
    this.deps = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.adeps = <none>(alloc_array([missing expr], 0));
  }
}

class hxsl._Dce.$VarRel extends hl.Class {

  dynamic function __constructor__(_: hxsl._Dce.VarDeps) {
    this.fields = 0;
    this.v = v;
  }
}

class hxsl._Dce.$WriteTo extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.vars = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.bits = allocI32(alloc_bytes(0), 0);
  }
}

// <failed to decompile class hxsl.Dce>

class hxsl._Dce.WriteTo {
  var vars: hl.types.ArrayObj;
  var bits: hl.types.ArrayBytes_Int;

  static function __constructor__(_: hxsl._Dce.WriteTo) {
    // alloc_array@333
    // <none>@334
    this.vars = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.bits = allocI32(alloc_bytes(0), 0);
  }

  function push(b: hxsl._Dce.VarDeps, _: Int) {
    // push@64
    // push@302
  }

  function pop() {
    // pop@63
    // pop@301
  }

  function append(b: hxsl._Dce.VarDeps, _: Int) {
    while (this.vars.length > 0) {
      if (this.vars.length <= 0) {
        var v2 = null;
      }
      v2 = this.vars.array[0];
      var i = 0;
      i++;
      if (v2 == v) {
        if (this.bits.length <= i) {
          // __expand@332
          this.bits.__expand(i);
        }
        this.bits.bytes[i << 2] = this.bits.bytes[i << 2] || b;
        return;
      }
    }
    // push@36918
    this.push(v, b);
  }

  function appendTo(_: hxsl._Dce.WriteTo) {
    while (this.vars.length > 0) {
      if (this.vars.length <= 0) {
        var v = null;
      }
      v = this.vars.array[0];
      var i = 0;
      i++;
      if (this.bits.length <= i) {
      }
      // append@36920
      w.append(v, this.bits.bytes[i << 2]);
    }
  }
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  // check@24968
  e.0.check(reg1, e.1, e.2);
}

static function <none>(e: other, _: hxsl.TExpr) {
  if (reg1.e.constructorIndex == 1) {
    var v = reg1.e.0;
    // get@24961
    // push@64
  } else {
    if (e.2.length <= 0) {
    }
    // iter@26441
    iter(reg1, e.2.array[0]);
  }
}

