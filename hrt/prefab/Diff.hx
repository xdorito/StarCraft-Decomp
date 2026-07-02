// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$DiffResult extends hl.Enum {
  var Skip: other;

  dynamic function Set(): other {
    return Set(reg0);
  }
}

class hrt.prefab.$Diff extends hl.Class {

  dynamic function addToDiff(key: <none>, value: Dynamic): other {
    switch (diff.constructorIndex) {
      case 0:
        var v = new dynobj@10325();
        // setField@15989
        setField(v, key, value);
        return Set(v);
        v = diff.0;
        // setField@15989
        setField(v, key, value);
        return diff;
    }
    return null;
  }

  dynamic function diffObject(modified: Dynamic, skipFields: hl.types.ArrayObj): other {
    if (skipFields == null) {
      // alloc_array@333
      // <none>@334
      skipFields = <none>(alloc_array([missing expr], 0));
    }
    var result = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var removedFields = <none>(alloc_array([missing expr], 0));
    if (original != null) {
    }
    if (modified == null) {
      if (original == modified) {
        return [unknown enum variant];
      }
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    // fields@15986
    while (fields(original).length > 0) {
      if (fields(original).length <= 0) {
        var originalField = null;
      }
      originalField = fields(original).array[0];
      0++;
      // contains@73
      if (skipFields.contains(originalField)) {
        continue;
      }
      // hasField@15988
      if (!hasField(modified, originalField)) {
        // push@64
        continue;
      }
    }
    // fields@15986
    while (fields(modified).length > 0) {
      if (fields(modified).length <= 0) {
        var modifiedField = null;
      }
      modifiedField = fields(modified).array[0];
      0++;
      // contains@73
      if (skipFields.contains(modifiedField)) {
        continue;
      }
      // getProperty@16404
      var originalValue = getProperty(original, modifiedField);
      // getProperty@16404
      var modifiedValue = getProperty(modified, modifiedField);
      // diff@31091
      switch (diff(originalValue, modifiedValue).constructorIndex) {
        case 0:
        case 1:
          var v = diff(originalValue, modifiedValue).0;
          // setField@15989
          setField(result, modifiedField, v);
      }
    }
    if (removedFields.length > 0) {
      // setField@15989
      setField(result, "@removed", removedFields);
    }
    // fields@15986
    if (fields(result).length == 0) {
      return [unknown enum variant];
    }
    return Set(result);
  }

  dynamic function diff(modifiedValue: Dynamic): other {
    // typeof@15985
    var originalType = typeof(originalValue);
    // typeof@15985
    var modifiedType = typeof(modifiedValue);
    // type_enum_eq@16377
    if (!type_enum_eq(originalType, modifiedType)) {
      return Set(modifiedValue);
    }
    switch (modifiedType.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unhandled type " + string(modifiedType))
        return [unknown enum variant];
        if (originalValue == modifiedValue) {
          return [unknown enum variant];
        }
      case 5:
        // diffObject@31575
        return diffObject(originalValue, modifiedValue, null);
        var subClass = modifiedType.0;
        if (hl.types.$ArrayBase != subClass) {
        }
        if ($String != subClass) {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Can't diff class " + string(subClass))
          // diffArray@31115
          return diffArray(originalValue, modifiedValue);
        }
        if (originalValue == modifiedValue) {
          return [unknown enum variant];
        }
      case 8:
        var e = modifiedType.0;
        // type_enum_eq@16377
        if (type_enum_eq(originalValue, modifiedValue)) {
          return [unknown enum variant];
        }
    }
    return Set(modifiedValue);
  }

  dynamic function diffPrefab(modified: Dynamic): other {
    if (original != null) {
    }
    if (modified == null) {
      if (original == modified) {
        return [unknown enum variant];
      }
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    if (original["type"] != modified["type"]) {
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "children";
    // <none>@334
    // diffObject@31575
    var result = diffObject(original, modified, <none>(alloc_array([missing expr], 1)));
    var resultChildren = new dynobj@10325();
    var originalChildren = if (original["children"] != null) {
      original["children"];
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
      alloc(<none>(alloc_array([missing expr], 0)), true);
    };
    var modifiedChildren = if (modified["children"] != null) {
      modified["children"];
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
      alloc(<none>(alloc_array([missing expr], 0)), true);
    };
    var childrenMap = new haxe.ds.StringMap@137();
    while (originalChildren.get_length() > 0) {
      // get_length@552
      var child = originalChildren.array(0);
      var index = 0;
      index++;
      if (child["name"] != null) {
        var ___k = child["name"];
      }
      ___k = "";
      // get@532
      var ___v = childrenMap.get(___k);
      if (___v == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // alloc_array@333
        // <none>@334
        // alloc@626
        ___v = {modifieds: alloc(<none>(alloc_array([missing expr], 0)), true), originals: alloc(<none>(alloc_array([missing expr], 0)), true)};
        // set@533
        childrenMap.set(___k, ___v);
      }
      // push@559
    }
    while (modifiedChildren.get_length() > 0) {
      // get_length@552
      child = modifiedChildren.array(0);
      index = 0;
      index++;
      if (child["name"] != null) {
        ___k = child["name"];
      }
      ___k = "";
      // get@532
      ___v = childrenMap.get(___k);
      if (___v == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // alloc_array@333
        // <none>@334
        // alloc@626
        ___v = {modifieds: alloc(<none>(alloc_array([missing expr], 0)), true), originals: alloc(<none>(alloc_array([missing expr], 0)), true)};
        // set@533
        childrenMap.set(___k, ___v);
      }
      // push@559
    }
    if (childrenMap == null) {
    } else {
      if (childrenMap. == null) {
        childrenMap. = childrenMap;
      }
    }
    while (reg32.keys().hasNext()) {
      var name = reg32.keys().next();
      var data = childrenMap.get(reg32.keys().next());
      // get_length@552
      // get_length@552
      if (data.modifieds.get_length() > data.originals.get_length()) {
      }
      while (data.originals.get_length() > 0) {
        index = 0;
        index++;
        var originalChild = data.originals.array(index);
        var modifiedChild = data.modifieds.array(index);
        var key = name;
        if (index > 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          key = key + "@" + index;
        }
        if (originalChild != null) {
        }
        if (modifiedChild != null) {
        }
        // diffPrefab@31576
        var diff = diffPrefab(null, null);
        if (originalChild != null) {
        }
        if (modifiedChild != null) {
        }
        if (null != null) {
          if (modifiedChild != null) {
          }
          if (null != null) {
            // addToDiff@31574
            diff = addToDiff(diff, "@index", modifiedChild.index);
          }
        }
        switch (diff.constructorIndex) {
          case 0:
          case 1:
            var value = diff.0;
            // setField@15989
            setField(resultChildren, key, value);
        }
      }
    }
    // fields@15986
    if (fields(resultChildren).length > 0) {
      // addToDiff@31574
      result = addToDiff(result, "children", resultChildren);
    }
    return result;
  }

  dynamic function deepCopy(): Dynamic {
    // doParse@16689
    return new haxe.format.JsonParser@10669(null).doParse();
  }

  dynamic function diffArray(modified: Dynamic): other {
    // get_length@552
    if (original.get_length() != modified["length"]) {
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    // get_length@552
    while (original.get_length() > 0) {
      var index = 0;
      index++;
      var originalValue = original.array(index);
      var modifiedValue = modified.array(index);
      // diff@31091
      switch (diff(originalValue, modifiedValue).constructorIndex) {
        case 0:
        case 1:
          // deepCopy@31093
          return Set(deepCopy(modified));
      }
    }
    return [unknown enum variant];
  }

  dynamic function apply(diff: Dynamic): Dynamic {
    if (diff == null) {
      return null;
    }
    if (target == null) {
      target = new dynobj@10325();
    }
    if (diff["type"] != null) {
      if (diff["type"] != target["type"]) {
        return diff;
      }
    }
    // fields@15986
    while (fields(diff).length > 0) {
      if (fields(diff).length <= 0) {
        var field = null;
      }
      field = fields(diff).array[0];
      0++;
      if (field == "children") {
        // field@15987
        if (field(target, "children") != null) {
          var targetChildren = field(target, "children");
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        targetChildren = alloc(<none>(alloc_array([missing expr], 0)), true);
        // field@15987
        var diffChildren = field(diff, "children");
        // fields@15986
        while (fields(diffChildren).length > 0) {
          if (fields(diffChildren).length <= 0) {
            var fields = null;
          }
          fields = fields(diffChildren).array[0];
          0++;
          // field@15987
          var diffChild = field(diffChildren, fields);
          var name = fields;
          // split@7
          var split = name.split("@");
          var nthChild = 0;
          if (split.length == 2) {
            if (split.length <= 0) {
            }
            name = split.array[0];
            if (split.length <= 1) {
            }
            // parseInt@389
            nthChild = parseInt(split.array[1]);
          }
          var targetChild = null;
          // get_length@552
          var originalIndex = targetChildren.get_length();
          while (targetChildren.get_length() > 0) {
            // get_length@552
            var child = targetChildren.array(0);
            var index = 0;
            index++;
            if (child == null) {
              continue;
            }
            if (name == child["name"]) {
              if (nthChild == 0) {
                targetChild = child;
                originalIndex = index;
                break;
              }
              nthChild--;
            }
          }
          if (diffChild == null) {
            reg28.allowReinterpret(originalIndex, null);
            continue;
          }
          if (targetChild == null) {
            if (diffChild.type == null) {
              continue;
            }
          }
          // apply@31577
          reg28.allowReinterpret(originalIndex, apply(targetChild, diffChild));
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        var finalChildren = alloc(<none>(alloc_array([missing expr], 0)), true);
        while (reg28.get_length() > 0) {
          // get_length@552
          index = 0;
          index++;
          child = reg28.array(0);
          if (child == null) {
            continue;
          }
          // field@15987
          var changedIndex = field(child, "@index");
          if (changedIndex != null) {
            // deleteField@16410
            var targetIndex = changedIndex;
          }
          targetIndex = index;
          while (finalChildren.array(targetIndex) != null) {
            targetIndex++;
          }
          finalChildren.allowReinterpret(targetIndex, child);
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        finalChildren = alloc(<none>(alloc_array([missing expr], 0)), true);
        while (finalChildren.get_length() > 0) {
          // get_length@552
          0++;
          if (finalChildren.array(0) != null) {
            // push@559
          }
        }
        // setField@15989
        setField(target, "children", finalChildren);
        continue;
      }
      if (field == "@removed") {
        // field@15987
        var removed = field(diff, "@removed");
        while (removed.length > 0) {
          if (removed.length <= 0) {
            field = null;
          }
          field = removed.array[0];
          0++;
          // deleteField@16410
        }
        continue;
      }
      // getProperty@16404
      var targetValue = getProperty(target, field);
      // getProperty@16404
      var diffValue = getProperty(diff, field);
      // typeof@15985
      var targetType = typeof(targetValue);
      // typeof@15985
      var diffType = typeof(diffValue);
      switch (targetType.constructorIndex) {
        default:
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("unhandeld type " + string(targetType))
          // setField@15989
          setField(target, field, diffValue);
        case 5:
          // apply@31577
        case 7:
          if (hl.types.$ArrayBase != targetType.0) {
            if ($String != targetType.0) {
              // string@388
              // __add__@21
              // thrown@23
              throw thrown("unhandeld type " + string(targetType))
            }
          }
          // setField@15989
          setField(target, field, diffValue);
      }
    }
    return target;
  }
}

class hrt.prefab.Diff {

  static function addToDiff(diff: other, key: <none>, value: Dynamic): other {
    switch (diff.constructorIndex) {
      case 0:
        var v = new dynobj@10325();
        // setField@15989
        setField(v, key, value);
        return Set(v);
        v = diff.0;
        // setField@15989
        setField(v, key, value);
        return diff;
    }
    return null;
  }

  static function diffObject(original: Dynamic, modified: Dynamic, skipFields: hl.types.ArrayObj): other {
    if (skipFields == null) {
      // alloc_array@333
      // <none>@334
      skipFields = <none>(alloc_array([missing expr], 0));
    }
    var result = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var removedFields = <none>(alloc_array([missing expr], 0));
    if (original != null) {
    }
    if (modified == null) {
      if (original == modified) {
        return [unknown enum variant];
      }
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    // fields@15986
    while (fields(original).length > 0) {
      if (fields(original).length <= 0) {
        var originalField = null;
      }
      originalField = fields(original).array[0];
      0++;
      // contains@73
      if (skipFields.contains(originalField)) {
        continue;
      }
      // hasField@15988
      if (!hasField(modified, originalField)) {
        // push@64
        continue;
      }
    }
    // fields@15986
    while (fields(modified).length > 0) {
      if (fields(modified).length <= 0) {
        var modifiedField = null;
      }
      modifiedField = fields(modified).array[0];
      0++;
      // contains@73
      if (skipFields.contains(modifiedField)) {
        continue;
      }
      // getProperty@16404
      var originalValue = getProperty(original, modifiedField);
      // getProperty@16404
      var modifiedValue = getProperty(modified, modifiedField);
      // diff@31091
      switch (diff(originalValue, modifiedValue).constructorIndex) {
        case 0:
        case 1:
          var v = diff(originalValue, modifiedValue).0;
          // setField@15989
          setField(result, modifiedField, v);
      }
    }
    if (removedFields.length > 0) {
      // setField@15989
      setField(result, "@removed", removedFields);
    }
    // fields@15986
    if (fields(result).length == 0) {
      return [unknown enum variant];
    }
    return Set(result);
  }

  static function diff(originalValue: Dynamic, modifiedValue: Dynamic): other {
    // typeof@15985
    var originalType = typeof(originalValue);
    // typeof@15985
    var modifiedType = typeof(modifiedValue);
    // type_enum_eq@16377
    if (!type_enum_eq(originalType, modifiedType)) {
      return Set(modifiedValue);
    }
    switch (modifiedType.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unhandled type " + string(modifiedType))
        return [unknown enum variant];
        if (originalValue == modifiedValue) {
          return [unknown enum variant];
        }
      case 5:
        // diffObject@31575
        return diffObject(originalValue, modifiedValue, null);
        var subClass = modifiedType.0;
        if (hl.types.$ArrayBase != subClass) {
        }
        if ($String != subClass) {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Can't diff class " + string(subClass))
          // diffArray@31115
          return diffArray(originalValue, modifiedValue);
        }
        if (originalValue == modifiedValue) {
          return [unknown enum variant];
        }
      case 8:
        var e = modifiedType.0;
        // type_enum_eq@16377
        if (type_enum_eq(originalValue, modifiedValue)) {
          return [unknown enum variant];
        }
    }
    return Set(modifiedValue);
  }

  static function diffPrefab(original: Dynamic, modified: Dynamic): other {
    if (original != null) {
    }
    if (modified == null) {
      if (original == modified) {
        return [unknown enum variant];
      }
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    if (original["type"] != modified["type"]) {
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "children";
    // <none>@334
    // diffObject@31575
    var result = diffObject(original, modified, <none>(alloc_array([missing expr], 1)));
    var resultChildren = new dynobj@10325();
    var originalChildren = if (original["children"] != null) {
      original["children"];
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
      alloc(<none>(alloc_array([missing expr], 0)), true);
    };
    var modifiedChildren = if (modified["children"] != null) {
      modified["children"];
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
      alloc(<none>(alloc_array([missing expr], 0)), true);
    };
    var childrenMap = new haxe.ds.StringMap@137();
    while (originalChildren.get_length() > 0) {
      // get_length@552
      var child = originalChildren.array(0);
      var index = 0;
      index++;
      if (child["name"] != null) {
        var ___k = child["name"];
      }
      ___k = "";
      // get@532
      var ___v = childrenMap.get(___k);
      if (___v == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // alloc_array@333
        // <none>@334
        // alloc@626
        ___v = {modifieds: alloc(<none>(alloc_array([missing expr], 0)), true), originals: alloc(<none>(alloc_array([missing expr], 0)), true)};
        // set@533
        childrenMap.set(___k, ___v);
      }
      // push@559
    }
    while (modifiedChildren.get_length() > 0) {
      // get_length@552
      child = modifiedChildren.array(0);
      index = 0;
      index++;
      if (child["name"] != null) {
        ___k = child["name"];
      }
      ___k = "";
      // get@532
      ___v = childrenMap.get(___k);
      if (___v == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // alloc_array@333
        // <none>@334
        // alloc@626
        ___v = {modifieds: alloc(<none>(alloc_array([missing expr], 0)), true), originals: alloc(<none>(alloc_array([missing expr], 0)), true)};
        // set@533
        childrenMap.set(___k, ___v);
      }
      // push@559
    }
    if (childrenMap == null) {
    } else {
      if (childrenMap. == null) {
        childrenMap. = childrenMap;
      }
    }
    while (reg32.keys().hasNext()) {
      var name = reg32.keys().next();
      var data = childrenMap.get(reg32.keys().next());
      // get_length@552
      // get_length@552
      if (data.modifieds.get_length() > data.originals.get_length()) {
      }
      while (data.originals.get_length() > 0) {
        index = 0;
        index++;
        var originalChild = data.originals.array(index);
        var modifiedChild = data.modifieds.array(index);
        var key = name;
        if (index > 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          key = key + "@" + index;
        }
        if (originalChild != null) {
        }
        if (modifiedChild != null) {
        }
        // diffPrefab@31576
        var diff = diffPrefab(null, null);
        if (originalChild != null) {
        }
        if (modifiedChild != null) {
        }
        if (null != null) {
          if (modifiedChild != null) {
          }
          if (null != null) {
            // addToDiff@31574
            diff = addToDiff(diff, "@index", modifiedChild.index);
          }
        }
        switch (diff.constructorIndex) {
          case 0:
          case 1:
            var value = diff.0;
            // setField@15989
            setField(resultChildren, key, value);
        }
      }
    }
    // fields@15986
    if (fields(resultChildren).length > 0) {
      // addToDiff@31574
      result = addToDiff(result, "children", resultChildren);
    }
    return result;
  }

  static function deepCopy(v: Dynamic): Dynamic {
    // doParse@16689
    return new haxe.format.JsonParser@10669(null).doParse();
  }

  static function diffArray(original: hl.types.ArrayDyn, modified: Dynamic): other {
    // get_length@552
    if (original.get_length() != modified["length"]) {
      // deepCopy@31093
      return Set(deepCopy(modified));
    }
    // get_length@552
    while (original.get_length() > 0) {
      var index = 0;
      index++;
      var originalValue = original.array(index);
      var modifiedValue = modified.array(index);
      // diff@31091
      switch (diff(originalValue, modifiedValue).constructorIndex) {
        case 0:
        case 1:
          // deepCopy@31093
          return Set(deepCopy(modified));
      }
    }
    return [unknown enum variant];
  }

  static function apply(target: Dynamic, diff: Dynamic): Dynamic {
    if (diff == null) {
      return null;
    }
    if (target == null) {
      target = new dynobj@10325();
    }
    if (diff["type"] != null) {
      if (diff["type"] != target["type"]) {
        return diff;
      }
    }
    // fields@15986
    while (fields(diff).length > 0) {
      if (fields(diff).length <= 0) {
        var field = null;
      }
      field = fields(diff).array[0];
      0++;
      if (field == "children") {
        // field@15987
        if (field(target, "children") != null) {
          var targetChildren = field(target, "children");
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        targetChildren = alloc(<none>(alloc_array([missing expr], 0)), true);
        // field@15987
        var diffChildren = field(diff, "children");
        // fields@15986
        while (fields(diffChildren).length > 0) {
          if (fields(diffChildren).length <= 0) {
            var fields = null;
          }
          fields = fields(diffChildren).array[0];
          0++;
          // field@15987
          var diffChild = field(diffChildren, fields);
          var name = fields;
          // split@7
          var split = name.split("@");
          var nthChild = 0;
          if (split.length == 2) {
            if (split.length <= 0) {
            }
            name = split.array[0];
            if (split.length <= 1) {
            }
            // parseInt@389
            nthChild = parseInt(split.array[1]);
          }
          var targetChild = null;
          // get_length@552
          var originalIndex = targetChildren.get_length();
          while (targetChildren.get_length() > 0) {
            // get_length@552
            var child = targetChildren.array(0);
            var index = 0;
            index++;
            if (child == null) {
              continue;
            }
            if (name == child["name"]) {
              if (nthChild == 0) {
                targetChild = child;
                originalIndex = index;
                break;
              }
              nthChild--;
            }
          }
          if (diffChild == null) {
            reg28.allowReinterpret(originalIndex, null);
            continue;
          }
          if (targetChild == null) {
            if (diffChild.type == null) {
              continue;
            }
          }
          // apply@31577
          reg28.allowReinterpret(originalIndex, apply(targetChild, diffChild));
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        var finalChildren = alloc(<none>(alloc_array([missing expr], 0)), true);
        while (reg28.get_length() > 0) {
          // get_length@552
          index = 0;
          index++;
          child = reg28.array(0);
          if (child == null) {
            continue;
          }
          // field@15987
          var changedIndex = field(child, "@index");
          if (changedIndex != null) {
            // deleteField@16410
            var targetIndex = changedIndex;
          }
          targetIndex = index;
          while (finalChildren.array(targetIndex) != null) {
            targetIndex++;
          }
          finalChildren.allowReinterpret(targetIndex, child);
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        finalChildren = alloc(<none>(alloc_array([missing expr], 0)), true);
        while (finalChildren.get_length() > 0) {
          // get_length@552
          0++;
          if (finalChildren.array(0) != null) {
            // push@559
          }
        }
        // setField@15989
        setField(target, "children", finalChildren);
        continue;
      }
      if (field == "@removed") {
        // field@15987
        var removed = field(diff, "@removed");
        while (removed.length > 0) {
          if (removed.length <= 0) {
            field = null;
          }
          field = removed.array[0];
          0++;
          // deleteField@16410
        }
        continue;
      }
      // getProperty@16404
      var targetValue = getProperty(target, field);
      // getProperty@16404
      var diffValue = getProperty(diff, field);
      // typeof@15985
      var targetType = typeof(targetValue);
      // typeof@15985
      var diffType = typeof(diffValue);
      switch (targetType.constructorIndex) {
        default:
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("unhandeld type " + string(targetType))
          // setField@15989
          setField(target, field, diffValue);
        case 5:
          // apply@31577
        case 7:
          if (hl.types.$ArrayBase != targetType.0) {
            if ($String != targetType.0) {
              // string@388
              // __add__@21
              // thrown@23
              throw thrown("unhandeld type " + string(targetType))
            }
          }
          // setField@15989
          setField(target, field, diffValue);
      }
    }
    return target;
  }
}

