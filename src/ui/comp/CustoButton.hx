// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.CustoButton extends ui.comp.Button {
  var custo: other;
  var portrait: h2d.Bitmap;
  static var ref: domkit.CompCustoButton;

  static function __constructor__(custo: ui.comp.CustoButton, parent: other, _: h2d.Object) {
    // getBackgroundTile@13794
    var tile = this.getBackgroundTile(custo);
    // __constructor__@10295
    __constructor__(this, null, null, tile, parent);
    this.portrait = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("custo-button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("custo-button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "portrait"});
    this.portrait = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("dynamic-background", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "border"});
    // set_custo@13796
  }

  function getBackgroundTile(_: other): h2d.Tile {
    if (custo != null) {
      if (custo.constructorIndex == 2) {
        var k = custo.0;
        // get@532
        if ($Data.custo.byId.get(k).group == 5) {
          // loadCache@11798
          // toTile@7803
          return get_loader().loadCache("ui/comps/Backgrounds/AppearenceSelectorBackgroundTrail.png", hxd.res.$Image).toTile();
        }
      }
    }
    // loadCache@11798
    // toTile@7803
    return get_loader().loadCache("ui/comps/Backgrounds/AppearenceSelectorBackground.png", hxd.res.$Image).toTile();
  }

  function set_isIcon(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("icon", b);
    // set_isIcon@10294
    return this.set_isIcon(b);
  }

  function set_custo(_: other): other {
    if (this.custo == c) {
      return this.custo;
    }
    if (c.constructorIndex == 2) {
      var k = c.0;
      // get@532
      var inf = $Data.custo.byId.get(k);
      if (inf.group != 0) {
        if (inf.group != 5) {
          return this.custo;
        }
      }
      if (inf.group == 5) {
        // getTrailTile@13797
      } else {
        // getCusto@21705
      }
      // set_tile@10266
      this.custo = c;
    } else {
      // getCusto@21705
      // set_tile@10266
    }
    return this.custo;
  }

  function getTrailTile(_: <none>): h2d.Tile {
    if ("Thruster1" == null) {
    } else {
      // getCache@17608
    }
    new dynobj@10325()["item"] = getCache("Thruster1");
    new dynobj@10325()["trailKind"] = k;
    new dynobj@10325()["yaw"] = -110;
    new dynobj@10325()["camDist"] = 8;
    new dynobj@10325()["objectOffset"] = new h3d.VectorImpl@664(8, 0, 0);
    new dynobj@10325()["keepFx"] = true;
    new dynobj@10325()["rotationMode"] = [unknown enum variant];
    var data = new dynobj@10325();
    // getTile@15699
    return getTile(data);
  }
}

class ui.comp.$Custo extends hl.Enum {

  dynamic function Haircut(_: Bool): other {
    return Haircut(reg0, reg1);
  }

  dynamic function Kind(): other {
    return Kind(reg0);
  }

  dynamic function Face(_: Bool, _: Int): other {
    return Face(reg0, reg1, reg2);
  }
}

class ui.comp.$CustoButton extends hl.Class {
  var ref: domkit.CompCustoButton;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // getBackgroundTile@13794
    var tile = this.getBackgroundTile(custo);
    // __constructor__@10295
    __constructor__(this, null, null, tile, parent);
    this.portrait = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("custo-button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("custo-button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "portrait"});
    this.portrait = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("dynamic-background", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "border"});
    // set_custo@13796
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.CustoButton {
  return new ui.comp.CustoButton@2274(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

