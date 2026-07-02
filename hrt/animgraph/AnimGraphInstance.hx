// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.$AnimGraphAnimatedObject extends hl.Class {

  dynamic function __constructor__(id: <none>, _: Int) {
    // __constructor__@4895
    __constructor__(this, name);
    this.id = id;
    this.matrix = new h3d.MatrixImpl@649();
  }
}

class hrt.animgraph.$AnimGraphInstance extends hl.Class {
  var customAnimResolver: Function;

  dynamic function defaultResolver(target: h3d.scene.Object, path: <none>): <none> {
    return path;
  }

  dynamic function fromAnimGraph(outputNode: hrt.animgraph.nodes.AnimNode, modelCache: h3d.prim.ModelCache, resolver: Function): hrt.animgraph.AnimGraphInstance {
    if (outputNode == null) {
      // closure : <none>@31362
      if ((node: hrt.animgraph.Node) -> {
        // check@14
        if (hrt.animgraph.nodes.$Output.check(node)) {
        }
        if (null != null) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@31375
      }
      // find@15959
      outputNode = find(animGraph.nodes, (node: hrt.animgraph.Node) -> {
        // check@14
        if (hrt.animgraph.nodes.$Output.check(node)) {
        }
        if (null != null) {
        }
        return false;
      }.<none>);
    }
    if (outputNode == null) {
      // thrown@23
      throw thrown("Animgraph has no output node")
    }
    var inst = new hrt.animgraph.AnimGraphInstance@4220(outputNode, modelCache, resolver, animGraph.name, 1000, 0.016666666666666666);
    return inst;
  }

  dynamic function cloneRec(inst: hrt.animgraph.AnimGraphInstance): hrt.animgraph.Node {
    // serializeToDynamic@20428
    // createFromDynamic@20436
    var cloned = createFromDynamic(node.serializeToDynamic());
    // check@14
    var clonedParam = if (hrt.animgraph.nodes.$FloatParameter.check(cloned)) {
      cloned;
    } else {
      null;
    };
    if (clonedParam != null) {
      var nodeParam = node;
      if (nodeParam.parameter != null) {
        var ___k = nodeParam.parameter.name;
        var ___m = inst.parameterMap;
        // get@532
        var ___v = ___m.get(___k);
        if (___v == null) {
          var newParam = new hrt.animgraph.Parameter@25426();
          // copyFromOther@20422
          newParam.copyFromOther(nodeParam.parameter);
          newParam.runtimeValue = nodeParam.parameter.defaultValue;
          ___v = newParam;
          // set@533
          ___m.set(___k, ___v);
        }
        clonedParam.parameter = ___v;
      }
    }
    while (node.inputEdges.length > 0) {
      if (node.inputEdges.length <= 0) {
        var edge = null;
      }
      edge = node.inputEdges.array[0];
      var id = 0;
      id++;
      if (edge != null) {
      }
      if (null != null) {
        // cloneRec@20484
        var targetClone = cloneRec(edge.target, inst);
        if (cloned.inputEdges.length <= id) {
          // __expand@84
          cloned.inputEdges.__expand(id);
        }
        cloned.inputEdges.array[id] = {outputIndex: edge.outputIndex, target: targetClone};
      }
      if (cloned.inputEdges.length <= id) {
        // __expand@84
        cloned.inputEdges.__expand(id);
      }
      cloned.inputEdges.array[id] = null;
    }
    return cloned;
  }

  dynamic function __constructor__(modelCache: hrt.animgraph.nodes.AnimNode, resolver: h3d.prim.ModelCache, name: Function, framesCount: <none>, sampling: Int, _: Float) {
    this.tmpMatrix = new h3d.MatrixImpl@649();
    this.resolver = null;
    this.defaultPoseNode = new hrt.animgraph.nodes.DefaultPose@4227();
    this.syncCtx = new hrt.animgraph.nodes.GetBoneTransformContext@4221();
    this.target = null;
    this.parameterMap = new haxe.ds.StringMap@137();
    this.boneMap = new haxe.ds.StringMap@137();
    // __constructor__@4897
    __constructor__(this, name, framesCount, sampling);
    this.rootNode = rootNode;
    if (resolver != null) {
    } else {
      // closure : defaultResolver@20483
    }
    this.resolver = (instance: hrt.animgraph.AnimGraphInstance, target: h3d.scene.Object, path: <none>) -> {
      return path;
    };
    if (modelCache != null) {
    }
    this.modelCache = new h3d.prim.ModelCache@2279();
    this.defaultPoseNode = new hrt.animgraph.nodes.DefaultPose@4227();
  }
}

class hrt.animgraph.AnimGraphInstance extends h3d.anim.Animation {
  var rootNode: hrt.animgraph.nodes.AnimNode;
  var boneMap: haxe.ds.StringMap;
  var parameterMap: haxe.ds.StringMap;
  var target: h3d.scene.Object;
  var syncCtx: hrt.animgraph.nodes.GetBoneTransformContext;
  var defaultPoseNode: hrt.animgraph.nodes.DefaultPose;
  var resolver: Function;
  var modelCache: h3d.prim.ModelCache;
  var tmpMatrix: h3d.MatrixImpl;
  static var customAnimResolver: Function;

  static function defaultResolver(instance: hrt.animgraph.AnimGraphInstance, target: h3d.scene.Object, path: <none>): <none> {
    return path;
  }

  static function fromAnimGraph(animGraph: hrt.animgraph.AnimGraph, outputNode: hrt.animgraph.nodes.AnimNode, modelCache: h3d.prim.ModelCache, resolver: Function): hrt.animgraph.AnimGraphInstance {
    if (outputNode == null) {
      // closure : <none>@31362
      if ((node: hrt.animgraph.Node) -> {
        // check@14
        if (hrt.animgraph.nodes.$Output.check(node)) {
        }
        if (null != null) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@31375
      }
      // find@15959
      outputNode = find(animGraph.nodes, (node: hrt.animgraph.Node) -> {
        // check@14
        if (hrt.animgraph.nodes.$Output.check(node)) {
        }
        if (null != null) {
        }
        return false;
      }.<none>);
    }
    if (outputNode == null) {
      // thrown@23
      throw thrown("Animgraph has no output node")
    }
    var inst = new hrt.animgraph.AnimGraphInstance@4220(outputNode, modelCache, resolver, animGraph.name, 1000, 0.016666666666666666);
    return inst;
  }

  static function cloneRec(node: hrt.animgraph.Node, inst: hrt.animgraph.AnimGraphInstance): hrt.animgraph.Node {
    // serializeToDynamic@20428
    // createFromDynamic@20436
    var cloned = createFromDynamic(node.serializeToDynamic());
    // check@14
    var clonedParam = if (hrt.animgraph.nodes.$FloatParameter.check(cloned)) {
      cloned;
    } else {
      null;
    };
    if (clonedParam != null) {
      var nodeParam = node;
      if (nodeParam.parameter != null) {
        var ___k = nodeParam.parameter.name;
        var ___m = inst.parameterMap;
        // get@532
        var ___v = ___m.get(___k);
        if (___v == null) {
          var newParam = new hrt.animgraph.Parameter@25426();
          // copyFromOther@20422
          newParam.copyFromOther(nodeParam.parameter);
          newParam.runtimeValue = nodeParam.parameter.defaultValue;
          ___v = newParam;
          // set@533
          ___m.set(___k, ___v);
        }
        clonedParam.parameter = ___v;
      }
    }
    while (node.inputEdges.length > 0) {
      if (node.inputEdges.length <= 0) {
        var edge = null;
      }
      edge = node.inputEdges.array[0];
      var id = 0;
      id++;
      if (edge != null) {
      }
      if (null != null) {
        // cloneRec@20484
        var targetClone = cloneRec(edge.target, inst);
        if (cloned.inputEdges.length <= id) {
          // __expand@84
          cloned.inputEdges.__expand(id);
        }
        cloned.inputEdges.array[id] = {outputIndex: edge.outputIndex, target: targetClone};
      }
      if (cloned.inputEdges.length <= id) {
        // __expand@84
        cloned.inputEdges.__expand(id);
      }
      cloned.inputEdges.array[id] = null;
    }
    return cloned;
  }

  static function __constructor__(rootNode: hrt.animgraph.AnimGraphInstance, modelCache: hrt.animgraph.nodes.AnimNode, resolver: h3d.prim.ModelCache, name: Function, framesCount: <none>, sampling: Int, _: Float) {
    this.tmpMatrix = new h3d.MatrixImpl@649();
    this.resolver = null;
    this.defaultPoseNode = new hrt.animgraph.nodes.DefaultPose@4227();
    this.syncCtx = new hrt.animgraph.nodes.GetBoneTransformContext@4221();
    this.target = null;
    this.parameterMap = new haxe.ds.StringMap@137();
    this.boneMap = new haxe.ds.StringMap@137();
    // __constructor__@4897
    __constructor__(this, name, framesCount, sampling);
    this.rootNode = rootNode;
    if (resolver != null) {
    } else {
      // closure : defaultResolver@20483
    }
    this.resolver = (instance: hrt.animgraph.AnimGraphInstance, target: h3d.scene.Object, path: <none>) -> {
      return path;
    };
    if (modelCache != null) {
    }
    this.modelCache = new h3d.prim.ModelCache@2279();
    this.defaultPoseNode = new hrt.animgraph.nodes.DefaultPose@4227();
  }

  function setParam(value: <none>, _: Float) {
    // get@532
    var param = this.parameterMap.get(name);
    if (param != null) {
      param.runtimeValue = value;
    }
  }

  function getParam(_: <none>): other {
    // get@532
    if (this.parameterMap.get(name) != null) {
      return this.parameterMap.get(name).runtimeValue;
    }
    return null;
  }

  function resetParam(_: <none>) {
    // get@532
    var param = this.parameterMap.get(name);
    if (param != null) {
      param.runtimeValue = param.defaultValue;
    }
  }

  function resetParams() {
    // iterator@537
    var p = this.parameterMap.iterator();
    while (p.hasNext()) {
      p = p.next();
      p.runtimeValue = p.defaultValue;
    }
  }

  function resetSmoothedValues() {
    // tickRec@20454
    this.tickRec(this.rootNode, 0);
    // closure : <none>@31376
    // map@20452
    this.map(this.rootNode, (node: hrt.animgraph.Node) -> {
      // resetSmoothedValues@20427
      node.resetSmoothedValues();
    });
  }

  function clone(_: h3d.anim.Animation): h3d.anim.Animation {
    if (target != null) {
      // thrown@23
      throw thrown("Unexpected")
    }
    var inst = new hrt.animgraph.AnimGraphInstance@4220(null, null, this.resolver, this.name, this.frameCount, this.sampling);
    return inst;
  }

  function getBones(_: hrt.animgraph.nodes.GetBoneContext): haxe.ds.StringMap {
    if (this.rootNode == null) {
      return null;
    }
    // closure : updateNodeInputs@20451
    // map@20452
    this.map(this.rootNode, this.updateNodeInputs);
    this.boneMap = this.rootNode.onEvent(ctx);
    // closure : onEventHandler@20448
    this.rootNode.onEvent = this.onEventHandler;
    // closure : <none>@31378
    // map@20452
    this.map(this.rootNode, (node: hrt.animgraph.Node) -> {
      // check@14
      var animNode = if (hrt.animgraph.nodes.$AnimNode.check(node)) {
        node;
      } else {
        null;
      };
      if (animNode != null) {
        animNode.<field10>();
      }
    });
    return this.boneMap;
  }

  function onEventHandler(_: <none>) {
    if (this.onEvent != null) {
      this.onEvent(name);
    }
  }

  function bind(_: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.target = base;
    var ctx = new hrt.animgraph.nodes.GetBoneContext@25462();
    ctx.targetObject = base;
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = base;
    // closure capture
    <construct0>().2 = this.resolver;
    // closure : <none>@31379
    ctx.resolver = (path: other, _: <none>) -> {
      return path.2(path.0, path.1, reg1);
    };
    ctx.modelCache = this.modelCache;
    // getBones@20447
    var bones = this.getBones(ctx);
    if (bones != null) {
      if (bones == null) {
      } else {
        if (bones. == null) {
          bones. = bones;
        }
      }
      while (reg15.keys().hasNext()) {
        var name = reg15.keys().next();
        var id = bones.get(name);
        // push@64
      }
    }
    // bind@4384
    this.bind(base);
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    if (this.rootNode == null) {
      return;
    }
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var obj = null;
      }
      obj = this.objects.array[0];
      0++;
      obj = obj;
      var workMatrix = obj.matrix;
      // identity@4147
      workMatrix.identity();
      // reset@20478
      this.syncCtx.reset(obj);
      this.rootNode.<field9>(obj.id, workMatrix, this.syncCtx);
      if (!decompose) {
        // recomposeMatrix@31380
        recomposeMatrix(workMatrix, this.tmpMatrix);
        // load@4183
        workMatrix.load(this.tmpMatrix);
      }
      if (obj.targetSkin != null) {
        obj.targetSkin.jointsUpdated = true;
        if (obj.targetSkin.jointsData.length <= obj.targetJoint) {
        }
        obj.targetSkin.jointsData.array[obj.targetJoint].currentRelPos = workMatrix;
      }
      obj.targetObject.defaultTransform = workMatrix;
      if (true) {
        obj.targetObject.flags = obj.targetObject.flags || 1;
      }
      obj.targetObject.flags = obj.targetObject.flags && 1 ^ -1;
      if (true) {
        if (obj.targetObject.flags && 131072 != 0) {
          obj.targetObject.flags = obj.targetObject.flags || 262144;
        }
      }
    }
  }

  function updateNodeInputs(_: hrt.animgraph.Node) {
    var inputs = node.y();
    while (node.inputEdges.length > 0) {
      if (node.inputEdges.length <= 0) {
        var edge = null;
      }
      edge = node.inputEdges.array[0];
      var inputId = 0;
      inputId++;
      if (edge != null) {
        var outputNode = edge.target;
      }
      outputNode = null;
      if (inputs.length <= inputId) {
      }
      switch (inputs.array[inputId].type.constructorIndex) {
        case 0:
          if (outputNode != null) {
            var outputs = outputNode.id();
            if (outputs.length <= edge.outputIndex) {
              var output = null;
            }
            output = outputs.array[edge.outputIndex];
            if (inputs.length <= inputId) {
            }
            // getProperty@16404
            // setProperty@16405
            setProperty(node, inputs.array[inputId].name, getProperty(outputNode, output.name));
          }
        case 1:
          if (outputNode != null) {
            // check@14
            if (hrt.animgraph.nodes.$DefaultPose.check(outputNode)) {
            }
            if (null == null) {
              if (inputs.length <= inputId) {
              }
              // setProperty@16405
              setProperty(node, inputs.array[inputId].name, outputNode);
            }
          }
          if (inputs.length <= inputId) {
          }
          // setProperty@16405
          setProperty(node, inputs.array[inputId].name, this.defaultPoseNode);
      }
    }
  }

  function map(cb: hrt.animgraph.Node, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var rec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = cb;
    // closure capture
    <construct0>().1 = rec;
    // closure : <none>@31381
    if (rec.length <= 0) {
      // __expand@84
      rec.__expand(0);
    }
    rec.array[0] = (node: other, _: hrt.animgraph.Node) -> {
      node.0(reg1);
      while (reg1.inputEdges.length > 0) {
        if (reg1.inputEdges.length <= 0) {
          var edge = null;
        }
        edge = reg1.inputEdges.array[0];
        0++;
        if (edge == null) {
          continue;
        }
        if (node.1.length <= 0) {
        }
        node.1.array[0](edge.target);
      }
    };
    if (rec.length <= 0) {
    }
    rec.array[0](root);
  }

  function update(_: Float): Float {
    // update@4389
    var dt2 = this.update(dt);
    if (this.rootNode == null) {
      return dt2;
    }
    // closure : <none>@31382
    // map@20452
    this.map(this.rootNode, (node: hrt.animgraph.Node) -> {
      node.tickedThisFrame = false;
    });
    // tickRec@20454
    this.tickRec(this.rootNode, dt);
    return dt2;
  }

  function tickRec(dt: hrt.animgraph.Node, _: Float) {
    while (node.inputEdges.length > 0) {
      if (node.inputEdges.length <= 0) {
        var edge = null;
      }
      edge = node.inputEdges.array[0];
      0++;
      if (edge == null) {
        continue;
      }
      var outputNode = edge.target;
      if (!outputNode.tickedThisFrame) {
        // tickRec@20454
        this.tickRec(outputNode, dt);
      }
    }
    // updateNodeInputs@20451
    this.updateNodeInputs(node);
    node.x(dt);
    node.tickedThisFrame = true;
  }
}

static function <none>(node: hrt.animgraph.Node): Bool {
  // check@14
  if (hrt.animgraph.nodes.$Output.check(node)) {
  }
  if (null != null) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(node: hrt.animgraph.Node) {
  // resetSmoothedValues@20427
  node.resetSmoothedValues();
}

static function <none>(node: hrt.animgraph.Node) {
  // check@14
  var animNode = if (hrt.animgraph.nodes.$AnimNode.check(node)) {
    node;
  } else {
    null;
  };
  if (animNode != null) {
    animNode.<field10>();
  }
}

static function <none>(path: other, _: <none>): <none> {
  return path.2(path.0, path.1, reg1);
}

static function <none>(node: other, _: hrt.animgraph.Node) {
  node.0(reg1);
  while (reg1.inputEdges.length > 0) {
    if (reg1.inputEdges.length <= 0) {
      var edge = null;
    }
    edge = reg1.inputEdges.array[0];
    0++;
    if (edge == null) {
      continue;
    }
    if (node.1.length <= 0) {
    }
    node.1.array[0](edge.target);
  }
}

static function <none>(node: hrt.animgraph.Node) {
  node.tickedThisFrame = false;
}

