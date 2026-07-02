// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.runtime._Copy.$ObjectCache extends hl.Class {

  dynamic function __constructor__() {
    this.cache = new haxe.ds.ObjectMap@347();
  }
}

class haxe.runtime.$Copy extends hl.Class {

  dynamic function __constructor__() {
    this.cache = new haxe.runtime._Copy.ObjectCache@24794();
    // alloc_array@333
    // <none>@334
    this.workList = <none>(alloc_array([missing expr], 0));
  }

  dynamic function copy(): Dynamic {
    var copy = new haxe.runtime.Copy@24795();
    // copyValue@31015
    v = copy.copyValue(v);
    // finalize@31017
    copy.finalize();
    return v;
  }
}

class haxe.runtime.Copy {
  var cache: haxe.runtime._Copy.ObjectCache;
  var workList: hl.types.ArrayObj;

  static function __constructor__(_: haxe.runtime.Copy) {
    this.cache = new haxe.runtime._Copy.ObjectCache@24794();
    // alloc_array@333
    // <none>@334
    this.workList = <none>(alloc_array([missing expr], 0));
  }

  static function copy(v: Dynamic): Dynamic {
    var copy = new haxe.runtime.Copy@24795();
    // copyValue@31015
    v = copy.copyValue(v);
    // finalize@31017
    copy.finalize();
    return v;
  }

  function defer(_: Function) {
    // push@64
  }

  function copyValue(_: Dynamic): Dynamic {
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      case 0:
        return v;
        // isOfType@387
        if (!isOfType(v, hl.BaseType)) {
          // isOfType@387
        }
        if (isOfType(v, hl.BaseType)) {
          return v;
        }
        // get@2568
        var vCopy = this.cache.cache.get(v);
        if (vCopy != null) {
          return vCopy;
        }
        var o = new dynobj@10325();
        // set@2567
        this.cache.cache.set(v, o);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = v;
        // closure capture
        <construct0>().2 = o;
        // closure : <none>@31019
        // defer@31014
        this.defer((_: other) -> {
          // copyFields@31016
          reg0.0.copyFields(reg0.1, reg0.2);
        });
        return o;
        return v;
        var c = typeof(v).0;
        if ($Date != c) {
          if ($String != c) {
            // get@2568
            vCopy = this.cache.cache.get(v);
            if (vCopy != null) {
              return vCopy;
            }
            if (hl.types.$ArrayBase != c) {
            }
            if (haxe.ds.$IntMap != c) {
            }
            if (haxe.ds.$List != c) {
            }
            if (haxe.ds.$ObjectMap != c) {
            }
            if (haxe.ds.$StringMap != c) {
            }
            if (haxe.io.$Bytes != c) {
              // createEmptyInstance@16346
              vCopy = createEmptyInstance(c);
              // set@2567
              this.cache.cache.set(v, vCopy);
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = v;
              // closure capture
              <construct0>().2 = vCopy;
              // closure : <none>@31020
              // defer@31014
              this.defer((_: other) -> {
                // copyFields@31016
                reg0.0.copyFields(reg0.1, reg0.2);
              });
              return vCopy;
              // alloc_array@333
              // <none>@334
              // alloc@626
              var a = alloc(<none>(alloc_array([missing expr], 0)), true);
              // set@2567
              this.cache.cache.set(v, a);
              v = v;
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = a;
              // closure capture
              <construct0>().2 = v;
              // closure : <none>@31021
              // defer@31014
              this.defer((_: other) -> {
                while (reg0.2.get_length() > 0) {
                  // get_length@552
                  var x = reg0.2.array(0);
                  0++;
                  if (x == null) {
                    // push@559
                  }
                  // copyValue@31015
                  // push@559
                }
              });
              return a;
              var map = new haxe.ds.IntMap@344();
              // set@2567
              this.cache.cache.set(v, map);
              v = v;
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = map;
              // closure capture
              <construct0>().2 = v;
              // closure : <none>@31022
              // defer@31014
              this.defer((_: other) -> {
                if (reg0.2 == null) {
                } else {
                  if (reg0.2. == null) {
                    reg0.2. = reg0.2;
                  }
                }
                while (reg4.keys().hasNext()) {
                  var k = reg4.keys().next();
                  var v = reg0.2.get(k);
                  // copyValue@31015
                  // set@2579
                  reg0.1.set(k, reg0.0.copyValue(v));
                }
              });
              return map;
              var l = new haxe.ds.List@325();
              // set@2567
              this.cache.cache.set(v, l);
              v = v;
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = l;
              // closure capture
              <construct0>().2 = v;
              // closure : <none>@31023
              // defer@31014
              this.defer((_: other) -> {
                while (reg0.2.h != null) {
                  var x = reg0.2.h.item;
                  // copyValue@31015
                  // add@3043
                  reg0.1.add(reg0.0.copyValue(x));
                }
              });
              return l;
              map = new haxe.ds.ObjectMap@347();
              // set@2567
              this.cache.cache.set(v, map);
              v = v;
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = map;
              // closure capture
              <construct0>().2 = v;
              // closure : <none>@31024
              // defer@31014
              this.defer((_: other) -> {
                if (reg0.2 == null) {
                } else {
                  if (reg0.2. == null) {
                    reg0.2. = reg0.2;
                  }
                }
                while (reg4.keys().hasNext()) {
                  var k = reg4.keys().next();
                  var v = reg0.2.get(k);
                  // copyValue@31015
                  // copyValue@31015
                  // set@2567
                  reg0.1.set(reg0.0.copyValue(k), reg0.0.copyValue(v));
                }
              });
              return map;
              map = new haxe.ds.StringMap@137();
              // set@2567
              this.cache.cache.set(v, map);
              v = v;
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = map;
              // closure capture
              <construct0>().2 = v;
              // closure : <none>@31025
              // defer@31014
              this.defer((_: other) -> {
                if (reg0.2 == null) {
                } else {
                  if (reg0.2. == null) {
                    reg0.2. = reg0.2;
                  }
                }
                while (reg4.keys().hasNext()) {
                  var k = reg4.keys().next();
                  var v = reg0.2.get(k);
                  // copyValue@31015
                  // set@533
                  reg0.1.set(k, reg0.0.copyValue(v));
                }
              });
              return map;
            }
            v = v;
            // sub@355
            var nv = v.sub(0, v.length);
            // set@2567
            this.cache.cache.set(v, nv);
            return nv;
          }
        }
        return v;
        var en = typeof(v).0;
        v = v;
        var vEnumValue = v;
        // get@2568
        vCopy = this.cache.cache.get(vEnumValue);
        if (vCopy != null) {
          return vCopy;
        }
        // enumParameters@16381
        var args = enumParameters(vEnumValue);
        // get_length@552
        if (args.get_length() == 0) {
          // set@2567
          this.cache.cache.set(vEnumValue, vEnumValue);
          return vEnumValue;
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        var newArgs = alloc(<none>(alloc_array([missing expr], 0)), true);
        while (args.get_length() > 0) {
          // get_length@552
          var arg = args.array(0);
          0++;
          // copyValue@31015
          // push@559
        }
        // enumIndex@16379
        // createEnumIndex@16371
        nv = createEnumIndex(en, enumIndex(vEnumValue), newArgs);
        // set@2567
        this.cache.cache.set(v, nv);
        return nv;
    }
    return null;
  }

  function copyFields(nv: Dynamic, _: Dynamic) {
    // fields@15986
    while (fields(v).length > 0) {
      if (fields(v).length <= 0) {
        var f = null;
      }
      f = fields(v).array[0];
      0++;
      // field@15987
      // copyValue@31015
      var e = this.copyValue(field(v, f));
      // setField@15989
      setField(nv, f, e);
    }
  }

  function finalize() {
    while (this.workList.length > 0) {
      // pop@63
      this.workList.pop()();
    }
  }
}

static function <none>(_: other) {
  // copyFields@31016
  reg0.0.copyFields(reg0.1, reg0.2);
}

static function <none>(_: other) {
  // copyFields@31016
  reg0.0.copyFields(reg0.1, reg0.2);
}

static function <none>(_: other) {
  while (reg0.2.get_length() > 0) {
    // get_length@552
    var x = reg0.2.array(0);
    0++;
    if (x == null) {
      // push@559
    }
    // copyValue@31015
    // push@559
  }
}

static function <none>(_: other) {
  if (reg0.2 == null) {
  } else {
    if (reg0.2. == null) {
      reg0.2. = reg0.2;
    }
  }
  while (reg4.keys().hasNext()) {
    var k = reg4.keys().next();
    var v = reg0.2.get(k);
    // copyValue@31015
    // set@2579
    reg0.1.set(k, reg0.0.copyValue(v));
  }
}

static function <none>(_: other) {
  while (reg0.2.h != null) {
    var x = reg0.2.h.item;
    // copyValue@31015
    // add@3043
    reg0.1.add(reg0.0.copyValue(x));
  }
}

static function <none>(_: other) {
  if (reg0.2 == null) {
  } else {
    if (reg0.2. == null) {
      reg0.2. = reg0.2;
    }
  }
  while (reg4.keys().hasNext()) {
    var k = reg4.keys().next();
    var v = reg0.2.get(k);
    // copyValue@31015
    // copyValue@31015
    // set@2567
    reg0.1.set(reg0.0.copyValue(k), reg0.0.copyValue(v));
  }
}

static function <none>(_: other) {
  if (reg0.2 == null) {
  } else {
    if (reg0.2. == null) {
      reg0.2. = reg0.2;
    }
  }
  while (reg4.keys().hasNext()) {
    var k = reg4.keys().next();
    var v = reg0.2.get(k);
    // copyValue@31015
    // set@533
    reg0.1.set(k, reg0.0.copyValue(v));
  }
}

