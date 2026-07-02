// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderNode extends hl.Class {

  dynamic function createFromDynamic(graph: hrt.shgraph.Graph): hrt.shgraph.ShaderNode {
    // resolveClass@16335
    var type = resolveClass(data["type"]);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createInstance@16368
    var inst = createInstance(type, alloc(<none>(alloc_array([missing expr], 0)), true));
    inst.x = data["x"];
    inst.y = data["y"];
    inst.id = data["id"];
    inst.graph = graph;
    // alloc_array@333
    // <none>@334
    inst.connections = <none>(alloc_array([missing expr], 0));
    inst.graph(data["properties"]);
    return inst;
  }

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.connections = <none>(alloc_array([missing expr], 0));
    this.defaults = new dynobj@10325();
    this.showPreview = true;
  }
}

class hrt.shgraph.ShaderNode {
  var id: Int;
  var x: Float;
  var y: Float;
  var showPreview: Bool;
  var graph: hrt.shgraph.Graph;
  var nameOverride: <none>;
  var defaults: Dynamic;
  var connections: hl.types.ArrayObj;

  static function createFromDynamic(data: Dynamic, graph: hrt.shgraph.Graph): hrt.shgraph.ShaderNode {
    // resolveClass@16335
    var type = resolveClass(data["type"]);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createInstance@16368
    var inst = createInstance(type, alloc(<none>(alloc_array([missing expr], 0)), true));
    inst.x = data["x"];
    inst.y = data["y"];
    inst.id = data["id"];
    inst.graph = graph;
    // alloc_array@333
    // <none>@334
    inst.connections = <none>(alloc_array([missing expr], 0));
    inst.graph(data["properties"]);
    return inst;
  }

  static function __constructor__(_: hrt.shgraph.ShaderNode) {
    // alloc_array@333
    // <none>@334
    this.connections = <none>(alloc_array([missing expr], 0));
    this.defaults = new dynobj@10325();
    this.showPreview = true;
  }

  function serializeToDynamic(): Dynamic {
    // getClass@15771
    // getClassName@15770
    return {id: this.id, properties: this.saveProperties(), type: getClassName(getClass(this)), x: this.x, y: this.y};
  }

  function getInputs(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function getOutputs(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getClass@15771
    // getClassName@15770
    // __add__@21
    // thrown@23
    throw thrown("generate is not defined for class " + getClassName(getClass(this)))
  }

  function getDef(def: <none>, _: Float): Float {
    // getProperty@16404
    var value = getProperty(this.defaults, name);
    if (value == null) {
      return def;
    }
    // isOfType@387
    if (isOfType(value, $String)) {
      // parseFloat@390
      if (parseFloat(value) != null) {
        return parseFloat(value);
      }
      return def;
    }
    return value;
  }

  function getAliases(group: <none>, description: <none>, _: <none>): hl.types.ArrayObj {
    // getClass@15771
    var cl = getClass(this);
    // getType@19264
    var meta = getType(cl);
    // alloc_array@333
    // <none>@334
    var aliases = <none>(alloc_array([missing expr], 0));
    if (meta["alias"] != null) {
      while (meta["alias"].get_length() > 0) {
        // get_length@552
        var a = meta["alias"].array(0);
        0++;
        // string@388
        // __add__@21
        new dynobj@10325()["nameOverride"] = "" + string(a);
        // push@64
      }
    }
    return aliases;
  }

  function setId(_: Int) {
    this.id = id;
  }

  function loadProperties(_: Dynamic) {
    // fields@15986
    var fields = fields(props);
    if (props["showPreview"] != null) {
    }
    this.showPreview = true;
    this.nameOverride = props["nameOverride"];
    while (fields.length > 0) {
      if (fields.length <= 0) {
        var f = null;
      }
      f = fields.array[0];
      0++;
      if (f == "defaults") {
        // field@15987
        this.defaults = field(props, f);
      }
      // hasField@15988
      if (hasField(this, f)) {
        // field@15987
        // setField@15989
        setField(this, f, field(props, f));
      }
    }
  }

  function shouldShowPreview(): Bool {
    if (this.showPreview) {
    }
    if (this.canHavePreview()) {
    }
    return false;
  }

  function canHavePreview(): Bool {
    return true;
  }

  function saveProperties(): Dynamic {
    var parameters = new dynobj@10325();
    // getClass@15771
    var thisClass = getClass(this);
    // getInstanceFields@16373
    var fields = getInstanceFields(thisClass);
    // getFields@29125
    var metas = getFields(thisClass);
    // getSuperClass@16364
    // getFields@29125
    var metaSuperClass = getFields(getSuperClass(thisClass));
    while (fields.length > 0) {
      if (fields.length <= 0) {
        var f = null;
      }
      f = fields.array[0];
      0++;
      // field@15987
      var m = field(metas, f);
      if (m == null) {
        // field@15987
        m = field(metaSuperClass, f);
        if (m == null) {
          continue;
        }
      }
      // hasField@15988
      if (hasField(m, "prop")) {
        // field@15987
        var metaData = field(m, "prop");
        if (metaData != null) {
          if (metaData.length != 0) {
            if (metaData.length <= 0) {
            }
          }
        }
        if (metaData.array[0] != "macro") {
          // getProperty@16404
          // setField@15989
          setField(parameters, f, getProperty(this, f));
        }
      }
    }
    // fields@15986
    if (fields(this.defaults).length > 0) {
      // setField@15989
      setField(parameters, "defaults", this.defaults);
    }
    parameters["nameOverride"] = this.nameOverride;
    parameters["showPreview"] = this.showPreview;
    return parameters;
  }
}

class hrt.shgraph.$AlphaPreview extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

