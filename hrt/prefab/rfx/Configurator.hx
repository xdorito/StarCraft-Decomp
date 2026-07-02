// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$ConfiguratorInterp extends hl.Class {
  var hashes: haxe.ds.StringMap;

  dynamic function setProperty(p: <none>, v: Dynamic) {
    // get@532
    var h = hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(p);
    if (h == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      h = {get: hash("get_" + p.bytes), p: hash(p.bytes), set: hash("set_" + p.bytes)};
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(p, h);
    }
    // obj_get_field@16383
    var pset = obj_get_field(o, h.set);
    if (pset != null) {
      return;
    }
    // obj_set_field@16384
    obj_set_field(o, h.p, v);
  }

  dynamic function getProperty(p: <none>): Dynamic {
    // get@532
    var h = hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(p);
    if (h == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      h = {get: hash("get_" + p.bytes), p: hash(p.bytes), set: hash("set_" + p.bytes)};
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(p, h);
    }
    // obj_get_field@16383
    var pget = obj_get_field(o, h.get);
    if (pget != null) {
      return pget();
    }
    // obj_get_field@16383
    return obj_get_field(o, h.p);
  }

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.allVars = <none>(alloc_array([missing expr], 0));
    this.prevVars = new haxe.ds.StringMap@137();
    this.allowChanges = false;
    // __constructor__@10000
    __constructor__(this);
  }

  dynamic function getHashes(): other {
    // get@532
    var h = hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(p);
    if (h == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      h = {get: hash("get_" + p.bytes), p: hash(p.bytes), set: hash("set_" + p.bytes)};
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(p, h);
    }
    return h;
  }
}

class hrt.prefab.rfx.$Configurator extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.particlesCache = new haxe.ds.StringMap@137();
    this.prefabCache = new haxe.ds.StringMap@137();
    this.values = new haxe.ds.StringMap@137();
    this.script = "";
    // alloc_array@333
    // <none>@334
    this.vars = <none>(alloc_array([missing expr], 0));
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Configurator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "vars", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 10)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "script", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Configurator.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.rfx.$Configurator.serializablePropsFields;
  }
}

class hrt.prefab.rfx.ConfiguratorInterp extends hscript.Interp {
  var allowChanges: Bool;
  var prevVars: haxe.ds.StringMap;
  var allVars: hl.types.ArrayObj;
  static var hashes: haxe.ds.StringMap;

  static function setProperty(o: Dynamic, p: <none>, v: Dynamic) {
    // get@532
    var h = hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(p);
    if (h == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      h = {get: hash("get_" + p.bytes), p: hash(p.bytes), set: hash("set_" + p.bytes)};
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(p, h);
    }
    // obj_get_field@16383
    var pset = obj_get_field(o, h.set);
    if (pset != null) {
      return;
    }
    // obj_set_field@16384
    obj_set_field(o, h.p, v);
  }

  static function getProperty(o: Dynamic, p: <none>): Dynamic {
    // get@532
    var h = hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(p);
    if (h == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      h = {get: hash("get_" + p.bytes), p: hash(p.bytes), set: hash("set_" + p.bytes)};
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(p, h);
    }
    // obj_get_field@16383
    var pget = obj_get_field(o, h.get);
    if (pget != null) {
      return pget();
    }
    // obj_get_field@16383
    return obj_get_field(o, h.p);
  }

  static function __constructor__(_: hrt.prefab.rfx.ConfiguratorInterp) {
    // alloc_array@333
    // <none>@334
    this.allVars = <none>(alloc_array([missing expr], 0));
    this.prevVars = new haxe.ds.StringMap@137();
    this.allowChanges = false;
    // __constructor__@10000
    __constructor__(this);
  }

  static function getHashes(p: <none>): other {
    // get@532
    var h = hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(p);
    if (h == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      h = {get: hash("get_" + p.bytes), p: hash(p.bytes), set: hash("set_" + p.bytes)};
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(p, h);
    }
    return h;
  }

  function get(f: Dynamic, _: <none>): Dynamic {
    if (o == null) {
      throw [missing expr]
    }
    // get@532
    if (hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(f) == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(f, reg14);
    }
    // obj_get_field@16383
    if (obj_get_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.get) != null) {
      return obj_get_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.get)();
    }
    // obj_get_field@16383
    return obj_get_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.p);
  }

  function set(f: Dynamic, v: <none>, _: Dynamic): Dynamic {
    // get@532
    var prev = this.prevVars.get(f);
    if (prev == null) {
      // alloc_array@333
      // <none>@334
      prev = <none>(alloc_array([missing expr], 0));
      // set@533
      this.prevVars.set(f, prev);
    }
    var found = null;
    while (prev.length > 0) {
      if (prev.length <= 0) {
        v = null;
      }
      v = prev.array[0];
      0++;
      if (v.obj == o) {
        found = v;
        break;
      }
    }
    if (found == null) {
      found = {field: f, obj: o, set: false, value: null};
      if (!this.allowChanges) {
        // push@64
      }
      // push@64
      if (this.allVars.length > 200) {
        // thrown@23
        throw thrown("Vars are leaking")
      }
    }
    if (!found.set) {
      found.set = true;
      // get@532
      if (hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(f) == null) {
        // hash@346
        // __add__@21
        // hash@346
        // __add__@21
        // hash@346
        // set@533
        hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(f, reg21);
      }
      // obj_get_field@16383
      if (obj_get_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.get) != null) {
      } else {
        // obj_get_field@16383
      }
      found.value = obj_get_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.p);
    }
    // get@532
    if (hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(f) == null) {
      // hash@346
      // __add__@21
      // hash@346
      // __add__@21
      // hash@346
      // set@533
      hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(f, reg21);
    }
    // obj_get_field@16383
    if (obj_get_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.set) != null) {
    } else {
      // obj_set_field@16384
      obj_set_field(o, {get: hash("get_" + f.bytes), p: hash(f.bytes), set: hash("set_" + f.bytes)}.p, v);
    }
    return v;
  }

  function restoreVars() {
    while (this.allVars.length > 0) {
      if (this.allVars.length <= 0) {
        var v = null;
      }
      v = this.allVars.array[0];
      0++;
      if (v.set) {
        // get@532
        if (hrt.prefab.rfx.$ConfiguratorInterp.hashes.get(v.field) == null) {
          // hash@346
          // __add__@21
          // hash@346
          // __add__@21
          // hash@346
          // set@533
          hrt.prefab.rfx.$ConfiguratorInterp.hashes.set(v.field, reg16);
        }
        // obj_get_field@16383
        if (obj_get_field(v.obj, {get: hash("get_" + v.field.bytes), p: hash(v.field.bytes), set: hash("set_" + v.field.bytes)}.set) != null) {
        }
        // obj_set_field@16384
        obj_set_field(v.obj, {get: hash("get_" + v.field.bytes), p: hash(v.field.bytes), set: hash("set_" + v.field.bytes)}.p, v.value);
        v.set = false;
      }
    }
  }
}

class hrt.prefab.rfx.Configurator extends hrt.prefab.rfx.RendererFX {
  var vars: hl.types.ArrayObj;
  var script: <none>;
  var values: haxe.ds.StringMap;
  var prefabCache: haxe.ds.StringMap;
  var particlesCache: haxe.ds.StringMap;
  var interp: hrt.prefab.rfx.ConfiguratorInterp;
  var parsedExpr: other;
  var rootPrefab: hrt.prefab.Prefab;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.Configurator, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.particlesCache = new haxe.ds.StringMap@137();
    this.prefabCache = new haxe.ds.StringMap@137();
    this.values = new haxe.ds.StringMap@137();
    this.script = "";
    // alloc_array@333
    // <none>@334
    this.vars = <none>(alloc_array([missing expr], 0));
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Configurator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "vars", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 10)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "script", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Configurator.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.rfx.$Configurator.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function set(value: <none>, _: Float) {
    // set@533
    this.values.set(name, value);
  }

  function smoothValue(easing: Float, _: Float): Float {
    // math_pow@620
    var bpow = math_pow(v, 1 + easing);
    // math_pow@620
    return bpow / bpow + math_pow(1 - v, easing + 1);
  }

  function mix(y: Float, t: Float, _: Float): Float {
    return x * 1 - t + y * t;
  }

  function mixColor(y: Int, t: Int, _: Float): Int {
    return -16777216 || x >> 16 && 255 * 0.00392156862745098 * 1 - t + y >> 16 && 255 * 0.00392156862745098 * t * 255 + 0.499 << 16 || x >> 8 && 255 * 0.00392156862745098 * 1 - t + y >> 8 && 255 * 0.00392156862745098 * t * 255 + 0.499 << 8 || x && 255 * 0.00392156862745098 * 1 - t + y && 255 * 0.00392156862745098 * t * 255 + 0.499;
  }

  function getParts(id: h3d.scene.Renderer, _: <none>): h3d.scene.Object {
    // get@532
    var p = this.particlesCache.get(id);
    if (p != null) {
      return p.v;
    }
    // getObjectByName@3907
    var obj = r.ctx.scene.getObjectByName(id);
    if (obj == null) {
      // __add__@21
      // thrown@23
      throw thrown("Missing object #" + id)
    }
    // set@533
    this.particlesCache.set(id, {v: obj});
    return obj;
  }

  function getPrefab(id: Bool, _: <none>): hrt.prefab.Prefab {
    // get@532
    var p = this.prefabCache.get(id);
    if (p != null) {
      return p.r;
    }
    p = this.rootPrefab.<field11>(hrt.prefab.$Prefab, id, true);
    if (p == null) {
      if (opt) {
        return null;
      }
      // __add__@21
      // thrown@23
      throw thrown("Missing prefab #" + id)
    }
    // set@533
    this.prefabCache.set(id, {r: p});
    return p;
  }

  function allowChanges(_: Bool) {
    this.interp.allowChanges = v;
  }

  function resetCache() {
    this.prefabCache = new haxe.ds.StringMap@137();
    this.particlesCache = new haxe.ds.StringMap@137();
    this.interp = null;
  }

  function makeInstance() {
    while (this.vars.length > 0) {
      if (this.vars.length <= 0) {
        var v = null;
      }
      v = this.vars.array[0];
      0++;
      // set@533
      this.values.set(v.name, v.defValue);
    }
    // getRoot@4784
    this.rootPrefab = this.getRoot(true);
    // resetCache@34203
    this.resetCache();
    // makeInstance@4771
    this.makeInstance();
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (!this.enabled) {
      return;
    }
    if (step == [unknown enum variant]) {
      var errorMessage = null;
      if (this.parsedExpr == null) {
        var parser = new hscript.Parser@5530();
        try {
          // parseString@17967
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught([missing expr]).__exceptionMessage(), hscript.$Error)) {
          var e = caught([missing expr]).__exceptionMessage();
          // errorToString@34212
          errorMessage = errorToString(e);
        } else {
          throw [missing expr]
        }
        this.parsedExpr = null;
      }
      if (this.interp == null) {
        this.interp = new hrt.prefab.rfx.ConfiguratorInterp@28307();
        // closure capture
        <construct0>().0 = false;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@34213
        // set@533
        this.interp.variables.set("get", (id: other, _: <none>) -> {
          // getPrefab@34201
          return id.1.getPrefab(id.0, reg1);
        });
        // closure capture
        <construct0>().0 = r;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@34214
        // set@533
        this.interp.variables.set("getParts", (id: other, _: <none>) -> {
          // getParts@34200
          return id.1.getParts(id.0, reg1);
        });
        // closure capture
        <construct0>().0 = true;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@34215
        // set@533
        this.interp.variables.set("getOpt", (id: other, _: <none>) -> {
          // getPrefab@34201
          return id.1.getPrefab(id.0, reg1);
        });
        // closure : smoothValue@34197
        // set@533
        this.interp.variables.set("smooth", this.smoothValue);
        // closure : allowChanges@34202
        // set@533
        this.interp.variables.set("allowChanges", this.allowChanges);
        // closure : mix@34198
        // set@533
        this.interp.variables.set("mix", this.mix);
        // closure : mixColor@34199
        // set@533
        this.interp.variables.set("mixColor", this.mixColor);
      }
      if (this.values == null) {
      } else {
        if (this.values. == null) {
          this.values. = this.values;
        }
      }
      while (reg29.keys().hasNext()) {
        var k = reg29.keys().next();
        var v = this.values.get(k);
        // set@533
        this.interp.variables.set(k, v);
      }
      if (errorMessage == null) {
        try {
          // execute@9975
        }
        // caught@2493
        e = caught(this.interp.execute(this.parsedExpr)).__exceptionMessage();
        // string@388
        errorMessage = string(e);
      }
      if (errorMessage != null) {
      }
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (!this.enabled) {
      return;
    }
    if (step == [unknown enum variant]) {
      // restoreVars@34192
      this.interp.restoreVars();
    }
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    if (obj["vars"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["vars"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.vars = target;
    if (obj["script"] != null) {
    }
    this.script = "";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.vars = obj.vars;
    this.script = obj.script;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.vars.length > 0) {
      if (this.vars == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.vars;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["vars"] = target;
    }
    if (this.script != "") {
      obj["script"] = this.script;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.values = new haxe.ds.StringMap@137();
    this.prefabCache = new haxe.ds.StringMap@137();
    this.particlesCache = new haxe.ds.StringMap@137();
  }
}

static function <none>(id: other, _: <none>): hrt.prefab.Prefab {
  // getPrefab@34201
  return id.1.getPrefab(id.0, reg1);
}

static function <none>(id: other, _: <none>): h3d.scene.Object {
  // getParts@34200
  return id.1.getParts(id.0, reg1);
}

static function <none>(id: other, _: <none>): hrt.prefab.Prefab {
  // getPrefab@34201
  return id.1.getPrefab(id.0, reg1);
}

