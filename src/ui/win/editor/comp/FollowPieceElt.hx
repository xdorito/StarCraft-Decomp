// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.$FollowPieceElt extends hl.Class {
  var ref: domkit.CompFollowPieceElt;

  dynamic function __constructor__(icon: st.ItemBase, p: <none>, parent: ui.input.editor.ShipPiece, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.piece = p;
    this.icon = null;
    this.item = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("follow-piece-elt", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("follow-piece-elt", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = icon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "item"});
    this.item = tmp.obj;
    this.followObj = p.obj;
    if (it != null) {
    }
    // set_visible@3102
    if (icon != null) {
    }
    // set_visible@3102
    // syncPosition@15722
    this.syncPosition();
    // applyStyle@8359
    this.applyStyle(this);
  }
}

class ui.win.editor.comp.FollowPieceElt extends ui.comp.Element {
  var followObj: h3d.scene.Object;
  var piece: ui.input.editor.ShipPiece;
  var icon: ui.comp.Icon;
  var item: ui.comp.ItemIcon;
  static var ref: domkit.CompFollowPieceElt;

  static function __constructor__(it: ui.win.editor.comp.FollowPieceElt, icon: st.ItemBase, p: <none>, parent: ui.input.editor.ShipPiece, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.piece = p;
    this.icon = null;
    this.item = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("follow-piece-elt", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("follow-piece-elt", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = icon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "item"});
    this.item = tmp.obj;
    this.followObj = p.obj;
    if (it != null) {
    }
    // set_visible@3102
    if (icon != null) {
    }
    // set_visible@3102
    // syncPosition@15722
    this.syncPosition();
    // applyStyle@8359
    this.applyStyle(this);
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    // syncPosition@15722
    this.syncPosition();
  }

  function syncPosition() {
    // get_game@8357
    var screenWidth = this.get_game().s2d.width;
    // get_game@8357
    var screenHeight = this.get_game().s2d.height;
    // getBounds@3903
    var center.x = this.followObj.getBounds(null, null).xMin + this.followObj.getBounds(null, null).xMax * 0.5;
    var center.y = this.followObj.getBounds(null, null).yMin + this.followObj.getBounds(null, null).yMax * 0.5;
    var center.z = this.followObj.getBounds(null, null).zMin + this.followObj.getBounds(null, null).zMax * 0.5;
    // get_game@8357
    // project@4135
    var p = project(this.get_game().s3d.camera, center.x, center.y, center.z, screenWidth, screenHeight, null, null);
    // getSize@3090
    var size = this.getSize(null);
    this.posChanged = true;
    this.x = p.x - size.xMax - size.xMin * 0.5;
    this.posChanged = true;
    this.y = p.y - size.yMax - size.yMin * 0.5;
  }

  function setItem(_: st.ItemBase) {
    // set@14115
    this.item.set(it);
    if (it != null) {
    }
    // set_visible@3102
  }

  function hideItem(_: Bool) {
    // set_visible@3102
  }

  function hasItem(_: st.ItemBase): other {
    if (this.item.cur != null) {
      return this.item.cur.inf(i);
    }
    return null;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.FollowPieceElt {
  return new ui.win.editor.comp.FollowPieceElt@12647(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

