// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.editor.GroupData {
  var id: other;
  var pieces: hl.types.ArrayObj;

  static function __constructor__(id: ui.input.editor.GroupData, pieces: other, _: hl.types.ArrayObj) {
    this.id = id;
    if (pieces != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.pieces = <none>(alloc_array([missing expr], 0));
  }

  function hasPiece(_: Int): Bool {
    while (this.pieces.length > 0) {
      if (this.pieces.length <= 0) {
      }
      0++;
      if (this.pieces.array[0].id == id) {
        break;
      }
    }
    return true;
  }

  function getSnapBounds(): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    while (this.pieces.length > 0) {
      if (this.pieces.length <= 0) {
        var p = null;
      }
      p = this.pieces.array[0];
      0++;
      // getSnapBounds@14971
      b.xMin = p.getSnapBounds().xMin;
      b.xMax = p.getSnapBounds().xMax;
      b.yMin = p.getSnapBounds().yMin;
      b.yMax = p.getSnapBounds().yMax;
      b.zMin = p.getSnapBounds().zMin;
      b.zMax = p.getSnapBounds().zMax;
    }
    return b;
  }

  function getBounds(): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    while (this.pieces.length > 0) {
      if (this.pieces.length <= 0) {
        var p = null;
      }
      p = this.pieces.array[0];
      0++;
      // getBounds@14970
      b.xMin = p.getBounds().xMin;
      b.xMax = p.getBounds().xMax;
      b.yMin = p.getBounds().yMin;
      b.yMax = p.getBounds().yMax;
      b.zMin = p.getBounds().zMin;
      b.zMax = p.getBounds().zMax;
    }
    return b;
  }

  function getPosition(): h3d.VectorImpl {
    var pos = new h3d.VectorImpl@664(0, 0, 0);
    while (this.pieces.length > 0) {
      if (this.pieces.length <= 0) {
        var p = null;
      }
      p = this.pieces.array[0];
      0++;
      // getPosition@14969
      pos = new h3d.VectorImpl@664(pos.x + p.getPosition(null).x, pos.y + p.getPosition(null).y, pos.z + p.getPosition(null).z);
    }
    pos.x = pos.x * 1 / this.pieces.length;
    pos.y = pos.y * 1 / this.pieces.length;
    pos.z = pos.z * 1 / this.pieces.length;
    return pos;
  }
}

// <failed to decompile class ui.input.editor.ShipModel>

class ui.input.editor.$GroupData extends hl.Class {

  dynamic function __constructor__(pieces: other, _: hl.types.ArrayObj) {
    this.id = id;
    if (pieces != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.pieces = <none>(alloc_array([missing expr], 0));
  }
}

class ui.input.editor.$ShipModel extends hl.Class {

  dynamic function __constructor__(kind: <none>, _: <none>) {
    this.hullDamage = 0;
    this.equipmentStates = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.combatSkills = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.explorationSkills = <none>(alloc_array([missing expr], 0));
    this.decals = new haxe.ds.IntMap@344();
    this.groups = new haxe.ds.IntMap@344();
    this.pieces = new haxe.ds.IntMap@344();
    this.filePath = "editor/";
    this.DID = 0;
    this.GID = 0;
    this.PID = 0;
    this.customName = customName;
    this.kind = kind;
  }
}

class ui.input.editor.$ModelDataType extends hl.Enum {

  dynamic function Data(): other {
    return Data(reg0);
  }

  dynamic function File(): other {
    return File(reg0);
  }

  dynamic function DataString(): other {
    return DataString(reg0);
  }
}

static function <none>(a: st.dat.Decal, b: st.dat.Decal): Int {
  if (a.layerIndex - b.layerIndex > 0) {
    return 1;
  }
  return -1;
}

