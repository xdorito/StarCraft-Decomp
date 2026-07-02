// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.$SceneInspectorObjectComp extends hl.Class {
  var ref: domkit.CompSceneInspectorObjectComp;

  dynamic function __constructor__(parent: shiro.debug.SceneInspector, _: h2d.Object) {
    this.tooltip = null;
    this.expanded = false;
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$SceneInspectorObject2dComp extends hl.Class {
  var ref: domkit.CompSceneInspectorObject2dComp;

  dynamic function __constructor__(obj: shiro.debug.SceneInspector, parent: h2d.Object, _: h2d.Object) {
    this.obj = obj;
    // __constructor__@12522
    __constructor__(this, inspector, parent);
  }
}

class shiro.debug.$SceneInspectorObject3dComp extends hl.Class {
  var ref: domkit.CompSceneInspectorObject3dComp;

  dynamic function getTrianglesCount(recursive: Bool): Int {
    var tri = 0;
    // getVisibleMeshes@12554
    while (getVisibleMeshes(obj, recursive, null).length > 0) {
      if (getVisibleMeshes(obj, recursive, null).length <= 0) {
        var m = null;
      }
      m = getVisibleMeshes(obj, recursive, null).array[0];
      0++;
      tri = tri + m.primitive.buffer();
    }
    return tri;
  }

  dynamic function getVisibleMeshes(recursive: Bool, out: hl.types.ArrayObj): hl.types.ArrayObj {
    if (out == null) {
      // alloc_array@333
      // <none>@334
      out = <none>(alloc_array([missing expr], 0));
    }
    if (obj.flags && 2 != 0) {
      // check@14
      var m = if (h3d.scene.$Mesh.check(obj)) {
        obj;
      } else {
        null;
      };
      if (m != null) {
        // push@64
      }
      if (recursive) {
        while (obj.children.length > 0) {
          reg14++;
          if (obj.children.length <= 0) {
            var c = null;
          }
          c = obj.children.array[0];
          // getVisibleMeshes@12554
        }
      }
    }
    return out;
  }

  dynamic function __constructor__(obj: shiro.debug.SceneInspector, parent: h3d.scene.Object, _: h2d.Object) {
    this.obj = obj;
    this.debugMode = [unknown enum variant];
    // __constructor__@12522
    __constructor__(this, inspector, parent);
  }
}

class shiro.debug.$SceneInspectorInfoComp extends hl.Class {
  var ref: domkit.CompSceneInspectorInfoComp;

  dynamic function __constructor__(getInfos: shiro.debug.SceneInspector, getActions: Function, parent: Function, _: h2d.Object) {
    this.inspector = inspector;
    this.getInfos = getInfos;
    this.getActions = getActions;
    // __constructor__@12300
    __constructor__(this, null, parent);
  }
}

class shiro.debug.$SceneInspectorComp extends hl.Class {
  var ref: domkit.CompSceneInspectorComp;

  dynamic function __constructor__(parent: shiro.debug.SceneInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$SceneInspector extends hl.Class {
  var CSS: hxd.res.Resource;
  var REFRESH_PERIOD_S: Float;
  var REFRESH_DEBUG_OBJ: Bool;

  dynamic function __constructor__(s2d: h3d.scene.Object, style: h2d.Object, _: h2d.domkit.Style) {
    if (this.get3dInfos == null) {
      // closure : get3dInfos@12492
      this.get3dInfos = this.get3dInfos;
    }
    if (this.get2dInfos == null) {
      // closure : get2dInfos@12493
      this.get2dInfos = this.get2dInfos;
    }
    if (this.getGlobalActions == null) {
      // closure : getGlobalActions@12494
      this.getGlobalActions = this.getGlobalActions;
    }
    if (this.get3dActions == null) {
      // closure : get3dActions@12495
      this.get3dActions = this.get3dActions;
    }
    if (this.get2dActions == null) {
      // closure : get2dActions@12496
      this.get2dActions = this.get2dActions;
    }
    this.lastRefresh = 0;
    this.style = style;
    this.s3d = s3d;
    this.s2d = s2d;
    this.refreshFuncs = new haxe.ds.ObjectMap@347();
    this.debug3dObjs = new haxe.ds.ObjectMap@347();
    this.rootComp = new shiro.debug.SceneInspectorComp@2364(this, s2d);
    // addObject@12397
    this.style.addObject(this.rootComp);
    // closure : refresh@12499
    // registerRefresh@12500
    this.registerRefresh(this.rootComp, this.refresh);
  }
}

class shiro.debug.SceneInspector {
  var style: h2d.domkit.Style;
  var s3d: h3d.scene.Object;
  var s2d: h2d.Object;
  var refreshFuncs: haxe.ds.ObjectMap;
  var debug3dObjs: haxe.ds.ObjectMap;
  var lastRefresh: Float;
  var rootComp: shiro.debug.SceneInspectorComp;
  static var CSS: hxd.res.Resource;
  static var REFRESH_PERIOD_S: Float;
  static var REFRESH_DEBUG_OBJ: Bool;

  dynamic function get2dActions(_: h2d.Object): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function get3dInfos(_: h3d.scene.Object): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function get2dInfos(_: h2d.Object): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function getGlobalActions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function get3dActions(_: h3d.scene.Object): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  static function __constructor__(s3d: shiro.debug.SceneInspector, s2d: h3d.scene.Object, style: h2d.Object, _: h2d.domkit.Style) {
    if (this.get3dInfos == null) {
      // closure : get3dInfos@12492
      this.get3dInfos = this.get3dInfos;
    }
    if (this.get2dInfos == null) {
      // closure : get2dInfos@12493
      this.get2dInfos = this.get2dInfos;
    }
    if (this.getGlobalActions == null) {
      // closure : getGlobalActions@12494
      this.getGlobalActions = this.getGlobalActions;
    }
    if (this.get3dActions == null) {
      // closure : get3dActions@12495
      this.get3dActions = this.get3dActions;
    }
    if (this.get2dActions == null) {
      // closure : get2dActions@12496
      this.get2dActions = this.get2dActions;
    }
    this.lastRefresh = 0;
    this.style = style;
    this.s3d = s3d;
    this.s2d = s2d;
    this.refreshFuncs = new haxe.ds.ObjectMap@347();
    this.debug3dObjs = new haxe.ds.ObjectMap@347();
    this.rootComp = new shiro.debug.SceneInspectorComp@2364(this, s2d);
    // addObject@12397
    this.style.addObject(this.rootComp);
    // closure : refresh@12499
    // registerRefresh@12500
    this.registerRefresh(this.rootComp, this.refresh);
  }

  function update(_: Float) {
    var t = sys_time();
    // refreshAll@12498
    this.refreshAll();
    this.lastRefresh = t;
  }

  function dispose() {
    if (this.style != null) {
      // removeObject@12398
      this.style.removeObject(this.rootComp);
    }
    this.style = null;
    this.s3d = null;
    this.s2d = null;
    this.refreshFuncs = new haxe.ds.ObjectMap@347();
    if (this.debug3dObjs == null) {
    } else {
      if (this.debug3dObjs. == null) {
        this.debug3dObjs. = this.debug3dObjs;
      }
    }
    while (reg8.keys().hasNext()) {
      var obj = reg8.keys().next();
      var dv = this.debug3dObjs.get(obj);
      if (dv.debugObj != null) {
        if (dv.debugObj.parent != null) {
          // removeChild@3915
          dv.debugObj.parent.removeChild(dv.debugObj);
        }
      }
    }
    this.debug3dObjs = new haxe.ds.ObjectMap@347();
    if (this.rootComp != null) {
      if (this.rootComp != null) {
        if (this.rootComp.parent != null) {
          this.rootComp.parent.visible(this.rootComp);
        }
      }
    }
    this.rootComp = null;
    // closure : <none>@41286
    this.get3dInfos = (obj: h3d.scene.Object) -> {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    };
    // closure : <none>@41287
    this.get2dInfos = (obj: h2d.Object) -> {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    };
    // closure : <none>@41288
    this.getGlobalActions = () -> {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    };
    // closure : <none>@41289
    this.get3dActions = (obj: h3d.scene.Object) -> {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    };
    // closure : <none>@41290
    this.get2dActions = (obj: h2d.Object) -> {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    };
  }

  function locate3d(_: h3d.scene.Object) {
    if (this.rootComp != null) {
      // locate3d@12505
      this.rootComp.locate3d(obj);
    }
  }

  function refreshAll() {
    if (this.refreshFuncs == null) {
    } else {
      if (this.refreshFuncs. == null) {
        this.refreshFuncs. = this.refreshFuncs;
      }
    }
    while (reg4.keys().hasNext()) {
      var k = reg4.keys().next();
      var f = this.refreshFuncs.get(k);
      f();
    }
  }

  function refresh() {
    if (shiro.debug.$SceneInspector.REFRESH_DEBUG_OBJ) {
      if (this.debug3dObjs == null) {
      } else {
        if (this.debug3dObjs. == null) {
          this.debug3dObjs. = this.debug3dObjs;
        }
      }
      while (reg6.keys().hasNext()) {
        var obj = reg6.keys().next();
        var dv = this.debug3dObjs.get(obj);
        // toggle3dDebug@12501
        this.toggle3dDebug(obj, [unknown enum variant]);
        // toggle3dDebug@12501
        this.toggle3dDebug(obj, dv.mode);
      }
    }
  }

  function registerRefresh(f: shiro.debug.DebugBaseComp, _: Function) {
    if (f == null) {
      // remove@2570
    } else {
      // set@2567
      this.refreshFuncs.set(comp, f);
    }
  }

  function toggle3dDebug(mode: h3d.scene.Object, _: other) {
    // get@2568
    var dv = this.debug3dObjs.get(obj);
    if (dv != null) {
      if (dv.mode == mode) {
        return;
      }
    }
    if (dv != null) {
      // remove@2570
      if (dv.debugObj != null) {
        if (dv.debugObj.parent != null) {
          // removeChild@3915
          dv.debugObj.parent.removeChild(dv.debugObj);
        }
      }
    }
    try {
      switch (mode.constructorIndex) {
        default:
          var collider = null;
        case 1:
          // getBounds@3903
          collider = obj.getBounds(null, obj);
        case 2:
          // getCollider@3923
          collider = obj.getCollider();
        case 3:
          collider = obj.cullingCollider;
      }
    }
    // caught@2493
    var e = caught(this.debug3dObjs.get(obj));
    if (true) {
      // string@388
      // __add__@21
      new dynobj@10325()["fileName"] = "shiro/debug/SceneInspector.hx";
      new dynobj@10325()["lineNumber"] = 571;
      new dynobj@10325()["className"] = "shiro.debug.SceneInspector";
      new dynobj@10325()["methodName"] = "toggle3dDebug";
      trace("Can't get collider: " + string(e));
      collider = null;
    } else {
      throw this.debug3dObjs.get(obj)
    }
    if (collider != null) {
      var debugObj = collider.<field6>();
      if (debugObj != null) {
        if (mode.constructorIndex == 3) {
          if (debugObj.x != debugObj.x - obj.x) {
            if (true) {
              debugObj.flags = debugObj.flags || 1;
            } else {
              debugObj.flags = debugObj.flags && 1 ^ -1;
            }
            if (true) {
              if (debugObj.flags && 131072 != 0) {
                debugObj.flags = debugObj.flags || 262144;
              }
            }
          }
          debugObj.x = debugObj.x - obj.x;
          if (debugObj.y != debugObj.y - obj.y) {
            if (true) {
              debugObj.flags = debugObj.flags || 1;
            } else {
              debugObj.flags = debugObj.flags && 1 ^ -1;
            }
            if (true) {
              if (debugObj.flags && 131072 != 0) {
                debugObj.flags = debugObj.flags || 262144;
              }
            }
          }
          debugObj.y = debugObj.y - obj.y;
          if (debugObj.z != debugObj.z - obj.z) {
            if (true) {
              debugObj.flags = debugObj.flags || 1;
            } else {
              debugObj.flags = debugObj.flags && 1 ^ -1;
            }
            if (true) {
              if (debugObj.flags && 131072 != 0) {
                debugObj.flags = debugObj.flags || 262144;
              }
            }
          }
          debugObj.z = debugObj.z - obj.z;
        }
        switch (mode.constructorIndex) {
          case 1:
        }
        if (true) {
          // set_follow@3927
        }
        debugObj.flags = debugObj.flags || 512;
        debugObj.flags = debugObj.flags || 1024;
        h3d.scene.$Interactive.setupDebugMaterial(debugObj);
        // addChild@3909
        this.s3d.addChild(debugObj);
        // set@2567
        this.debug3dObjs.set(obj, {debugObj: debugObj, mode: mode});
      }
    }
  }
}

// <failed to decompile class shiro.debug.SceneInspectorComp>

class shiro.debug.SceneInspectorInfoComp extends shiro.debug.DebugBaseInteractiveComp {
  var inspector: shiro.debug.SceneInspector;
  var getInfos: Function;
  var getActions: Function;
  static var ref: domkit.CompSceneInspectorInfoComp;

  static function __constructor__(inspector: shiro.debug.SceneInspectorInfoComp, getInfos: shiro.debug.SceneInspector, getActions: Function, parent: Function, _: h2d.Object) {
    this.inspector = inspector;
    this.getInfos = getInfos;
    this.getActions = getActions;
    // __constructor__@12300
    __constructor__(this, null, parent);
  }

  function init() {
    // init@12294
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scene-inspector-info-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scene-inspector-info-comp", null);
    }
    this.propagateOver = true;
    if (this.getInfos != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "details"});
      while (this.getInfos().length > 0) {
        if (this.getInfos().length <= 0) {
          var info = null;
        }
        info = this.getInfos().array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "detail"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "detail-name"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "detail-value"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      }
    }
    if (this.getActions != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
      while (this.getActions().length > 0) {
        if (this.getActions().length <= 0) {
          var action = null;
        }
        action = this.getActions().array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = action.name;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button action"});
        // makeAction@12560
        tmp.obj.onClick = this.makeAction(action.f);
        tmp.obj.propagateOver = true;
      }
    }
    // closure : rebuild@12287
    // registerRefresh@12500
    this.inspector.registerRefresh(this, this.rebuild);
  }

  function onRemove() {
    // registerRefresh@12500
    this.inspector.registerRefresh(this, null);
    // onRemove@3108
    this.onRemove();
  }

  function makeAction(_: Function): Function {
    if (f != null) {
      // closure capture
      <construct0>().0 = f;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26703
      return (_: other) -> {
        reg0.0();
        // closure : <none>@26704
        // delay@2867
      };
    }
    // closure : <none>@26705
    return () -> {
    };
  }
}

class shiro.debug.SceneInspectorObjectComp extends shiro.debug.DebugBaseComp {
  var inspector: shiro.debug.SceneInspector;
  var expanded: Bool;
  var tooltip: shiro.debug.DebugBaseTooltipComp;
  var objHeader: shiro.debug.DebugBaseInteractiveComp;
  static var ref: domkit.CompSceneInspectorObjectComp;

  static function __constructor__(inspector: shiro.debug.SceneInspectorObjectComp, parent: shiro.debug.SceneInspector, _: h2d.Object) {
    this.tooltip = null;
    this.expanded = false;
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function rebuild() {
    // rebuild@12287
    this.rebuild();
    if (this.tooltip != null) {
      // toggleHighlight@12512
      this.toggleHighlight(true);
      // closure : <none>@26708
      // delay@2867
    }
  }

  function onRemove() {
    // hideTooltip@12515
    this.hideTooltip();
    // onRemove@3108
    this.onRemove();
  }

  function getName(): <none> {
    return "Object";
  }

  function getClass(): <none> {
    return null;
  }

  function getExpandButtonText(): <none> {
    if (this.expanded) {
      return "-";
    }
    return "+";
  }

  function toggleExpand() {
    // set_expanded@12520
  }

  function toggleHighlight(_: Bool) {
    if (b) {
      // addClass@3794
      this.objHeader.dom.addClass("hover-tip");
    } else {
      // removeClass@3796
      this.objHeader.dom.removeClass("hover-tip");
    }
  }

  function showTooltip() {
    if (this.tooltip == null) {
      // genTooltip@12516
      this.tooltip = this.genTooltip();
    }
    // set_anchorHover@12536
    // toggleHighlight@12512
    this.toggleHighlight(true);
  }

  function maybeHideTooltip() {
    if (this.tooltip != null) {
      // set_anchorHover@12536
    }
  }

  function hideTooltip() {
    if (this.tooltip != null) {
      if (this.tooltip != null) {
        if (this.tooltip.parent != null) {
          this.tooltip.parent.visible(this.tooltip);
        }
      }
      this.tooltip = null;
      // toggleHighlight@12512
      this.toggleHighlight(false);
    }
  }

  function genTooltip(): shiro.debug.DebugBaseTooltipComp {
    var info = new shiro.debug.SceneInspectorInfoComp@2365(this.inspector, [missing expr], [missing expr], null);
    var tt = new shiro.debug.DebugBaseTooltipComp@2367(info, this.objHeader, this.inspector.rootComp.rootTooltip);
    // closure : hideTooltip@12515
    return tt;
  }

  function getInfos(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function getActions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function isVisible(): Bool {
    return true;
  }

  function set_expanded(_: Bool): Bool {
    if (this.expanded != b) {
      this.expanded = b;
      // rebuild@12506
      this.rebuild();
    }
    return this.expanded;
  }

  function init() {
    // init@12286
    this.init();
    this.objHeader = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scene-inspector-object-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scene-inspector-object-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "objHeader"});
    this.objHeader = tmp.obj;
    if (this.isVisible()) {
    }
    // __add__@21
    // appendClasses@3805
    tmp.appendClasses("obj-header" + " invisible", null);
    // closure : showTooltip@12513
    tmp.obj.onOver = this.showTooltip;
    // closure : maybeHideTooltip@12514
    tmp.obj.onOut = this.maybeHideTooltip;
    // closure : toggleExpand@12511
    tmp.obj.onClick = this.toggleExpand;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "expand-btn"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "obj-name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (this.getClass() != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "obj-class"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    }
  }
}

class shiro.debug.SceneInspectorObject3dComp extends shiro.debug.SceneInspectorObjectComp {
  var obj: h3d.scene.Object;
  var debugMode: other;
  var childs: hl.types.ArrayObj;
  static var ref: domkit.CompSceneInspectorObject3dComp;

  static function getTrianglesCount(obj: h3d.scene.Object, recursive: Bool): Int {
    var tri = 0;
    // getVisibleMeshes@12554
    while (getVisibleMeshes(obj, recursive, null).length > 0) {
      if (getVisibleMeshes(obj, recursive, null).length <= 0) {
        var m = null;
      }
      m = getVisibleMeshes(obj, recursive, null).array[0];
      0++;
      tri = tri + m.primitive.buffer();
    }
    return tri;
  }

  static function getVisibleMeshes(obj: h3d.scene.Object, recursive: Bool, out: hl.types.ArrayObj): hl.types.ArrayObj {
    if (out == null) {
      // alloc_array@333
      // <none>@334
      out = <none>(alloc_array([missing expr], 0));
    }
    if (obj.flags && 2 != 0) {
      // check@14
      var m = if (h3d.scene.$Mesh.check(obj)) {
        obj;
      } else {
        null;
      };
      if (m != null) {
        // push@64
      }
      if (recursive) {
        while (obj.children.length > 0) {
          reg14++;
          if (obj.children.length <= 0) {
            var c = null;
          }
          c = obj.children.array[0];
          // getVisibleMeshes@12554
        }
      }
    }
    return out;
  }

  static function __constructor__(inspector: shiro.debug.SceneInspectorObject3dComp, obj: shiro.debug.SceneInspector, parent: h3d.scene.Object, _: h2d.Object) {
    this.obj = obj;
    this.debugMode = [unknown enum variant];
    // __constructor__@12522
    __constructor__(this, inspector, parent);
  }

  function getName(): <none> {
    if (this.obj.name != null) {
      return this.obj.name;
    }
    return "Object";
  }

  function getClass(): <none> {
    // getClass@15771
    var cl = getClass(this.obj);
    if (cl == h3d.scene.$Object) {
      return null;
    }
    // getClassName@15770
    // __add__@21
    // __add__@21
    return "(" + getClassName(cl) + ")";
  }

  function getExpandButtonText(): <none> {
    if (this.expanded) {
      return "-";
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    return "" + this.obj.children.length;
  }

  function getInfos(): hl.types.ArrayObj {
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = this.obj.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = this.obj.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = this.obj.getAbsPos()._43;
    // toString@3656
    if (this.obj.flags && 1 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 2 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 4 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 8 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 16 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 32 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 64 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 128 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 256 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 512 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 1024 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 2048 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 4096 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 8192 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 16384 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 32768 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 65536 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 131072 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 262144 != 0) {
      // __add__@21
    }
    if (this.obj.flags && 524288 != 0) {
      // __add__@21
    }
    if ("" + " | PosChanged" + " | Visible" + " | Culled" + " | FollowPositionOnly" + " | LightCameraCenter" + " | Allocated" + " | AlwaysSyncAnimation" + " | InheritCulled" + " | ModelRoot" + " | IgnoreBounds" + " | IgnoreCollide" + " | IgnoreParentTransform" + " | CullingColliderInherited" + " | FixedPosition" + " | FixedPositionSynced" + " | AlwaysSync" + " | Drawn" + " | InSync" + " | PosChangedInSync" + " | FForceBounds".length > 0) {
      // substr@8
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // getObjectsCount@3894
    // itos@24
    // __alloc__@16
    // __add__@21
    // getTrianglesCount@12555
    // formatCount@26713
    // __add__@21
    // __add__@21
    // getTrianglesCount@12555
    // formatCount@26713
    // __add__@21
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "Position", value: new h3d.VectorImpl@664(0, 0, 0).toString()};
    alloc_array([missing expr], 4)[1] = {name: "Flags", value: "" + " | PosChanged" + " | Visible" + " | Culled" + " | FollowPositionOnly" + " | LightCameraCenter" + " | Allocated" + " | AlwaysSyncAnimation" + " | InheritCulled" + " | ModelRoot" + " | IgnoreBounds" + " | IgnoreCollide" + " | IgnoreParentTransform" + " | CullingColliderInherited" + " | FixedPosition" + " | FixedPositionSynced" + " | AlwaysSync" + " | Drawn" + " | InSync" + " | PosChangedInSync" + " | FForceBounds".substr(3, null)};
    alloc_array([missing expr], 4)[2] = {name: "Children", value: "" + this.obj.children.length + " / " + this.obj.getObjectsCount()};
    alloc_array([missing expr], 4)[3] = {name: "Triangles", value: "" + formatCount(getTrianglesCount(this.obj, false)) + " / " + formatCount(getTrianglesCount(this.obj, true))};
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 4));
    // check@14
    var light = if (h3d.scene.pbr.$Light.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    if (light != null) {
      // string@388
      // __add__@21
      // push@64
      // string@388
      // __add__@21
      // push@64
    }
    // concat@60
    return arr.concat(this.inspector.get3dInfos(this.obj));
  }

  function getActions(): hl.types.ArrayObj {
    // alloc_array@333
    // isVisible@12547
    // string@388
    // __add__@21
    // closure : toggleVisibility@12548
    alloc_array([missing expr], 3)[0] = {f: this.toggleVisibility, name: "Visible:" + string(this.isVisible())};
    // getDebugMode@12549
    // string@388
    // __add__@21
    // closure : toggleDebug@12550
    alloc_array([missing expr], 3)[1] = {f: this.toggleDebug, name: "Debug:" + string(this.getDebugMode())};
    // string@388
    // __add__@21
    // closure : locateFollow@12551
    alloc_array([missing expr], 3)[2] = {f: this.locateFollow, name: "Follow:" + string(this.obj.follow)};
    // <none>@334
    // concat@60
    return <none>(alloc_array([missing expr], 3)).concat(this.inspector.get3dActions(this.obj));
  }

  function isVisible(): Bool {
    var p = this.obj;
    while (p != null) {
      if (p.flags && 2 == 0) {
        return false;
      }
      p = p.parent;
    }
    return true;
  }

  function toggleVisibility() {
    if (this.obj.flags && 2 == 0) {
    }
    if (false) {
      this.obj.flags = this.obj.flags || 2;
    } else {
      this.obj.flags = this.obj.flags && 2 ^ -1;
    }
  }

  function getDebugMode(): other {
    return this.debugMode;
  }

  function toggleDebug() {
    switch (this.debugMode.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
    }
    this.debugMode = [unknown enum variant];
    // toggle3dDebug@12501
    this.inspector.toggle3dDebug(this.obj, this.debugMode);
  }

  function locateFollow() {
    if (this.obj.follow == null) {
      return;
    }
    // locate3d@12505
    this.inspector.rootComp.locate3d(this.obj.follow);
  }

  function getChildNode(_: h3d.scene.Object): shiro.debug.SceneInspectorObject3dComp {
    if (this.childs != null) {
    }
    if (this.childs.length == 0) {
      return null;
    }
    // getChildIndex@3958
    var i = this.obj.getChildIndex(childobj);
    if (0 <= i) {
      if (this.childs.length <= i) {
      }
      return this.childs.array[i];
    }
    return null;
  }

  function init() {
    // init@12521
    this.init();
    // alloc_array@333
    // <none>@334
    this.childs = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scene-inspector-object3d-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scene-inspector-object3d-comp", null);
    }
    if (this.expanded) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "obj-child-list"});
      while (this.obj.children.length > 0) {
        reg20++;
        if (this.obj.children.length <= 0) {
          var child = null;
        }
        child = this.obj.children.array[0];
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = this.inspector;
        alloc_array([missing expr], 2)[1] = child;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("scene-inspector-object3d-comp", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "childs"});
        // push@64
      }
    }
  }
}

class shiro.debug.SceneInspectorObject2dComp extends shiro.debug.SceneInspectorObjectComp {
  var obj: h2d.Object;
  static var ref: domkit.CompSceneInspectorObject2dComp;

  static function __constructor__(inspector: shiro.debug.SceneInspectorObject2dComp, obj: shiro.debug.SceneInspector, parent: h2d.Object, _: h2d.Object) {
    this.obj = obj;
    // __constructor__@12522
    __constructor__(this, inspector, parent);
  }

  function getName(): <none> {
    if (this.obj.name != null) {
      return this.obj.name;
    }
    return "Object";
  }

  function getClass(): <none> {
    // getClass@15771
    var cl = getClass(this.obj);
    if (cl == h2d.$Object) {
      return null;
    }
    // getClassName@15770
    // __add__@21
    // __add__@21
    return "(" + getClassName(cl) + ")";
  }

  function getExpandButtonText(): <none> {
    if (this.expanded) {
      return "-";
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    return "" + this.obj.children.length;
  }

  function getInfos(): hl.types.ArrayObj {
    this.obj.matB();
    if (null == null) {
    }
    new h2d.col.PointImpl@447(0, 0).x = this.obj.absX;
    new h2d.col.PointImpl@447(0, 0).y = this.obj.absY;
    // alloc_array@333
    // toString@3208
    alloc_array([missing expr], 3)[0] = {name: "Position", value: new h2d.col.PointImpl@447(0, 0).toString()};
    // toString@3715
    alloc_array([missing expr], 3)[1] = {name: "Bounds", value: this.obj.parentContainer(null, null).toString()};
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // getObjectsCount@3098
    // itos@24
    // __alloc__@16
    // __add__@21
    alloc_array([missing expr], 3)[2] = {name: "Children", value: "" + this.obj.children.length + " / " + this.obj.getObjectsCount()};
    // <none>@334
    // concat@60
    return <none>(alloc_array([missing expr], 3)).concat(this.inspector.get2dInfos(this.obj));
  }

  function getActions(): hl.types.ArrayObj {
    // alloc_array@333
    // isVisible@12528
    // string@388
    // __add__@21
    // closure : toggleVisibility@12529
    alloc_array([missing expr], 1)[0] = {f: this.toggleVisibility, name: "Visible:" + string(this.isVisible())};
    // <none>@334
    // concat@60
    return <none>(alloc_array([missing expr], 1)).concat(this.inspector.get2dActions(this.obj));
  }

  function isVisible(): Bool {
    var p = this.obj;
    while (p != null) {
      if (!p.visible) {
        return false;
      }
      p = p.parent;
    }
    return true;
  }

  function toggleVisibility() {
    if (this.obj != this.inspector.s2d) {
    }
    if (this.obj == this.inspector.rootComp) {
      return;
    }
  }

  function init() {
    // init@12521
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scene-inspector-object2d-comp", this, {layout: "vertical"});
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scene-inspector-object2d-comp", null);
      // initAttributes@3803
      tmp.initAttributes({layout: "vertical"});
    }
    if (this.expanded) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "obj-child-list"});
      while (this.obj.children.length > 0) {
        reg19++;
        if (this.obj.children.length <= 0) {
          var child = null;
        }
        child = this.obj.children.array[0];
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = this.inspector;
        alloc_array([missing expr], 2)[1] = child;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("scene-inspector-object2d-comp", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      }
    }
  }
}

static function <none>(_: other) {
  // set_scrollPosY@8302
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.SceneInspectorComp {
  return new shiro.debug.SceneInspectorComp@2364(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // rebuild@12287
  reg0.1.rebuild();
}

static function <none>(_: other) {
  reg0.0();
  // closure : <none>@26704
  // delay@2867
}

static function <none>() {}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.SceneInspectorInfoComp {
  return new shiro.debug.SceneInspectorInfoComp@2365(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: shiro.debug.SceneInspectorObjectComp) {
  reg0.tooltip.anchor = reg0.objHeader;
  // rebuild@12287
  reg0.tooltip.rebuild();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.SceneInspectorObjectComp {
  return new shiro.debug.SceneInspectorObjectComp@2366(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.SceneInspectorObject2dComp {
  return new shiro.debug.SceneInspectorObject2dComp@2369(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.SceneInspectorObject3dComp {
  return new shiro.debug.SceneInspectorObject3dComp@2368(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(obj: h3d.scene.Object): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  return <none>(alloc_array([missing expr], 0));
}

static function <none>(obj: h2d.Object): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  return <none>(alloc_array([missing expr], 0));
}

static function <none>(): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  return <none>(alloc_array([missing expr], 0));
}

static function <none>(obj: h3d.scene.Object): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  return <none>(alloc_array([missing expr], 0));
}

static function <none>(obj: h2d.Object): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  return <none>(alloc_array([missing expr], 0));
}

