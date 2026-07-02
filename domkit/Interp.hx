// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$Interp extends hl.Class {
  var checker: domkit.Checker;
  var COMP_CACHE: haxe.ds.StringMap;
  var COMPONENTS: hl.types.ArrayObj;
  var onError: Function;

  dynamic function __constructor__(fileName: <none>, locals: <none>, _: Dynamic) {
    this.compName = compName;
    this.fileName = fileName;
    this.locals = locals;
    // load@27696
    this.load();
  }

  dynamic function run(compName: <none>, locals: Dynamic) {
    // closure capture
    <construct0>().0 = obj;
    // closure capture
    <construct0>().1 = compName;
    // closure capture
    <construct0>().2 = locals;
    // closure : <none>@27703
    var execute = (_: other) -> {
      // get@532
      var i = domkit.$Interp.COMP_CACHE.get(reg0.1);
      if (i == null) {
        var c = null;
        while (domkit.$Interp.COMPONENTS.length > 0) {
          if (domkit.$Interp.COMPONENTS.length <= 0) {
            var cc = null;
          }
          cc = domkit.$Interp.COMPONENTS.array[0];
          0++;
          if (cc.name == reg0.1) {
            c = cc;
            break;
          }
        }
        i = new domkit.Interp@19928(reg0.1, c.path, reg0.2);
        // set@533
        domkit.$Interp.COMP_CACHE.set(reg0.1, i);
      }
      // execute@27697
      i.execute(reg0.0, reg0.2);
    };
    if (domkit.$Interp.onError == null) {
      execute();
    } else {
      try {
        try {
          execute();
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught([missing expr]).__exceptionMessage(), domkit.$Error)) {
          var e = caught([missing expr]).__exceptionMessage();
          domkit.$Interp.onError(e.message);
        } else {
          throw [missing expr]
        }
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught([missing expr]).__exceptionMessage(), hscript.$Error)) {
        e = caught([missing expr]).__exceptionMessage();
        // toString@18032
        domkit.$Interp.onError(e.toString());
      } else {
        throw [missing expr]
      }
    }
  }

  dynamic function getChecker(): domkit.Checker {
    if (domkit.$Interp.checker != null) {
      return domkit.$Interp.checker;
    }
    domkit.$Interp.checker = new domkit.Checker@5531(getTypes());
    return domkit.$Interp.checker;
  }

  dynamic function getCompSrc(compName: <none>): other {
    var compReg = new EReg@256("SRC[ 	
]*=[ 	
]*", "");
    // getContent@15798
    var content = getContent(path);
    var current = content;
    while (compReg.match(current)) {
      // match@607
      // matchedRight@610
      var next = compReg.matchedRight();
      // __add__@21
      // startsWith@15800
      if (startsWith(next, "<" + compName)) {
        // charCodeAt@3
        var c = next.charCodeAt(compName.length + 1);
        if (c != null) {
          if (97 <= c) {
            if (c != null) {
            }
          }
        }
        if (c > 122) {
          if (c != null) {
            if (65 <= c) {
              if (c != null) {
              }
            }
          }
          if (c > 90) {
            if (c != null) {
              if (48 <= c) {
                if (c != null) {
                }
              }
            }
            if (c > 57) {
              if (c != null) {
              }
              if (c != 45) {
              }
            }
          }
        }
        if (c != null) {
          if (c == 95) {
            current = next;
            continue;
          }
        }
        var startPos = current.length - current.length;
        // __add__@21
        // __add__@21
        var endTag = "</" + compName + ">";
        // indexOf@5
        var endPos = current.indexOf(endTag, null);
        if (0 > endPos) {
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Missing " + endTag + " in " + path)
        }
        // substr@8
        return {content: current.substr(0, endPos + endTag.length), pos: startPos};
      }
      current = current;
    }
    return null;
  }

  dynamic function init(): Bool {
    var found = false;
    while (domkit.$Interp.COMPONENTS.length > 0) {
      if (domkit.$Interp.COMPONENTS.length <= 0) {
        var comp = null;
      }
      comp = domkit.$Interp.COMPONENTS.array[0];
      0++;
      if (comp.path != null) {
        found = true;
        continue;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var src = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = callb;
      // closure capture
      <construct0>().1 = comp;
      // closure capture
      <construct0>().2 = src;
      // closure : <none>@27705
      // registerFile@27704
      comp.path = registerFile(comp.file, (_: other) -> {
        if (reg0.2.length <= 0) {
        }
        if (reg0.2.array[0] == null) {
          return;
        }
        // getCompSrc@27198
        var src2 = getCompSrc(reg0.1.path, reg0.1.name);
        if (src2 != null) {
          if (reg0.2.length <= 0) {
          }
        }
        if (src2.content == reg0.2.array[0].content) {
          return;
        }
        if (reg0.2.length <= 0) {
          // __expand@84
          reg0.2.__expand(0);
        }
        reg0.2.array[0] = src2;
        // setField@15989
        setField(reg0.1.cl, "__INTERP", true);
        // clearCache@27196
        clearCache(reg0.1.name);
        reg0.0(reg0.1.cl);
      });
      if (comp.path == null) {
        continue;
      }
      // getCompSrc@27198
      if (src.length <= 0) {
        // __expand@84
        src.__expand(0);
      }
      src.array[0] = getCompSrc(comp.path, comp.name);
      if (src.length <= 0) {
      }
      if (src.array[0] != null) {
        found = true;
      }
    }
    return found;
  }

  dynamic function register(name: <none>, file: <none>): Bool {
    new dynobj@10325()["cl"] = cl;
    new dynobj@10325()["name"] = name;
    new dynobj@10325()["file"] = file;
    // push@64
    return false;
  }

  dynamic function clearCache() {
    // remove@535
  }
}

class domkit.$ScriptInterp extends hl.Class {

  dynamic function __constructor__(obj: domkit.Interp, locals: h2d.Object, _: Dynamic) {
    // __constructor__@10000
    __constructor__(this);
    this.ctx = ctx;
    this.obj = obj;
    this.objLocals = locals;
    // set@533
    this.variables.set("this", obj);
    // allowTypeResolve@9965
    this.allowTypeResolve();
  }
}

class domkit.ScriptInterp extends hscript.Interp {
  var ctx: domkit.Interp;
  var obj: h2d.Object;
  var objLocals: Dynamic;

  static function __constructor__(ctx: domkit.ScriptInterp, obj: domkit.Interp, locals: h2d.Object, _: Dynamic) {
    // __constructor__@10000
    __constructor__(this);
    this.ctx = ctx;
    this.obj = obj;
    this.objLocals = locals;
    // set@533
    this.variables.set("this", obj);
    // allowTypeResolve@9965
    this.allowTypeResolve();
  }

  function exprMeta(args: <none>, e: hl.types.ArrayObj, _: other): Dynamic {
    if (meta == ":markup") {
      if (e.e.constructorIndex == 0) {
        if (e.e.0.constructorIndex == 2) {
          var data = e.e.0.0;
          var dml = e["dml"];
          // buildRec@27701
          this.ctx.buildRec(dml, this.ctx.currentObj);
          return null;
        }
      }
    }
    // exprMeta@9983
    return this.exprMeta(meta, args, e);
  }

  function resolve(_: <none>): Dynamic {
    // exists@534
    if (this.variables.exists(id)) {
      // resolve@9981
      return this.resolve(id);
    }
    // field@15987
    var v = field(this.objLocals, id);
    if (v != null) {
      return v["value"];
    }
    // getProperty@16404
    v = getProperty(this.obj, id);
    if (v != null) {
      return v;
    }
    throw [missing expr]
  }

  function executeLoop(it: <none>, callb: other, _: Function) {
    var old = this.declared.length;
    // get@532
    // push@64
    // expr@9982
    // makeIterator@9986
    it = this.makeIterator(this.expr(it));
    while (it.hasNext()) {
      // set@533
      this.locals.set(n, {r: it.next()});
      try {
        callb();
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(it.next()).__exceptionMessage(), hscript._Interp.$Stop)) {
        switch (caught(it.next()).__exceptionMessage().constructorIndex) {
          case 0:
          case 1:
          case 2:
            // thrown@23
            throw thrown(caught(it.next()).__exceptionMessage())
        }
      }
      throw it.next()
      if (!false) {
        break;
      }
    }
    // restore@9978
    this.restore(old);
  }

  function executeKeyValueLoop(vv: <none>, it: <none>, callb: other, _: Function) {
    var old = this.declared.length;
    // get@532
    // push@64
    // get@532
    // push@64
    // expr@9982
    // makeKeyValueIterator@9987
    it = this.makeKeyValueIterator(this.expr(it));
    while (it.hasNext()) {
      var v = it.next();
      // set@533
      this.locals.set(vk, {r: v.key});
      // set@533
      this.locals.set(vv, {r: v.value});
      try {
        callb();
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(v.value).__exceptionMessage(), hscript._Interp.$Stop)) {
        switch (caught(v.value).__exceptionMessage().constructorIndex) {
          case 0:
          case 1:
          case 2:
            // thrown@23
            throw thrown(caught(v.value).__exceptionMessage())
        }
      }
      throw v.value
      if (!false) {
        break;
      }
    }
    // restore@9978
    this.restore(old);
  }
}

class domkit.Interp {
  var compName: <none>;
  var fileName: <none>;
  var dml: other;
  var root: h2d.Object;
  var currentObj: h2d.Object;
  var interp: domkit.ScriptInterp;
  var locals: Dynamic;
  static var checker: domkit.Checker;
  static var COMP_CACHE: haxe.ds.StringMap;
  static var COMPONENTS: hl.types.ArrayObj;
  static var onError: Function;

  static function __constructor__(compName: domkit.Interp, fileName: <none>, locals: <none>, _: Dynamic) {
    this.compName = compName;
    this.fileName = fileName;
    this.locals = locals;
    // load@27696
    this.load();
  }

  static function run(obj: h2d.Object, compName: <none>, locals: Dynamic) {
    // closure capture
    <construct0>().0 = obj;
    // closure capture
    <construct0>().1 = compName;
    // closure capture
    <construct0>().2 = locals;
    // closure : <none>@27703
    var execute = (_: other) -> {
      // get@532
      var i = domkit.$Interp.COMP_CACHE.get(reg0.1);
      if (i == null) {
        var c = null;
        while (domkit.$Interp.COMPONENTS.length > 0) {
          if (domkit.$Interp.COMPONENTS.length <= 0) {
            var cc = null;
          }
          cc = domkit.$Interp.COMPONENTS.array[0];
          0++;
          if (cc.name == reg0.1) {
            c = cc;
            break;
          }
        }
        i = new domkit.Interp@19928(reg0.1, c.path, reg0.2);
        // set@533
        domkit.$Interp.COMP_CACHE.set(reg0.1, i);
      }
      // execute@27697
      i.execute(reg0.0, reg0.2);
    };
    if (domkit.$Interp.onError == null) {
      execute();
    } else {
      try {
        try {
          execute();
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught([missing expr]).__exceptionMessage(), domkit.$Error)) {
          var e = caught([missing expr]).__exceptionMessage();
          domkit.$Interp.onError(e.message);
        } else {
          throw [missing expr]
        }
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught([missing expr]).__exceptionMessage(), hscript.$Error)) {
        e = caught([missing expr]).__exceptionMessage();
        // toString@18032
        domkit.$Interp.onError(e.toString());
      } else {
        throw [missing expr]
      }
    }
  }

  static function getChecker(): domkit.Checker {
    if (domkit.$Interp.checker != null) {
      return domkit.$Interp.checker;
    }
    domkit.$Interp.checker = new domkit.Checker@5531(getTypes());
    return domkit.$Interp.checker;
  }

  static function getCompSrc(path: <none>, compName: <none>): other {
    var compReg = new EReg@256("SRC[ 	
]*=[ 	
]*", "");
    // getContent@15798
    var content = getContent(path);
    var current = content;
    while (compReg.match(current)) {
      // match@607
      // matchedRight@610
      var next = compReg.matchedRight();
      // __add__@21
      // startsWith@15800
      if (startsWith(next, "<" + compName)) {
        // charCodeAt@3
        var c = next.charCodeAt(compName.length + 1);
        if (c != null) {
          if (97 <= c) {
            if (c != null) {
            }
          }
        }
        if (c > 122) {
          if (c != null) {
            if (65 <= c) {
              if (c != null) {
              }
            }
          }
          if (c > 90) {
            if (c != null) {
              if (48 <= c) {
                if (c != null) {
                }
              }
            }
            if (c > 57) {
              if (c != null) {
              }
              if (c != 45) {
              }
            }
          }
        }
        if (c != null) {
          if (c == 95) {
            current = next;
            continue;
          }
        }
        var startPos = current.length - current.length;
        // __add__@21
        // __add__@21
        var endTag = "</" + compName + ">";
        // indexOf@5
        var endPos = current.indexOf(endTag, null);
        if (0 > endPos) {
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Missing " + endTag + " in " + path)
        }
        // substr@8
        return {content: current.substr(0, endPos + endTag.length), pos: startPos};
      }
      current = current;
    }
    return null;
  }

  static function init(callb: Function): Bool {
    var found = false;
    while (domkit.$Interp.COMPONENTS.length > 0) {
      if (domkit.$Interp.COMPONENTS.length <= 0) {
        var comp = null;
      }
      comp = domkit.$Interp.COMPONENTS.array[0];
      0++;
      if (comp.path != null) {
        found = true;
        continue;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var src = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = callb;
      // closure capture
      <construct0>().1 = comp;
      // closure capture
      <construct0>().2 = src;
      // closure : <none>@27705
      // registerFile@27704
      comp.path = registerFile(comp.file, (_: other) -> {
        if (reg0.2.length <= 0) {
        }
        if (reg0.2.array[0] == null) {
          return;
        }
        // getCompSrc@27198
        var src2 = getCompSrc(reg0.1.path, reg0.1.name);
        if (src2 != null) {
          if (reg0.2.length <= 0) {
          }
        }
        if (src2.content == reg0.2.array[0].content) {
          return;
        }
        if (reg0.2.length <= 0) {
          // __expand@84
          reg0.2.__expand(0);
        }
        reg0.2.array[0] = src2;
        // setField@15989
        setField(reg0.1.cl, "__INTERP", true);
        // clearCache@27196
        clearCache(reg0.1.name);
        reg0.0(reg0.1.cl);
      });
      if (comp.path == null) {
        continue;
      }
      // getCompSrc@27198
      if (src.length <= 0) {
        // __expand@84
        src.__expand(0);
      }
      src.array[0] = getCompSrc(comp.path, comp.name);
      if (src.length <= 0) {
      }
      if (src.array[0] != null) {
        found = true;
      }
    }
    return found;
  }

  static function register(cl: hl.Class, name: <none>, file: <none>): Bool {
    new dynobj@10325()["cl"] = cl;
    new dynobj@10325()["name"] = name;
    new dynobj@10325()["file"] = file;
    // push@64
    return false;
  }

  static function clearCache(name: <none>) {
    // remove@535
  }

  function load() {
    // getCompSrc@27198
    var src = getCompSrc(this.fileName, this.compName);
    if (src == null) {
      return;
    }
    var dp = new domkit.DMLChecker@11095(getChecker());
    // parse@18057
    this.dml = parse(dp, src.content, this.fileName, src.pos, this.locals);
  }

  function execute(locals: h2d.Object, _: Dynamic) {
    if (this.dml == null) {
      var dom = obj.dom;
      if (dom == null) {
        // create@3841
        dom = create(this.compName, obj, null);
        obj.dom = dom;
      } else {
        // get@3835
        dom.component = get(this.compName, null);
      }
      return;
    }
    this.interp = new domkit.ScriptInterp@19927(this, obj, locals);
    this.root = obj;
    // buildRec@27701
    this.buildRec(this.dml, null);
    this.root = null;
    if (this.interp.variables == null) {
    } else {
      if (this.interp.variables. == null) {
        this.interp.variables. = this.interp.variables;
      }
    }
    while (reg15.keys().hasNext()) {
      var k = {key: reg15.keys().next(), value: this.interp.variables.get(reg15.keys().next())}.key;
      var v = {key: reg15.keys().next(), value: this.interp.variables.get(reg15.keys().next())}.value;
      // field@15987
      var l = field(locals, k);
      if (l != null) {
        l["value"] = v;
      }
    }
  }

  function error(pos: <none>, _: other) {
    // thrown@23
    throw thrown(new domkit.Error@11104(msg, pos.pmin, pos.pmax))
  }

  function evalAttr(pos: other, _: other): Dynamic {
    switch (a.constructorIndex) {
      case 0:
        var v = a.0;
        return v;
        var e = a.0;
        // eval@27700
        return this.eval(e, pos);
    }
    return null;
  }

  function eval(pos: <none>, _: other): Dynamic {
    var expr = pos["__expr"];
    if (expr == null) {
      // thrown@23
      throw thrown(new domkit.Error@11104("Expression was not type checked", pos.pmin, pos.pmax))
    }
    // expr@9982
    return this.interp.expr(expr);
  }

  function buildRec(parent: other, _: h2d.Object) {
    switch (m.kind.constructorIndex) {
      case 0:
        var name = m.kind.0;
        if (m.condition != null) {
          // eval@27700
          if (!this.eval(m.condition.cond, m.condition)) {
            return;
          }
        }
        // get@3835
        var comp = get(name, null);
        var attributes = new dynobj@10325();
        // alloc_array@333
        // <none>@334
        var dynAttribs = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        var dynProps = <none>(alloc_array([missing expr], 0));
        var isContent = false;
        var compId = null;
        var compClass = null;
        while (m.attributes.length > 0) {
          if (m.attributes.length <= 0) {
            var a = null;
          }
          a = m.attributes.array[0];
          0++;
          if (a.name != null) {
            if (a.name.length == 11) {
              // string_compare@2484
            }
          }
          if (string_compare(a.name.bytes, "__content__", a.name.length) != 0) {
            if (a.name != null) {
              if (a.name.length == 5) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(a.name.bytes, "class", a.name.length) != 0) {
            if (a.name != null) {
              if (a.name.length == 2) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(a.name.bytes, "id", a.name.length) != 0) {
            if (a.name != null) {
              if (a.name.length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(a.name.bytes, "public", a.name.length) != 0) {
            // get@3829
            var p = get(a.name, null);
            if (p == null) {
              var h = null;
            }
            if (comp.propsHandler.length <= p.id) {
              h = null;
            }
            h = comp.propsHandler.array[p.id];
            if (h == null) {
              // evalAttr@27699
              // push@64
            }
            if (a.value.constructorIndex == 0) {
              var v = a.value.0;
              // setField@15989
              setField(attributes, a.name, v);
            }
            // evalAttr@27699
            // push@64
            isContent = true;
            switch (a.value.constructorIndex) {
              case 0:
                v = a.value.0;
                // setField@15989
                setField(attributes, "class", v);
              case 1:
                compClass = a;
            }
            if (compClass.value.constructorIndex == 0) {
              if (compClass.value.0 == "true") {
                name = null;
                while (m.attributes.length > 0) {
                  if (m.attributes.length <= 0) {
                    a = null;
                  }
                  a = m.attributes.array[0];
                  0++;
                  if (a.name == "class") {
                    if (a.value.constructorIndex == 0) {
                      v = a.value.0;
                      // split@7
                      if (v.split(" ").length <= 0) {
                      }
                      name = v.split(" ").array[0];
                    }
                  }
                }
                compId = name;
              }
              // evalAttr@27699
              compId = this.evalAttr(compClass.value, compClass);
            }
            // evalAttr@27699
            compId = this.evalAttr(compClass.value, compClass);
          }
        }
        var compIdArray = false;
        if (compId != null) {
          // endsWith@16270
          if (endsWith(compId, "[]")) {
            compIdArray = true;
            // substr@8
            compId = compId.substr(0, -2);
          }
          attributes["id"] = compId;
        }
        var prevObj = this.currentObj;
        if (parent == null) {
          var obj = this.root;
          var dom = obj.dom;
          if (dom == null) {
            // create@3841
            obj.dom = create(name, obj, attributes);
            dom = create(name, obj, attributes);
          } else {
            // get@3835
            dom.component = get(name, null);
            // initAttributes@3803
            dom.initAttributes(attributes);
          }
        } else {
          // alloc_array@333
          // <none>@334
          // alloc@626
          var args = alloc(<none>(alloc_array([missing expr], 0)), true);
          while (m.arguments.length > 0) {
            if (m.arguments.length <= 0) {
              a = null;
            }
            a = m.arguments.array[0];
            0++;
            // evalAttr@27699
            // push@559
          }
          // createNew@3842
          dom = createNew(name, parent.dom, args, attributes);
          obj = dom.obj;
        }
        while (dynProps.length > 0) {
          if (dynProps.length <= 0) {
            p = null;
          }
          p = dynProps.array[0];
          0++;
          p.h.apply(obj, p.value);
        }
        while (dynAttribs.length > 0) {
          if (dynAttribs.length <= 0) {
            a = null;
          }
          a = dynAttribs.array[0];
          0++;
          // setProperty@16405
          setProperty(obj, a.name, a.value);
        }
        this.currentObj = obj;
        if (isContent) {
          this.root.dom.contentRoot = obj;
        }
        if (compId != null) {
          // cssToHaxe@12466
          var field = cssToHaxe(compId, true);
          if (compIdArray) {
            // getProperty@16404
            v = getProperty(this.root, field);
            // isOfType@387
            if (isOfType(v, hl.types.$ArrayBase)) {
            }
          } else {
            try {
              // setProperty@16405
              setProperty(this.root, field, obj);
            }
          }
        }
        if (compClass != null) {
          if (compClass.value.constructorIndex == 1) {
            var e = compClass.value.0;
            try {
              // eval@27700
              v = this.eval(e, compClass);
            }
            // caught@2493
            // isOfType@387
            if (isOfType(caught(v).__exceptionMessage(), hscript.$Error)) {
              // __add__@21
              // __add__@21
              // eval@27700
              v = this.eval("{" + e + "}", {pmax: compClass.pmax - 1, pmin: compClass.pmin - 1});
            } else {
              throw v
            }
            // isOfType@387
            if (isOfType(v, $String)) {
              // appendClasses@3805
              dom.appendClasses(v, null);
            } else {
              // appendClasses@3805
              dom.appendClasses(null, v);
            }
          } else {
            // thrown@23
            throw thrown("assert")
          }
        }
        while (m.children.length > 0) {
          if (m.children.length <= 0) {
            var c = null;
          }
          c = m.children.array[0];
          0++;
          // buildRec@27701
          this.buildRec(c, obj);
        }
        this.currentObj = prevObj;
      case 1:
        var text = m.kind.0;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        var tmp = createNew("text", parent.dom, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // setAttribute@3808
      case 2:
        var expr = m.kind.0;
        // eval@27700
      case 3:
        var id = m.kind.0;
        // thrown@23
        throw thrown(new domkit.Error@11104("Macro not allowed in interp mode", m.pmin, m.pmax))
        var cond = m.kind.0;
        expr = m["__expr"];
        switch (expr.e.constructorIndex) {
          case 11:
            var n = expr.e.0;
            var it = expr.e.1;
            // closure capture
            <construct0>().0 = m;
            // closure capture
            <construct0>().1 = parent;
            // closure capture
            <construct0>().2 = this;
            // closure : <none>@27706
            // executeLoop@27694
            this.interp.executeLoop(n, it, (_: other) -> {
              while (reg0.0.children.length > 0) {
                if (reg0.0.children.length <= 0) {
                  var c = null;
                }
                c = reg0.0.children.array[0];
                0++;
                // buildRec@27701
                reg0.2.buildRec(c, reg0.1);
              }
            });
            return;
            it = expr.e.0;
            if (reg78.e.constructorIndex == 6) {
              if (reg78.e.0 == "in") {
                if (reg78.e.1.e.constructorIndex == 6) {
                  if (reg78.e.1.e.0 == "=>") {
                    if (reg78.e.1.e.1.e.constructorIndex == 1) {
                      if (reg78.e.1.e.2.e.constructorIndex == 1) {
                      }
                    }
                  }
                }
              }
            }
            if (reg78.e.1.e.1.e.0 == null) {
              // thrown@23
              throw thrown(new domkit.Error@11104("Invalid for loop", m.pmin, m.pmax))
            }
            // closure capture
            <construct0>().0 = m;
            // closure capture
            <construct0>().1 = parent;
            // closure capture
            <construct0>().2 = this;
            // closure : <none>@27707
            // executeKeyValueLoop@27695
            executeKeyValueLoop(this.interp, reg78.e.1.e.1.e.0, reg78.e.1.e.2.e.0, reg78.e.2, (_: other) -> {
              while (reg0.0.children.length > 0) {
                if (reg0.0.children.length <= 0) {
                }
                0++;
                // buildRec@27701
                reg0.2.buildRec(reg0.0.children.array[0], reg0.1);
              }
            });
            return;
        }
        // thrown@23
        throw thrown(new domkit.Error@11104("Invalid for loop", m.pmin, m.pmax))
    }
  }
}

static function <none>(_: other) {
  // get@532
  var i = domkit.$Interp.COMP_CACHE.get(reg0.1);
  if (i == null) {
    var c = null;
    while (domkit.$Interp.COMPONENTS.length > 0) {
      if (domkit.$Interp.COMPONENTS.length <= 0) {
        var cc = null;
      }
      cc = domkit.$Interp.COMPONENTS.array[0];
      0++;
      if (cc.name == reg0.1) {
        c = cc;
        break;
      }
    }
    i = new domkit.Interp@19928(reg0.1, c.path, reg0.2);
    // set@533
    domkit.$Interp.COMP_CACHE.set(reg0.1, i);
  }
  // execute@27697
  i.execute(reg0.0, reg0.2);
}

static function <none>(_: other) {
  if (reg0.2.length <= 0) {
  }
  if (reg0.2.array[0] == null) {
    return;
  }
  // getCompSrc@27198
  var src2 = getCompSrc(reg0.1.path, reg0.1.name);
  if (src2 != null) {
    if (reg0.2.length <= 0) {
    }
  }
  if (src2.content == reg0.2.array[0].content) {
    return;
  }
  if (reg0.2.length <= 0) {
    // __expand@84
    reg0.2.__expand(0);
  }
  reg0.2.array[0] = src2;
  // setField@15989
  setField(reg0.1.cl, "__INTERP", true);
  // clearCache@27196
  clearCache(reg0.1.name);
  reg0.0(reg0.1.cl);
}

static function <none>(_: other) {
  while (reg0.0.children.length > 0) {
    if (reg0.0.children.length <= 0) {
      var c = null;
    }
    c = reg0.0.children.array[0];
    0++;
    // buildRec@27701
    reg0.2.buildRec(c, reg0.1);
  }
}

static function <none>(_: other) {
  while (reg0.0.children.length > 0) {
    if (reg0.0.children.length <= 0) {
    }
    0++;
    // buildRec@27701
    reg0.2.buildRec(reg0.0.children.array[0], reg0.1);
  }
}

