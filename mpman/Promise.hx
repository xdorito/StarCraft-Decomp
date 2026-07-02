// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$Promise extends hl.Class {
  var None: Int;

  dynamic function iter(f: Function): mpman.Promise {
    var p = new mpman.Promise@3220();
    var it = i.iterator();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var loopRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = p;
    // closure capture
    <construct0>().2 = it;
    // closure capture
    <construct0>().3 = loopRec;
    // closure : <none>@37699
    if (loopRec.length <= 0) {
      // __expand@84
      loopRec.__expand(0);
    }
    loopRec.array[0] = (_: other) -> {
      if (!reg0.2.hasNext()) {
        // onResult@16131
        return;
      }
      // closure : <none>@37700
      // shield@16139
      // closure : <none>@37701
      // handle@16124
      // sendError@16129
      shield((_: other) -> {
        return reg0.0(reg0.2.next());
      }).handle((_: other, _: Dynamic) -> {
        if (_.3.length <= 0) {
        }
        _.3.array[0]();
      }).sendError(reg0.1);
    };
    if (loopRec.length <= 0) {
    }
    loopRec.array[0]();
    return p;
  }

  dynamic function sequence(ret: hl.types.ArrayDyn): mpman.Promise {
    if (list.length == 0) {
      // value@16134
      return value(ret);
    }
    ret = if (ret != null) {
      ret;
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
      alloc(<none>(alloc_array([missing expr], 0)), true);
    };
    // shift@66
    var e = list.shift();
    // closure capture
    <construct0>().0 = list;
    // closure capture
    <construct0>().1 = ret;
    // closure : <none>@37711
    // then@16126
    return e().then((r: other, _: Dynamic) -> {
      // push@559
      // sequence@16140
      return sequence(r.0, r.1);
    });
  }

  dynamic function join(): mpman.Promise {
    var parr = new mpman.Promise@3220();
    // alloc_array@333
    // <none>@334
    var p = i.iterator();
    while (p.hasNext()) {
      p = p.next();
      // push@64
    }
    var all = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    // alloc@626
    var results = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var c = allocI32(alloc_bytes(4), 1);
    if (all.length == 0) {
      // onResult@16131
    } else {
      p = i.iterator();
      while (p.hasNext()) {
        p = p.next();
        // closure capture
        <construct0>().0 = parr;
        // closure capture
        <construct0>().1 = all;
        // closure capture
        <construct0>().2 = results;
        // closure capture
        <construct0>().3 = c;
        // closure capture
        <construct0>().4 = p;
        // closure : <none>@37702
        // handle@16124
        // sendError@16129
        p.sendError(parr);
      }
    }
    return parr;
  }

  dynamic function onGlobalError() {}

  dynamic function shield(): mpman.Promise {
    try {
      return f();
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    mpman.$Promise.onGlobalError(e);
    // lateError@16121
    return new mpman.Promise@3220().lateError(e);
  }

  dynamic function jobs(i: hl.types.ArrayObj): mpman.Promise {
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = maxJobs;
    0++;
    // allocI32@53
    maxJobs = allocI32(alloc_bytes(4), 1);
    var parr = new mpman.Promise@3220();
    // alloc_array@333
    // <none>@334
    // alloc@626
    var results = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var index = allocI32(alloc_bytes(4), 1);
    if (maxJobs.length <= 0) {
    }
    if (maxJobs.bytes[0 << 2] <= 0) {
      if (maxJobs.length <= 0) {
        // __expand@332
        maxJobs.__expand(0);
      }
      maxJobs.bytes[0 << 2] = 1;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var next = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = maxJobs;
    // closure capture
    <construct0>().1 = i;
    // closure capture
    <construct0>().2 = parr;
    // closure capture
    <construct0>().3 = results;
    // closure capture
    <construct0>().4 = index;
    // closure capture
    <construct0>().5 = next;
    // closure : <none>@37703
    if (next.length <= 0) {
      // __expand@84
      next.__expand(0);
    }
    next.array[0] = (_: other) -> {
      if (reg0.4.length <= 0) {
        // __expand@332
        reg0.4.__expand(0);
      }
      var index = reg0.4.bytes[0 << 2];
      index++;
      reg0.4.bytes[0 << 2] = index;
      var p = if (reg0.1.length <= index) {
        null;
      } else {
        reg0.1.array[index];
      };
      if (p == null) {
        if (reg0.0.length <= 0) {
          // __expand@332
          reg0.0.__expand(0);
        }
        reg0.0.bytes[0 << 2]--;
        reg0.0.bytes[0 << 2] = reg0.0.bytes[0 << 2];
        if (reg0.0.length <= 0) {
        }
        if (reg0.0.bytes[0 << 2] == 0) {
          // onResult@16131
        }
        return;
      }
      p = p();
      // closure capture
      <construct0>().0 = reg0.3;
      // closure capture
      <construct0>().1 = reg0.5;
      // closure capture
      <construct0>().2 = reg0.0.bytes[0 << 2];
      // closure : <none>@37704
      // handle@16124
      // sendError@16129
      p.sendError(reg0.2);
    };
    i = 0;
    if (maxJobs.length <= 0) {
    }
    while (maxJobs.bytes[0 << 2] > i) {
      i++;
      if (next.length <= 0) {
      }
      next.array[0]();
    }
    return parr;
  }

  dynamic function loop(whileResult: Function, whileError: Function, delayMs: other, count: other): mpman.Promise {
    delayMs = if (delayMs == null) {
      0;
    } else {
      delayMs;
    };
    var p = new mpman.Promise@3220();
    // closure capture
    <construct0>().0 = exec;
    // closure capture
    <construct0>().1 = whileResult;
    // closure capture
    <construct0>().2 = whileError;
    // closure capture
    <construct0>().3 = delayMs;
    // closure capture
    <construct0>().4 = count;
    // closure capture
    <construct0>().5 = p;
    // closure : <none>@37705
    var rerun = (_: other) -> {
      // closure : <none>@37706
      // delay@2867
    };
    // closure capture
    <construct0>().0 = whileResult;
    // closure capture
    <construct0>().1 = count;
    // closure capture
    <construct0>().2 = p;
    // closure capture
    <construct0>().3 = rerun;
    // closure : <none>@37709
    // handle@16124
    // closure capture
    <construct0>().0 = whileError;
    // closure capture
    <construct0>().1 = count;
    // closure capture
    <construct0>().2 = p;
    // closure capture
    <construct0>().3 = rerun;
    // closure : <none>@37710
    // handleError@16125
    return p;
  }

  dynamic function value(): mpman.Promise {
    // onResult@16131
    return new mpman.Promise@3220().onResult(v, null);
  }

  dynamic function __constructor__() {
    this._handleError = null;
    // alloc_array@333
    // <none>@334
    this._handles = <none>(alloc_array([missing expr], 0));
  }
}

class mpman.Promise {
  var _handles: hl.types.ArrayObj;
  var _handleError: Function;
  var gotError: Bool;
  var gotResult: other;
  static var None: Int;

  static function iter(i: other, f: Function): mpman.Promise {
    var p = new mpman.Promise@3220();
    var it = i.iterator();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var loopRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = p;
    // closure capture
    <construct0>().2 = it;
    // closure capture
    <construct0>().3 = loopRec;
    // closure : <none>@37699
    if (loopRec.length <= 0) {
      // __expand@84
      loopRec.__expand(0);
    }
    loopRec.array[0] = (_: other) -> {
      if (!reg0.2.hasNext()) {
        // onResult@16131
        return;
      }
      // closure : <none>@37700
      // shield@16139
      // closure : <none>@37701
      // handle@16124
      // sendError@16129
      shield((_: other) -> {
        return reg0.0(reg0.2.next());
      }).handle((_: other, _: Dynamic) -> {
        if (_.3.length <= 0) {
        }
        _.3.array[0]();
      }).sendError(reg0.1);
    };
    if (loopRec.length <= 0) {
    }
    loopRec.array[0]();
    return p;
  }

  static function sequence(list: hl.types.ArrayObj, ret: hl.types.ArrayDyn): mpman.Promise {
    if (list.length == 0) {
      // value@16134
      return value(ret);
    }
    ret = if (ret != null) {
      ret;
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
      alloc(<none>(alloc_array([missing expr], 0)), true);
    };
    // shift@66
    var e = list.shift();
    // closure capture
    <construct0>().0 = list;
    // closure capture
    <construct0>().1 = ret;
    // closure : <none>@37711
    // then@16126
    return e().then((r: other, _: Dynamic) -> {
      // push@559
      // sequence@16140
      return sequence(r.0, r.1);
    });
  }

  static function join(i: other): mpman.Promise {
    var parr = new mpman.Promise@3220();
    // alloc_array@333
    // <none>@334
    var p = i.iterator();
    while (p.hasNext()) {
      p = p.next();
      // push@64
    }
    var all = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    // alloc@626
    var results = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var c = allocI32(alloc_bytes(4), 1);
    if (all.length == 0) {
      // onResult@16131
    } else {
      p = i.iterator();
      while (p.hasNext()) {
        p = p.next();
        // closure capture
        <construct0>().0 = parr;
        // closure capture
        <construct0>().1 = all;
        // closure capture
        <construct0>().2 = results;
        // closure capture
        <construct0>().3 = c;
        // closure capture
        <construct0>().4 = p;
        // closure : <none>@37702
        // handle@16124
        // sendError@16129
        p.sendError(parr);
      }
    }
    return parr;
  }

  static function onGlobalError(e: Dynamic) {}

  static function shield(f: Function): mpman.Promise {
    try {
      return f();
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    mpman.$Promise.onGlobalError(e);
    // lateError@16121
    return new mpman.Promise@3220().lateError(e);
  }

  static function jobs(maxJobs: Int, i: hl.types.ArrayObj): mpman.Promise {
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = maxJobs;
    0++;
    // allocI32@53
    maxJobs = allocI32(alloc_bytes(4), 1);
    var parr = new mpman.Promise@3220();
    // alloc_array@333
    // <none>@334
    // alloc@626
    var results = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var index = allocI32(alloc_bytes(4), 1);
    if (maxJobs.length <= 0) {
    }
    if (maxJobs.bytes[0 << 2] <= 0) {
      if (maxJobs.length <= 0) {
        // __expand@332
        maxJobs.__expand(0);
      }
      maxJobs.bytes[0 << 2] = 1;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var next = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = maxJobs;
    // closure capture
    <construct0>().1 = i;
    // closure capture
    <construct0>().2 = parr;
    // closure capture
    <construct0>().3 = results;
    // closure capture
    <construct0>().4 = index;
    // closure capture
    <construct0>().5 = next;
    // closure : <none>@37703
    if (next.length <= 0) {
      // __expand@84
      next.__expand(0);
    }
    next.array[0] = (_: other) -> {
      if (reg0.4.length <= 0) {
        // __expand@332
        reg0.4.__expand(0);
      }
      var index = reg0.4.bytes[0 << 2];
      index++;
      reg0.4.bytes[0 << 2] = index;
      var p = if (reg0.1.length <= index) {
        null;
      } else {
        reg0.1.array[index];
      };
      if (p == null) {
        if (reg0.0.length <= 0) {
          // __expand@332
          reg0.0.__expand(0);
        }
        reg0.0.bytes[0 << 2]--;
        reg0.0.bytes[0 << 2] = reg0.0.bytes[0 << 2];
        if (reg0.0.length <= 0) {
        }
        if (reg0.0.bytes[0 << 2] == 0) {
          // onResult@16131
        }
        return;
      }
      p = p();
      // closure capture
      <construct0>().0 = reg0.3;
      // closure capture
      <construct0>().1 = reg0.5;
      // closure capture
      <construct0>().2 = reg0.0.bytes[0 << 2];
      // closure : <none>@37704
      // handle@16124
      // sendError@16129
      p.sendError(reg0.2);
    };
    i = 0;
    if (maxJobs.length <= 0) {
    }
    while (maxJobs.bytes[0 << 2] > i) {
      i++;
      if (next.length <= 0) {
      }
      next.array[0]();
    }
    return parr;
  }

  static function loop(exec: Function, whileResult: Function, whileError: Function, delayMs: other, count: other): mpman.Promise {
    delayMs = if (delayMs == null) {
      0;
    } else {
      delayMs;
    };
    var p = new mpman.Promise@3220();
    // closure capture
    <construct0>().0 = exec;
    // closure capture
    <construct0>().1 = whileResult;
    // closure capture
    <construct0>().2 = whileError;
    // closure capture
    <construct0>().3 = delayMs;
    // closure capture
    <construct0>().4 = count;
    // closure capture
    <construct0>().5 = p;
    // closure : <none>@37705
    var rerun = (_: other) -> {
      // closure : <none>@37706
      // delay@2867
    };
    // closure capture
    <construct0>().0 = whileResult;
    // closure capture
    <construct0>().1 = count;
    // closure capture
    <construct0>().2 = p;
    // closure capture
    <construct0>().3 = rerun;
    // closure : <none>@37709
    // handle@16124
    // closure capture
    <construct0>().0 = whileError;
    // closure capture
    <construct0>().1 = count;
    // closure capture
    <construct0>().2 = p;
    // closure capture
    <construct0>().3 = rerun;
    // closure : <none>@37710
    // handleError@16125
    return p;
  }

  static function value(v: Dynamic): mpman.Promise {
    // onResult@16131
    return new mpman.Promise@3220().onResult(v, null);
  }

  static function __constructor__(_: mpman.Promise) {
    this._handleError = null;
    // alloc_array@333
    // <none>@334
    this._handles = <none>(alloc_array([missing expr], 0));
  }

  function lateError(_: Dynamic): mpman.Promise {
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37712
    // delay@2867
    return this;
  }

  function timeout(_: Float): mpman.Promise {
    // closure : <none>@37713
    // math_ceil@621
    // delay@2867
    return this;
  }

  function delegate(_: mpman.Promise) {
    // closure : <none>@37715
    // handle@16124
    // closure : <none>@37716
    // handleError@16125
  }

  function handle(_: Function): mpman.Promise {
    // push@64
    if (this.gotResult != null) {
      f(this.gotResult.v);
    }
    return this;
  }

  function handleError(_: Function): mpman.Promise {
    if (this._handleError != null) {
      // thrown@23
      throw thrown("Duplicate handleError")
    }
    this._handleError = f;
    return this;
  }

  function then(_: Function): mpman.Promise {
    var p = new mpman.Promise@3220();
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = p;
    // closure : <none>@37717
    // handle@16124
    // sendError@16129
    this.sendError(p);
    return p;
  }

  function after(_: Function): mpman.Promise {
    // closure : <none>@37720
    // then@16126
    return this.then(f.<none>);
  }

  function finally(_: Function): mpman.Promise {
    var p = new mpman.Promise@3220();
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = p;
    // closure : <none>@37721
    // handle@16124
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = p;
    // closure : <none>@37722
    // handleError@16125
    return p;
  }

  function sendError(_: mpman.Promise) {
    // closure : <none>@37723
    // handleError@16125
  }

  function onError(_: Dynamic) {
    if (this.gotError) {
      return;
    }
    this.gotError = true;
    if (this._handleError != null) {
      this._handleError(e);
    }
  }

  function onResult(shield: Dynamic, _: other): mpman.Promise {
    shield = if (shield == null) {
      true;
    } else {
      shield;
    };
    if (this.gotError) {
      return this;
    }
    if (this.gotResult != null) {
      // thrown@23
      throw thrown("Duplicate result")
    }
    this.gotResult = {v: v};
    if (shield) {
      while (this._handles.length > 0) {
        if (this._handles.length <= 0) {
          var f = null;
        }
        f = this._handles.array[0];
        0++;
        try {
          f(reg6);
        }
        // caught@2493
        var e = caught(v).__exceptionMessage();
        mpman.$Promise.onGlobalError(e);
        // lateError@16121
        break;
      }
    } else {
      while (this._handles.length > 0) {
        if (this._handles.length <= 0) {
          f = null;
        }
        f = this._handles.array[0];
        0++;
        f(reg6);
      }
    }
    return this;
  }

  function map(_: Function): mpman.Promise {
    // closure : <none>@37724
    // then@16126
    return this.then(f.<none>);
  }
}

static function <none>(_: other): mpman.Promise {
  return reg0.0(reg0.2.next());
}

static function <none>(_: other, _: Dynamic) {
  if (_.3.length <= 0) {
  }
  _.3.array[0]();
}

static function <none>(_: other) {
  if (!reg0.2.hasNext()) {
    // onResult@16131
    return;
  }
  // closure : <none>@37700
  // shield@16139
  // closure : <none>@37701
  // handle@16124
  // sendError@16129
  shield((_: other) -> {
    return reg0.0(reg0.2.next());
  }).handle((_: other, _: Dynamic) -> {
    if (_.3.length <= 0) {
    }
    _.3.array[0]();
  }).sendError(reg0.1);
}

static function <none>(v: other, _: Dynamic) {
  if (v.3.length <= 0) {
    // __expand@332
    v.3.__expand(0);
  }
  reg9++;
  v.3.bytes[0 << 2] = reg9;
  v.2.allowReinterpret(v.3.bytes[0 << 2], reg1);
  // remove@74
  if (v.1.length == 0) {
    // onResult@16131
  }
}

static function <none>(v: other, _: Dynamic) {
  v.0.allowReinterpret(v.2, reg1);
  if (v.1.length <= 0) {
  }
  v.1.array[0]();
}

static function <none>(_: other) {
  if (reg0.4.length <= 0) {
    // __expand@332
    reg0.4.__expand(0);
  }
  var index = reg0.4.bytes[0 << 2];
  index++;
  reg0.4.bytes[0 << 2] = index;
  var p = if (reg0.1.length <= index) {
    null;
  } else {
    reg0.1.array[index];
  };
  if (p == null) {
    if (reg0.0.length <= 0) {
      // __expand@332
      reg0.0.__expand(0);
    }
    reg0.0.bytes[0 << 2]--;
    reg0.0.bytes[0 << 2] = reg0.0.bytes[0 << 2];
    if (reg0.0.length <= 0) {
    }
    if (reg0.0.bytes[0 << 2] == 0) {
      // onResult@16131
    }
    return;
  }
  p = p();
  // closure capture
  <construct0>().0 = reg0.3;
  // closure capture
  <construct0>().1 = reg0.5;
  // closure capture
  <construct0>().2 = reg0.0.bytes[0 << 2];
  // closure : <none>@37704
  // handle@16124
  // sendError@16129
  p.sendError(reg0.2);
}

static function <none>(r: other, _: Dynamic) {
  // onResult@16131
}

static function <none>(e: other, _: Dynamic) {
  // onError@16130
  e.5.onError(reg1);
}

static function <none>(_: other) {
  if (reg0.4 != null) {
  }
  // loop@16138
  // closure : <none>@37707
  // handle@16124
  // closure : <none>@37708
  // handleError@16125
}

static function <none>(_: other) {
  // closure : <none>@37706
  // delay@2867
}

static function <none>(r: other, _: Dynamic) {
  if (r.0 != null) {
  }
  if (!r.0(reg1)) {
    // onResult@16131
  } else {
    if (r.1 != null) {
      if (r.1 != null) {
      }
    }
    if (r.1 == 0) {
      // onResult@16131
    } else {
      r.3();
    }
  }
}

static function <none>(e: other, _: Dynamic) {
  if (e.0 != null) {
  }
  if (!e.0(reg1)) {
    // onError@16130
    e.2.onError(reg1);
  } else {
    if (e.1 != null) {
      if (e.1 != null) {
      }
    }
    if (e.1 == 0) {
      // onError@16130
      e.2.onError(reg1);
    } else {
      e.3();
    }
  }
}

static function <none>(r: other, _: Dynamic): mpman.Promise {
  // push@559
  // sequence@16140
  return sequence(r.0, r.1);
}

static function <none>(_: other) {
  // onError@16130
  reg0.1.onError(reg0.0);
}

static function <none>(_: Dynamic) {}

static function <none>(_: mpman.Promise) {
  if (!reg0.gotError) {
    if (reg0.gotResult == null) {
      // onError@16130
      reg0.onError("Timeout");
      // alloc_array@333
      // <none>@334
      reg0._handles = <none>(alloc_array([missing expr], 0));
      // closure : <none>@37714
      reg0._handleError = (_: Dynamic) -> {
      };
    }
  }
}

static function <none>(v: mpman.Promise, _: Dynamic) {
  // onResult@16131
}

static function <none>(e: mpman.Promise, _: Dynamic) {
  // onError@16130
  e.onError(reg1);
}

static function <none>(_: other): mpman.Promise {
  return reg0.0(reg0.1);
}

static function <none>(v: other, _: Dynamic) {
  // onResult@16131
}

static function <none>(v: other, _: Dynamic) {
  // closure capture
  <construct0>().0 = v.0;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@37718
  // shield@16139
  var p2 = shield((_: other) -> {
    return reg0.0(reg0.1);
  });
  // closure : <none>@37719
  // handle@16124
  // sendError@16129
  p2.sendError(v.1);
}

static function <none>(_: Function, _: Dynamic): mpman.Promise {
  return _();
}

static function <none>(r: other, _: Dynamic) {
  // onResult@16131
}

static function <none>(e: other, _: Dynamic) {
  // onResult@16131
}

static function <none>(e: mpman.Promise, _: Dynamic) {
  // onError@16130
  e.onError(reg1);
}

static function <none>(_: other): mpman.Promise {
  // value@16134
  return value(reg0.0(reg0.1));
}

static function <none>(v: Function, _: Dynamic): mpman.Promise {
  // closure capture
  <construct0>().0 = v;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@37725
  // shield@16139
  return shield((_: other) -> {
    // value@16134
    return value(reg0.0(reg0.1));
  });
}

