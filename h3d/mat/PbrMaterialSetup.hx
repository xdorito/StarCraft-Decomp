// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$PbrMaterialSetup extends hl.Class {

  dynamic function set() {
    h3d.mat.$MaterialSetup.current = new h3d.mat.PbrMaterialSetup@21784(null);
  }

  dynamic function __constructor__(_: <none>) {
    if (name == null) {
    }
    // __constructor__@24706
    __constructor__(this, "PBR");
  }
}

class h3d.mat.PbrMaterialSetup extends h3d.mat.MaterialSetup {

  static function set() {
    h3d.mat.$MaterialSetup.current = new h3d.mat.PbrMaterialSetup@21784(null);
  }

  static function __constructor__(name: h3d.mat.PbrMaterialSetup, _: <none>) {
    if (name == null) {
    }
    // __constructor__@24706
    __constructor__(this, "PBR");
  }

  function createRenderer(): h3d.scene.Renderer {
    return new h3d.scene.pbr.Renderer@10384(getDefault());
  }

  function createLightSystem(): h3d.scene.LightSystem {
    return new h3d.scene.pbr.LightSystem@18517();
  }

  function createMaterial(): h3d.mat.Material {
    return new h3d.mat.PbrMaterial@21690(null);
  }

  function gloss(): Bool {
    return true;
  }
}

