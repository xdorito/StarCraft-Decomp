// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb.$LangXml extends hl.Class {

  dynamic function __constructor__() {}
}

class cdb.$Lang extends hl.Class {
  var IGNORE_EXPORT_FIELD: <none>;
  var LANG_CONFIG: Dynamic;
  var NODES: haxe.ds.StringMap;
  var r_spaces: EReg;

  dynamic function getObjParent(data: Dynamic): Dynamic {
    return null;
  }

  dynamic function toLangXml(): cdb.LangXml {
    var l = new cdb.LangXml@259();
    if (xml.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(xml.nodeType))
    }
    var name = xml.nodeName;
    // get@532
    l.nodeName = cdb.$Lang.NODES.get(name);
    if (l.nodeName == null) {
      l.nodeName = name;
      // set@533
      cdb.$Lang.NODES.set(name, name);
    }
    var hasText = false;
    if (xml.nodeType != $Xml.Document) {
      if (xml.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(xml.nodeType))
      }
    }
    var e = new haxe.iterators.ArrayIterator@8845(xml.children);
    while (e.hasNext()) {
      e = e.next();
      if (e.nodeType == 1) {
        if (e.nodeType != $Xml.Document) {
        }
        if (e.nodeType == $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, unexpected " + toString(e.nodeType))
        }
        // match@607
      }
      if (false) {
        hasText = true;
        break;
      }
    }
    if (hasText) {
      if (xml.nodeType != $Xml.Document) {
        if (xml.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Invalid nodeType " + toString(xml.nodeType))
        }
      }
      // get_innerHTML@17811
      var html = get_innerHTML(xml);
      // replace@614
      html = new EReg@256("<br/>", "gi").replace(html, "
");
      // htmlUnescape@16269
      l._html = htmlUnescape(html);
    } else {
      // alloc_array@333
      // <none>@334
      l._elements = <none>(alloc_array([missing expr], 0));
      // elements@2457
      e = xml.elements();
      while (e.hasNext()) {
        e = e.next();
        // toLangXml@2446
        // push@64
      }
    }
    return l;
  }

  dynamic function __constructor__(_: other) {
    if (this.onMissing == null) {
      // closure : onMissing@2425
      this.onMissing = this.onMissing;
    }
    this.root = root;
    this.dataSheets = new haxe.ds.StringMap@137();
  }
}

class cdb.LangXml {
  var nodeName: <none>;
  var _elements: hl.types.ArrayObj;
  var _html: <none>;

  static function __constructor__(_: cdb.LangXml) {}

  function unescape(): <none> {
    if (this._html == null) {
      // thrown@23
      throw thrown("assert")
    }
    return this._html;
  }

  function elements(): hl.types.ArrayObj {
    return this._elements;
  }
}

class cdb.$Ref extends hl.Class {

  dynamic function __constructor__(_: cdb.LangXml) {
    this.e = e;
  }
}

class cdb.$LocField extends hl.Enum {

  dynamic function LSub(_: other, _: hl.types.ArrayObj): other {
    return LSub(reg0, reg1, reg2);
  }

  dynamic function LName(): other {
    return LName(reg0);
  }

  dynamic function LSingle(_: other): other {
    return LSingle(reg0, reg1);
  }
}

class cdb.Lang {
  var root: other;
  var dataSheets: haxe.ds.StringMap;
  var skipMissing: Bool;
  var currentLineData: Dynamic;
  var missingSetLocKey: Bool;
  static var IGNORE_EXPORT_FIELD: <none>;
  static var LANG_CONFIG: Dynamic;
  static var NODES: haxe.ds.StringMap;
  static var r_spaces: EReg;

  dynamic function onMissing(_: <none>) {
    new dynobj@10325()["fileName"] = "cdb/Lang.hx";
    new dynobj@10325()["lineNumber"] = 49;
    new dynobj@10325()["className"] = "cdb.Lang";
    new dynobj@10325()["methodName"] = "onMissing";
    trace(s);
  }

  static function getObjParent(obj: Dynamic, data: Dynamic): Dynamic {
    return null;
  }

  static function toLangXml(xml: Xml): cdb.LangXml {
    var l = new cdb.LangXml@259();
    if (xml.nodeType != $Xml.Element) {
      // toString@17804
      // __add__@21
      // thrown@23
      throw thrown("Bad node type, expected Element but found " + toString(xml.nodeType))
    }
    var name = xml.nodeName;
    // get@532
    l.nodeName = cdb.$Lang.NODES.get(name);
    if (l.nodeName == null) {
      l.nodeName = name;
      // set@533
      cdb.$Lang.NODES.set(name, name);
    }
    var hasText = false;
    if (xml.nodeType != $Xml.Document) {
      if (xml.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element or Document but found " + toString(xml.nodeType))
      }
    }
    var e = new haxe.iterators.ArrayIterator@8845(xml.children);
    while (e.hasNext()) {
      e = e.next();
      if (e.nodeType == 1) {
        if (e.nodeType != $Xml.Document) {
        }
        if (e.nodeType == $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, unexpected " + toString(e.nodeType))
        }
        // match@607
      }
      if (false) {
        hasText = true;
        break;
      }
    }
    if (hasText) {
      if (xml.nodeType != $Xml.Document) {
        if (xml.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Invalid nodeType " + toString(xml.nodeType))
        }
      }
      // get_innerHTML@17811
      var html = get_innerHTML(xml);
      // replace@614
      html = new EReg@256("<br/>", "gi").replace(html, "
");
      // htmlUnescape@16269
      l._html = htmlUnescape(html);
    } else {
      // alloc_array@333
      // <none>@334
      l._elements = <none>(alloc_array([missing expr], 0));
      // elements@2457
      e = xml.elements();
      while (e.hasNext()) {
        e = e.next();
        // toLangXml@2446
        // push@64
      }
    }
    return l;
  }

  static function __constructor__(root: cdb.Lang, _: other) {
    if (this.onMissing == null) {
      // closure : onMissing@2425
      this.onMissing = this.onMissing;
    }
    this.root = root;
    this.dataSheets = new haxe.ds.StringMap@137();
  }

  function getSub(c: other, _: other): other {
    if (c.structRef != null) {
      // getSheet@2427
      return this.getSheet(c.structRef);
    }
    // __add__@21
    // __add__@21
    // getSheet@2427
    return this.getSheet(s.name + "@" + c.name);
  }

  function getSheet(_: <none>): other {
    while (this.root.sheets.length > 0) {
      if (this.root.sheets.length <= 0) {
        var s = null;
      }
      s = this.root.sheets.array[0];
      0++;
      if (s.name == name) {
        return s;
      }
    }
    return null;
  }

  function makeLocField(s: other, cache: other, _: hl.types.ArrayObj): other {
    switch (c.type.constructorIndex) {
      default:
        return null;
        if (c.kind == "localizable") {
          return LName(c);
        }
        return null;
        // closure : <none>@17815
        if (c.<none> == null) {
        } else {
          // closure : <none>@17816
        }
        // find@15959
        var item = find(cache, c.<none>.<none>);
        if (item != null) {
          return item.f;
        }
        // getSub@2426
        var ssub = this.getSub(s, c);
        // alloc_array@333
        // <none>@334
        var fl = <none>(alloc_array([missing expr], 0));
        var r = LSub(c, ssub, fl);
        // push@64
        while (ssub.columns.length > 0) {
          if (ssub.columns.length <= 0) {
            var sc = null;
          }
          sc = ssub.columns.array[0];
          0++;
          // makeLocField@2428
          var f = this.makeLocField(sc, ssub, cache);
          if (f != null) {
            // push@64
          }
        }
        return r;
    }
  }

  function makeSheetFields(_: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var cache = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var fields = <none>(alloc_array([missing expr], 0));
    while (s.columns.length > 0) {
      if (s.columns.length <= 0) {
        var c = null;
      }
      c = s.columns.array[0];
      0++;
      // makeLocField@2428
      var f = this.makeLocField(c, s, cache);
      if (f != null) {
        // push@64
      }
    }
    var map = new hl.types.ArrayObj@45();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var flattenRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = map;
    // closure capture
    <construct0>().1 = flattenRec;
    // closure : <none>@17817
    if (flattenRec.length <= 0) {
      // __expand@84
      flattenRec.__expand(0);
    }
    flattenRec.array[0] = (f: other, _: other) -> {
      // closure : <none>@17818
      if ((item: other, _: other) -> {
        if (reg1.f == item) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@17819
      }
      // find@15959
      var item = find(f.0, (item: other, _: other) -> {
        if (reg1.f == item) {
        }
        return false;
      }.<none>);
      if (item != null) {
        return item.flat;
      }
      // alloc_array@333
      // <none>@334
      var ret = <none>(alloc_array([missing expr], 0));
      // push@64
      switch (reg1.constructorIndex) {
        case 0:
          // push@64
        case 1:
          var c = reg1.0;
          var sub = reg1.1;
          var fl = reg1.2;
          if (fl.length == 0) {
            // alloc_array@333
            // <none>@334
            return <none>(alloc_array([missing expr], 0));
          }
          if (c.type != [unknown enum variant]) {
          }
          if (c.type == [unknown enum variant]) {
            while (fl.length > 0) {
              if (fl.length <= 0) {
                var inner = null;
              }
              inner = fl.array[0];
              0++;
              if (f.1.length <= 0) {
              }
              while (f.1.array[0](inner).length > 0) {
                if (f.1.array[0](inner).length <= 0) {
                  var ff = null;
                }
                ff = f.1.array[0](inner).array[0];
                0++;
                // push@64
              }
            }
          } else {
            // alloc_array@333
            // <none>@334
            var flat = <none>(alloc_array([missing expr], 0));
            while (fl.length > 0) {
              if (fl.length <= 0) {
                inner = null;
              }
              inner = fl.array[0];
              0++;
              if (f.1.length <= 0) {
              }
              while (f.1.array[0](inner).length > 0) {
                if (f.1.array[0](inner).length <= 0) {
                  ff = null;
                }
                ff = f.1.array[0](inner).array[0];
                0++;
                // push@64
              }
            }
            // push@64
          }
        case 2:
          c = reg1.0;
          inner = reg1.1;
          if (f.1.length <= 0) {
          }
          while (f.1.array[0](inner).length > 0) {
            if (f.1.array[0](inner).length <= 0) {
              ff = null;
            }
            ff = f.1.array[0](inner).array[0];
            0++;
            // push@64
          }
      }
      return ret;
    };
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    while (fields.length > 0) {
      if (fields.length <= 0) {
        var field = null;
      }
      field = fields.array[0];
      0++;
      if (flattenRec.length <= 0) {
      }
      while (flattenRec.array[0](field).length > 0) {
        if (flattenRec.array[0](field).length <= 0) {
          f = null;
        }
        f = flattenRec.array[0](field).array[0];
        0++;
        // push@64
      }
    }
    return ret;
  }

  function apply(reference: <none>, _: <none>): haxe.ds.StringMap {
    // parse@2465
    // firstElement@2459
    var x = parse(xml).firstElement();
    var ref = if (reference == null) {
      null;
    } else {
      // parse@2465
      // firstElement@2459
      parse(reference).firstElement();
    };
    var xsheets = new haxe.ds.StringMap@137();
    cdb.$Lang.NODES = new haxe.ds.StringMap@137();
    // elements@2457
    var e = x.elements();
    while (e.hasNext()) {
      e = e.next();
      // get@2452
      // set@533
      xsheets.set(e.get("name"), new cdb.Ref@10902([missing expr]));
    }
    if (ref != null) {
      // elements@2457
      e = ref.elements();
      while (e.hasNext()) {
        e = e.next();
        // get@2452
        // get@532
        var s = xsheets.get(e.get("name"));
        if (s != null) {
          // toLangXml@2446
          s.ref = toLangXml(e);
        }
      }
    }
    cdb.$Lang.NODES = null;
    var out = new haxe.ds.StringMap@137();
    while (this.root.sheets.length > 0) {
      if (this.root.sheets.length <= 0) {
        s = null;
      }
      s = this.root.sheets.array[0];
      0++;
      if (s.props.hide) {
        continue;
      }
      // get@532
      x = xsheets.get(s.name);
      if (s.props.dataFiles != null) {
        // makeSheetFields@2429
        var fields = this.makeSheetFields(s);
        if (fields.length > 0) {
          var idField = null;
          while (s.columns.length > 0) {
            if (s.columns.length <= 0) {
              var c = null;
            }
            c = s.columns.array[0];
            0++;
            if (c.type == [unknown enum variant]) {
              idField = c.name;
              break;
            }
          }
          if (idField == null) {
            continue;
          }
          if (x == null) {
            // __add__@21
            this.onMissing("Missing sheet " + s.name);
            continue;
          }
          // makeIdMap@2436
          // set@533
          this.dataSheets.set(s.name, {fields: fields, idField: idField, refs: this.makeIdMap(x), sheet: s});
        }
        continue;
      }
      if (x == null) {
        // get_length@552
        if (s.lines.get_length() > 0) {
          // makeSheetFields@2429
          if (this.makeSheetFields(s).length > 0) {
            // __add__@21
            this.onMissing("Missing sheet " + s.name);
          }
        }
        continue;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = s.name;
      // <none>@334
      var path = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      // <none>@334
      // alloc@626
      var outLines = alloc(<none>(alloc_array([missing expr], 0)), true);
      // makeSheetFields@2429
      // applySheet@2435
      applySheet(this, path, s, this.makeSheetFields(s), s.lines, x, outLines);
      // exists@534
      if (out.exists(s.name)) {
        // thrown@23
        throw thrown("assert")
      }
      // set@533
      out.set(s.name, outLines);
    }
    return out;
  }

  function delete(_: haxe.ds.StringMap) {
    while (this.root.sheets.length > 0) {
      if (this.root.sheets.length <= 0) {
        var s = null;
      }
      s = this.root.sheets.array[0];
      0++;
      // get@532
      var sdel = l.get(s.name);
      if (sdel == null) {
        continue;
      }
      // makeSheetFields@2429
      // deleteSheet@2433
      deleteSheet(this, s, this.makeSheetFields(s), sdel, s.lines);
    }
  }

  function applyPrefab(_: hrt.prefab.Prefab) {
    // getCdbType@4796
    var t = p.getCdbType();
    if (t != null) {
      // get@532
      var data = this.dataSheets.get(t);
      if (data != null) {
        var o = p.props;
        // field@15987
        var id = field(o, data.idField);
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = data.sheet.name;
        alloc_array([missing expr], 2)[1] = id;
        // <none>@334
        var path = <none>(alloc_array([missing expr], 2));
        // get@532
        var ref = data.refs.get(id);
        var outSub = new dynobj@10325();
        while (data.fields.length > 0) {
          if (data.fields.length <= 0) {
            var f = null;
          }
          f = data.fields.array[0];
          0++;
          // applyRec@2437
          applyRec(this, path, f, o, ref, outSub);
        }
      }
    }
    if (p._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (p._children != null) {
      }
    }
    var x = new haxe.iterators.ArrayIterator@8845(reg20);
    while (x.hasNext()) {
      x = x.next();
      // applyPrefab@2432
      this.applyPrefab(x);
    }
  }

  function deleteSheet(loc: other, del: hl.types.ArrayObj, lines: hl.types.ArrayDyn, _: hl.types.ArrayDyn) {
    // getSheetHelpers@2442
    var inf = this.getSheetHelpers(s);
    if (inf.id == null) {
      // get_length@552
      while (lines.get_length() > 0) {
        var i = 0;
        i++;
        if (del.array(i) != null) {
          if (lines.array(i) != null) {
            // deleteObj@2434
            this.deleteObj(loc, del.array(i), lines.array(i));
          }
        }
      }
    } else {
      var byID = new haxe.ds.StringMap@137();
      while (del.get_length() > 0) {
        // get_length@552
        var d = del.array(0);
        0++;
        // field@15987
        // set@533
        byID.set(field(d, inf.id), d);
      }
      while (lines.get_length() > 0) {
        // get_length@552
        var o = lines.array(0);
        0++;
        // field@15987
        var id = field(o, inf.id);
        if (id != null) {
          // exists@534
        }
        if (!byID.exists(id)) {
          continue;
        }
        // get@532
        // deleteObj@2434
        this.deleteObj(loc, byID.get(id), o);
      }
    }
  }

  function deleteObj(del: hl.types.ArrayObj, obj: Dynamic, _: Dynamic) {
    while (loc.length > 0) {
      if (loc.length <= 0) {
        var l = null;
      }
      l = loc.array[0];
      0++;
      switch (l.constructorIndex) {
        case 0:
          var c = l.0;
          // hasField@15988
          if (hasField(del, c.name)) {
            // setField@15989
            setField(obj, c.name, "");
          }
        case 1:
          c = l.0;
          var s = l.1;
          var el = l.2;
          // field@15987
          var ol = field(obj, c.name);
          // field@15987
          var dl = field(del, c.name);
          if (ol != null) {
          }
          if (dl == null) {
            continue;
          }
          // deleteSheet@2433
          deleteSheet(this, s, el, dl, ol);
        case 2:
          c = l.0;
          var e = l.1;
          // field@15987
          var o = field(obj, c.name);
          // field@15987
          var d = field(del, c.name);
          if (o != null) {
          }
          if (d == null) {
            continue;
          }
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = e;
          // <none>@334
          // deleteObj@2434
          this.deleteObj(<none>(alloc_array([missing expr], 1)), d, o);
      }
    }
  }

  function applySheet(s: hl.types.ArrayObj, fields: other, objects: hl.types.ArrayObj, x: hl.types.ArrayDyn, out: cdb.Ref, _: hl.types.ArrayDyn) {
    // getSheetHelpers@2442
    var inf = this.getSheetHelpers(s);
    if (inf.id == null) {
      // alloc_array@333
      // <none>@334
      var byIndex = <none>(alloc_array([missing expr], 0));
      if (x != null) {
        while (x.e._elements.length > 0) {
          if (x.e._elements.length <= 0) {
            var e = null;
          }
          e = x.e._elements.array[0];
          0++;
          var m = new haxe.ds.StringMap@137();
          while (e._elements.length > 0) {
            if (e._elements.length <= 0) {
              e = null;
            }
            e = e._elements.array[0];
            0++;
            // set@533
            m.set(e.nodeName, new cdb.Ref@10902(e));
          }
          var name = e.nodeName;
          // startsWith@15800
          if (startsWith(name, "line")) {
            // substr@8
            name = name.substr(4, null);
          }
          // parseInt@389
          if (byIndex.length <= parseInt(name)) {
            // __expand@84
            byIndex.__expand(parseInt(name));
          }
          byIndex.array[parseInt(name)] = m;
        }
        if (x.ref != null) {
          while (x.ref._elements.length > 0) {
            if (x.ref._elements.length <= 0) {
              e = null;
            }
            e = x.ref._elements.array[0];
            0++;
            name = e.nodeName;
            // startsWith@15800
            if (startsWith(name, "line")) {
              // substr@8
              name = name.substr(4, null);
            }
            // parseInt@389
            if (byIndex.length <= parseInt(name)) {
              m = null;
            }
            m = byIndex.array[parseInt(name)];
            if (m != null) {
              while (e._elements.length > 0) {
                if (e._elements.length <= 0) {
                  e = null;
                }
                e = e._elements.array[0];
                0++;
                // get@532
                var r = m.get(e.nodeName);
                if (r != null) {
                  r.ref = e;
                }
              }
            }
          }
        }
      }
      // get_length@552
      while (objects.get_length() > 0) {
        var i = 0;
        i++;
        var outSub = new dynobj@10325();
        var o = objects.array(i);
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // push@64
          if (byIndex.length <= reg34) {
          }
          // applyRec@2437
          applyRec(this, path, f, o, byIndex.array[reg34], outSub);
          // pop@63
        }
        // fields@15986
        if (fields(outSub).length > 0) {
          while (inf.helpers.length > 0) {
            if (inf.helpers.length <= 0) {
              var c = null;
            }
            c = inf.helpers.array[0];
            0++;
            // field@15987
            var hid = field(o, c.name);
            if (hid != null) {
              // setField@15989
              setField(outSub, c.name, hid);
            }
          }
          out.allowReinterpret(reg34, outSub);
        }
      }
    } else {
      // makeIdMap@2436
      var byID = this.makeIdMap(x);
      while (objects.get_length() > 0) {
        // get_length@552
        var idx = 0;
        idx++;
        o = objects.array(0);
        outSub = new dynobj@10325();
        // field@15987
        var id = field(o, inf.id);
        if (id == null) {
          id = "null";
        }
        if (inf.idGuid) {
          // guidToIdent@2444
          id = this.guidToIdent(id);
        }
        // push@64
        // get@532
        var sub = byID.get(id);
        if (sub == null) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // get@532
          sub = byID.get("line" + idx);
        }
        while (fields.length > 0) {
          if (fields.length <= 0) {
            f = null;
          }
          f = fields.array[0];
          0++;
          // applyRec@2437
          applyRec(this, path, f, o, sub, outSub);
        }
        // pop@63
        // fields@15986
        if (fields(outSub).length > 0) {
          // setField@15989
          setField(outSub, inf.id, id);
          // push@559
        }
      }
    }
  }

  function makeIdMap(_: cdb.Ref): haxe.ds.StringMap {
    var byID = new haxe.ds.StringMap@137();
    if (x == null) {
      return byID;
    }
    while (x.e._elements.length > 0) {
      if (x.e._elements.length <= 0) {
        var e = null;
      }
      e = x.e._elements.array[0];
      0++;
      var m = new haxe.ds.StringMap@137();
      while (e._elements.length > 0) {
        if (e._elements.length <= 0) {
          e = null;
        }
        e = e._elements.array[0];
        0++;
        // set@533
        m.set(e.nodeName, new cdb.Ref@10902(e));
      }
      // set@533
      byID.set(e.nodeName, m);
    }
    if (x.ref != null) {
      while (x.ref._elements.length > 0) {
        if (x.ref._elements.length <= 0) {
          e = null;
        }
        e = x.ref._elements.array[0];
        0++;
        // get@532
        m = byID.get(e.nodeName);
        if (m != null) {
          while (e._elements.length > 0) {
            if (e._elements.length <= 0) {
              e = null;
            }
            e = e._elements.array[0];
            0++;
            // get@532
            var r = m.get(e.nodeName);
            if (r != null) {
              r.ref = e;
            }
          }
        }
      }
    }
    return byID;
  }

  function applyRec(f: hl.types.ArrayObj, o: other, data: Dynamic, out: haxe.ds.StringMap, _: Dynamic) {
    var prevMissing = this.skipMissing;
    // hasField@15988
    if (hasField(o, cdb.$Lang.IGNORE_EXPORT_FIELD)) {
      this.skipMissing = true;
    }
    // _applyRec@2438
    _applyRec(this, path, f, o, data, out);
    this.skipMissing = prevMissing;
  }

  function _applyRec(f: hl.types.ArrayObj, o: other, data: Dynamic, out: haxe.ds.StringMap, _: Dynamic) {
    switch (f.constructorIndex) {
      case 0:
        var c = f.0;
        var v = if (data == null) {
          null;
        } else {
          // get@532
          data.get(c.name);
        };
        if (v != null) {
          if (v.e._html == null) {
            // thrown@23
            throw thrown("assert")
          }
          // trim@15799
          var str = trim(v.e._html);
          var ref = if (v.ref == null) {
            null;
          } else {
            if (v.ref._html == null) {
              // thrown@23
              throw thrown("assert")
            }
            v.ref._html;
          };
          // field@15987
          var oname = field(o, c.name);
          if (ref != null) {
            if (oname != null) {
              // trim@15799
              // trim@15799
            }
          }
          if (trim(ref) != trim(oname)) {
            // push@64
            // join@61
            // __add__@21
            this.onMissing("Ignored since has changed " + path.join("."));
            // pop@63
          } else {
            // setField@15989
            setField(o, c.name, str);
          }
        } else {
          // field@15987
          v = field(o, c.name);
          if (v != null) {
            if (v != "") {
              if (!this.skipMissing) {
                // push@64
                // setField@15989
                setField(out, c.name, v);
                // join@61
                // __add__@21
                this.onMissing("Missing " + path.join("."));
                // pop@63
              }
              if (this.missingSetLocKey) {
                // push@64
                // join@61
                // __add__@21
                // setField@15989
                setField(o, c.name, "#" + path.join("."));
                // pop@63
              }
            }
          }
        }
      case 1:
        c = f.0;
        var s = f.1;
        var fl = f.2;
        // field@15987
        v = field(o, c.name);
        if (v == null) {
          return;
        }
        // push@64
        // alloc_array@333
        // <none>@334
        // alloc@626
        var outSub = alloc(<none>(alloc_array([missing expr], 0)), true);
        if (data == null) {
        } else {
          // get@532
        }
        // applySheet@2435
        applySheet(this, path, s, fl, v, data.get(c.name), outSub);
        // get_length@552
        if (outSub.get_length() > 0) {
          // setField@15989
          setField(out, c.name, outSub);
        }
        // pop@63
      case 2:
        c = f.0;
        f = f.1;
        // field@15987
        v = field(o, c.name);
        if (v == null) {
          return;
        }
        // push@64
        outSub = new dynobj@10325();
        if (data == null) {
        } else {
          // keys@536
          var e = data.keys();
          while (e.hasNext()) {
            e = e.next();
            // __add__@21
            // startsWith@15800
            if (startsWith(e, c.name + ".")) {
              // substr@8
              // get@532
              // set@533
              new haxe.ds.StringMap@137().set(e.substr(c.name.length + 1, null), data.get(e));
            }
          }
        }
        // applyRec@2437
        applyRec(this, path, f, v, new haxe.ds.StringMap@137(), outSub);
        // pop@63
        // fields@15986
        if (fields(outSub).length > 0) {
          // setField@15989
          setField(out, c.name, outSub);
        }
    }
  }

  function buildXML(_: haxe.ds.StringMap): <none> {
    var buf = new StringBuf@3665();
    // add@377
    buf.add("<cdb>
");
    while (this.root.sheets.length > 0) {
      if (this.root.sheets.length <= 0) {
        var s = null;
      }
      s = this.root.sheets.array[0];
      0++;
      if (s.props.hide) {
        continue;
      }
      // makeSheetFields@2429
      var locFields = this.makeSheetFields(s);
      if (locFields.length == 0) {
        continue;
      }
      // getLines@2440
      var lines = this.getLines(s, diff);
      // get_length@552
      if (lines.get_length() == 0) {
        continue;
      }
      // __add__@21
      // __add__@21
      // add@377
      buf.add("	<sheet name="" + s.name + "">
");
      // buildSheetXml@2445
      // add@377
      buf.add(buildSheetXml(this, s, "		", lines, s.linesData, locFields, diff));
      // add@377
      buf.add("	</sheet>
");
    }
    // add@377
    buf.add("</cdb>
");
    // toString@380
    return buf.toString();
  }

  function getLines(diff: other, _: haxe.ds.StringMap): hl.types.ArrayDyn {
    if (diff != null) {
      // get@532
      var m = diff.get(s.name);
      if (m == null) {
        // __add__@21
        // thrown@23
        throw thrown("Missing diff for " + s.name)
      }
      return m;
    }
    return s.lines;
  }

  function getLocText(o: <none>, f: Dynamic, diff: other, _: haxe.ds.StringMap): other {
    switch (f.constructorIndex) {
      case 0:
        var c = f.0;
        // field@15987
        var v = field(o, c.name);
        if (v != null) {
          // htmlEscape@16268
          // split@7
          // join@61
          // split@7
          // join@61
          v = htmlEscape(v, null).split("
").join("<br/>").split("").join("");
        }
        return {name: c.name, value: v};
        c = f.0;
        var ssub = f.1;
        var fl = f.2;
        // field@15987
        v = field(o, c.name);
        // __add__@21
        if (v == null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
        }
        // buildSheetXml@2445
        var content = buildSheetXml(this, ssub, tabs + "		", v, null, fl, diff);
        return {name: c.name, value: content};
        c = f.0;
        f = f.1;
        // field@15987
        var o2 = field(o, c.name);
        if (o2 == null) {
          return {name: c.name, value: null};
        }
        // getLocText@2441
        v = getLocText(this, tabs, o2, f, diff);
        // __add__@21
        // __add__@21
        return {name: c.name + "." + v.name, value: v.value};
    }
    return null;
  }

  function getSheetHelpers(_: other): other {
    var id = null;
    var isGuid = false;
    // alloc_array@333
    // <none>@334
    var helpers = <none>(alloc_array([missing expr], 0));
    while (s.columns.length > 0) {
      if (s.columns.length <= 0) {
        var c = null;
      }
      c = s.columns.array[0];
      0++;
      switch (c.type.constructorIndex) {
        case 0:
          if (id != null) {
          }
          if (isGuid) {
            id = c;
            isGuid = false;
          }
        case 1:
          if (id.kind != "localizable") {
            // push@64
          }
        case 6:
          var sheet = c.type.0;
          var map = null;
          // getSheet@2427
          s = this.getSheet(sheet);
          if (s.props.displayColumn != null) {
            var idCol = null;
            while (s.columns.length > 0) {
              if (s.columns.length <= 0) {
                c = null;
              }
              c = s.columns.array[0];
              0++;
              if (c.type == [unknown enum variant]) {
                idCol = c;
                break;
              }
            }
            if (idCol != null) {
              map = new haxe.ds.StringMap@137();
              while (s.lines.get_length() > 0) {
                // get_length@552
                var o = s.lines.array(0);
                0++;
                // field@15987
                id = field(o, idCol.name);
                // field@15987
                var name = field(o, s.props.displayColumn);
                if (id != null) {
                  if (id != "") {
                    if (name != null) {
                      if (name != "") {
                        // set@533
                        map.set(id, name);
                      }
                    }
                  }
                }
              }
            }
          }
          // push@64
        case 20:
          if (id == null) {
            id = id;
            isGuid = true;
          }
      }
    }
    if (id != null) {
      if (!isGuid) {
        // alloc_array@333
        // <none>@334
        helpers = <none>(alloc_array([missing expr], 0));
      }
    }
    if (id == null) {
    }
    if (id == null) {
    }
    return {helpers: helpers, id: id.name, idGuid: isGuid, idOpt: id.opt};
  }

  function resolveField(path: Dynamic, linesData: <none>, _: hl.types.ArrayDyn): <none> {
    var o = obj;
    // split@7
    while (path.split(".").length > 0) {
      if (path.split(".").length <= 0) {
        var s = null;
      }
      s = path.split(".").array[0];
      0++;
      if (s == "$root") {
        if (linesData == null) {
          return null;
        }
        var prefab = cdb.$Lang.getObjParent(o, linesData);
        if (prefab == null) {
          return null;
        }
        o = prefab;
      }
      // hasField@15988
      if (!hasField(o, s)) {
        return null;
      }
      // field@15987
      o = field(o, s);
    }
    if (o == null) {
      return null;
    }
    // string@388
    return string(o);
  }

  function guidToIdent(_: <none>): <none> {
    // split@7
    // join@61
    // split@7
    // join@61
    // __add__@21
    return "id" + guid.split("#").join("_").split("&").join("-");
  }

  function buildSheetXml(tabs: other, values: <none>, linesData: hl.types.ArrayDyn, locFields: hl.types.ArrayDyn, diff: hl.types.ArrayObj, _: haxe.ds.StringMap): <none> {
    // getSheetHelpers@2442
    var inf = this.getSheetHelpers(s);
    var attr = if (cdb.$Lang.LANG_CONFIG != null) {
      // field@15987
      field(cdb.$Lang.LANG_CONFIG, s.name);
    } else {
      null;
    };
    if (attr != null) {
      // fields@15986
      while (fields(reg13).length > 0) {
        reg17++;
        if (fields(reg13).length <= 0) {
          var k = null;
        }
        k = fields(reg13).array[0];
        // field@15987
        var v = field(attr, k);
        // push@64
      }
    }
    var buf = new StringBuf@3665();
    var index = 0;
    var prevData = this.currentLineData;
    while (values.get_length() > 0) {
      // get_length@552
      reg18++;
      var i = 0;
      var o = values.array(0);
      // hasField@15988
      if (hasField(o, cdb.$Lang.IGNORE_EXPORT_FIELD)) {
        continue;
      }
      if (linesData != null) {
        this.currentLineData = linesData.array(i);
      }
      if (inf.id == null) {
        reg33++;
        // itos@24
        // __alloc__@16
        // __add__@21
        var id = "line" + index;
      }
      // field@15987
      id = field(o, inf.id);
      if (id == "") {
        continue;
      }
      if (id == null) {
        if (!inf.idOpt) {
          continue;
        }
        id = "null";
      }
      if (inf.idGuid) {
        // guidToIdent@2444
        id = this.guidToIdent(id);
      }
      // alloc_array@333
      // <none>@334
      while (locFields.length > 0) {
        if (locFields.length <= 0) {
          var f = null;
        }
        f = locFields.array[0];
        0++;
        // getLocText@2441
        var l = getLocText(this, tabs, o, f, diff);
        // push@64
      }
      var locs = <none>(alloc_array([missing expr], 0));
      var hasLoc = false;
      while (locs.length > 0) {
        if (locs.length <= 0) {
          l = null;
        }
        l = locs.array[0];
        0++;
        if (l.value != null) {
          if (l.value != "") {
            hasLoc = true;
            break;
          }
        }
      }
      if (!hasLoc) {
        continue;
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // add@377
      buf.add("" + tabs + "<" + id);
      while (inf.helpers.length > 0) {
        if (inf.helpers.length <= 0) {
          var c = null;
        }
        c = inf.helpers.array[0];
        0++;
        if (s.linesData != null) {
        }
        // resolveField@2443
        var hid = this.resolveField(o, c.name, null);
        if (hid != null) {
          if (c.map != null) {
            // get@532
            v = c.map.get(hid);
            if (v != null) {
              hid = v;
            }
          }
          // replace@614
          var label = new EReg@256("\$", "g").replace(c.label, "_");
          // __add__@21
          // __add__@21
          // htmlEscape@16268
          // __add__@21
          // __add__@21
          // add@377
          buf.add(" " + label + "="" + htmlEscape(hid, true) + """);
        }
      }
      // add@377
      buf.add(">
");
      while (locs.length > 0) {
        if (locs.length <= 0) {
          l = null;
        }
        l = locs.array[0];
        0++;
        if (l.value != null) {
          if (l.value != "") {
            if (l.f.constructorIndex != 0) {
              // indexOf@5
            }
            if (0 > l.value.indexOf("<", null)) {
              // __add__@21
              // __add__@21
              // __add__@21
              // __add__@21
              // __add__@21
              // __add__@21
              // __add__@21
              // __add__@21
              // add@377
              buf.add("" + tabs + "	<" + l.name + ">" + l.value + "</" + l.name + ">
");
            }
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // add@377
            buf.add("" + tabs + "	<" + l.name + ">
");
            // __add__@21
            // __add__@21
            // trim@15799
            // __add__@21
            // __add__@21
            // add@377
            buf.add("" + tabs + "		" + trim(l.value) + "
");
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // add@377
            buf.add("" + tabs + "	</" + l.name + ">
");
          }
        }
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // add@377
      buf.add("" + tabs + "</" + id + ">
");
    }
    this.currentLineData = prevData;
    // toString@380
    return buf.toString();
  }
}

static function <none>(item: other, _: other): Bool {
  if (reg1.c == item) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(item: other, _: other): Bool {
  if (reg1.f == item) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(f: other, _: other): hl.types.ArrayObj {
  // closure : <none>@17818
  if ((item: other, _: other) -> {
    if (reg1.f == item) {
    }
    return false;
  } == null) {
  } else {
    // closure : <none>@17819
  }
  // find@15959
  var item = find(f.0, (item: other, _: other) -> {
    if (reg1.f == item) {
    }
    return false;
  }.<none>);
  if (item != null) {
    return item.flat;
  }
  // alloc_array@333
  // <none>@334
  var ret = <none>(alloc_array([missing expr], 0));
  // push@64
  switch (reg1.constructorIndex) {
    case 0:
      // push@64
    case 1:
      var c = reg1.0;
      var sub = reg1.1;
      var fl = reg1.2;
      if (fl.length == 0) {
        // alloc_array@333
        // <none>@334
        return <none>(alloc_array([missing expr], 0));
      }
      if (c.type != [unknown enum variant]) {
      }
      if (c.type == [unknown enum variant]) {
        while (fl.length > 0) {
          if (fl.length <= 0) {
            var inner = null;
          }
          inner = fl.array[0];
          0++;
          if (f.1.length <= 0) {
          }
          while (f.1.array[0](inner).length > 0) {
            if (f.1.array[0](inner).length <= 0) {
              var ff = null;
            }
            ff = f.1.array[0](inner).array[0];
            0++;
            // push@64
          }
        }
      } else {
        // alloc_array@333
        // <none>@334
        var flat = <none>(alloc_array([missing expr], 0));
        while (fl.length > 0) {
          if (fl.length <= 0) {
            inner = null;
          }
          inner = fl.array[0];
          0++;
          if (f.1.length <= 0) {
          }
          while (f.1.array[0](inner).length > 0) {
            if (f.1.array[0](inner).length <= 0) {
              ff = null;
            }
            ff = f.1.array[0](inner).array[0];
            0++;
            // push@64
          }
        }
        // push@64
      }
    case 2:
      c = reg1.0;
      inner = reg1.1;
      if (f.1.length <= 0) {
      }
      while (f.1.array[0](inner).length > 0) {
        if (f.1.array[0](inner).length <= 0) {
          ff = null;
        }
        ff = f.1.array[0](inner).array[0];
        0++;
        // push@64
      }
  }
  return ret;
}

