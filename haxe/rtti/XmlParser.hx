// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.rtti.$XmlParser extends hl.Class {

  dynamic function __constructor__() {
    if (this.newField == null) {
      // closure : newField@30982
      this.newField = this.newField;
    }
    this.root = new hl.types.ArrayObj@45();
  }
}

class haxe.rtti.XmlParser {
  var root: hl.types.ArrayObj;
  var curplatform: <none>;

  dynamic function newField(f: other, _: other) {}

  static function __constructor__(_: haxe.rtti.XmlParser) {
    if (this.newField == null) {
      // closure : newField@30982
      this.newField = this.newField;
    }
    this.root = new hl.types.ArrayObj@45();
  }

  function process(platform: Xml, _: <none>) {
    this.curplatform = platform;
    if (x.nodeType != $Xml.Document) {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Invalid nodeType " + toString(x.nodeType))
      }
    }
    // xroot@30992
    this.xroot(x);
  }

  function mergeRights(f2: other, _: other): Bool {
    if (f1.get == [unknown enum variant]) {
      if (f1.set == [unknown enum variant]) {
        if (f2.get == [unknown enum variant]) {
          if (f2.set == [unknown enum variant]) {
            f1.get = [unknown enum variant];
            f1.set = [unknown enum variant];
            return true;
          }
        }
      }
    }
    // type_enum_eq@16377
    if (type_enum_eq(f1.get, f2.get)) {
      // type_enum_eq@16377
    }
    if (type_enum_eq(f1.set, f2.set)) {
    }
    return false;
  }

  function mergeDoc(f2: other, _: other): Bool {
    if (f1.doc == null) {
      f1.doc = f2.doc;
    } else {
      if (f2.doc == null) {
        f2.doc = f1.doc;
      }
    }
    return true;
  }

  function mergeFields(f2: other, _: other): Bool {
    // fieldEq@30970
    if (!fieldEq(f, f2)) {
      if (f.name == f2.name) {
        // mergeRights@30979
        if (!this.mergeRights(f, f2)) {
          // mergeRights@30979
        }
        if (this.mergeRights(f2, f)) {
          // mergeDoc@30980
          if (this.mergeDoc(f, f2)) {
            // fieldEq@30970
          }
        }
      }
    }
    if (!fieldEq(f, f2)) {
    }
    return true;
  }

  function mergeClasses(c2: other, _: other): Bool {
    if (c.isInterface != c2.isInterface) {
      return false;
    }
    if (this.curplatform != null) {
      // push@64
    }
    if (c.isExtern != c2.isExtern) {
      c.isExtern = false;
    }
    while (c2.fields.length > 0) {
      if (c2.fields.length <= 0) {
        var f2 = null;
      }
      f2 = c2.fields.array[0];
      0++;
      var found = null;
      while (c.fields.length > 0) {
        if (c.fields.length <= 0) {
          var f = null;
        }
        f = c.fields.array[0];
        0++;
        // mergeFields@30981
        if (this.mergeFields(f, f2)) {
          found = f;
          break;
        }
      }
      if (found == null) {
        this.newField(c, f2);
        // push@64
      }
      if (this.curplatform != null) {
        // push@64
      }
    }
    while (c2.statics.length > 0) {
      if (c2.statics.length <= 0) {
        f2 = null;
      }
      f2 = c2.statics.array[0];
      0++;
      found = null;
      while (c.statics.length > 0) {
        if (c.statics.length <= 0) {
          f = null;
        }
        f = c.statics.array[0];
        0++;
        // mergeFields@30981
        if (this.mergeFields(f, f2)) {
          found = f;
          break;
        }
      }
      if (found == null) {
        this.newField(c, f2);
        // push@64
      }
      if (this.curplatform != null) {
        // push@64
      }
    }
    return true;
  }

  function mergeEnums(e2: other, _: other): Bool {
    if (e.isExtern != e2.isExtern) {
      return false;
    }
    if (this.curplatform != null) {
      // push@64
    }
    while (e2.constructors.length > 0) {
      if (e2.constructors.length <= 0) {
        var c2 = null;
      }
      c2 = e2.constructors.array[0];
      0++;
      var found = null;
      while (e.constructors.length > 0) {
        if (e.constructors.length <= 0) {
          var c = null;
        }
        c = e.constructors.array[0];
        0++;
        // constructorEq@30972
        if (constructorEq(c, c2)) {
          found = c;
          break;
        }
      }
      if (found == null) {
        // push@64
      }
      if (this.curplatform != null) {
        // push@64
      }
    }
    return true;
  }

  function mergeTypedefs(t2: other, _: other): Bool {
    if (this.curplatform == null) {
      return false;
    }
    // push@64
    // set@533
    t.types.set(this.curplatform, t2.type);
    return true;
  }

  function mergeAbstracts(a2: other, _: other): Bool {
    if (this.curplatform == null) {
      return false;
    }
    if (a.to.length == a2.to.length) {
    }
    if (a.from.length != a2.from.length) {
      return false;
    }
    while (a.to.length > 0) {
      var i = 0;
      i++;
      if (a.to.length <= i) {
      }
      if (a2.to.length <= i) {
      }
      // typeEq@30965
      if (!typeEq(a.to.array[i].t, a2.to.array[i].t)) {
        return false;
      }
    }
    while (a.from.length > 0) {
      i = 0;
      i++;
      if (a.from.length <= i) {
      }
      if (a2.from.length <= i) {
      }
      // typeEq@30965
      if (!typeEq(a.from.array[i].t, a2.from.array[i].t)) {
        return false;
      }
    }
    if (a2.impl != null) {
      // mergeClasses@30983
    }
    // push@64
    return true;
  }

  function merge(_: other) {
    // typeInfos@30949
    var inf = typeInfos(t);
    // split@7
    var pack = inf.path.split(".");
    var cur = this.root;
    var curpack = new hl.types.ArrayObj@45();
    // pop@63
    while (pack.length > 0) {
      if (pack.length <= 0) {
        var p = null;
      }
      p = pack.array[0];
      0++;
      var found = false;
      while (cur.length > 0) {
        if (cur.length <= 0) {
          var pk = null;
        }
        pk = cur.array[0];
        0++;
        if (pk.constructorIndex == 0) {
          var pname = pk.0;
          var subs = pk.2;
          if (pname == p) {
            found = true;
            cur = subs;
            break;
          }
        }
      }
      // push@64
      if (!found) {
        pk = new hl.types.ArrayObj@45();
        // join@61
        // push@64
        cur = pk;
      }
    }
    while (cur.length > 0) {
      if (cur.length <= 0) {
        var ct = null;
      }
      ct = cur.array[0];
      0++;
      if (ct.constructorIndex == 0) {
        continue;
      }
      // typeInfos@30949
      var tinf = typeInfos(ct);
      if (tinf.path == inf.path) {
        var sameType = true;
        if (tinf.doc == null) {
        }
        if (inf.doc == null) {
        }
        if (false != false) {
          if (inf.doc == null) {
            inf.doc = tinf.doc;
          }
          tinf.doc = inf.doc;
        }
        if (tinf.path == "haxe._Int64.NativeInt64") {
          continue;
        }
        if (tinf.module == inf.module) {
          if (tinf.doc == inf.doc) {
            if (tinf.isPrivate == inf.isPrivate) {
              switch (ct.constructorIndex) {
                case 0:
                  sameType = false;
                case 1:
                  var c = ct.0;
                  if (t.constructorIndex == 1) {
                    var c2 = t.0;
                    // mergeClasses@30983
                    if (this.mergeClasses(c, c2)) {
                      return;
                    }
                  }
                  sameType = false;
                case 2:
                  var e = ct.0;
                  if (t.constructorIndex == 2) {
                    var e2 = t.0;
                    // mergeEnums@30984
                    if (this.mergeEnums(e, e2)) {
                      return;
                    }
                  }
                  sameType = false;
                case 3:
                  var td = ct.0;
                  if (t.constructorIndex == 3) {
                    var td2 = t.0;
                    // mergeTypedefs@30985
                    if (this.mergeTypedefs(td, td2)) {
                      return;
                    }
                  }
                case 4:
                  var a = ct.0;
                  if (t.constructorIndex == 4) {
                    var a2 = t.0;
                    // mergeAbstracts@30986
                    if (this.mergeAbstracts(a, a2)) {
                      return;
                    }
                  }
                  sameType = false;
              }
            }
          }
        }
        if (tinf.module != inf.module) {
          // __add__@21
          // __add__@21
          // __add__@21
          var msg = "module " + inf.module + " should be " + tinf.module;
        }
        if (tinf.doc != inf.doc) {
          msg = "documentation is different";
        }
        if (tinf.isPrivate != inf.isPrivate) {
          msg = "private flag is different";
        }
        if (!sameType) {
          msg = "type kind is different";
        }
        msg = "could not merge definition";
        // __add__@21
        // __add__@21
        // join@61
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Incompatibilities between " + tinf.path + " in " + tinf.platforms.join(",") + " and " + this.curplatform + " (" + msg + ")")
      }
    }
    // push@64
  }

  function mkPath(_: <none>): <none> {
    return p;
  }

  function mkTypeParams(_: <none>): hl.types.ArrayObj {
    // split@7
    var pl = p.split(":");
    if (pl.length <= 0) {
    }
    if (pl.array[0] == "") {
      return new hl.types.ArrayObj@45();
    }
    return pl;
  }

  function mkRights(_: <none>): other {
    if (r != null) {
      if (r.length == 7) {
        // string_compare@2484
      }
    }
    if (string_compare(r.bytes, "dynamic", r.length) != 0) {
      if (r != null) {
        if (r.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(r.bytes, "inline", r.length) != 0) {
      if (r != null) {
        if (r.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(r.bytes, "method", r.length) != 0) {
      if (r != null) {
        if (r.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(r.bytes, "null", r.length) != 0) {
      return RCall(r);
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function xerror(_: Xml): Dynamic {
    if (c.nodeType == $Xml.Document) {
    } else {
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
    }
    // __add__@21
    // thrown@23
    throw thrown("Invalid " + c.nodeName)
  }

  function xroot(_: Xml) {
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      // processElement@30977
      // merge@30987
      this.merge(this.processElement(c));
    }
  }

  function processElement(_: Xml): other {
    if (x.nodeType != $Xml.Document) {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Invalid nodeType " + toString(x.nodeType))
      }
    }
    if (x.nodeType == $Xml.Document) {
    } else {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(x.nodeType))
      }
    }
    if (x.nodeName != null) {
      if (x.nodeName.length == 8) {
        // string_compare@2484
      }
    }
    if (string_compare(x.nodeName.bytes, "abstract", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "class", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "enum", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "typedef", x.nodeName.length) != 0) {
      // xerror@30991
      return this.xerror(x);
      // xabstract@31000
      return TAbstractdecl(this.xabstract(x));
      // xclass@30996
      return TClassdecl(this.xclass(x));
      // xenum@30998
      return TEnumdecl(this.xenum(x));
    }
    // xtypedef@31001
    return TTypedecl(this.xtypedef(x));
  }

  function xmeta(_: Xml): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var ml = <none>(alloc_array([missing expr], 0));
    // resolve@31007
    while (resolve(x, "m").length > 0) {
      if (resolve(x, "m").length <= 0) {
        var m = null;
      }
      m = resolve(x, "m").array[0];
      0++;
      // alloc_array@333
      // <none>@334
      var pl = <none>(alloc_array([missing expr], 0));
      // resolve@31007
      while (resolve(m, "e").length > 0) {
        if (resolve(m, "e").length <= 0) {
          var p = null;
        }
        p = resolve(m, "e").array[0];
        0++;
        // get_innerHTML@17811
        // push@64
      }
      // resolve@31008
      // push@64
    }
    return ml;
  }

  function xoverloads(_: Xml): hl.types.ArrayObj {
    var l = new hl.types.ArrayObj@45();
    // elements@2457
    var m = x.elements();
    while (m.hasNext()) {
      m = m.next();
      // xclassfield@30997
      // push@64
    }
    return l;
  }

  function xpath(_: Xml): other {
    // resolve@31008
    // mkPath@30988
    var path = this.mkPath(resolve(x, "path"));
    var params = new hl.types.ArrayObj@45();
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      // xtype@31002
      // push@64
    }
    return {params: params, path: path};
  }

  function xclass(_: Xml): other {
    var csuper = null;
    var doc = null;
    var tdynamic = null;
    var interfaces = new hl.types.ArrayObj@45();
    var fields = new hl.types.ArrayObj@45();
    var statics = new hl.types.ArrayObj@45();
    // alloc_array@333
    // <none>@334
    var meta = <none>(alloc_array([missing expr], 0));
    // exists@2454
    var isInterface = x.exists("interface");
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName != null) {
        if (c.nodeName.length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(c.nodeName.bytes, "extends", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "haxe_doc", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 12) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "haxe_dynamic", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 10) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "implements", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "meta", c.nodeName.length) != 0) {
        // exists@2454
        if (c.exists("static")) {
          // xclassfield@30997
          // push@64
        }
        // xclassfield@30997
        // push@64
        if (isInterface) {
          // xpath@30995
          // push@64
        }
        // xpath@30995
        csuper = this.xpath(c);
        // get_innerData@31009
        doc = get_innerData(c);
        // firstElement@2459
        if (c.firstElement().nodeType != $Xml.Document) {
          if (c.firstElement().nodeType != $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Invalid nodeType " + toString(c.firstElement().nodeType))
          }
        }
        // xtype@31002
        tdynamic = this.xtype(c.firstElement());
        // xpath@30995
        // push@64
      }
      // xmeta@30993
      meta = this.xmeta(c);
    }
    // resolve@31010
    if (resolve(x, "file")) {
      // resolve@31008
    }
    // resolve@31008
    // mkPath@30988
    // resolve@31010
    if (resolve(x, "module")) {
      // resolve@31008
      // mkPath@30988
    }
    // exists@2454
    // exists@2454
    // exists@2454
    // resolve@31008
    // mkTypeParams@30989
    // defplat@31004
    return {doc: doc, fields: fields, file: null, interfaces: interfaces, isExtern: x.exists("extern"), isFinal: x.exists("final"), isInterface: isInterface, isPrivate: x.exists("private"), meta: meta, module: null, params: this.mkTypeParams(resolve(x, "params")), path: this.mkPath(resolve(x, "path")), platforms: this.defplat(), statics: statics, superClass: csuper, tdynamic: tdynamic};
  }

  function xclassfield(defPublic: Xml, _: other): other {
    if (defPublic == null) {
    }
    // elements@2457
    var e = x.elements();
    // xtype@31002
    var t = this.xtype(e.next());
    var doc = null;
    // alloc_array@333
    // <none>@334
    var meta = <none>(alloc_array([missing expr], 0));
    var overloads = null;
    var c = e;
    while (c.hasNext()) {
      c = c.next();
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName != null) {
        if (c.nodeName.length == 8) {
          // string_compare@2484
        }
      }
      if (string_compare(c.nodeName.bytes, "haxe_doc", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "meta", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "overloads", c.nodeName.length) != 0) {
        // xerror@30991
        // get_innerData@31009
        doc = get_innerData(c);
        // xmeta@30993
        meta = this.xmeta(c);
      }
      // xoverloads@30994
      overloads = this.xoverloads(c);
    }
    if (x.nodeType == $Xml.Document) {
    } else {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(x.nodeType))
      }
    }
    // exists@2454
    if (!x.exists("public")) {
    }
    if (!false) {
    }
    // exists@2454
    // exists@2454
    // resolve@31010
    if (resolve(x, "line")) {
      // resolve@31008
      // parseInt@389
    }
    // resolve@31010
    if (resolve(x, "get")) {
      // resolve@31008
      // mkRights@30990
    }
    // resolve@31010
    if (resolve(x, "set")) {
      // resolve@31008
      // mkRights@30990
    }
    // resolve@31010
    if (resolve(x, "params")) {
      // resolve@31008
      // mkTypeParams@30989
    } else {
      // alloc_array@333
      // <none>@334
    }
    // defplat@31004
    // resolve@31010
    if (resolve(x, "expr")) {
      // resolve@31008
    }
    return {doc: doc, expr: null, get: [unknown enum variant], isFinal: x.exists("final"), isOverride: x.exists("override"), isPublic: true, line: null, meta: meta, name: x.nodeName, overloads: overloads, params: <none>(alloc_array([missing expr], 0)), platforms: this.defplat(), set: [unknown enum variant], type: t};
  }

  function xenum(_: Xml): other {
    var cl = new hl.types.ArrayObj@45();
    var doc = null;
    // alloc_array@333
    // <none>@334
    var meta = <none>(alloc_array([missing expr], 0));
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName == "haxe_doc") {
        // get_innerData@31009
        doc = get_innerData(c);
      }
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName == "meta") {
        // xmeta@30993
        meta = this.xmeta(c);
      }
      // xenumfield@30999
      // push@64
    }
    // resolve@31010
    if (resolve(x, "file")) {
      // resolve@31008
    }
    // resolve@31008
    // mkPath@30988
    // resolve@31010
    if (resolve(x, "module")) {
      // resolve@31008
      // mkPath@30988
    }
    // exists@2454
    // exists@2454
    // resolve@31008
    // mkTypeParams@30989
    // defplat@31004
    return {constructors: cl, doc: doc, file: null, isExtern: x.exists("extern"), isPrivate: x.exists("private"), meta: meta, module: null, params: this.mkTypeParams(resolve(x, "params")), path: this.mkPath(resolve(x, "path")), platforms: this.defplat()};
  }

  function xenumfield(_: Xml): other {
    var args = null;
    // elementsNamed@2458
    var docElements = x.elementsNamed("haxe_doc");
    var xdoc = if (docElements.hasNext()) {
      docElements.next();
    } else {
      null;
    };
    // resolve@31011
    var meta = if (resolve(x, "meta")) {
      // resolve@31012
      // xmeta@30993
      this.xmeta(resolve(x, "meta"));
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    // resolve@31010
    if (resolve(x, "a")) {
      // resolve@31008
      // split@7
      var names = resolve(x, "a").split(":");
      // elements@2457
      var elts = x.elements();
      args = new hl.types.ArrayObj@45();
      while (names.length > 0) {
        if (names.length <= 0) {
          var c = null;
        }
        c = names.array[0];
        0++;
        var opt = false;
        // charAt@2
        if (c.charAt(0) == "?") {
          opt = true;
          // substr@8
          c = c.substr(1, null);
        }
        // xtype@31002
        // push@64
      }
    }
    if (x.nodeType == $Xml.Document) {
    } else {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(x.nodeType))
      }
    }
    if (xdoc == null) {
    } else {
      if (xdoc.nodeType != $Xml.Document) {
        if (xdoc.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Invalid nodeType " + toString(xdoc.nodeType))
        }
      }
      // get_innerData@31009
    }
    // defplat@31004
    return {args: args, doc: get_innerData(xdoc), meta: meta, name: x.nodeName, platforms: this.defplat()};
  }

  function xabstract(_: Xml): other {
    var doc = null;
    var impl = null;
    var athis = null;
    // alloc_array@333
    // <none>@334
    var meta = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var to = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var from = <none>(alloc_array([missing expr], 0));
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName != null) {
        if (c.nodeName.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(c.nodeName.bytes, "from", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "haxe_doc", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "impl", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "meta", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "this", c.nodeName.length) != 0) {
        if (c.nodeName != null) {
          if (c.nodeName.length == 2) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.nodeName.bytes, "to", c.nodeName.length) != 0) {
        // xerror@30991
        break;
        // elements@2457
        var t = c.elements();
        while (t.hasNext()) {
          t = t.next();
          // firstElement@2459
          if (t.firstElement().nodeType != $Xml.Document) {
            if (t.firstElement().nodeType != $Xml.Element) {
              // toString@17804
              // __add__@21
              // thrown@23
              throw thrown("Invalid nodeType " + toString(t.firstElement().nodeType))
            }
          }
          // xtype@31002
          // resolve@31010
          if (resolve(t, "field")) {
            // resolve@31008
          }
          // push@64
        }
        break;
        // get_innerData@31009
        doc = get_innerData(c);
        break;
        // resolve@31012
        // xclass@30996
        impl = this.xclass(resolve(c, "class"));
        break;
        // xmeta@30993
        meta = this.xmeta(c);
        break;
        // firstElement@2459
        if (c.firstElement().nodeType != $Xml.Document) {
          if (c.firstElement().nodeType != $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Invalid nodeType " + toString(c.firstElement().nodeType))
          }
        }
        // xtype@31002
        athis = this.xtype(c.firstElement());
        break;
      }
      // elements@2457
      t = c.elements();
      while (t.hasNext()) {
        t = t.next();
        // firstElement@2459
        if (t.firstElement().nodeType != $Xml.Document) {
          if (t.firstElement().nodeType != $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Invalid nodeType " + toString(t.firstElement().nodeType))
          }
        }
        // xtype@31002
        // resolve@31010
        if (resolve(t, "field")) {
          // resolve@31008
        }
        // push@64
      }
    }
    // resolve@31010
    if (resolve(x, "file")) {
      // resolve@31008
    }
    // resolve@31008
    // mkPath@30988
    // resolve@31010
    if (resolve(x, "module")) {
      // resolve@31008
      // mkPath@30988
    }
    // exists@2454
    // resolve@31008
    // mkTypeParams@30989
    // defplat@31004
    return {athis: athis, doc: doc, file: null, from: from, impl: impl, isPrivate: x.exists("private"), meta: meta, module: null, params: this.mkTypeParams(resolve(x, "params")), path: this.mkPath(resolve(x, "path")), platforms: this.defplat(), to: to};
  }

  function xtypedef(_: Xml): other {
    var doc = null;
    var t = null;
    // alloc_array@333
    // <none>@334
    var meta = <none>(alloc_array([missing expr], 0));
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName == "haxe_doc") {
        // get_innerData@31009
        doc = get_innerData(c);
      }
      if (c.nodeType == $Xml.Document) {
      }
      if (c.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(c.nodeType))
      }
      if (c.nodeName == "meta") {
        // xmeta@30993
        meta = this.xmeta(c);
      }
      // xtype@31002
      t = this.xtype(c);
    }
    var types = new haxe.ds.StringMap@137();
    if (this.curplatform != null) {
      // set@533
      types.set(this.curplatform, t);
    }
    // resolve@31010
    if (resolve(x, "file")) {
      // resolve@31008
    }
    // resolve@31008
    // mkPath@30988
    // resolve@31010
    if (resolve(x, "module")) {
      // resolve@31008
      // mkPath@30988
    }
    // exists@2454
    // resolve@31008
    // mkTypeParams@30989
    // defplat@31004
    return {doc: doc, file: null, isPrivate: x.exists("private"), meta: meta, module: null, params: this.mkTypeParams(resolve(x, "params")), path: this.mkPath(resolve(x, "path")), platforms: this.defplat(), type: t, types: types};
  }

  function xtype(_: Xml): other {
    if (x.nodeType == $Xml.Document) {
    } else {
      if (x.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(x.nodeType))
      }
    }
    if (x.nodeName != null) {
      if (x.nodeName.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(x.nodeName.bytes, "a", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "c", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "d", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "e", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "f", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "t", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "unknown", x.nodeName.length) != 0) {
      if (x.nodeName != null) {
        if (x.nodeName.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.nodeName.bytes, "x", x.nodeName.length) != 0) {
      // xerror@30991
      return this.xerror(x);
      var fields = new hl.types.ArrayObj@45();
      // elements@2457
      var f = x.elements();
      while (f.hasNext()) {
        f = f.next();
        // xclassfield@30997
        f = this.xclassfield(f, true);
        f.platforms = new hl.types.ArrayObj@45();
        // push@64
      }
      return CAnonymous(fields);
      // resolve@31008
      // mkPath@30988
      // xtypeparams@31003
      return CClass(this.mkPath(resolve(x, "path")), this.xtypeparams(x));
      var t = null;
      // firstElement@2459
      var tx = x.firstElement();
      if (tx != null) {
        if (tx.nodeType != $Xml.Document) {
          if (tx.nodeType != $Xml.Element) {
            // toString@17804
            // __add__@21
            // thrown@23
            throw thrown("Invalid nodeType " + toString(tx.nodeType))
          }
        }
        // xtype@31002
        t = this.xtype(tx);
      }
      return CDynamic(t);
      // resolve@31008
      // mkPath@30988
      // xtypeparams@31003
      return CEnum(this.mkPath(resolve(x, "path")), this.xtypeparams(x));
      var args = new hl.types.ArrayObj@45();
      // resolve@31008
      // split@7
      var aname = resolve(x, "a").split(":");
      var eargs = new haxe.iterators.ArrayIterator@8845(aname);
      // resolve@31010
      var evalues = if (resolve(x, "v")) {
        new haxe.iterators.ArrayIterator@8845([missing expr]);
      } else {
        null;
      };
      // elements@2457
      var e = x.elements();
      while (e.hasNext()) {
        e = e.next();
        var opt = false;
        if (eargs.array()) {
          var a = eargs.current();
        }
        a = null;
        if (a == null) {
          a = "";
        }
        // charAt@2
        if (a.charAt(0) == "?") {
          opt = true;
          // substr@8
          a = a.substr(1, null);
        }
        if (evalues != null) {
        }
        if (!evalues.array()) {
          var v = null;
        }
        v = evalues.current();
        // xtype@31002
        if (v == "") {
        }
        // push@64
      }
      var ret = if (args.length <= args.length - 1) {
        null;
      } else {
        args.array[args.length - 1];
      };
      // remove@74
      return CFunction(args, ret.t);
      // resolve@31008
      // mkPath@30988
      // xtypeparams@31003
      return CTypedef(this.mkPath(resolve(x, "path")), this.xtypeparams(x));
      return [unknown enum variant];
    }
    // resolve@31008
    // mkPath@30988
    // xtypeparams@31003
    return CAbstract(this.mkPath(resolve(x, "path")), this.xtypeparams(x));
  }

  function xtypeparams(_: Xml): hl.types.ArrayObj {
    var p = new hl.types.ArrayObj@45();
    // elements@2457
    var c = x.elements();
    while (c.hasNext()) {
      c = c.next();
      // xtype@31002
      // push@64
    }
    return p;
  }

  function defplat(): hl.types.ArrayObj {
    var l = new hl.types.ArrayObj@45();
    if (this.curplatform != null) {
      // push@64
    }
    return l;
  }
}

