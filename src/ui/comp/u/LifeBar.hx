// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.u.LifeBar extends ui.comp.BaseElement {
  var PREVIEW_DELAY: Float;
  var unit: ent.Unit;
  var receivedDamages: hl.types.ArrayObj;
  var currHull: Float;
  var lifeBar: ui.comp.ProgressBar;
  static var ref: domkit.CompLifeBar;

  static function __constructor__(unit: ui.comp.u.LifeBar, parent: ent.Unit, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.receivedDamages = <none>(alloc_array([missing expr], 0));
    this.PREVIEW_DELAY = 0.5;
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.lifeBar = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("life-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("life-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lifeBar";
    new dynobj@10325()["id"] = "lifeBar";
    // createNew@3842
    var tmp1 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lifeBar = tmp1.obj;
    // getMaxHull@8870
    // set_max@8688
    // set_maxPreview@8691
    // set_value@8689
    this.currHull = unit.hull;
  }

  function sync(_: h2d.RenderContext) {
    if (this.unit != null) {
      // get_game@8357
      var t = this.get_game().state.time;
      if (this.currHull != this.unit.hull) {
        var diff = this.currHull - this.unit.hull;
        // push@64
        this.currHull = this.unit.hull;
      }
      var damageHull = this.unit.hull;
      var previewHull = 0;
      var i = this.receivedDamages.length;
      while (i > 0) {
        reg12--;
        if (this.receivedDamages.length <= reg12) {
          var dmg = null;
        }
        dmg = this.receivedDamages.array[reg12];
        var a = 0;
        a = 1;
        a = 1 - t - dmg.time / this.PREVIEW_DELAY * 2 * 2;
        // remove@74
        previewHull = previewHull + dmg.damage * a;
      }
      // set_value@8689
      // set_preview@8690
    }
    // sync@8362
    this.sync(ctx);
  }
}

class ui.comp.u.$LifeBar extends hl.Class {
  var ref: domkit.CompLifeBar;

  dynamic function __constructor__(parent: ent.Unit, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.receivedDamages = <none>(alloc_array([missing expr], 0));
    this.PREVIEW_DELAY = 0.5;
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.lifeBar = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("life-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("life-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lifeBar";
    new dynobj@10325()["id"] = "lifeBar";
    // createNew@3842
    var tmp1 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lifeBar = tmp1.obj;
    // getMaxHull@8870
    // set_max@8688
    // set_maxPreview@8691
    // set_value@8689
    this.currHull = unit.hull;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.u.LifeBar {
  return new ui.comp.u.LifeBar@2292(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

