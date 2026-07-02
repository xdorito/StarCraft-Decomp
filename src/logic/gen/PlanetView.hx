// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$PlanetGenPrefab extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.data = data;
    // __constructor__@21027
    __constructor__(this);
    while (data.choices.length > 0) {
      if (data.choices.length <= 0) {
      }
      0++;
      if (data.choices.array[0].group == 0) {
        if (data.choices.array[0].file == 1) {
          break;
        }
      }
    }
    // resolve@37270
    var g = resolve(data.choices.array[0], 0);
    // load@37268
    // push@64
    while (data.choices.length > 0) {
      if (data.choices.length <= 0) {
      }
      0++;
      if (data.choices.array[0].group == 0) {
        if (data.choices.array[0].file == 0) {
          break;
        }
      }
    }
    // resolve@37270
    var params = resolve(data.choices.array[0], 0);
    // load@37268
    // push@64
  }
}

// <failed to decompile class logic.gen.$PlanetView>

class logic.gen.PlanetGenPrefab extends logic.gen.GenPrefab {
  var data: other;

  static function __constructor__(data: logic.gen.PlanetGenPrefab, _: other) {
    this.data = data;
    // __constructor__@21027
    __constructor__(this);
    while (data.choices.length > 0) {
      if (data.choices.length <= 0) {
      }
      0++;
      if (data.choices.array[0].group == 0) {
        if (data.choices.array[0].file == 1) {
          break;
        }
      }
    }
    // resolve@37270
    var g = resolve(data.choices.array[0], 0);
    // load@37268
    // push@64
    while (data.choices.length > 0) {
      if (data.choices.length <= 0) {
      }
      0++;
      if (data.choices.array[0].group == 0) {
        if (data.choices.array[0].file == 0) {
          break;
        }
      }
    }
    // resolve@37270
    var params = resolve(data.choices.array[0], 0);
    // load@37268
    // push@64
  }

  function loadBypassCache(): hrt.prefab.Prefab {
    // makePrefab@37280
    return makePrefab(this.data, null);
  }

  function load(): hrt.prefab.Prefab {
    // makePrefab@37280
    return makePrefab(this.data, null);
  }
}

static function <none>(g: other, file: <none>) {
  // __add__@21
  // exists@407
  if (!exists("res/" + file)) {
    if (g.id == null) {
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // println@454
    println("[PGEN] " + g.id + " is referencing missing file " + file);
  }
}

static function <none>(from: other, to: <none>, _: <none>) {
  // indexOf@5
  if (0 > from.2.file.indexOf(to, null)) {
    if (from.1.id == null) {
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // println@454
    println("[PGEN] " + from.1.id + ":" + from.2.file + " should contain '" + to + "'");
    return;
  }
  // split@7
  // join@61
  from.0(from.1, from.2.file.split(to).join(reg2));
}

static function <none>(by: hl.types.ArrayObj, p: other, _: other): Bool {
  var found = if (by.length <= reg2.group) {
    null;
  } else {
    by.array[reg2.group];
  };
  if (found == null) {
    if (p.id == null) {
    }
    // __add__@21
    if (reg2.id == null) {
    }
    // __add__@21
    // __add__@21
    if (_Data.$PlanetGen_group_Impl_.NAMES.length <= reg2.group) {
    }
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown(p.id + " has requirement on " + reg2.id + " but the group " + _Data.$PlanetGen_group_Impl_.NAMES.array[reg2.group] + " has not yet been generated")
  }
  if (found == reg2) {
  }
  return false;
}

static function <none>(g: other, firstChoice: other, _: Bool): Bool {
  if (reg2) {
    if (firstChoice.props.attributes != null) {
      while (firstChoice.props.attributes.length > 0) {
        reg7++;
        if (firstChoice.props.attributes.length <= 0) {
        }
        // exists@534
        if (g.4.exists(firstChoice.props.attributes.array[0].attribute)) {
          break;
        }
      }
    }
    if (false) {
      return true;
    }
    if (firstChoice.props.onlyIf != null) {
      while (firstChoice.props.onlyIf.length > 0) {
        reg7++;
        if (firstChoice.props.onlyIf.length <= 0) {
          var v = null;
        }
        v = firstChoice.props.onlyIf.array[0];
        // get_gen@985
        if (g.6(firstChoice, get_gen(v))) {
          return true;
        }
      }
    }
    return false;
  }
  if (!firstChoice.props.applyToAll) {
    if (firstChoice.props.attributes != null) {
      return false;
    }
    if (firstChoice.props.onlyIf != null) {
      return false;
    }
  }
  if (firstChoice.props.notIf != null) {
    while (firstChoice.props.notIf.length > 0) {
      reg7++;
      if (firstChoice.props.notIf.length <= 0) {
        v = null;
      }
      v = firstChoice.props.notIf.array[0];
      // get_gen@989
      if (g.6(firstChoice, get_gen(v))) {
        return false;
      }
    }
  }
  return true;
}

// <failed to decompile function <none>@37275>

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(d: other, from: <none>, to: <none>): <none> {
  // split@7
  // join@61
  var file2 = d.file.split(from).join(to);
  // check@37269
  check(d.g, file2);
  return file2;
}

static function <none>(group: other, file: Int, _: other): other {
  file = if (reg2 == null) {
    0;
  } else {
    reg2;
  };
  while (group.choices.length > 0) {
    if (group.choices.length <= 0) {
      var c = null;
    }
    c = group.choices.array[0];
    0++;
    if (c.group == file) {
      if (c.file == file) {
        // resolve@37270
        return resolve(c, file);
      }
    }
  }
  if (_Data.$PlanetGen_group_Impl_.NAMES.length <= file) {
  }
  // __add__@21
  // __add__@21
  if (_Data.$PlanetGen_files_kind_Impl_.NAMES.length <= file) {
  }
  // __add__@21
  // thrown@23
  throw thrown("Planet data is missing " + _Data.$PlanetGen_group_Impl_.NAMES.array[file] + "." + _Data.$PlanetGen_files_kind_Impl_.NAMES.array[file])
}

static function <none>(p: other, _: hrt.prefab.DynamicShader): Bool {
  if (reg1.name == p.gradientInfo.name) {
  }
  return false;
}

static function <none>(p: hrt.prefab.DynamicShader): Bool {
  if (p.name == "Fallback") {
  }
  return false;
}

static function <none>(p: other, _: hrt.prefab.Prefab): Bool {
  if (reg1.name == p.gradientInfo.atmo) {
  }
  return false;
}

static function <none>(p: hrt.prefab.DynamicShader): Bool {
  if (p.name == "Fallback") {
  }
  return false;
}

static function <none>(p: hrt.prefab.Prefab): Bool {
  if (p.name == "atmosphere_Fallback") {
  }
  return false;
}

static function <none>(p: other, _: hrt.prefab.Prefab): Bool {
  if (reg1.name == p.gradientInfo.rendererFXVolume) {
  }
  return false;
}

static function <none>(p: hrt.prefab.DynamicShader): Bool {
  if (p.name == "Fallback") {
  }
  return false;
}

static function <none>(p: hrt.prefab.Prefab): Bool {
  if (p.name == "volume_Fallback") {
  }
  return false;
}

