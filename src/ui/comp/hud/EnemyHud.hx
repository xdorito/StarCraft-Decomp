// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.$EnemyHud extends hl.Class {
  var ref: domkit.CompEnemyHud;

  dynamic function __constructor__(enemy: <none>, offset: ent.Enemy, parent: other, _: h2d.Object) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    // __constructor__@19691
    __constructor__(this, null, strName, enemy, offset, parent);
    this.debugTxt = null;
    this.targetTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("enemy-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("enemy-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "debugTxt";
    new dynobj@10325()["id"] = "debugTxt";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.debugTxt = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "targetTxt";
    new dynobj@10325()["id"] = "targetTxt";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.targetTxt = tmp.obj;
  }
}

class ui.comp.hud.EnemyHud extends ui.comp.hud.SpaceObjectHud {
  var debugTxt: ui.comp.FmtText;
  var targetTxt: ui.comp.FmtText;
  static var ref: domkit.CompEnemyHud;

  static function __constructor__(strName: ui.comp.hud.EnemyHud, enemy: <none>, offset: ent.Enemy, parent: other, _: h2d.Object) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    // __constructor__@19691
    __constructor__(this, null, strName, enemy, offset, parent);
    this.debugTxt = null;
    this.targetTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("enemy-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("enemy-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "debugTxt";
    new dynobj@10325()["id"] = "debugTxt";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.debugTxt = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "targetTxt";
    new dynobj@10325()["id"] = "targetTxt";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.targetTxt = tmp.obj;
  }

  function get_enemy(): ent.Enemy {
    // check@14
    if (ent.$Enemy.check(this.obj)) {
    }
    return null;
  }

  function sync(_: h2d.RenderContext) {
    // sync@19703
    this.sync(ctx);
    // check@14
    if (ent.$Enemy.check(this.obj)) {
    }
    // string@388
    // __add__@21
    // __add__@21
    // check@14
    if (ent.$Enemy.check(this.obj)) {
    }
    // toString@5486
    // __add__@21
    // __add__@21
    // check@14
    if (ent.$Enemy.check(this.obj)) {
    }
    if (null.group == null) {
    }
    // __add__@21
    // set_text@8414
    // check@14
    if (ent.$Enemy.check(this.obj)) {
    }
    if (null._targetLock != null) {
      // check@14
      if (ent.$Enemy.check(this.obj)) {
      }
      // toString@5486
    }
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.EnemyHud {
  return new ui.comp.hud.EnemyHud@14914(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

