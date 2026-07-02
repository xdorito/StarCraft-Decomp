// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene._Trail.$TrailElement extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.scene.$Trail extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.pending = new h3d.scene._Trail.TrailElement@23566();
    this.materialData = new dynobj@10325();
    this.smoothness = 0.5;
    this.movementMax = 0.5;
    this.movementMin = 0.1;
    this.sizeEnd = 0;
    this.sizeStart = 4;
    this.angle = 0;
    this.duration = 0.5;
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
    this.dprim = new h3d.prim.DynamicPrimitive@23235(get_POS3D_NORMAL_UV());
    // __constructor__@4413
    __constructor__(this, this.dprim, null, parent);
    // getMaterialProps@30561
    // set_props@4298
    // set_dynamicParameters@3490
  }
}

// <failed to decompile class h3d.scene.Trail>

