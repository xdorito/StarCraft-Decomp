// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb.$Parser extends hl.Class {

  dynamic function getType(): other {
    // parseInt@389
    if (parseInt(str) == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unknown type " + str)
    }
    switch (parseInt(str)) {
      default:
        // __add__@21
        // thrown@23
        throw thrown("Unknown type " + str)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // indexOf@5
        // substr@8
        // split@7
        return TEnum(str.substr(str.indexOf(":", null) + 1, null).split(","));
        // indexOf@5
        // substr@8
        return TRef(str.substr(str.indexOf(":", null) + 1, null));
        return [unknown enum variant];
        return [unknown enum variant];
        // indexOf@5
        // substr@8
        return TCustom(str.substr(str.indexOf(":", null) + 1, null));
        // indexOf@5
        // substr@8
        // split@7
        return TFlags(str.substr(str.indexOf(":", null) + 1, null).split(","));
        return [unknown enum variant];
        // indexOf@5
        // substr@8
        return TLayer(str.substr(str.indexOf(":", null) + 1, null));
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function save(): <none> {
    // alloc_array@333
    // <none>@334
    var save = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var seps = <none>(alloc_array([missing expr], 0));
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        var s = null;
      }
      s = data.sheets.array[0];
      0++;
      var idField = null;
      while (s.columns.length > 0) {
        if (s.columns.length <= 0) {
          var c = null;
        }
        c = s.columns.array[0];
        0++;
        if (c.type == [unknown enum variant]) {
          if (idField == null) {
            idField = c.name;
          }
        }
        // push@64
        if (c.structRef == null) {
          if (c.typeStr == null) {
            // saveType@17829
            c.typeStr = saveType(c.type);
          }
        }
        // deleteField@16410
        // deleteField@16410
      }
      // alloc_array@333
      // <none>@334
      while (s.separators.length > 0) {
        if (s.separators.length <= 0) {
        }
        0++;
        if (s.separators.array[0].id == null) {
        }
        if (s.separators.array[0].index != null) {
          // push@64
        }
      }
      s.separators = <none>(alloc_array([missing expr], 0));
      var oldSeps = null;
      if (idField != null) {
        if (s.separators.length > 0) {
          var uniqueIDs = true;
          var uids = new haxe.ds.StringMap@137();
          while (s.lines.get_length() > 0) {
            // get_length@552
            var l = s.lines.array(0);
            0++;
            // field@15987
            var id = field(l, idField);
            if (id != null) {
              // get@532
              if (uids.get(id)) {
                uniqueIDs = false;
                break;
              }
              // set@533
              uids.set(id, true);
            }
          }
          if (uniqueIDs) {
            oldSeps = s.separators;
            // alloc_array@333
            // <none>@334
            s.separators = <none>(alloc_array([missing expr], 0));
            while (oldSeps.length > 0) {
              if (oldSeps.length <= 0) {
                var sep = null;
              }
              sep = oldSeps.array[0];
              0++;
              var obj = s.lines.array(sep.index);
              if (obj != null) {
                // field@15987
                id = field(obj, idField);
              }
              id = null;
              sep = sep;
              if (id != null) {
                // obj_copy@16411
                sep = obj_copy(sep);
                // deleteField@16410
                sep.id = id;
              }
              if (sep.id == null) {
              }
              if (sep.index != null) {
                // push@64
              }
            }
          }
        }
      }
      // push@64
    }
    while (data.customTypes.length > 0) {
      if (data.customTypes.length <= 0) {
        var t = null;
      }
      t = data.customTypes.array[0];
      0++;
      while (t.cases.length > 0) {
        if (t.cases.length <= 0) {
          c = null;
        }
        c = t.cases.array[0];
        0++;
        while (c.args.length > 0) {
          if (c.args.length <= 0) {
            var a = null;
          }
          a = c.args.array[0];
          0++;
          // push@64
          if (a.typeStr == null) {
            // saveType@17829
            a.typeStr = saveType(a.type);
          }
          // deleteField@16410
        }
      }
    }
    var replaceFn = null;
    // print@16673
    var str = print(data, replaceFn, "	");
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        s = null;
      }
      s = data.sheets.array[0];
      0++;
      while (s.columns.length > 0) {
        if (s.columns.length <= 0) {
          c = null;
        }
        c = s.columns.array[0];
        0++;
        // shift@66
        c.type = save.shift();
      }
      // shift@66
      oldSeps = seps.shift();
      if (oldSeps != null) {
        s.separators = oldSeps;
      }
    }
    while (data.customTypes.length > 0) {
      if (data.customTypes.length <= 0) {
        t = null;
      }
      t = data.customTypes.array[0];
      0++;
      while (t.cases.length > 0) {
        if (t.cases.length <= 0) {
          c = null;
        }
        c = t.cases.array[0];
        0++;
        while (c.args.length > 0) {
          if (c.args.length <= 0) {
            a = null;
          }
          a = c.args.array[0];
          0++;
          // shift@66
          a.type = save.shift();
        }
      }
    }
    return str;
  }

  dynamic function parse(editMode: Bool): other {
    if (content == null) {
      // thrown@23
      throw thrown("CDB content is null")
    }
    // doParse@16689
    var data = new haxe.format.JsonParser@10669(content).doParse();
    // alloc_array@333
    // <none>@334
    var structRefs = <none>(alloc_array([missing expr], 0));
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        var s = null;
      }
      s = data.sheets.array[0];
      0++;
      while (s.columns.length > 0) {
        if (s.columns.length <= 0) {
          var c = null;
        }
        c = s.columns.array[0];
        0++;
        if (c.structRef != null) {
          // push@64
        }
        // getType@17830
        c.type = getType(c.typeStr);
        c.typeStr = null;
      }
    }
    while (structRefs.length > 0) {
      if (structRefs.length <= 0) {
        c = null;
      }
      c = structRefs.array[0];
      0++;
      // split@7
      var parts = c.structRef.split("@");
      // pop@63
      var colName = parts.pop();
      // closure : <none>@17831
      if (parts.<none> == null) {
      }
      // closure : <none>@17832
      // find@15959
      var refSheet = find(data.sheets, parts.<none>.<none>);
      // closure : <none>@17833
      if (colName.<none> == null) {
      }
      // closure : <none>@17834
      // find@15959
      var refCol = find(refSheet.columns, colName.<none>.<none>);
      c.type = refCol.type;
    }
    while (data.customTypes.length > 0) {
      if (data.customTypes.length <= 0) {
        var t = null;
      }
      t = data.customTypes.array[0];
      0++;
      while (t.cases.length > 0) {
        if (t.cases.length <= 0) {
          c = null;
        }
        c = t.cases.array[0];
        0++;
        while (c.args.length > 0) {
          if (c.args.length <= 0) {
            var a = null;
          }
          a = c.args.array[0];
          0++;
          // getType@17830
          a.type = getType(a.typeStr);
          a.typeStr = null;
        }
      }
    }
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        s = null;
      }
      s = data.sheets.array[0];
      0++;
      if (!editMode) {
        if (!s.props.hasGroup) {
          continue;
        }
      }
      if (s.separators == null) {
        // field@15987
        var ids = field(s, "separatorIds");
        // alloc_array@333
        // <none>@334
        while (ids.get_length() > 0) {
          // get_length@552
          var i = ids.array(0);
          0++;
          // isOfType@387
          if (isOfType(i, hl.BaseType)) {
            new dynobj@10325()["index"] = i;
            // push@64
          }
          new dynobj@10325()["id"] = i;
          // push@64
        }
        s.separators = <none>(alloc_array([missing expr], 0));
        // deleteField@16410
      }
      var indexMap = null;
      while (s.separators.length > 0) {
        i = 0;
        i++;
        if (s.separators.length <= i) {
          var sep = null;
        }
        sep = s.separators.array[i];
        // isOfType@387
        if (isOfType(sep, hl.BaseType)) {
          new dynobj@10325()["index"] = sep;
          if (s.separators.length <= i) {
            // __expand@84
            s.separators.__expand(i);
          }
          s.separators.array[i] = new dynobj@10325();
        }
        if (sep.id != null) {
          if (indexMap == null) {
            var idField = null;
            while (s.columns.length > 0) {
              if (s.columns.length <= 0) {
                c = null;
              }
              c = s.columns.array[0];
              0++;
              if (c.type == [unknown enum variant]) {
                idField = c.name;
                break;
              }
            }
            indexMap = new haxe.ds.StringMap@137();
            // get_length@552
            while (s.lines.get_length() > 0) {
              i = 0;
              i++;
              var l = s.lines.array(i);
              // field@15987
              var id = field(l, idField);
              if (id != null) {
                // set@533
                indexMap.set(id, i);
              }
            }
          }
          // get@532
          sep.index = indexMap.get(sep.id);
          // deleteField@16410
        }
      }
      // field@15987
      var titles = field(s.props, "separatorTitles");
      if (titles != null) {
        // deleteField@16410
        while (titles.length > 0) {
          i = 0;
          i++;
          if (titles.length <= i) {
          }
          if (titles.array[i] != null) {
            if (s.separators.length <= i) {
            }
            if (titles.length <= i) {
            }
            s.separators.array[i].title = titles.array[i];
          }
        }
      }
    }
    return data;
  }

  dynamic function saveType(): <none> {
    switch (t.constructorIndex) {
      default:
        // string@388
        return string(t.constructorIndex);
        var values = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        // join@61
        // __add__@21
        return t.constructorIndex + ":" + values.join(",");
        // itos@24
        // __alloc__@16
        // __add__@21
        // enumParameters@16381
        // string@388
        // __add__@21
        return t.constructorIndex + ":" + string(enumParameters(t).array(0));
        // itos@24
        // __alloc__@16
        // __add__@21
        // enumParameters@16381
        // string@388
        // __add__@21
        return t.constructorIndex + ":" + string(enumParameters(t).array(0));
        values = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        // join@61
        // __add__@21
        return t.constructorIndex + ":" + values.join(",");
        // itos@24
        // __alloc__@16
        // __add__@21
        // enumParameters@16381
        // string@388
        // __add__@21
        return t.constructorIndex + ":" + string(enumParameters(t).array(0));
    }
  }
}

class cdb.Parser {

  static function getType(str: <none>): other {
    // parseInt@389
    if (parseInt(str) == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unknown type " + str)
    }
    switch (parseInt(str)) {
      default:
        // __add__@21
        // thrown@23
        throw thrown("Unknown type " + str)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // indexOf@5
        // substr@8
        // split@7
        return TEnum(str.substr(str.indexOf(":", null) + 1, null).split(","));
        // indexOf@5
        // substr@8
        return TRef(str.substr(str.indexOf(":", null) + 1, null));
        return [unknown enum variant];
        return [unknown enum variant];
        // indexOf@5
        // substr@8
        return TCustom(str.substr(str.indexOf(":", null) + 1, null));
        // indexOf@5
        // substr@8
        // split@7
        return TFlags(str.substr(str.indexOf(":", null) + 1, null).split(","));
        return [unknown enum variant];
        // indexOf@5
        // substr@8
        return TLayer(str.substr(str.indexOf(":", null) + 1, null));
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  static function save(data: other): <none> {
    // alloc_array@333
    // <none>@334
    var save = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var seps = <none>(alloc_array([missing expr], 0));
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        var s = null;
      }
      s = data.sheets.array[0];
      0++;
      var idField = null;
      while (s.columns.length > 0) {
        if (s.columns.length <= 0) {
          var c = null;
        }
        c = s.columns.array[0];
        0++;
        if (c.type == [unknown enum variant]) {
          if (idField == null) {
            idField = c.name;
          }
        }
        // push@64
        if (c.structRef == null) {
          if (c.typeStr == null) {
            // saveType@17829
            c.typeStr = saveType(c.type);
          }
        }
        // deleteField@16410
        // deleteField@16410
      }
      // alloc_array@333
      // <none>@334
      while (s.separators.length > 0) {
        if (s.separators.length <= 0) {
        }
        0++;
        if (s.separators.array[0].id == null) {
        }
        if (s.separators.array[0].index != null) {
          // push@64
        }
      }
      s.separators = <none>(alloc_array([missing expr], 0));
      var oldSeps = null;
      if (idField != null) {
        if (s.separators.length > 0) {
          var uniqueIDs = true;
          var uids = new haxe.ds.StringMap@137();
          while (s.lines.get_length() > 0) {
            // get_length@552
            var l = s.lines.array(0);
            0++;
            // field@15987
            var id = field(l, idField);
            if (id != null) {
              // get@532
              if (uids.get(id)) {
                uniqueIDs = false;
                break;
              }
              // set@533
              uids.set(id, true);
            }
          }
          if (uniqueIDs) {
            oldSeps = s.separators;
            // alloc_array@333
            // <none>@334
            s.separators = <none>(alloc_array([missing expr], 0));
            while (oldSeps.length > 0) {
              if (oldSeps.length <= 0) {
                var sep = null;
              }
              sep = oldSeps.array[0];
              0++;
              var obj = s.lines.array(sep.index);
              if (obj != null) {
                // field@15987
                id = field(obj, idField);
              }
              id = null;
              sep = sep;
              if (id != null) {
                // obj_copy@16411
                sep = obj_copy(sep);
                // deleteField@16410
                sep.id = id;
              }
              if (sep.id == null) {
              }
              if (sep.index != null) {
                // push@64
              }
            }
          }
        }
      }
      // push@64
    }
    while (data.customTypes.length > 0) {
      if (data.customTypes.length <= 0) {
        var t = null;
      }
      t = data.customTypes.array[0];
      0++;
      while (t.cases.length > 0) {
        if (t.cases.length <= 0) {
          c = null;
        }
        c = t.cases.array[0];
        0++;
        while (c.args.length > 0) {
          if (c.args.length <= 0) {
            var a = null;
          }
          a = c.args.array[0];
          0++;
          // push@64
          if (a.typeStr == null) {
            // saveType@17829
            a.typeStr = saveType(a.type);
          }
          // deleteField@16410
        }
      }
    }
    var replaceFn = null;
    // print@16673
    var str = print(data, replaceFn, "	");
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        s = null;
      }
      s = data.sheets.array[0];
      0++;
      while (s.columns.length > 0) {
        if (s.columns.length <= 0) {
          c = null;
        }
        c = s.columns.array[0];
        0++;
        // shift@66
        c.type = save.shift();
      }
      // shift@66
      oldSeps = seps.shift();
      if (oldSeps != null) {
        s.separators = oldSeps;
      }
    }
    while (data.customTypes.length > 0) {
      if (data.customTypes.length <= 0) {
        t = null;
      }
      t = data.customTypes.array[0];
      0++;
      while (t.cases.length > 0) {
        if (t.cases.length <= 0) {
          c = null;
        }
        c = t.cases.array[0];
        0++;
        while (c.args.length > 0) {
          if (c.args.length <= 0) {
            a = null;
          }
          a = c.args.array[0];
          0++;
          // shift@66
          a.type = save.shift();
        }
      }
    }
    return str;
  }

  static function parse(content: <none>, editMode: Bool): other {
    if (content == null) {
      // thrown@23
      throw thrown("CDB content is null")
    }
    // doParse@16689
    var data = new haxe.format.JsonParser@10669(content).doParse();
    // alloc_array@333
    // <none>@334
    var structRefs = <none>(alloc_array([missing expr], 0));
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        var s = null;
      }
      s = data.sheets.array[0];
      0++;
      while (s.columns.length > 0) {
        if (s.columns.length <= 0) {
          var c = null;
        }
        c = s.columns.array[0];
        0++;
        if (c.structRef != null) {
          // push@64
        }
        // getType@17830
        c.type = getType(c.typeStr);
        c.typeStr = null;
      }
    }
    while (structRefs.length > 0) {
      if (structRefs.length <= 0) {
        c = null;
      }
      c = structRefs.array[0];
      0++;
      // split@7
      var parts = c.structRef.split("@");
      // pop@63
      var colName = parts.pop();
      // closure : <none>@17831
      if (parts.<none> == null) {
      }
      // closure : <none>@17832
      // find@15959
      var refSheet = find(data.sheets, parts.<none>.<none>);
      // closure : <none>@17833
      if (colName.<none> == null) {
      }
      // closure : <none>@17834
      // find@15959
      var refCol = find(refSheet.columns, colName.<none>.<none>);
      c.type = refCol.type;
    }
    while (data.customTypes.length > 0) {
      if (data.customTypes.length <= 0) {
        var t = null;
      }
      t = data.customTypes.array[0];
      0++;
      while (t.cases.length > 0) {
        if (t.cases.length <= 0) {
          c = null;
        }
        c = t.cases.array[0];
        0++;
        while (c.args.length > 0) {
          if (c.args.length <= 0) {
            var a = null;
          }
          a = c.args.array[0];
          0++;
          // getType@17830
          a.type = getType(a.typeStr);
          a.typeStr = null;
        }
      }
    }
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        s = null;
      }
      s = data.sheets.array[0];
      0++;
      if (!editMode) {
        if (!s.props.hasGroup) {
          continue;
        }
      }
      if (s.separators == null) {
        // field@15987
        var ids = field(s, "separatorIds");
        // alloc_array@333
        // <none>@334
        while (ids.get_length() > 0) {
          // get_length@552
          var i = ids.array(0);
          0++;
          // isOfType@387
          if (isOfType(i, hl.BaseType)) {
            new dynobj@10325()["index"] = i;
            // push@64
          }
          new dynobj@10325()["id"] = i;
          // push@64
        }
        s.separators = <none>(alloc_array([missing expr], 0));
        // deleteField@16410
      }
      var indexMap = null;
      while (s.separators.length > 0) {
        i = 0;
        i++;
        if (s.separators.length <= i) {
          var sep = null;
        }
        sep = s.separators.array[i];
        // isOfType@387
        if (isOfType(sep, hl.BaseType)) {
          new dynobj@10325()["index"] = sep;
          if (s.separators.length <= i) {
            // __expand@84
            s.separators.__expand(i);
          }
          s.separators.array[i] = new dynobj@10325();
        }
        if (sep.id != null) {
          if (indexMap == null) {
            var idField = null;
            while (s.columns.length > 0) {
              if (s.columns.length <= 0) {
                c = null;
              }
              c = s.columns.array[0];
              0++;
              if (c.type == [unknown enum variant]) {
                idField = c.name;
                break;
              }
            }
            indexMap = new haxe.ds.StringMap@137();
            // get_length@552
            while (s.lines.get_length() > 0) {
              i = 0;
              i++;
              var l = s.lines.array(i);
              // field@15987
              var id = field(l, idField);
              if (id != null) {
                // set@533
                indexMap.set(id, i);
              }
            }
          }
          // get@532
          sep.index = indexMap.get(sep.id);
          // deleteField@16410
        }
      }
      // field@15987
      var titles = field(s.props, "separatorTitles");
      if (titles != null) {
        // deleteField@16410
        while (titles.length > 0) {
          i = 0;
          i++;
          if (titles.length <= i) {
          }
          if (titles.array[i] != null) {
            if (s.separators.length <= i) {
            }
            if (titles.length <= i) {
            }
            s.separators.array[i].title = titles.array[i];
          }
        }
      }
    }
    return data;
  }

  static function saveType(t: other): <none> {
    switch (t.constructorIndex) {
      default:
        // string@388
        return string(t.constructorIndex);
        var values = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        // join@61
        // __add__@21
        return t.constructorIndex + ":" + values.join(",");
        // itos@24
        // __alloc__@16
        // __add__@21
        // enumParameters@16381
        // string@388
        // __add__@21
        return t.constructorIndex + ":" + string(enumParameters(t).array(0));
        // itos@24
        // __alloc__@16
        // __add__@21
        // enumParameters@16381
        // string@388
        // __add__@21
        return t.constructorIndex + ":" + string(enumParameters(t).array(0));
        values = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        // join@61
        // __add__@21
        return t.constructorIndex + ":" + values.join(",");
        // itos@24
        // __alloc__@16
        // __add__@21
        // enumParameters@16381
        // string@388
        // __add__@21
        return t.constructorIndex + ":" + string(enumParameters(t).array(0));
    }
  }
}

static function <none>(s: hl.types.ArrayObj, _: other): Bool {
  // join@61
  if (reg1.name == s.join("@")) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(c: <none>, _: other): Bool {
  if (reg1.name == c) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

