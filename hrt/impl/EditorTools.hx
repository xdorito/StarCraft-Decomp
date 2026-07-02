// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$EditorIcon extends hl.Class {

  dynamic function __constructor__(parent: h3d.mat.Texture, category: h3d.scene.Object, _: other) {
    this.scaleWithParent = false;
    // __constructor__@31409
    __constructor__(this, tile, parent);
    this.flags = this.flags && 1024 ^ -1;
    this.category = category;
    // set_castShadows@4571
  }
}

class hrt.impl.$Editor2DIcon extends hl.Class {

  dynamic function __constructor__(parent: h3d.scene.Object, texture: h2d.Object, category: h3d.mat.Texture, _: other) {
    // __constructor__@11056
    __constructor__(this, obj, parent);
    this.horizontalAlign = [unknown enum variant];
    this.followVisibility = true;
    var ico = new h2d.Bitmap@1107([missing expr], this);
    this.category = category;
  }
}

class hrt.impl.EditorIcon extends hrt.prefab.l3d.BillboardObj {
  var scaleWithParent: Bool;
  var category: other;

  static function __constructor__(tile: hrt.impl.EditorIcon, parent: h3d.mat.Texture, category: h3d.scene.Object, _: other) {
    this.scaleWithParent = false;
    // __constructor__@31409
    __constructor__(this, tile, parent);
    this.flags = this.flags && 1024 ^ -1;
    this.category = category;
    // set_castShadows@4571
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@31414
    this.sync(ctx);
  }

  function getLocalCollider(): h3d.col.Collider {
    return new h3d.col.Sphere@953(0, 0, 0, this.billboardScale / 2);
  }

  function calcAbsPos() {
    // identity@4147
    this.absPos.identity();
    this.absPos._41 = this.x;
    this.absPos._42 = this.y;
    this.absPos._41 = this.z;
    if (this.parent != null) {
      this.absPos._41 = this.absPos._41 + this.parent.absPos._41;
      this.absPos._42 = this.absPos._42 + this.parent.absPos._42;
      this.absPos._43 = this.absPos._43 + this.parent.absPos._43;
    }
    if (this.invPos != null) {
      this.invPos._44 = 0;
    }
  }
}

class hrt.impl.Editor2DIcon extends h2d.ObjectFollower {
  var category: other;

  static function __constructor__(obj: hrt.impl.Editor2DIcon, parent: h3d.scene.Object, texture: h2d.Object, category: h3d.mat.Texture, _: other) {
    // __constructor__@11056
    __constructor__(this, obj, parent);
    this.horizontalAlign = [unknown enum variant];
    this.followVisibility = true;
    var ico = new h2d.Bitmap@1107([missing expr], this);
    this.category = category;
  }

  function sync(_: h2d.RenderContext) {
    // sync@11054
    this.sync(ctx);
  }
}

