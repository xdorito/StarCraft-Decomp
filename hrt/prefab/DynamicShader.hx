// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$DynamicShader extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getDefault(): Dynamic {
    switch (type.constructorIndex) {
      default:
        return null;
        return 0;
        return false;
        return 0;
        if (type.1.constructorIndex == 1) {
          var size = type.0;
          // alloc_array@333
          // <none>@334
          // alloc@626
          var i = 0;
          while (size > i) {
            i++;
            // push@559
          }
          return alloc(<none>(alloc_array([missing expr], 0)), true);
        }
        return null;
    }
  }

  dynamic function evalConst(): Dynamic {
    switch (e.e.constructorIndex) {
      default:
        // toString@31605
        // __add__@21
        // thrown@23
        throw thrown("Unhandled constant init " + toString(e, null))
        var c = e.e.0;
        switch (c.constructorIndex) {
          case 0:
            return null;
            var b = c.0;
            return b;
            var i = c.0;
            return i;
            var f = c.0;
            return f;
            var s = c.0;
            return s;
        }
      case 8:
        if (e.e.0.e.constructorIndex == 2) {
          switch (e.e.0.e.0.constructorIndex) {
            default:
              // toString@31605
              // __add__@21
              // thrown@23
              throw thrown("Unhandled constant init " + toString(e, null))
              var args = e.e.1;
              // alloc_array@333
              // <none>@334
              // alloc@626
              while (args.length > 0) {
                if (args.length <= 0) {
                  var a = null;
                }
                a = args.array[0];
                0++;
                // evalConst@31604
                // push@559
              }
              var vals = alloc(<none>(alloc_array([missing expr], 0)), true);
              // get_length@552
              if (vals.get_length() == 1) {
                if (e.t.constructorIndex == 5) {
                  var n = e.t.0;
                  i = 0;
                  while (n - 1 > i) {
                    i++;
                    // push@559
                  }
                  return vals;
                }
                // thrown@23
                throw thrown("assert")
              }
              return vals;
          }
        }
        // toString@31605
        // __add__@21
        // thrown@23
        throw thrown("Unhandled constant init " + toString(e, null))
    }
    return null;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.isInstance = false;
    new dynobj@10325()["shader"] = null;
    new dynobj@10325()["inits"] = null;
    this.shaderDef = new dynobj@10325();
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$DynamicShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isInstance", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      hrt.prefab.$DynamicShader.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.$DynamicShader.serializablePropsFields;
  }
}

class hrt.prefab.DynamicShader extends hrt.prefab.Shader {
  var shaderDef: other;
  var isInstance: Bool;
  var template: hrt.prefab.DynamicShader;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getDefault(type: other): Dynamic {
    switch (type.constructorIndex) {
      default:
        return null;
        return 0;
        return false;
        return 0;
        if (type.1.constructorIndex == 1) {
          var size = type.0;
          // alloc_array@333
          // <none>@334
          // alloc@626
          var i = 0;
          while (size > i) {
            i++;
            // push@559
          }
          return alloc(<none>(alloc_array([missing expr], 0)), true);
        }
        return null;
    }
  }

  static function evalConst(e: hxsl.TExpr): Dynamic {
    switch (e.e.constructorIndex) {
      default:
        // toString@31605
        // __add__@21
        // thrown@23
        throw thrown("Unhandled constant init " + toString(e, null))
        var c = e.e.0;
        switch (c.constructorIndex) {
          case 0:
            return null;
            var b = c.0;
            return b;
            var i = c.0;
            return i;
            var f = c.0;
            return f;
            var s = c.0;
            return s;
        }
      case 8:
        if (e.e.0.e.constructorIndex == 2) {
          switch (e.e.0.e.0.constructorIndex) {
            default:
              // toString@31605
              // __add__@21
              // thrown@23
              throw thrown("Unhandled constant init " + toString(e, null))
              var args = e.e.1;
              // alloc_array@333
              // <none>@334
              // alloc@626
              while (args.length > 0) {
                if (args.length <= 0) {
                  var a = null;
                }
                a = args.array[0];
                0++;
                // evalConst@31604
                // push@559
              }
              var vals = alloc(<none>(alloc_array([missing expr], 0)), true);
              // get_length@552
              if (vals.get_length() == 1) {
                if (e.t.constructorIndex == 5) {
                  var n = e.t.0;
                  i = 0;
                  while (n - 1 > i) {
                    i++;
                    // push@559
                  }
                  return vals;
                }
                // thrown@23
                throw thrown("assert")
              }
              return vals;
          }
        }
        // toString@31605
        // __add__@21
        // thrown@23
        throw thrown("Unhandled constant init " + toString(e, null))
    }
    return null;
  }

  static function __constructor__(parent: hrt.prefab.DynamicShader, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.isInstance = false;
    new dynobj@10325()["shader"] = null;
    new dynobj@10325()["inits"] = null;
    this.shaderDef = new dynobj@10325();
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$DynamicShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isInstance", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      hrt.prefab.$DynamicShader.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.$DynamicShader.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@25273
    this.__newInit(parent, shared);
  }

  function setShaderParam(v: hxsl.Shader, value: hxsl.TVar, _: Dynamic) {
    if (this.isInstance) {
      if (!this.shaderDef.isShaderGraph) {
        // setShaderParam@25279
        this.setShaderParam(shader, v, value);
        return;
      }
    }
    // setParamValue@21655
    shader.setParamValue(v, value);
  }

  function getShaderDefinition(): hxsl.SharedShader {
    if (this.shaderDef.shader == null) {
      // loadShaderDef@31617
      this.loadShaderDef();
    }
    return this.shaderDef.shader;
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(data);
    this.template = data;
  }

  function makeShader(): hxsl.Shader {
    // getShaderDefinition@31611
    if (this.getShaderDefinition() == null) {
      return null;
    }
    if (this.isInstance) {
    }
    var concrete = if (!this.shaderDef.isShaderGraph) {
      true;
    } else {
      false;
    };
    if (this.template != null) {
      if (concrete) {
        if (this.template.shader == null) {
          // makeShader@31613
        }
        this.shader = this.template.shader.<field6>();
        return this.shader;
      }
    }
    if (concrete) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createInstance@16368
      this.shader = createInstance(this.shaderDef.sclass, alloc(<none>(alloc_array([missing expr], 0)), true));
    } else {
      var dshader = new hxsl.DynamicShader@5213(this.shaderDef.shader, this.name);
      while (this.shaderDef.inits.length > 0) {
        if (this.shaderDef.inits.length <= 0) {
          var v = null;
        }
        v = this.shaderDef.inits.array[0];
        0++;
        // hscriptSet@21661
      }
      this.shader = dshader;
    }
    // syncShaderVars@25278
    this.syncShaderVars(this.shader, this.shaderDef.shader);
    return this.shader;
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    return obj;
  }

  function fixSourcePath() {}

  function loadShaderClass(_: other): hl.Class {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    var path = if (this.source != null) {
      this.source;
    } else {
      "";
    };
    // endsWith@16270
    if (endsWith(path, ".hx")) {
      // substr@8
      path = path.substr(0, -3);
    }
    // split@7
    // join@61
    var cpath = path.split("/").join(".");
    // resolveClass@16335
    var cl = resolveClass(cpath);
    if (cl == null) {
      if (!opt) {
        // __add__@21
        // thrown@23
        throw thrown("Missing shader class " + cpath)
      }
    }
    return cl;
  }

  function loadShaderDef() {
    if (this.shaderDef.shader == null) {
      if (this.source != null) {
        // fixSourcePath@31615
        this.fixSourcePath();
        // endsWith@16270
        if (endsWith(this.source, ".shgraph")) {
          this.shaderDef.isShaderGraph = true;
          // load@11797
          var res = hxd.res.$Loader.currentInstance.load(this.source);
          // toPrefab@11790
          // check@14
          var shgraph = if (hrt.shgraph.$ShaderGraph.check(res.toPrefab().reloadedVersion())) {
            res.toPrefab().reloadedVersion();
          } else {
            null;
          };
          if (shgraph == null) {
            return;
          }
          // compile@25441
          var sh = shgraph.compile(new dynobj@10325());
          this.shaderDef.shader = sh.shader;
          this.shaderDef.inits = sh.inits;
          // closure : <none>@31624
          // watch@4615
          res.watch(this.<none>);
        } else {
          if (this.isInstance) {
          }
          if (!this.shaderDef.isShaderGraph) {
            // loadShaderClass@31616
            this.shaderDef.sclass = this.loadShaderClass(null);
            var shared = this.shaderDef.sclass["_SHADER"];
            if (shared == null) {
              // createEmptyInstance@16346
              // initialize@3342
              createEmptyInstance(this.shaderDef.sclass).initialize();
              shared = this.shaderDef.sclass["_SHADER"];
            }
            this.shaderDef.shader = shared;
            // alloc_array@333
            // <none>@334
            this.shaderDef.inits = <none>(alloc_array([missing expr], 0));
          } else {
            var path = this.source;
            // endsWith@16270
            if (endsWith(path, ".hx")) {
              // substr@8
              path = path.substr(0, -3);
            }
            // loadShader@4827
            sh = this.shared.loadShader(path);
            this.shaderDef.shader = sh.shader;
            this.shaderDef.inits = sh.inits;
          }
        }
      }
    }
    if (this.shaderDef.shader == null) {
      return;
    }
    var forceInit = false;
    if (!forceInit) {
    }
    if (this.shaderDef.isShaderGraph) {
      while (this.shaderDef.inits.length > 0) {
        if (this.shaderDef.inits.length <= 0) {
          var v = null;
        }
        v = this.shaderDef.inits.array[0];
        0++;
        // hasField@15988
        if (!hasField(this.props, v.variable.name)) {
          var value = v.value;
          // setField@15989
          setField(this.props, v.variable.name, value);
        }
      }
      while (this.shaderDef.shader.data.vars.length > 0) {
        if (this.shaderDef.shader.data.vars.length <= 0) {
          v = null;
        }
        v = this.shaderDef.shader.data.vars.array[0];
        0++;
        if (v.kind != [unknown enum variant]) {
          continue;
        }
        // hasField@15988
        if (!hasField(this.props, v.name)) {
          // getDefault@31606
          // setField@15989
          setField(this.props, v.name, getDefault(v.type));
        }
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var isCorrupted = false;
    // alloc_array@333
    if (this.source != null) {
    }
    alloc_array([missing expr], 1)[0] = "";
    // <none>@334
    var source = <none>(alloc_array([missing expr], 1));
    if (source.length <= 0) {
    }
    // endsWith@16270
    if (endsWith(source.array[0], ".shgraph")) {
      if (source.length <= 0) {
      }
      // load@11797
      var res = hxd.res.$Loader.currentInstance.load(source.array[0]);
      // toPrefab@11790
      // check@14
      var shgraph = if (hrt.shgraph.$ShaderGraph.check(res.toPrefab().reloadedVersion())) {
        res.toPrefab().reloadedVersion();
      } else {
        null;
      };
      isCorrupted = if (shgraph == null) {
        true;
      } else {
        false;
      };
      var path = null;
      var element = new hide.kit.Category@16470(ctx.root, null, "Source");
      path = new hide.kit.File@16481(element, "path");
      path.type = "shgraph";
      // set_label@24711
      path.fieldName = "source";
      if (source.length <= 0) {
      }
      // set_value@24714
      // closure capture
      <construct0>().0 = source;
      // closure capture
      <construct0>().1 = path;
      // closure : <none>@31625
      path.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        if (temp.0.length <= 0) {
          // __expand@84
          temp.0.__expand(0);
        }
        temp.0.array[0] = temp.1.get_value();
      };
      // closure : <none>@31626
      path.getFieldValue = source.<none>;
      if (isCorrupted) {
        element = new hide.kit.Text@24889(element, "#Text:1", "The given shadergraph is corrupted");
      }
      var _ = true;
      // closure capture
      <construct0>().0 = ctx;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31627
      path.onValueChange = (isTempChange: other, _: Bool) -> {
        isTempChange.1.shaderDef = null;
        if (!reg1) {
          // rebuildPrefab@13384
          isTempChange.0.rebuildPrefab(isTempChange.1);
        }
      };
      // closure : <none>@31628
      path.onView = () -> {
      };
    }
    // edit2@4802
    this.edit2(ctx);
    if (this.isInstance) {
    }
    if (this.shaderDef.isShaderGraph) {
      // loadShaderClass@31616
    }
    if (this.loadShaderClass(true) != null) {
      element = new hide.kit.Checkbox@16484(ctx.root, "isInstance");
      // set_label@24711
      element.fieldName = "isInstance";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31629
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.isInstance = temp.1.get_value();
      };
      // closure : <none>@31630
      if (this.<none> == null) {
      } else {
        // closure : <none>@24887
      }
      element.getFieldValue = this.<none>.<none>;
      _ = true;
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@25288
    this.copyFromDynamic(obj);
    if (obj["isInstance"] != null) {
    }
    if (obj["isInstance"]) {
    }
    this.isInstance = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.shaderDef = obj.shaderDef;
    this.isInstance = obj.isInstance;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.isInstance != false) {
      obj["isInstance"] = this.isInstance;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

static function <none>(_: hrt.prefab.DynamicShader) {
  // remove@535
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.0.length <= 0) {
    // __expand@84
    temp.0.__expand(0);
  }
  temp.0.array[0] = temp.1.get_value();
}

static function <none>(_: hl.types.ArrayObj): <none> {
  if (reg0.length <= 0) {
  }
  return reg0.array[0];
}

static function <none>(isTempChange: other, _: Bool) {
  isTempChange.1.shaderDef = null;
  if (!reg1) {
    // rebuildPrefab@13384
    isTempChange.0.rebuildPrefab(isTempChange.1);
  }
}

static function <none>() {}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.isInstance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.DynamicShader): Bool {
  return reg0.isInstance;
}

