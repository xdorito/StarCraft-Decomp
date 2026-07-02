// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.KitRoot extends hide.kit.Element {
  var editedPrefabsProperties: hl.types.ArrayObj;
  var prefab: hrt.prefab.Prefab;
  var prefabUndoPoint: Dynamic;
  var editor: hrt.prefab.EditContext2;
  var isMultiEdit: Bool;

  dynamic function doTry(_: Function) {
    cb();
  }

  static function __constructor__(parent: hide.kit.KitRoot, id: hide.kit.Element, prefab: <none>, editor: hrt.prefab.Prefab, _: hrt.prefab.EditContext2) {
    if (this.doTry == null) {
      // closure : doTry@13466
      this.doTry = this.doTry;
    }
    this.prefabUndoPoint = null;
    // alloc_array@333
    // <none>@334
    this.editedPrefabsProperties = <none>(alloc_array([missing expr], 0));
    // __constructor__@13463
    __constructor__(this, parent, id);
    this.prefab = prefab;
    this.editor = editor;
    if (this.root != null) {
    }
    this.root = this;
  }

  function makeSelf() {}

  function getElementByPath(_: <none>): hide.kit.Element {
    // split@7
    var parts = path.split(".");
    var currentElement = this;
    while (parts.length > 0) {
      if (parts.length <= 0) {
        var part = null;
      }
      part = parts.array[0];
      0++;
      // getChildById@13456
      currentElement = currentElement.getChildById(part);
      if (currentElement == null) {
        break;
      }
    }
    return currentElement;
  }

  function change(_: other) {
    if (params.recordUndo) {
      // prepareUndoPoint@13468
      this.prepareUndoPoint();
    }
    params.callback();
    if (!params.isTemporaryEdit) {
      if (params.recordUndo) {
        // finishUndoPoint@13469
        this.finishUndoPoint();
      }
    }
  }

  function prepareUndoPoint() {
    if (this.prefabUndoPoint == null) {
      // resetRebuilds@13381
      this.editor.resetRebuilds();
      // deepCopy@31093
      this.prefabUndoPoint = deepCopy(this.prefab.<field22>());
      while (this.editedPrefabsProperties.length > 0) {
        if (this.editedPrefabsProperties.length <= 0) {
          var childProperties = null;
        }
        childProperties = this.editedPrefabsProperties.array[0];
        0++;
        // deepCopy@31093
        childProperties.prefabUndoPoint = deepCopy(childProperties.prefab.<field22>());
      }
    }
  }

  function finishUndoPoint() {
    // alloc_array@333
    // <none>@334
    var sideEffects = <none>(alloc_array([missing expr], 0));
    // createUndoStep@13470
    reg1.createUndoStep(sideEffects);
    while (this.editedPrefabsProperties.length > 0) {
      if (this.editedPrefabsProperties.length <= 0) {
        var childProperties = null;
      }
      childProperties = this.editedPrefabsProperties.array[0];
      0++;
      // createUndoStep@13470
      childProperties.createUndoStep(sideEffects);
    }
    while (this.editor.requestedPrefabRebuilds.length > 0) {
      if (this.editor.requestedPrefabRebuilds.length <= 0) {
        var prefab = null;
      }
      prefab = this.editor.requestedPrefabRebuilds.array[0];
      0++;
      // closure capture
      <construct0>().0 = prefab;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31094
      // push@64
    }
    if (this.editor.requestedTreeRebuild) {
      // closure : <none>@31095
      // push@64
    }
    if (sideEffects.length > 0) {
      // closure capture
      <construct0>().0 = sideEffects;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31096
      // recordUndo@13399
      this.editor.recordUndo((isUndo: other, _: Bool) -> {
        while (isUndo.0.length > 0) {
          if (isUndo.0.length <= 0) {
            var sideEffect = null;
          }
          sideEffect = isUndo.0.array[0];
          0++;
          sideEffect(reg1);
        }
        // rebuildInspector@13383
        isUndo.1.editor.rebuildInspector();
      });
    }
  }

  function createUndoStep(_: hl.types.ArrayObj) {
    var before = this.prefabUndoPoint;
    this.prefabUndoPoint = null;
    var after = this.prefab.<field22>();
    // diff@31091
    if (diff(before, after) != [unknown enum variant]) {
      // closure capture
      <construct0>().0 = before;
      // closure capture
      <construct0>().1 = after;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@31097
      // push@64
    }
  }

  function postEditStep() {
    if (this.prefab != null) {
    }
  }
}

class hide.kit.$KitRoot extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, prefab: <none>, editor: hrt.prefab.Prefab, _: hrt.prefab.EditContext2) {
    if (this.doTry == null) {
      // closure : doTry@13466
      this.doTry = this.doTry;
    }
    this.prefabUndoPoint = null;
    // alloc_array@333
    // <none>@334
    this.editedPrefabsProperties = <none>(alloc_array([missing expr], 0));
    // __constructor__@13463
    __constructor__(this, parent, id);
    this.prefab = prefab;
    this.editor = editor;
    if (this.root != null) {
    }
    this.root = this;
  }
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.1.editor.rebuildPrefab(_.0);
}

static function <none>(_: hide.kit.KitRoot, _: Bool) {
  // rebuildTree@13386
  _.editor.rebuildTree(null);
}

static function <none>(isUndo: other, _: Bool) {
  while (isUndo.0.length > 0) {
    if (isUndo.0.length <= 0) {
      var sideEffect = null;
    }
    sideEffect = isUndo.0.array[0];
    0++;
    sideEffect(reg1);
  }
  // rebuildInspector@13383
  isUndo.1.editor.rebuildInspector();
}

static function <none>(_: other) {
  reg0.2.prefab._parent(null);
}

static function <none>(isUndo: other, _: Bool) {
  if (reg1) {
    isUndo.2.prefab.<field20>(isUndo.0);
  } else {
    isUndo.2.prefab.<field20>(isUndo.1);
  }
  // closure : <none>@31098
  isUndo.2.doTry((_: other) -> {
    reg0.2.prefab._parent(null);
  });
}

