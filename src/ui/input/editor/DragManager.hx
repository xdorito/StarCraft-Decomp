// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.editor.DragManager {
  var editor: ui.input.editor.EditorController;
  var decal: ui.input.editor.Decal;
  var draggedPieces: hl.types.ArrayObj;
  var piecesToMove: hl.types.ArrayObj;
  var currPos: h3d.VectorImpl;
  var dragOffset: h3d.VectorImpl;
  var globalBounds: h3d.col.Bounds;
  var globalSnapBounds: h3d.col.Bounds;
  var globalCollideBounds: h3d.col.Bounds;
  var intersect: other;
  var moving: Bool;
  var hasSnapped: Bool;
  var hasMoved: Bool;
  var g: lib.DebugGraphics;
  var box: h3d.scene.Box;
  var box2: h3d.scene.Box;
  var boxes: hl.types.ArrayObj;

  static function __constructor__(editor: ui.input.editor.DragManager, _: ui.input.editor.EditorController) {
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    this.hasMoved = false;
    this.hasSnapped = false;
    this.moving = false;
    this.globalCollideBounds = new h3d.col.Bounds@672();
    this.globalSnapBounds = new h3d.col.Bounds@672();
    this.globalBounds = new h3d.col.Bounds@672();
    // alloc_array@333
    // <none>@334
    this.piecesToMove = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.draggedPieces = <none>(alloc_array([missing expr], 0));
    this.editor = editor;
  }

  function get_game(): Game {
    return $Game._inst;
  }

  function reset() {
    // alloc_array@333
    // <none>@334
    this.draggedPieces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.piecesToMove = <none>(alloc_array([missing expr], 0));
    this.decal = null;
  }

  function get_snapDist(): Float {
    return $Const.SnapDistance;
  }

  function get_active(): Bool {
    if (this.draggedPieces.length == 0) {
    }
    if (this.decal == null) {
    }
    return true;
  }

  function setRealPosition(pt: ui.input.editor.ShipPiece, _: h3d.VectorImpl) {
    // setPosition@14967
    p.setPosition(new h3d.VectorImpl@664(pt.x + p.dragOffset.x, pt.y + p.dragOffset.y, pt.z + p.dragOffset.z), false);
  }

  function setCurrPosFromPointer(_: h3d.VectorImpl) {
    this.currPos = new h3d.VectorImpl@664(pt.x - this.dragOffset.x, pt.y - this.dragOffset.y, pt.z - this.dragOffset.z);
  }

  function get_singlePiece(): ui.input.editor.ShipPiece {
    if (this.draggedPieces.length == 1) {
      if (this.draggedPieces.length <= 0) {
      }
      return this.draggedPieces.array[0];
    }
    return null;
  }

  function get_isDecal(): Bool {
    if (this.decal != null) {
    }
    return false;
  }

  function get_globalSnapBounds(): h3d.col.Bounds {
    this.globalSnapBounds.xMin = 100000000000000000000;
    this.globalSnapBounds.xMax = -100000000000000000000;
    this.globalSnapBounds.yMin = 100000000000000000000;
    this.globalSnapBounds.yMax = -100000000000000000000;
    this.globalSnapBounds.zMin = 100000000000000000000;
    this.globalSnapBounds.zMax = -100000000000000000000;
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        var p = null;
      }
      p = this.draggedPieces.array[0];
      0++;
      // getSnapBounds@15240
      this.globalSnapBounds.xMin = this.getSnapBounds(p).xMin;
      this.globalSnapBounds.xMax = this.getSnapBounds(p).xMax;
      this.globalSnapBounds.yMin = this.getSnapBounds(p).yMin;
      this.globalSnapBounds.yMax = this.getSnapBounds(p).yMax;
      this.globalSnapBounds.zMin = this.getSnapBounds(p).zMin;
      this.globalSnapBounds.zMax = this.getSnapBounds(p).zMax;
    }
    return this.globalSnapBounds;
  }

  function getSnapBounds(_: ui.input.editor.ShipPiece): h3d.col.Bounds {
    // getSnapBounds@14971
    var b = p.getSnapBounds();
    if (p.dragging) {
      // getPosition@14969
      var v.x = this.currPos.x + p.dragOffset.x - p.getPosition(null).x;
      var v.y = this.currPos.y + p.dragOffset.y - p.getPosition(null).y;
      var v.z = this.currPos.z + p.dragOffset.z - p.getPosition(null).z;
      b.xMin = b.xMin + v.x;
      b.xMax = b.xMax + v.x;
      b.yMin = b.yMin + v.y;
      b.yMax = b.yMax + v.y;
      b.zMin = b.zMin + v.z;
      b.zMax = b.zMax + v.z;
    }
    return b;
  }

  function get_globalCollideBounds(): h3d.col.Bounds {
    this.globalCollideBounds.xMin = 100000000000000000000;
    this.globalCollideBounds.xMax = -100000000000000000000;
    this.globalCollideBounds.yMin = 100000000000000000000;
    this.globalCollideBounds.yMax = -100000000000000000000;
    this.globalCollideBounds.zMin = 100000000000000000000;
    this.globalCollideBounds.zMax = -100000000000000000000;
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        var p = null;
      }
      p = this.draggedPieces.array[0];
      0++;
      // getCollideBounds@15242
      this.globalCollideBounds.xMin = this.getCollideBounds(p).xMin;
      this.globalCollideBounds.xMax = this.getCollideBounds(p).xMax;
      this.globalCollideBounds.yMin = this.getCollideBounds(p).yMin;
      this.globalCollideBounds.yMax = this.getCollideBounds(p).yMax;
      this.globalCollideBounds.zMin = this.getCollideBounds(p).zMin;
      this.globalCollideBounds.zMax = this.getCollideBounds(p).zMax;
    }
    return this.globalCollideBounds;
  }

  function getCollideBounds(_: ui.input.editor.ShipPiece): h3d.col.Bounds {
    // getCollideBounds@14972
    var b = p.getCollideBounds();
    if (p.dragging) {
      // getPositionOffset@15243
      var v = this.getPositionOffset(p);
      b.xMin = b.xMin + v.x;
      b.xMax = b.xMax + v.x;
      b.yMin = b.yMin + v.y;
      b.yMax = b.yMax + v.y;
      b.zMin = b.zMin + v.z;
      b.zMax = b.zMax + v.z;
    }
    return b;
  }

  function getPositionOffset(_: ui.input.editor.ShipPiece): h3d.VectorImpl {
    // getPosition@14969
    return new h3d.VectorImpl@664(this.currPos.x - p.getPosition(null).x + p.dragOffset.x, this.currPos.y - p.getPosition(null).y + p.dragOffset.y, this.currPos.z - p.getPosition(null).z + p.dragOffset.z);
  }

  function start(decal: ui.input.editor.GroupData, _: ui.input.editor.Decal) {
    this.hasSnapped = false;
    this.hasMoved = false;
    if (decal != null) {
      this.decal = decal;
      // getPosition@15067
      this.currPos = decal.getPosition();
      // getTranslateAxis@15276
      var axis = this.editor.camera.getTranslateAxis();
      switch (axis) {
        default:
          var P = new h3d.col.Plane@665(0, 0, 1, this.currPos.z);
        case 0:
          P = new h3d.col.Plane@665(1, 0, 0, this.currPos.x);
        case 1:
          P = new h3d.col.Plane@665(0, 1, 0, this.currPos.y);
      }
    }
    var pt = null;
    pt = new h3d.VectorImpl@664([missing expr].px + [missing expr].lx * reg13 / reg13, [missing expr].py + [missing expr].ly * reg13 / reg13, [missing expr].pz + [missing expr].lz * reg13 / reg13);
    this.dragOffset = new h3d.VectorImpl@664(pt.x - this.currPos.x, pt.y - this.currPos.y, pt.z - this.currPos.z);
    this.draggedPieces = g.pieces;
    this.piecesToMove = g.pieces;
    while (g.pieces.length > 0) {
      if (g.pieces.length <= 0) {
        var p = null;
      }
      p = g.pieces.array[0];
      0++;
      while (null.length > 0) {
        if (null.length <= 0) {
          var f = null;
        }
        f = null.array[0];
        0++;
        if (0 > g.pieces.length) {
        }
      }
    }
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        p = null;
      }
      p = this.draggedPieces.array[0];
      0++;
    }
    if (p != null) {
    }
    this.currPos = new h3d.VectorImpl@664(this.globalBounds.xMin + this.globalBounds.xMax * 0.5, this.globalBounds.yMin + this.globalBounds.yMax * 0.5, this.globalBounds.zMin + this.globalBounds.zMax * 0.5);
    while (this.piecesToMove.length > 0) {
      if (this.piecesToMove.length <= 0) {
        p = null;
      }
      p = this.piecesToMove.array[0];
      0++;
    }
    var pt.x = [missing expr].px + [missing expr].lz * -1 * [missing expr].lx;
    var pt.y = [missing expr].py + [missing expr].lz * -1 * [missing expr].ly;
    var pt.z = [missing expr].pz + [missing expr].lz * -1 * [missing expr].lz;
    this.dragOffset = new h3d.VectorImpl@664(pt.x - this.currPos.x, pt.y - this.currPos.y, pt.z - this.currPos.z);
    while (this.boxes.length > 0) {
      if (this.boxes.length <= 0) {
        var box = null;
      }
      box = this.boxes.array[0];
      0++;
      if (box != null) {
        if (box.parent != null) {
        }
      }
    }
    this.boxes = this.boxes;
  }

  function stop() {
    // get_isDecal@15238
    if (this.get_isDecal()) {
      this.decal = null;
      return;
    }
    while (this.piecesToMove.length > 0) {
      if (this.piecesToMove.length <= 0) {
        var p = null;
      }
      p = this.piecesToMove.array[0];
      0++;
      // setRealPosition@15235
      this.setRealPosition(p, this.currPos);
      // set_visible@14943
      p.dragging = false;
      var reset = true;
      while (p.links.length > 0) {
        if (p.links.length <= 0) {
          var id = 0;
        }
        id = p.links.bytes[0 << 2];
        0++;
        // getPieceById@14885
        if (this.editor.getPieceById(id) != null) {
          // get_isFollower@14923
        }
        if (!null) {
          reset = false;
          break;
        }
      }
      if (reset) {
        // setSubTranslation@15015
        setSubTranslation(p, 0, 0, 0, null);
      }
    }
    while (this.piecesToMove.length > 0) {
      if (this.piecesToMove.length <= 0) {
        p = null;
      }
      p = this.piecesToMove.array[0];
      0++;
      // unsnap@14991
      p.unsnap();
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      // trySnap@14882
    }
    // reset@15232
    this.reset();
  }

  function hasPiece(_: ui.input.editor.ShipPiece): Bool {
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        var pp = null;
      }
      pp = this.draggedPieces.array[0];
      0++;
      if (pp.id == p.id) {
        return true;
      }
    }
    return false;
  }

  function getPiece(_: Int): ui.input.editor.ShipPiece {
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        var p = null;
      }
      p = this.draggedPieces.array[0];
      0++;
      if (p.id == id) {
        return p;
      }
    }
    return null;
  }

  function move() {
    if (this.g == null) {
      this.g = new lib.DebugGraphics@2350($Game._inst.s3d, true);
    }
    // clear@4446
    this.g.clear();
    // updatePieceIntersect@15252
    this.updatePieceIntersect();
    // get_isDecal@15238
    if (this.get_isDecal()) {
      // moveDecal@15249
      this.moveDecal();
    } else {
      // movePiece@15250
      this.movePiece();
    }
    this.moving = true;
    this.hasMoved = true;
  }

  function moveDecal() {
    var pt = if (this.intersect.piece != null) {
      this.intersect.pt;
    } else {
      // getRelativeDragPosition@15253
      this.getRelativeDragPosition();
    };
    var normal = if (this.intersect.piece != null) {
      this.intersect.normal;
    } else {
      this.decal.refOrientation;
    };
    // getDirection@15071
    var dir1 = this.decal.getDirection();
    // orientToNormal@15072
    this.decal.orientToNormal(normal);
    // getDirection@15071
    var dir2 = this.decal.getDirection();
    // updateOffset@15251
    this.updateOffset(pt, dir1, dir2);
    // setCurrPosFromPointer@15236
    this.setCurrPosFromPointer(pt);
  }

  function movePiece() {
    var prevPos = this.currPos;
    // getMouseRay@14906
    var ray = this.editor.getMouseRay();
    // getRelativeDragPosition@15253
    var pt = this.getRelativeDragPosition();
    // setCurrPosFromPointer@15236
    this.setCurrPosFromPointer(pt);
    if (ui.input.editor.$EditorController.DEBUG_MODE == 1) {
      // lineStyle@4447
      this.g.lineStyle(1, 16711901, null);
      // drawSphere@12659
      this.g.drawSphere(pt, 0.05, null);
      if (this.box == null) {
        this.box = new h3d.scene.Box@2287(-65281, null, null, $Game._inst.s3d);
      }
      if (this.box2 == null) {
        this.box2 = new h3d.scene.Box@2287(-256, null, null, $Game._inst.s3d);
      }
      if (this.boxes.length == 0) {
        while (this.draggedPieces.length > 0) {
          if (this.draggedPieces.length <= 0) {
            var p = null;
          }
          p = this.draggedPieces.array[0];
          0++;
          var b = new h3d.scene.Box@2287(-65536, null, null, $Game._inst.s3d);
        }
      } else {
        while (this.boxes.length > 0) {
          var i = 0;
          i++;
          if (this.boxes.length <= i) {
          }
          if (this.draggedPieces.length <= i) {
          }
        }
      }
    } else {
      if (this.box != null) {
        if (this.box != null) {
          if (this.box.parent != null) {
          }
        }
        this.box = null;
        if (this.box2 != null) {
          if (this.box2.parent != null) {
          }
        }
        this.box2 = null;
        while (this.boxes.length > 0) {
          if (this.boxes.length <= 0) {
            var box = null;
          }
          box = this.boxes.array[0];
          0++;
          if (box != null) {
            if (box.parent != null) {
            }
          }
        }
        this.boxes = this.boxes;
      }
    }
    if (this.intersect.piece != null) {
      if (this.intersect.piece != null) {
      }
      if (null) {
      }
    }
    if (ui.input.editor.$EditorController.COLLIDE_RECAL) {
    }
    if (this.intersect.piece != null) {
      if (!true) {
        if (!true) {
        }
      }
      if (true) {
        if (new h3d.VectorImpl@664(this.intersect.pt.x + this.intersect.normal.x * this.currPos.x - null.xMin, this.intersect.pt.y + this.intersect.normal.y * this.currPos.y - null.yMin, this.intersect.pt.z + this.intersect.normal.z * this.currPos.z - null.zMin).z != 0) {
        }
      }
    }
    if (ui.input.editor.$EditorController.COLLIDE_RECAL) {
    }
    if (this.box2 != null) {
    }
    if (!ui.input.editor.$EditorController.COLLIDE_RECAL) {
    }
    if (this.intersect.piece != null) {
      if (ui.input.editor.$EditorController.COLLIDE_RECAL) {
        if (prevPos.x == this.currPos.x) {
          if (prevPos.y == this.currPos.y) {
          }
        }
        if (prevPos.z != this.currPos.z) {
          this.hasSnapped = true;
        }
      }
    }
  }

  function updateOffset(dir1: h3d.VectorImpl, dir2: h3d.VectorImpl, _: h3d.VectorImpl) {
    if (dir1.x == dir2.x) {
      if (dir1.y == dir2.y) {
      }
    }
    if (dir1.z != dir2.z) {
      var _this.x = dir1.y * dir2.z - dir1.z * dir2.y;
      var _this.y = dir1.z * dir2.x - dir1.x * dir2.z;
      var _this.z = dir1.x * dir2.y - dir1.y * dir2.x;
      if (_this.x * _this.x + _this.y * _this.y + _this.z * _this.z != 0) {
        var dot = dir1.x * dir2.x + dir1.y * dir2.y + dir1.z * dir2.z;
        // math_acos@16705
        var angle = math_acos(dot);
        // math_cos@16700
        // math_sin@16701
        // math_sqrt@15808
        var _this._11 = math_cos(angle) + -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle);
        var _this._12 = -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle) - -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * math_sin(angle);
        var _this._13 = -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle) + -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * math_sin(angle);
        var _this._14 = 0;
        var _this._21 = -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle) + -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * math_sin(angle);
        var _this._22 = math_cos(angle) + -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle);
        var _this._23 = -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle) - -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * math_sin(angle);
        var _this._24 = 0;
        var _this._31 = -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle) - -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * math_sin(angle);
        var _this._32 = -_this.y * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle) + -_this.x * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * math_sin(angle);
        var _this._33 = math_cos(angle) + -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * -_this.z * 1 / math_sqrt(-_this.x * -_this.x + -_this.y * -_this.y + -_this.z * -_this.z) * 1 - math_cos(angle);
        var _this._34 = 0;
        var _this._41 = 0;
        var _this._42 = 0;
        var _this._43 = 0;
        var _this._44 = 1;
        this.dragOffset = new h3d.VectorImpl@664(this.dragOffset.x * _this._11 + this.dragOffset.y * _this._21 + this.dragOffset.z * _this._31 + _this._41, this.dragOffset.x * _this._12 + this.dragOffset.y * _this._22 + this.dragOffset.z * _this._32 + _this._42, this.dragOffset.x * _this._13 + this.dragOffset.y * _this._23 + this.dragOffset.z * _this._33 + _this._43);
        this.currPos = new h3d.VectorImpl@664(target.x - this.dragOffset.x, target.y - this.dragOffset.y, target.z - this.dragOffset.z);
      }
    }
  }

  function updatePieceIntersect() {
    // getMouseRay@14906
    var ray = this.editor.getMouseRay();
    this.intersect = {dist: 1000000000, face: null, normal: null, piece: null, pt: null};
    // getPieces@14867
    // iterator@2584
    var p = this.editor.getPieces([unknown enum variant]).iterator();
    while (p.hasNext()) {
      p = p.next();
      // getSnapBounds@15240
      // rayIntersection@4242
      var i = this.getSnapBounds(p).rayIntersection(ray, true);
      // getFaceFromRay@15022
      var face = p.getFaceFromRay(ray);
      if (face == null) {
        continue;
      }
      this.intersect.piece = p;
      this.intersect.dist = i;
      this.intersect.pt = new h3d.VectorImpl@664(ray.px + i * ray.lx, ray.py + i * ray.ly, ray.pz + i * ray.lz);
      this.intersect.face = face;
      // getNormalFromFace@15053
      this.intersect.normal = getNormalFromFace(face);
    }
  }

  function getRelativeDragPosition(): h3d.VectorImpl {
    var range = $Game._inst.s2d.height * 0.5 / this.editor.camera.current.zoom + 0.5;
    // alloc_array@333
    // <none>@334
    var pieces2D = <none>(alloc_array([missing expr], 0));
    // getTranslateAxis@15276
    var axis = this.editor.camera.getTranslateAxis();
    var t = 0;
    if (this.intersect != null) {
    }
    if (null != null) {
      switch (axis) {
        default:
          t = this.intersect.pt.z;
        case 0:
          t = this.intersect.pt.x;
        case 1:
          t = this.intersect.pt.y;
      }
    } else {
      // getPieces@14867
      // iterator@2584
      var p = this.editor.getPieces(null).iterator();
      while (p.hasNext()) {
        p = p.next();
        // inFrustum@14949
        if (p.inFrustum()) {
          // hasPiece@15246
          if (!this.hasPiece(p)) {
            // get_isTool@14918
            if (p.get_isTool()) {
              // canInteract@14993
            }
            if (p.canInteract()) {
              // get_isFollower@14923
            }
          }
        }
        if (p.get_isFollower()) {
          continue;
        }
        // getPosition@14969
        var pos = p.getPosition(null);
        // project@4135
        pos = project($Game._inst.s3d.camera, pos.x, pos.y, pos.z, $Game._inst.s2d.width, $Game._inst.s2d.height, null, null);
        // get_mouseX@3177
        // get_mouseY@3178
        // math_sqrt@15808
        var d = math_sqrt(pos.x - $Game._inst.s2d.get_mouseX() * pos.x - $Game._inst.s2d.get_mouseX() + pos.y - $Game._inst.s2d.get_mouseY() * pos.y - $Game._inst.s2d.get_mouseY() + 0 * 0);
        var k = 1 - d / range;
        continue;
        // math_pow@620
        // push@64
      }
      if (pieces2D.length == 0) {
        var pos.x = this.globalBounds.xMin + this.globalBounds.xMax * 0.5;
        var pos.y = this.globalBounds.yMin + this.globalBounds.yMax * 0.5;
        var pos.z = this.globalBounds.zMin + this.globalBounds.zMax * 0.5;
        switch (axis) {
          default:
            t = pos.z + this.dragOffset.z;
          case 0:
            t = pos.x + this.dragOffset.x;
          case 1:
            t = pos.y + this.dragOffset.y;
        }
      } else {
        var tot = 0;
        while (pieces2D.length > 0) {
          if (pieces2D.length <= 0) {
            p = null;
          }
          p = pieces2D.array[0];
          0++;
          // getPosition@14969
          pos = p.piece.getPosition(null);
          switch (axis) {
            default:
              var v = pos.z + this.dragOffset.z;
            case 0:
              v = pos.x + this.dragOffset.x;
            case 1:
              v = pos.y + this.dragOffset.y;
          }
          t = t + v * p.k;
          tot = tot + p.k;
        }
        t = t / tot;
      }
    }
    switch (axis) {
      default:
        var P = new h3d.col.Plane@665(0, 0, 1, t);
      case 0:
        P = new h3d.col.Plane@665(1, 0, 0, t);
      case 1:
        P = new h3d.col.Plane@665(0, 1, 0, t);
    }
    return new h3d.VectorImpl@664([missing expr].px, [missing expr].py, [missing expr].pz);
    return null;
    return new h3d.VectorImpl@664([missing expr].px + [missing expr].lx * reg32 / reg32, [missing expr].py + [missing expr].ly * reg32 / reg32, [missing expr].pz + [missing expr].lz * reg32 / reg32);
  }

  function unsnap() {
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        var p = null;
      }
      p = this.draggedPieces.array[0];
      0++;
      // copy@316
      while (p.links.copy().length > 0) {
        if (p.links.copy().length <= 0) {
          var id = 0;
        }
        id = p.links.copy().bytes[0 << 2];
        0++;
        // getPieceById@14885
        var other = this.editor.getPieceById(id);
        // hasPiece@15246
        if (!this.hasPiece(other)) {
          // getFollowers@14965
          // indexOf@75
          if (0 > p.getFollowers(null, null).indexOf(other, null)) {
            // unlinkPiece@14988
            p.unlinkPiece(other);
            // unlinkPiece@14988
            other.unlinkPiece(p);
          }
        }
      }
    }
  }

  function isFaceVisible(_: other): Bool {
    // getNormalFromFace@15053
    var n = getNormalFromFace(k);
    var _this.x = $Game._inst.s3d.camera.target.x - $Game._inst.s3d.camera.pos.x;
    var _this.y = $Game._inst.s3d.camera.target.y - $Game._inst.s3d.camera.pos.y;
    var _this.z = $Game._inst.s3d.camera.target.z - $Game._inst.s3d.camera.pos.z;
    return false;
  }

  function checkIntersect() {
    if (this.intersect == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var collides = <none>(alloc_array([missing expr], 0));
    // getPieces@14867
    // iterator@2584
    var p = this.editor.getPieces([unknown enum variant]).iterator();
    while (p.hasNext()) {
      p = p.next();
      // get_globalSnapBounds@15239
      // collideWithSnapBounds@14974
      if (p.collideWithSnapBounds(this.get_globalSnapBounds(), null)) {
        // push@64
      }
    }
    if (collides.length != 0) {
      var dmin = 1000000000;
      var bestRecal = null;
      var refPos = this.currPos;
      while (collides.length > 0) {
        if (reg19.length <= 0) {
          p = null;
        }
        p = reg19.array[0];
        0++;
        switch (this.intersect.face.constructorIndex) {
          case 0:
            // alloc_array@333
            alloc_array([missing expr], 4)[0] = [unknown enum variant];
            alloc_array([missing expr], 4)[1] = [unknown enum variant];
            alloc_array([missing expr], 4)[2] = [unknown enum variant];
            alloc_array([missing expr], 4)[3] = [unknown enum variant];
            // <none>@334
            var faces = <none>(alloc_array([missing expr], 4));
          case 2:
            // alloc_array@333
            alloc_array([missing expr], 4)[0] = [unknown enum variant];
            alloc_array([missing expr], 4)[1] = [unknown enum variant];
            alloc_array([missing expr], 4)[2] = [unknown enum variant];
            alloc_array([missing expr], 4)[3] = [unknown enum variant];
            // <none>@334
            faces = <none>(alloc_array([missing expr], 4));
          case 4:
            // alloc_array@333
            alloc_array([missing expr], 4)[0] = [unknown enum variant];
            alloc_array([missing expr], 4)[1] = [unknown enum variant];
            alloc_array([missing expr], 4)[2] = [unknown enum variant];
            alloc_array([missing expr], 4)[3] = [unknown enum variant];
            // <none>@334
            faces = <none>(alloc_array([missing expr], 4));
        }
        // alloc_array@333
        // <none>@334
        var pts = <none>(alloc_array([missing expr], 0));
        while (faces.length > 0) {
          if (faces.length <= 0) {
            var k = null;
          }
          k = faces.array[0];
          0++;
          // getOffsetFromFace@15257
          // push@64
        }
        // alloc_array@333
        // <none>@334
        while (pts.length > 0) {
          if (pts.length <= 0) {
          }
          0++;
          // push@64
        }
        pts = <none>(alloc_array([missing expr], 0));
        // closure : <none>@42560
        if ((a: h3d.VectorImpl, b: h3d.VectorImpl) -> {
          return -1;
          return 1;
        } == null) {
        }
        // closure : <none>@42561
        // sort@68
        pts.sort((a: h3d.VectorImpl, b: h3d.VectorImpl) -> {
          return -1;
          return 1;
        }.<none>);
        while (pts.length > 0) {
          if (pts.length <= 0) {
            var pt = null;
          }
          pt = pts.array[0];
          0++;
          this.currPos = new h3d.VectorImpl@664(refPos.x + pt.x, refPos.y + pt.y, refPos.z + pt.z);
          if (this.box2 != null) {
            // get_globalSnapBounds@15239
            this.box2.bounds = this.get_globalSnapBounds();
          }
          // canSnapToPiece@15258
          if (this.canSnapToPiece(this.intersect.piece, this.intersect.face)) {
            bestRecal = this.currPos;
            dmin = pt.x * pt.x + pt.y * pt.y + pt.z * pt.z;
            break;
          }
        }
      }
      if (bestRecal != null) {
        this.currPos = bestRecal;
      }
    }
  }

  function getOffsetFromFace(k: ui.input.editor.ShipPiece, _: other): h3d.VectorImpl {
    // getSnapBounds@15240
    var pBounds = this.getSnapBounds(p);
    var pt = new h3d.VectorImpl@664(0, 0, 0);
    switch (k.constructorIndex) {
      case 0:
        // get_globalSnapBounds@15239
        pt.x = pt.x + pBounds.xMin - this.get_globalSnapBounds().xMax;
      case 1:
        // get_globalSnapBounds@15239
        pt.x = pt.x + pBounds.xMax - this.get_globalSnapBounds().xMin;
      case 2:
        // get_globalSnapBounds@15239
        pt.y = pt.y + pBounds.yMin - this.get_globalSnapBounds().yMax;
      case 3:
        // get_globalSnapBounds@15239
        pt.y = pt.y + pBounds.yMax - this.get_globalSnapBounds().yMin;
      case 4:
        // get_globalSnapBounds@15239
        pt.z = pt.z + pBounds.zMin - this.get_globalSnapBounds().zMax;
      case 5:
        // get_globalSnapBounds@15239
        pt.z = pt.z + pBounds.zMax - this.get_globalSnapBounds().zMin;
    }
    return pt;
  }

  function canSnapToPiece(k: ui.input.editor.ShipPiece, _: other): Bool {
    while (this.draggedPieces.length > 0) {
      if (this.draggedPieces.length <= 0) {
        p = null;
      }
      p = this.draggedPieces.array[0];
      0++;
      // getConnectors@14985
      while (p.getConnectors().length > 0) {
        if (p.getConnectors().length <= 0) {
          var c1 = null;
        }
        c1 = p.getConnectors().array[0];
        0++;
        // localToGlobal@3900
        var pos1 = c1.object.localToGlobal(null);
        // getPositionOffset@15243
        pos1 = new h3d.VectorImpl@664(pos1.x + this.getPositionOffset(p).x, pos1.y + this.getPositionOffset(p).y, pos1.z + this.getPositionOffset(p).z);
        // getConnectors@14985
        while (p.getConnectors().length > 0) {
          if (p.getConnectors().length <= 0) {
            var c2 = null;
          }
          c2 = p.getConnectors().array[0];
          0++;
          if (k != null) {
            if (c2.face != k) {
              continue;
            }
          }
          // areConnectorsCompatible@15054
          if (!areConnectorsCompatible(c1, c2)) {
            continue;
          }
          // localToGlobal@3900
          var dist3D = pos1.x - c2.object.localToGlobal(null).x * pos1.x - c2.object.localToGlobal(null).x + pos1.y - c2.object.localToGlobal(null).y * pos1.y - c2.object.localToGlobal(null).y + pos1.z - c2.object.localToGlobal(null).z * pos1.z - c2.object.localToGlobal(null).z;
          // get_snapDist@15233
          // get_snapDist@15233
          return true;
        }
      }
    }
    return false;
  }

  function checkCollides(_: other) {
    var loop = 25;
    // alloc_array@333
    // <none>@334
    var recals = <none>(alloc_array([missing expr], 0));
    while (loop > 0) {
      reg6--;
      var colliding = false;
      // getPieces@14867
      // iterator@2584
      var p = this.editor.getPieces([unknown enum variant]).iterator();
      while (p.hasNext()) {
        p = p.next();
        // getCollideBounds@14972
        var pBounds = p.getCollideBounds();
        var pCenter.x = pBounds.xMin + pBounds.xMax * 0.5;
        var pCenter.y = pBounds.yMin + pBounds.yMax * 0.5;
        var pCenter.z = pBounds.zMin + pBounds.zMax * 0.5;
        while (recals.length > 0) {
          if (recals.length <= 0) {
          }
          0++;
          // math_sqrt@15808
          if (keepIntersect) {
            if (this.intersect != null) {
              // math_sqrt@15808
            }
          }
        }
        var recal = recals.array[0];
        while (this.draggedPieces.length > 0) {
          if (this.draggedPieces.length <= 0) {
            var p2 = null;
          }
          p2 = this.draggedPieces.array[0];
          0++;
          // getCollideBounds@15242
          var colBounds = reg2.getCollideBounds(p2);
          colBounds.xMin = colBounds.xMin + recal.x;
          colBounds.xMax = colBounds.xMax + recal.x;
          colBounds.yMin = colBounds.yMin + recal.y;
          colBounds.yMax = colBounds.yMax + recal.y;
          colBounds.zMin = colBounds.zMin + recal.z;
          colBounds.zMax = colBounds.zMax + recal.z;
          // collideWithBounds@14973
          if (p.collideWithBounds(colBounds, null)) {
            var newRecal.x = recal.x;
            var newRecal.y = recal.y;
            var newRecal.z = recal.z;
            var dist.x = pCenter.x - colBounds.xMin + colBounds.xMax * 0.5;
            var dist.y = pCenter.y - colBounds.yMin + colBounds.yMax * 0.5;
            var dist.z = pCenter.z - colBounds.zMin + colBounds.zMax * 0.5;
            var size.x = pBounds.xMax - pBounds.xMin + colBounds.xMax - colBounds.xMin * 0.5;
            var size.y = pBounds.yMax - pBounds.yMin + colBounds.yMax - colBounds.yMin * 0.5;
            var size.z = pBounds.zMax - pBounds.zMin + colBounds.zMax - colBounds.zMin * 0.5;
            if (keepIntersect) {
              if (this.intersect.piece != p) {
              }
            }
            if (this.intersect.face != [unknown enum variant]) {
              if (this.intersect.face != [unknown enum variant]) {
                var v = dist.x + size.x;
                if (recal.x != 0) {
                }
                if (1 == 1) {
                  // push@64
                }
                v = dist.x - size.x;
                if (recal.x != 0) {
                }
                if (1 == 1) {
                  // push@64
                }
              }
            }
            if (keepIntersect) {
              if (this.intersect.piece != p) {
              }
            }
            if (this.intersect.face != [unknown enum variant]) {
              if (this.intersect.face != [unknown enum variant]) {
                v = dist.y + size.y;
                if (recal.y != 0) {
                }
                if (1 == 1) {
                  // push@64
                }
                v = dist.y - size.y;
                if (recal.y != 0) {
                }
                if (1 == 1) {
                  // push@64
                }
              }
            }
            if (keepIntersect) {
              if (this.intersect.piece != p) {
              }
            }
            if (this.intersect.face != [unknown enum variant]) {
              if (this.intersect.face != [unknown enum variant]) {
                v = dist.z + size.z;
                if (recal.z != 0) {
                }
                if (1 == 1) {
                  // push@64
                }
                v = dist.z - size.z;
                if (recal.z != 0) {
                }
                if (1 == 1) {
                  // push@64
                }
              }
            }
            // remove@74
            colliding = true;
          }
        }
      }
      if (!colliding) {
        break;
      }
    }
    recal = new h3d.VectorImpl@664(0, 0, 0);
    while (recals.length > 0) {
      if (recals.length <= 0) {
      }
      0++;
      // math_sqrt@15808
      if (keepIntersect) {
        if (this.intersect != null) {
          // math_sqrt@15808
        }
      }
    }
    this.currPos = new h3d.VectorImpl@664(this.currPos.x + recals.array[0].x, this.currPos.y + recals.array[0].y, this.currPos.z + recals.array[0].z);
  }

  function update(_: Float) {
    // get_isDecal@15238
    if (this.get_isDecal()) {
      // setPosition@15066
      this.decal.setPosition(this.currPos);
      // onMoveEnd@15261
      this.onMoveEnd();
    } else {
      var stillMoving = false;
      // isMouseOverLeftContent@15365
      var hide = this.editor.ui.isMouseOverLeftContent();
      while (this.piecesToMove.length > 0) {
        if (this.piecesToMove.length <= 0) {
          var p = null;
        }
        p = this.piecesToMove.array[0];
        0++;
        // getPosition@14969
        var pos.x = p.getPosition(null).x - p.dragOffset.x;
        var pos.y = p.getPosition(null).y - p.dragOffset.y;
        var pos.z = p.getPosition(null).z - p.dragOffset.z;
        var offset.x = this.currPos.x - pos.x * $Const.EditorSmoothMotionFactor;
        var offset.y = this.currPos.y - pos.y * $Const.EditorSmoothMotionFactor;
        var offset.z = this.currPos.z - pos.z * $Const.EditorSmoothMotionFactor;
        var target = new h3d.VectorImpl@664(pos.x + offset.x, pos.y + offset.y, pos.z + offset.z);
        stillMoving = true;
        target = this.currPos;
        // setRealPosition@15235
        this.setRealPosition(p, target);
        // set_visible@14943
      }
      if (!stillMoving) {
        // onMoveEnd@15261
        this.onMoveEnd();
      }
    }
  }

  function onMoveEnd() {
    if (!this.moving) {
      return;
    }
    this.moving = false;
    // get_isDecal@15238
    if (!this.get_isDecal()) {
      // checkValidPos@14881
      this.editor.checkValidPos(this.draggedPieces, null);
    }
  }
}

class ui.input.editor.$DragManager extends hl.Class {

  dynamic function __constructor__(_: ui.input.editor.EditorController) {
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    this.hasMoved = false;
    this.hasSnapped = false;
    this.moving = false;
    this.globalCollideBounds = new h3d.col.Bounds@672();
    this.globalSnapBounds = new h3d.col.Bounds@672();
    this.globalBounds = new h3d.col.Bounds@672();
    // alloc_array@333
    // <none>@334
    this.piecesToMove = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.draggedPieces = <none>(alloc_array([missing expr], 0));
    this.editor = editor;
  }
}

static function <none>(a: h3d.VectorImpl, b: h3d.VectorImpl): Int {
  return -1;
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

