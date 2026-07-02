// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.editor.History {
  var logs: hl.types.ArrayObj;
  var index: Int;
  var pieces: haxe.ds.IntMap;
  var groups: haxe.ds.IntMap;
  var decals: haxe.ds.IntMap;
  var editor: ui.input.editor.EditorController;

  static function sameNullableItems(a: st.ItemBase, b: st.ItemBase): Bool {
    if (a == null) {
    }
    if (b == null) {
    }
    if (false != false) {
      return false;
    }
    if (a == null) {
      return true;
    }
    return a.inf(b);
  }

  static function __constructor__(editor: ui.input.editor.History, _: ui.input.editor.EditorController) {
    this.decals = new haxe.ds.IntMap@344();
    this.groups = new haxe.ds.IntMap@344();
    this.pieces = new haxe.ds.IntMap@344();
    this.index = -1;
    // alloc_array@333
    // <none>@334
    this.logs = <none>(alloc_array([missing expr], 0));
    this.editor = editor;
    // init@15163
    this.init();
  }

  function init() {
    this.index = -1;
    // alloc_array@333
    // <none>@334
    this.logs = <none>(alloc_array([missing expr], 0));
    this.pieces = new haxe.ds.IntMap@344();
    // getPieces@14867
    // iterator@2584
    var p = this.editor.getPieces(null).iterator();
    while (p.hasNext()) {
      p = p.next();
      // fromEditorPiece@15205
      // set@2579
      this.pieces.set(p.id, fromEditorPiece(p));
    }
    this.decals = new haxe.ds.IntMap@344();
    // get_decals@14821
    // iterator@2584
    var d = this.editor.get_decals().iterator();
    while (d.hasNext()) {
      d = d.next();
      // fromEditorDecal@15214
      // set@2579
      this.decals.set(d.id, fromEditorDecal(d));
    }
  }

  function addLog(_: hl.types.ArrayObj) {
    this.index++;
    this.index = this.index;
    // slice@67
    this.logs = this.logs.slice(0, this.index);
    // push@64
  }

  function undo(): Bool {
    if (this.index == -1) {
      return false;
    }
    // alloc_array@333
    // <none>@334
    var piecesToUpdate = <none>(alloc_array([missing expr], 0));
    var actions = if (this.logs.length <= this.index) {
      null;
    } else {
      actions.array[this.index];
    };
    while (actions.length > 0) {
      var i = 0;
      i++;
      if (actions.length <= actions.length - 1 - i) {
        var a = null;
      }
      a = actions.array[actions.length - 1 - i];
      switch (a.constructorIndex) {
        case 0:
          var p = a.0;
          // removePiece@15171
          this.removePiece(p);
        case 1:
          p = a.0;
          // addPiece@15172
          var piece = this.addPiece(p);
          // push@64
        case 2:
          p = a.0;
          var prev = a.1;
          // updatePiece@15173
          piece = this.updatePiece(prev, p);
          // push@64
        case 3:
          var id = a.0;
          var ids = a.1;
          // breakGroup@15169
          this.breakGroup(id);
        case 4:
          id = a.0;
          ids = a.1;
          // addGroup@15170
          this.addGroup(id, ids);
        case 5:
          var d = a.0;
          // removeDecal@15183
          this.removeDecal(d);
        case 6:
          d = a.0;
          // addDecal@15184
          this.addDecal(d);
        case 7:
          d = a.0;
          prev = a.1;
          // updateDecal@15185
          this.updateDecal(prev, d);
      }
    }
    // updatePieces@15167
    this.updatePieces(piecesToUpdate);
    this.index--;
    this.index = this.index;
    return true;
  }

  function redo(): Bool {
    if (this.index == this.logs.length - 1) {
      return false;
    }
    // alloc_array@333
    // <none>@334
    var piecesToUpdate = <none>(alloc_array([missing expr], 0));
    this.index++;
    this.index = this.index;
    var actions = if (this.logs.length <= this.index) {
      null;
    } else {
      actions.array[this.index];
    };
    while (actions.length > 0) {
      if (actions.length <= 0) {
        var a = null;
      }
      a = actions.array[0];
      0++;
      switch (a.constructorIndex) {
        case 0:
          var p = a.0;
          // addPiece@15172
          var piece = this.addPiece(p);
          // push@64
        case 1:
          p = a.0;
          // removePiece@15171
          this.removePiece(p);
        case 2:
          p = a.0;
          var prev = a.1;
          // updatePiece@15173
          piece = this.updatePiece(p, prev);
          // push@64
        case 3:
          var id = a.0;
          var ids = a.1;
          // addGroup@15170
          this.addGroup(id, ids);
        case 4:
          id = a.0;
          ids = a.1;
          // breakGroup@15169
          this.breakGroup(id);
        case 5:
          var d = a.0;
          // addDecal@15184
          this.addDecal(d);
        case 6:
          d = a.0;
          // removeDecal@15183
          this.removeDecal(d);
        case 7:
          d = a.0;
          prev = a.1;
          // updateDecal@15185
          this.updateDecal(d, prev);
      }
    }
    // updatePieces@15167
    this.updatePieces(piecesToUpdate);
    return true;
  }

  function updatePieces(_: hl.types.ArrayObj) {
    while (pieces.length > 0) {
      if (pieces.length <= 0) {
        var p = null;
      }
      p = pieces.array[0];
      0++;
      while (p.links.length > 0) {
        if (p.links.length <= 0) {
          var id = 0;
        }
        id = p.links.bytes[0 << 2];
        0++;
        // getPieceById@14885
        var p2 = this.editor.getPieceById(id);
        if (p2 != null) {
          // linkPiece@14987
          p.linkPiece(p2, null);
          // linkPiece@14987
          p2.linkPiece(p, null);
        }
      }
    }
    // checkValidPos@14881
    this.editor.checkValidPos(pieces, null);
  }

  function update() {
    var actions = new hl.types.ArrayObj@45();
    // getPieces@14867
    // iterator@2584
    var p = this.editor.getPieces(null).iterator();
    while (p.hasNext()) {
      p = p.next();
      // get@2580
      var d = this.pieces.get(p.id);
      if (d == null) {
        // fromEditorPiece@15205
        var hp = fromEditorPiece(p);
        // push@64
        // set@2579
        this.pieces.set(p.id, hp);
      }
    }
    // getPieces@14867
    // iterator@2584
    p = this.editor.getPieces(null).iterator();
    while (p.hasNext()) {
      p = p.next();
      // fromEditorPiece@15205
      var a = fromEditorPiece(p);
      // get@2580
      var b = this.pieces.get(p.id);
      // comparePieces@15174
      if (!this.comparePieces(a, b)) {
        // push@64
        // set@2579
        this.pieces.set(p.id, a);
      }
    }
    if (this.pieces == null) {
    } else {
      if (this.pieces. == null) {
        this.pieces. = this.pieces;
      }
    }
    while (reg17.keys().hasNext()) {
      var id = reg17.keys().next();
      d = this.pieces.get(id);
      // get_id@15195
      // getPieceById@14885
      p = this.editor.getPieceById(d.get_id());
      if (p == null) {
        // push@64
        // remove@2582
      }
    }
    // get_decals@14821
    // iterator@2584
    d = this.editor.get_decals().iterator();
    while (d.hasNext()) {
      d = d.next();
      // get@2580
      var hd = this.decals.get(d.id);
      if (hd == null) {
        // fromEditorDecal@15214
        hd = fromEditorDecal(d);
        // push@64
        // set@2579
        this.decals.set(d.id, hd);
      }
    }
    // get_decals@14821
    // iterator@2584
    d = this.editor.get_decals().iterator();
    while (d.hasNext()) {
      d = d.next();
      // fromEditorDecal@15214
      a = fromEditorDecal(d);
      // get@2580
      b = this.decals.get(d.id);
      // compareDecals@15186
      if (!this.compareDecals(a, b)) {
        // push@64
        // set@2579
        this.decals.set(d.id, a);
      }
    }
    if (this.decals == null) {
    } else {
      if (this.decals. == null) {
        this.decals. = this.decals;
      }
    }
    while (reg17.keys().hasNext()) {
      id = reg17.keys().next();
      hd = this.decals.get(id);
      // get_decals@14821
      // get_id@15207
      // get@2580
      d = this.editor.get_decals().get(hd.get_id());
      if (d == null) {
        // push@64
        // remove@2582
      }
    }
    // get_groups@14823
    // iterator@2584
    var g = this.editor.get_groups().iterator();
    while (g.hasNext()) {
      g = g.next();
      // get@2580
      var ids = this.groups.get(g.id);
      if (ids != null) {
        if (ids.length == g.pieces.length) {
          var toSet = false;
        }
      }
      toSet = true;
      if (!toSet) {
        while (g.pieces.length > 0) {
          if (g.pieces.length <= 0) {
            p = null;
          }
          p = g.pieces.array[0];
          0++;
          // indexOf@314
          if (0 > ids.indexOf(p.id, null)) {
            toSet = true;
            break;
          }
        }
      }
      if (toSet) {
        // alloc_bytes@14396
        // allocI32@53
        ids = allocI32(alloc_bytes(0), 0);
        while (g.pieces.length > 0) {
          if (g.pieces.length <= 0) {
            p = null;
          }
          p = g.pieces.array[0];
          0++;
          // push@302
        }
        // push@64
        // set@2579
        this.groups.set(g.id, ids);
      }
    }
    if (this.groups == null) {
    } else {
      if (this.groups. == null) {
        this.groups. = this.groups;
      }
    }
    while (reg17.keys().hasNext()) {
      id = reg17.keys().next();
      ids = this.groups.get(id);
      // get_groups@14823
      // get@2580
      var g2 = this.editor.get_groups().get(id);
      if (g2 == null) {
        // push@64
        // remove@2582
      }
    }
    if (actions.length > 0) {
      // addLog@15164
      this.addLog(actions);
    }
  }

  function breakGroup(_: Int) {
    // get_groups@14823
    // get@2580
    if (this.editor.get_groups().get(id) != null) {
      this.editor.get_groups().get(id).id = null;
    }
    // get_groups@14823
    // remove@2582
    // remove@2582
  }

  function addGroup(ids: Int, _: hl.types.ArrayBytes_Int) {
    // alloc_array@333
    // <none>@334
    var pieces = <none>(alloc_array([missing expr], 0));
    while (ids.length > 0) {
      if (ids.length <= 0) {
        var i = 0;
      }
      i = ids.bytes[0 << 2];
      0++;
      // getPieceById@14885
      // push@64
    }
    // newGroup@14844
    var g = this.editor.newGroup(id, pieces);
    // get_groups@14823
    // set@2579
    this.editor.get_groups().set(id, g);
    // set_selectedGroup@14827
    // set@2579
    this.groups.set(id, ids);
  }

  function removePiece(_: ui.input.editor.HistoryPiece) {
    // get_id@15195
    // getPieceById@14885
    // removePiece@14866
    this.editor.removePiece(this.editor.getPieceById(p.get_id()));
    // get_id@15195
    // remove@2582
  }

  function addPiece(_: ui.input.editor.HistoryPiece): ui.input.editor.ShipPiece {
    // addPieceFromData@15290
    var piece = addPieceFromData(this.editor.model, this.editor, p.data, p.item, p.module);
    // set@2579
    this.pieces.set(piece.id, p);
    return piece;
  }

  function updatePiece(prev: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): ui.input.editor.ShipPiece {
    // get_id@15195
    // getPieceById@14885
    var piece = this.editor.getPieceById(curr.get_id());
    // get_rotation@15197
    if (curr.get_rotation() != null) {
      // get_rotation@15197
      // get_rotation@15197
      // get_rotation@15197
      // setRotation@15029
      piece.setRotation(curr.get_rotation().x, curr.get_rotation().y, curr.get_rotation().z);
    }
    // checkPieceMaterials@15177
    if (!this.checkPieceMaterials(curr, prev)) {
      // get_primaryColor@15201
      // set_primaryColor@14963
      // get_secondaryColor@15202
      // set_secondaryColor@14964
      // get_customMaterial@15203
      // setCustomMaterial@14931
      piece.setCustomMaterial(curr.get_customMaterial(), true);
      // syncColors@15327
      this.editor.ui.syncColors(false);
    }
    // checkPieceVariant@15176
    if (!this.checkPieceVariant(curr, prev)) {
      // get_variant@15200
      // swapVariant@14935
    }
    // checkPieceModule@15175
    if (!this.checkPieceModule(curr, prev)) {
      // setModuleSlot@14874
      this.editor.setModuleSlot(piece, curr.module);
    }
    // checkPiecePosition@15179
    if (!this.checkPiecePosition(curr, prev)) {
      // get_position@15196
      // setPosition@14967
      piece.setPosition(new h3d.VectorImpl@664(curr.get_position().x, curr.get_position().y, curr.get_position().z), false);
    }
    // checkPieceSubTranslation@15180
    if (!this.checkPieceSubTranslation(curr, prev)) {
      // get_subTranslation@15198
      if (curr.get_subTranslation() != null) {
      }
      // get_subTranslation@15198
      if (curr.get_subTranslation() != null) {
      }
      // get_subTranslation@15198
      if (curr.get_subTranslation() != null) {
      }
      // setSubTranslation@15015
      setSubTranslation(piece, null, null, null, null);
    }
    // checkPieceSubRotation@15181
    if (!this.checkPieceSubRotation(curr, prev)) {
      // get_subRotation@15199
      if (curr.get_subRotation() != null) {
      }
      // get_subRotation@15199
      if (curr.get_subRotation() != null) {
      }
      // get_subRotation@15199
      if (curr.get_subRotation() != null) {
      }
      // setSubRotation@15017
      piece.setSubRotation(null, null, null);
    }
    // checkPieceOptions@15178
    if (!this.checkPieceOptions(curr, prev)) {
      // get_options@15204
      if (curr.get_options() && 1 != 0) {
      }
      // get_options@15204
      if (curr.get_options() && 2 != 0) {
      }
      // get_options@15204
      if (curr.get_options() && 4 != 0) {
      }
      // setLocalFlip@15009
      piece.setLocalFlip({x: false, y: false, z: false});
      // get_options@15204
      if (curr.get_options() && 8 != 0) {
      }
      // set_horizontalInclination@15004
    }
    // checkPieceLinks@15182
    if (!this.checkPieceLinks(curr, prev)) {
      // copy@316
      piece.links = curr.data.links.copy();
    }
    // get_id@15195
    // set@2579
    this.pieces.set(curr.get_id(), curr);
    return piece;
  }

  function comparePieces(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // checkPieceVariant@15176
    if (!this.checkPieceVariant(a, b)) {
      return false;
    }
    // checkPieceModule@15175
    if (!this.checkPieceModule(a, b)) {
      return false;
    }
    // checkPieceMaterials@15177
    if (!this.checkPieceMaterials(a, b)) {
      return false;
    }
    // checkPieceOptions@15178
    if (!this.checkPieceOptions(a, b)) {
      return false;
    }
    // checkPiecePosition@15179
    if (!this.checkPiecePosition(a, b)) {
      return false;
    }
    // checkPieceSubTranslation@15180
    if (!this.checkPieceSubTranslation(a, b)) {
      return false;
    }
    // checkPieceSubRotation@15181
    if (!this.checkPieceSubRotation(a, b)) {
      return false;
    }
    // checkPieceLinks@15182
    if (!this.checkPieceLinks(a, b)) {
      return false;
    }
    return true;
  }

  function checkPieceModule(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // sameNullableItems@15224
    return sameNullableItems(a.module, b.module);
  }

  function checkPieceVariant(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // get_variant@15200
    // get_variant@15200
    if (a.get_variant() == b.get_variant()) {
    }
    return false;
  }

  function checkPieceMaterials(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // get_primaryColor@15201
    // get_primaryColor@15201
    if (a.get_primaryColor() == b.get_primaryColor()) {
      // get_secondaryColor@15202
      // get_secondaryColor@15202
      if (a.get_secondaryColor() == b.get_secondaryColor()) {
        // get_customMaterial@15203
        // get_customMaterial@15203
      }
    }
    if (a.get_customMaterial() == b.get_customMaterial()) {
    }
    return false;
  }

  function checkPieceOptions(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // get_options@15204
    // get_options@15204
    if (a.get_options() == b.get_options()) {
    }
    return false;
  }

  function checkPiecePosition(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    var epsilon = 0.1;
    // get_position@15196
    // get_position@15196
    // floatCompare@15194
    if (this.floatCompare(a.get_position().x, b.get_position().x, epsilon)) {
      // get_position@15196
      // get_position@15196
      // floatCompare@15194
      if (this.floatCompare(a.get_position().y, b.get_position().y, reg8)) {
        // get_position@15196
        // get_position@15196
        // floatCompare@15194
      }
    }
    if (this.floatCompare(a.get_position().z, b.get_position().z, reg10)) {
    }
    return false;
  }

  function checkPieceSubTranslation(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // get_subTranslation@15198
    if (a.get_subTranslation() != null) {
    }
    // get_subTranslation@15198
    if (b.get_subTranslation() != null) {
    }
    // floatCompare@15194
    if (this.floatCompare(null, null, null)) {
      // get_subTranslation@15198
      if (a.get_subTranslation() != null) {
      }
      // get_subTranslation@15198
      if (b.get_subTranslation() != null) {
      }
      // floatCompare@15194
    }
    if (false) {
      // get_subTranslation@15198
      if (a.get_subTranslation() != null) {
      }
      // get_subTranslation@15198
      if (b.get_subTranslation() != null) {
      }
      // floatCompare@15194
      return this.floatCompare(null, null, null);
    }
    return false;
  }

  function checkPieceSubRotation(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    // get_subRotation@15199
    if (a.get_subRotation() != null) {
    }
    // get_subRotation@15199
    if (b.get_subRotation() != null) {
    }
    // floatCompare@15194
    if (this.floatCompare(null, null, null)) {
      // get_subRotation@15199
      if (a.get_subRotation() != null) {
      }
      // get_subRotation@15199
      if (b.get_subRotation() != null) {
      }
      // floatCompare@15194
    }
    if (false) {
      // get_subRotation@15199
      if (a.get_subRotation() != null) {
      }
      // get_subRotation@15199
      if (b.get_subRotation() != null) {
      }
      // floatCompare@15194
      return this.floatCompare(null, null, null);
    }
    return false;
  }

  function checkPieceLinks(b: ui.input.editor.HistoryPiece, _: ui.input.editor.HistoryPiece): Bool {
    if (a.data.links.length != b.data.links.length) {
      return false;
    }
    while (a.data.links.length > 0) {
      if (a.data.links.length <= 0) {
        var id = 0;
      }
      id = a.data.links.bytes[0 << 2];
      0++;
      // indexOf@314
      if (0 > b.data.links.indexOf(id, null)) {
        return false;
      }
    }
    return true;
  }

  function removeDecal(_: ui.input.editor.HistoryDecal) {
    // get_decals@14821
    // get_id@15207
    // get@2580
    // removeDecal@14864
    this.editor.removeDecal(this.editor.get_decals().get(d.get_id()));
    // get_id@15207
    // remove@2582
  }

  function addDecal(_: ui.input.editor.HistoryDecal) {
    // addDecalFromData@15293
    var decal = this.editor.model.addDecalFromData(this.editor, d.data);
    // set@2579
    this.decals.set(decal.id, d);
  }

  function updateDecal(prev: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal) {
    // get_decals@14821
    // get_id@15207
    // get@2580
    var decal = this.editor.get_decals().get(curr.get_id());
    // checkDecalPosition@15187
    if (!this.checkDecalPosition(curr, prev)) {
      // get_position@15208
      // setPosition@15066
      decal.setPosition(new h3d.VectorImpl@664(curr.get_position().x, curr.get_position().y, curr.get_position().z));
    }
    // checkDecalRotation@15188
    if (!this.checkDecalRotation(curr, prev)) {
      // get_rotation@15209
      decal.rotation = curr.get_rotation();
    }
    // checkDecalNormal@15189
    if (!this.checkDecalNormal(curr, prev)) {
      decal.normal = new h3d.VectorImpl@664(curr.get_position().x, curr.get_position().y, curr.get_position().z);
    }
    // checkDecalScale@15190
    if (!this.checkDecalScale(curr, prev)) {
      // get_scale@15211
      // get_scale@15211
      // get_scale@15211
      // setScale@15070
      decal.setScale(curr.get_scale().x, curr.get_scale().y, curr.get_scale().z);
    }
    // checkDecalColor@15192
    if (!this.checkDecalColor(curr, prev)) {
      // get_color@15212
      // set_color@15084
    }
    // checkDecalAlpha@15191
    if (!this.checkDecalAlpha(curr, prev)) {
      decal.shader.albedoStrength__ = curr.alpha;
    }
    // checkDecalLayerIndex@15193
    if (!this.checkDecalLayerIndex(curr, prev)) {
      // get_layerIndex@15213
      // set_layerIndex@15061
    }
    // clearSelection@15313
    this.editor.ui.clearSelection();
    // get_id@15207
    // set@2579
    this.decals.set(curr.get_id(), curr);
  }

  function compareDecals(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // checkDecalPosition@15187
    if (!this.checkDecalPosition(a, b)) {
      return false;
    }
    // checkDecalRotation@15188
    if (!this.checkDecalRotation(a, b)) {
      return false;
    }
    // checkDecalNormal@15189
    if (!this.checkDecalNormal(a, b)) {
      return false;
    }
    // checkDecalScale@15190
    if (!this.checkDecalScale(a, b)) {
      return false;
    }
    // checkDecalAlpha@15191
    if (!this.checkDecalAlpha(a, b)) {
      return false;
    }
    // checkDecalColor@15192
    if (!this.checkDecalColor(a, b)) {
      return false;
    }
    // checkDecalLayerIndex@15193
    if (!this.checkDecalLayerIndex(a, b)) {
      return false;
    }
    return true;
  }

  function checkDecalPosition(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // get_position@15208
    // get_position@15208
    // floatCompare@15194
    if (this.floatCompare(a.get_position().x, b.get_position().x, null)) {
      // get_position@15208
      // get_position@15208
      // floatCompare@15194
      if (this.floatCompare(a.get_position().y, b.get_position().y, null)) {
        // get_position@15208
        // get_position@15208
        // floatCompare@15194
      }
    }
    if (this.floatCompare(a.get_position().z, b.get_position().z, null)) {
    }
    return false;
  }

  function checkDecalRotation(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // get_rotation@15209
    // get_rotation@15209
    // floatCompare@15194
    return this.floatCompare(a.get_rotation(), b.get_rotation(), null);
  }

  function checkDecalNormal(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // get_normal@15210
    // get_normal@15210
    // floatCompare@15194
    if (this.floatCompare(a.get_normal().x, b.get_normal().x, null)) {
      // get_normal@15210
      // get_normal@15210
      // floatCompare@15194
      if (this.floatCompare(a.get_normal().y, b.get_normal().y, null)) {
        // get_normal@15210
        // get_normal@15210
        // floatCompare@15194
      }
    }
    if (this.floatCompare(a.get_normal().z, b.get_normal().z, null)) {
    }
    return false;
  }

  function checkDecalScale(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // get_scale@15211
    // get_scale@15211
    // floatCompare@15194
    if (this.floatCompare(a.get_scale().x, b.get_scale().x, null)) {
      // get_scale@15211
      // get_scale@15211
      // floatCompare@15194
      if (this.floatCompare(a.get_scale().y, b.get_scale().y, null)) {
        // get_scale@15211
        // get_scale@15211
        // floatCompare@15194
      }
    }
    if (this.floatCompare(a.get_scale().z, b.get_scale().z, null)) {
    }
    return false;
  }

  function checkDecalAlpha(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // floatCompare@15194
    return this.floatCompare(a.alpha, b.alpha, null);
  }

  function checkDecalColor(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // get_color@15212
    // get_color@15212
    if (a.get_color() == b.get_color()) {
    }
    return false;
  }

  function checkDecalLayerIndex(b: ui.input.editor.HistoryDecal, _: ui.input.editor.HistoryDecal): Bool {
    // get_layerIndex@15213
    // get_layerIndex@15213
    if (a.get_layerIndex() == b.get_layerIndex()) {
    }
    return false;
  }

  function floatCompare(y: Float, epsilon: Float, _: other): Bool {
    epsilon = if (epsilon == null) {
      0.001;
    } else {
      epsilon;
    };
    return false;
  }
}

class ui.input.editor.$HistoryPiece extends hl.Class {

  dynamic function fromEditorPiece(): ui.input.editor.HistoryPiece {
    var h = new ui.input.editor.HistoryPiece@2974();
    // getData@15034
    h.data = p.getData();
    h.item = p.item;
    h.module = p.module;
    return h;
  }

  dynamic function __constructor__() {}
}

class ui.input.editor.HistoryPiece {
  var data: st.dat.Piece;
  var item: st.ItemBase;
  var module: st.ItemBase;

  static function fromEditorPiece(p: ui.input.editor.ShipPiece): ui.input.editor.HistoryPiece {
    var h = new ui.input.editor.HistoryPiece@2974();
    // getData@15034
    h.data = p.getData();
    h.item = p.item;
    h.module = p.module;
    return h;
  }

  static function __constructor__(_: ui.input.editor.HistoryPiece) {}

  function get_id(): Int {
    return this.data.id;
  }

  function get_position(): other {
    return this.data.position;
  }

  function get_rotation(): other {
    return this.data.rotation;
  }

  function get_subTranslation(): other {
    return this.data.subTranslation;
  }

  function get_subRotation(): other {
    return this.data.subRotation;
  }

  function get_variant(): Int {
    return this.data.variant;
  }

  function get_primaryColor(): Int {
    return this.data.primaryColor;
  }

  function get_secondaryColor(): Int {
    return this.data.secondaryColor;
  }

  function get_customMaterial(): <none> {
    // get@2123
    if (get(this.data.customMaterial) != null) {
      return get(this.data.customMaterial).id;
    }
    return null;
  }

  function get_options(): Int {
    return this.data.options;
  }
}

class ui.input.editor.$HistoryDecal extends hl.Class {

  dynamic function __constructor__() {}

  dynamic function fromEditorDecal(): ui.input.editor.HistoryDecal {
    var h = new ui.input.editor.HistoryDecal@2977();
    // getData@15090
    h.data = d.getData();
    h.alpha = d.shader.albedoStrength__;
    return h;
  }
}

class ui.input.editor.HistoryDecal {
  var data: st.dat.Decal;
  var alpha: Float;

  static function __constructor__(_: ui.input.editor.HistoryDecal) {}

  static function fromEditorDecal(d: ui.input.editor.Decal): ui.input.editor.HistoryDecal {
    var h = new ui.input.editor.HistoryDecal@2977();
    // getData@15090
    h.data = d.getData();
    h.alpha = d.shader.albedoStrength__;
    return h;
  }

  function get_id(): Int {
    return this.data.id;
  }

  function get_position(): other {
    return this.data.position;
  }

  function get_rotation(): Float {
    return this.data.rotation.z;
  }

  function get_normal(): other {
    return this.data.normal;
  }

  function get_scale(): other {
    return this.data.scale;
  }

  function get_color(): Int {
    return this.data.color;
  }

  function get_layerIndex(): Int {
    return this.data.layerIndex;
  }
}

class ui.input.editor.$ActionKind extends hl.Enum {

  dynamic function UpdatePiece(_: ui.input.editor.HistoryPiece): other {
    return UpdatePiece(reg0, reg1);
  }

  dynamic function SetGroup(_: hl.types.ArrayBytes_Int): other {
    return SetGroup(reg0, reg1);
  }

  dynamic function BreakGroup(_: hl.types.ArrayBytes_Int): other {
    return BreakGroup(reg0, reg1);
  }

  dynamic function CreatePiece(): other {
    return CreatePiece(reg0);
  }

  dynamic function CreateDecal(): other {
    return CreateDecal(reg0);
  }

  dynamic function RemovePiece(): other {
    return RemovePiece(reg0);
  }

  dynamic function UpdateDecal(_: ui.input.editor.HistoryDecal): other {
    return UpdateDecal(reg0, reg1);
  }

  dynamic function RemoveDecal(): other {
    return RemoveDecal(reg0);
  }
}

class ui.input.editor.$History extends hl.Class {

  dynamic function sameNullableItems(b: st.ItemBase): Bool {
    if (a == null) {
    }
    if (b == null) {
    }
    if (false != false) {
      return false;
    }
    if (a == null) {
      return true;
    }
    return a.inf(b);
  }

  dynamic function __constructor__(_: ui.input.editor.EditorController) {
    this.decals = new haxe.ds.IntMap@344();
    this.groups = new haxe.ds.IntMap@344();
    this.pieces = new haxe.ds.IntMap@344();
    this.index = -1;
    // alloc_array@333
    // <none>@334
    this.logs = <none>(alloc_array([missing expr], 0));
    this.editor = editor;
    // init@15163
    this.init();
  }
}

