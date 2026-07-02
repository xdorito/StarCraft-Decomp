// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ui.input.editor.EditorController>

class ui.input.editor.$EditorController extends hl.Class {
  var DEBUG_MODE: Int;
  var SNAPPING: Bool;
  var COLLIDE_RECAL: Bool;
  var inst: ui.input.editor.EditorController;

  dynamic function __constructor__(_: ent.Building) {
    if (this.onModelChangedEvent == null) {
      // closure : onModelChangedEvent@14854
      this.onModelChangedEvent = this.onModelChangedEvent;
    }
    if (this.onDecalRemoved == null) {
      // closure : onDecalRemoved@14855
      this.onDecalRemoved = this.onDecalRemoved;
    }
    if (this.onPieceRemoved == null) {
      // closure : onPieceRemoved@14856
      this.onPieceRemoved = this.onPieceRemoved;
    }
    if (this.onBeforePieceAdded == null) {
      // closure : onBeforePieceAdded@14857
      this.onBeforePieceAdded = this.onBeforePieceAdded;
    }
    if (this.onPieceAdded == null) {
      // closure : onPieceAdded@14858
      this.onPieceAdded = this.onPieceAdded;
    }
    if (this.onSetModuleSlot == null) {
      // closure : onSetModuleSlot@14859
      this.onSetModuleSlot = this.onSetModuleSlot;
    }
    if (this.findFirstAvailableItemWithKind == null) {
      // closure : findFirstAvailableItemWithKind@14860
      this.findFirstAvailableItemWithKind = this.findFirstAvailableItemWithKind;
    }
    if (this.onRefreshShip == null) {
      // closure : onRefreshShip@14914
      this.onRefreshShip = this.onRefreshShip;
    }
    this.pressed = false;
    this.gridTargetAlpha = 1;
    // alloc_array@333
    // <none>@334
    this.currErrors = <none>(alloc_array([missing expr], 0));
    this.editMode = [unknown enum variant];
    ui.input.editor.$EditorController.inst = this;
    this.building = building;
    // __constructor__@13214
    __constructor__(this);
    this.currentInput.allowControl = false;
    this.currentInput.skillsVisibility = [unknown enum variant];
    this.root = new h3d.scene.Object@653(null);
    if (this.root.x != building.x) {
      if (true) {
        this.root.flags = this.root.flags || 1;
      } else {
        this.root.flags = this.root.flags && 1 ^ -1;
      }
      if (true) {
        if (this.root.flags && 131072 != 0) {
          this.root.flags = this.root.flags || 262144;
        }
      }
    }
    this.root.x = building.x;
    if (this.root.y != building.y) {
      if (true) {
        this.root.flags = this.root.flags || 1;
      } else {
        this.root.flags = this.root.flags && 1 ^ -1;
      }
      if (true) {
        if (this.root.flags && 131072 != 0) {
          this.root.flags = this.root.flags || 262144;
        }
      }
    }
    this.root.y = building.y;
    if (this.root.z != building.z) {
      if (true) {
        this.root.flags = this.root.flags || 1;
      } else {
        this.root.flags = this.root.flags && 1 ^ -1;
      }
      if (true) {
        if (this.root.flags && 131072 != 0) {
          this.root.flags = this.root.flags || 262144;
        }
      }
    }
    this.root.z = building.z;
    // loadCache@11798
    // fromObject3D@14418
    // findFirstLocal3d@4781
    this.modelContainer = new h3d.scene.Object@653(this.root);
    this.modelContainer.name = "ShipModel";
    this.grid = this.root.cullingCollider("Grid");
    this.g2d = new h2d.Graphics@1092(this.game.s2d);
    this.g2d.blendMode = [unknown enum variant];
    // init@14818
    this.init();
  }

  dynamic function load(ship: ent.Ship): ui.input.editor.EditorController {
    if (ui.input.editor.$EditorController.inst != null) {
      // dispose@14908
      ui.input.editor.$EditorController.inst.dispose(null);
    }
    var game = $Game._inst;
    ui.input.editor.$EditorController.inst = new ui.input.editor.EditorController@2900(building);
    // setCustomController@4968
    game.setCustomController(ui.input.editor.$EditorController.inst);
    // addChild@3909
    game.s3d.addChild(ui.input.editor.$EditorController.inst.root);
    if (ship != null) {
      // loadShip@14833
      ui.input.editor.$EditorController.inst.loadShip(ship);
    } else {
      // newShip@14832
      ui.input.editor.$EditorController.inst.newShip();
    }
    return ui.input.editor.$EditorController.inst;
  }
}

class ui.input.editor.$PieceFilter extends hl.Enum {
  var All: other;
  var DraggedPiece: other;
  var NoFollowers: other;
  var NotDraggedPiece: other;

  dynamic function ItemType(): other {
    return ItemType(reg0);
  }
}

static function <none>(dt: h2d.Bitmap, _: Float): Bool {
  dt.alpha = dt.alpha - reg1;
  if (dt != null) {
    if (dt.parent != null) {
      dt.parent.visible(dt);
    }
  }
  return false;
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    // _removeDecal@14865
    b.1._removeDecal(b.0);
  }
}

static function <none>(p: ui.input.editor.EditorController, _: ui.input.editor.ShipPiece): Bool {
  while (p.drag.draggedPieces.length > 0) {
    if (p.drag.draggedPieces.length <= 0) {
      var pp = null;
    }
    pp = p.drag.draggedPieces.array[0];
    0++;
    // getFollowers@14965
    // indexOf@75
    if (0 <= pp.getFollowers(null, null).indexOf(reg1, null)) {
      return true;
    }
  }
  return false;
}

static function <none>(a: ui.input.editor.Decal, b: ui.input.editor.Decal): Int {
  if (a.layerIndex - b.layerIndex > 0) {
    return 1;
  }
  return -1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

// <failed to decompile function <none>@42567>

static function <none>(e: ui.input.editor.EditorController, _: hxd.Event) {
  switch (reg1.kind.constructorIndex) {
    case 2:
      // move@15248
      e.drag.move();
    case 1:
      // stopCapture@3188
      e.game.s2d.stopCapture();
      // stopDrag@14898
      e.stopDrag();
      // get_dragMoved@14895
      if (e.get_dragMoved()) {
        // clearSelection@15313
        e.ui.clearSelection();
      }
  }
}

static function <none>(_: ui.input.editor.EditorController) {
  // unsetCustomController@4969
  reg0.game.unsetCustomController(reg0);
}

static function <none>(b: Function, _: Bool) {
  if (reg1) {
    b();
  }
}

