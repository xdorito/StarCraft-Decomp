// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.EditContext2 {
  var parent: hrt.prefab.EditContext2;
  var root: hide.kit.KitRoot;
  var foregroundEditorTool: hrt.prefab.editor.Tool;
  var otherEditorTools: hl.types.ArrayObj;
  var requestedPrefabRebuilds: hl.types.ArrayObj;
  var requestedTreeRebuild: Bool;

  static function __constructor__(parent: hrt.prefab.EditContext2, _: hrt.prefab.EditContext2) {
    this.requestedTreeRebuild = false;
    // alloc_array@333
    // <none>@334
    this.requestedPrefabRebuilds = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.otherEditorTools = <none>(alloc_array([missing expr], 0));
    this.parent = null;
    this.parent = parent;
  }

  function get_s3d(): h3d.scene.Scene {
    // getScene3d@13389
    return this.getScene3d();
  }

  function get_s2d(): h2d.Scene {
    // getScene2d@13390
    return this.getScene2d();
  }

  function resetRebuilds() {
    // alloc_array@333
    // <none>@334
    this.requestedPrefabRebuilds = <none>(alloc_array([missing expr], 0));
    this.requestedTreeRebuild = false;
  }

  function animName(_: <none>): <none> {
    // split@7
    // pop@63
    var name = path.split("/").pop();
    // startsWith@15800
    if (startsWith(name, "Anim_")) {
      // substr@8
      name = name.substr(5, null);
    }
    // substr@8
    name = name.substr(0, -4);
    // endsWith@16270
    if (endsWith(name, "_loop")) {
      // substr@8
      name = name.substr(0, -5);
    }
    return name;
  }

  function rebuildInspector() {
    throw null
  }

  function rebuildPrefab(_: hrt.prefab.Prefab) {
    if (this.requestedPrefabRebuilds != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.requestedPrefabRebuilds = <none>(alloc_array([missing expr], 0));
    // indexOf@75
    if (0 > this.requestedPrefabRebuilds.indexOf(prefab, null)) {
      // push@64
    }
    // rebuildPrefabImpl@13385
    this.rebuildPrefabImpl(prefab);
  }

  function rebuildPrefabImpl(_: hrt.prefab.Prefab) {
    throw null
  }

  function rebuildTree(_: hrt.prefab.Prefab) {
    this.requestedTreeRebuild = true;
    // rebuildTreeImpl@13388
    this.rebuildTreeImpl();
  }

  function rebuildRenderProps() {
    throw null
  }

  function rebuildTreeImpl() {
    throw null
  }

  function getScene3d(): h3d.scene.Scene {
    throw null
  }

  function getScene2d(): h2d.Scene {
    throw null
  }

  function getCameraController3d(): Dynamic {
    throw null
  }

  function openFile(_: <none>) {
    throw null
  }

  function openPrefab(afterOpen: <none>, _: Function) {
    throw null
  }

  function chooseFileSave(callback: <none>, allowNull: Function, _: Bool) {
    throw null
  }

  function listMaterialLibraries(_: <none>): hl.types.ArrayObj {
    throw null
  }

  function listModelAnimations(_: <none>): hl.types.ArrayObj {
    throw null
  }

  function quickError(_: <none>) {
    throw null
  }

  function screenToGround(sy: Float, paintOn: Float, ignoreTerrain: hrt.prefab.Prefab, _: Bool): h3d.VectorImpl {
    throw null
  }

  function recordUndo(_: Function) {
    throw null
  }

  function saveSetting(key: other, value: <none>, _: Dynamic) {
    throw null
  }

  function getSetting(key: other, _: <none>): Dynamic {
    throw null
  }

  function getRootObjects3d(): hl.types.ArrayObj {
    throw null
  }

  function cleanup() {
    // quitAllTools@13404
    this.quitAllTools();
  }

  function quitAllTools() {
    if (this.foregroundEditorTool != null) {
      // quit@13409
      this.foregroundEditorTool.quit();
    }
    // copy@78
    while (this.otherEditorTools.copy().length > 0) {
      if (this.otherEditorTools.copy().length <= 0) {
        var tool = null;
      }
      tool = this.otherEditorTools.copy().array[0];
      0++;
      // quit@13409
      tool.quit();
    }
  }

  function quickTool(onQuit: Function, update: Function, _: Function): hrt.prefab.editor.Tool {
    var tool = new hrt.prefab.editor.QuickTool@25777(this, onEnter, onQuit, update);
    return tool;
  }
}

class hrt.prefab.$EditContext2 extends hl.Class {

  dynamic function __constructor__(_: hrt.prefab.EditContext2) {
    this.requestedTreeRebuild = false;
    // alloc_array@333
    // <none>@334
    this.requestedPrefabRebuilds = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.otherEditorTools = <none>(alloc_array([missing expr], 0));
    this.parent = null;
    this.parent = parent;
  }
}

