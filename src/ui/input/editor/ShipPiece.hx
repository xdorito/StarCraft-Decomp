// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.editor.$ConnectorBuilder extends hl.Class {

  dynamic function __constructor__(_: ui.input.editor.ShipPiece) {
    // alloc_array@333
    // <none>@334
    this.connectors = <none>(alloc_array([missing expr], 0));
    this.piece = piece;
    // getModel@14934
    var path = piece.getModel().entry.<field10>();
    // split@7
    // pop@63
    // split@7
    // shift@66
    var name = path.split("/").pop().split(".").shift();
    // split@7
    if (name.split("x").length <= 1) {
    }
    var gabarit = if (name.split("x").array[1] != null) {
      // charAt@2
      name.split("x").array[1].charAt(0);
    } else {
      null;
    };
    // parseInt@389
    if (parseInt(gabarit) != null) {
    }
    this.pieceSize = 1;
    if (this.pieceSize > 1) {
      this.pieceSize = this.pieceSize / 3;
    }
  }
}

class ui.input.editor.$ShipPiece extends hl.Class {

  dynamic function fromItem(item: st.ItemBase, addToScene: other): ui.input.editor.ShipPiece {
    if (addToScene == null) {
    }
    var data = new st.dat.Piece@1733(0, [missing expr], item.<field12>(), null);
    if (!false) {
      if ([missing expr].obj != null) {
        if ([missing expr].obj.parent != null) {
        }
      }
    }
    return [missing expr];
  }

  dynamic function __constructor__(item: ui.input.editor.EditorController, variant: st.ItemBase, _: other) {
    this.wasSelected = false;
    this.debugMode = 0;
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    this.firstInit = true;
    this.forceRedraw = false;
    this.outlineSize = 1;
    // alloc_array@333
    // <none>@334
    this.colliders = <none>(alloc_array([missing expr], 0));
    this.constraints = new haxe.ds.EnumValueMap@2251();
    this.materials = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.followers = <none>(alloc_array([missing expr], 0));
    this.unlinked = false;
    this.subTranslation = {x: 0, y: 0, z: 0};
    this.subRotation = {x: 0, y: 0, z: 0};
    this.rotation = {x: 0, y: 0, z: 0};
    this.flip = {x: false, y: false, z: false};
    // alloc_bytes@14396
    // allocI32@53
    this.links = allocI32(alloc_bytes(0), 0);
    this.editor = editor;
    this.item = item;
    this.variant = variant;
    this.connectorBuilder = new ui.input.editor.ConnectorBuilder@2899(this);
    // init@14924
    this.init();
  }

  dynamic function fromData(data: st.dat.Piece, item: st.ItemBase, moduleItem: st.ItemBase): ui.input.editor.ShipPiece {
    var p = new ui.input.editor.ShipPiece@2897(editor, item, data.variant);
    p.id = data.id;
    p.variant = data.variant;
    // copy@316
    p.links = data.links.copy();
    if (data.options && 8 != 0) {
    }
    // set_horizontalInclination@15004
    p.module = moduleItem;
    // setPosition@14967
    p.setPosition(new h3d.VectorImpl@664(data.position.x, data.position.y, data.position.z), false);
    if (data.rotation != null) {
      // setRotation@15029
      p.setRotation(data.rotation.x, data.rotation.y, data.rotation.z);
    }
    if (data.subTranslation != null) {
      // setSubTranslation@15015
      setSubTranslation(p, data.subTranslation.x, data.subTranslation.y, data.subTranslation.z, false);
    }
    if (data.subRotation != null) {
      // setSubRotation@15017
      p.setSubRotation(data.subRotation.x, data.subRotation.y, data.subRotation.z);
    }
    if (data.options && 1 != 0) {
    }
    if (data.options && 2 != 0) {
    }
    if (data.options && 4 != 0) {
    }
    // setLocalFlip@15009
    p.setLocalFlip({x: false, y: false, z: false});
    if (data.primaryColor != 0) {
      // set_primaryColor@14963
    }
    if (data.secondaryColor != 0) {
      // set_secondaryColor@14964
    }
    if (data.customMaterial != 0) {
      // get@2123
      if (get(data.customMaterial) != null) {
      }
      // setCustomMaterial@14931
      p.setCustomMaterial(null, null);
    }
    return p;
  }

  dynamic function getNormalFromFace(): h3d.VectorImpl {
    var n = new h3d.VectorImpl@664(0, 0, 0);
    switch (k.constructorIndex) {
      case 0:
        n.x = -1;
        n.y = 0;
        n.z = 0;
      case 1:
        n.x = 1;
        n.y = 0;
        n.z = 0;
      case 2:
        n.x = 0;
        n.y = -1;
        n.z = 0;
      case 3:
        n.x = 0;
        n.y = 1;
        n.z = 0;
      case 4:
        n.x = 0;
        n.y = 0;
        n.z = -1;
      case 5:
        n.x = 0;
        n.y = 0;
        n.z = 1;
    }
    return n;
  }

  dynamic function areConnectorsCompatible(c2: other): Bool {
    if (c1.isEdge) {
      if (c2.isEdge) {
        return false;
      }
    }
    if (c1.face == null) {
      return false;
    }
    switch (c1.face.constructorIndex) {
      case 0:
        if (c2.face == [unknown enum variant]) {
        }
        return false;
        if (c2.face == [unknown enum variant]) {
        }
        return false;
        if (c2.face == [unknown enum variant]) {
        }
        return false;
        if (c2.face == [unknown enum variant]) {
        }
        return false;
        if (c2.face == [unknown enum variant]) {
        }
        return false;
        if (c2.face == [unknown enum variant]) {
        }
        return false;
    }
    return false;
  }
}

// <failed to decompile class ui.input.editor.ShipPiece>

// <failed to decompile class ui.input.editor.ConnectorBuilder>

static function <none>(o: hl.types.ArrayObj, _: h3d.scene.Object) {
  if (reg1.name == ent.ux.$WeaponModel.WEAPON_DEF_NAME) {
    if (reg1 != null) {
      if (reg1.parent != null) {
        // removeChild@3915
        reg1.parent.removeChild(reg1);
      }
    }
    return;
  }
  // isOfType@387
  if (isOfType(reg1, hrt.prefab.fx.$FXAnimation)) {
    if (reg1 != null) {
      if (reg1.parent != null) {
        // removeChild@3915
        reg1.parent.removeChild(reg1);
      }
    }
    return;
  }
  var count = reg1.children.length;
  while (count > 0) {
    var i = 0;
    i++;
    if (o.length <= 0) {
    }
    if (reg1.children.length <= reg13 - 1 - i) {
    }
    o.array[0](reg1.children.array[reg13 - 1 - i]);
  }
}

static function <none>(obj: other, _: h3d.scene.Object) {
  // isOfType@387
  if (!isOfType(reg1, hrt.prefab.fx.$FXAnimation)) {
    // isOfType@387
  }
  if (isOfType(reg1, h3d.scene.$Graphics)) {
    return;
  }
  if (!obj.0) {
    // check@14
    if (h3d.scene.$Mesh.check(reg1)) {
    }
    if (null != null) {
      // toMesh@3922
      // isOfType@387
      if (isOfType(reg1.toMesh().primitive, h3d.prim.$Polygon)) {
        return;
      }
    }
  }
  while (reg1.children(null, false).length > 0) {
    if (reg1.children(null, false).length <= 0) {
      var m = null;
    }
    m = reg1.children(null, false).array[0];
    0++;
    if (m.passes.depthTest != [unknown enum variant]) {
    }
    if (m.passes.culling == [unknown enum variant]) {
      continue;
    }
    if (m.passes.depthTest != [unknown enum variant]) {
    }
    if (m.passes.depthTest == [unknown enum variant]) {
      continue;
    }
    // push@64
  }
  while (reg1.children.length > 0) {
    reg16++;
    if (reg1.children.length <= 0) {
      var o = null;
    }
    o = reg1.children.array[0];
    if (obj.2.length <= 0) {
    }
    obj.2.array[0](o);
  }
}

