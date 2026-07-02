// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$MaterialSetup extends hl.Class {
  var current: h3d.mat.MaterialSetup;

  dynamic function __constructor__(_: <none>) {
    if (this.database == null) {
      this.database = new h3d.mat.MaterialDatabase@5105();
    }
    this.name = name;
  }
}

class h3d.mat.MaterialSetup {
  var name: <none>;
  var displayName: <none>;
  var database: h3d.mat.MaterialDatabase;
  var emptyMat: h3d.mat.Material;
  static var current: h3d.mat.MaterialSetup;

  static function __constructor__(name: h3d.mat.MaterialSetup, _: <none>) {
    if (this.database == null) {
      this.database = new h3d.mat.MaterialDatabase@5105();
    }
    this.name = name;
  }

  function createRenderer(): h3d.scene.Renderer {
    return new h3d.scene.fwd.Renderer@17061();
  }

  function createLightSystem(): h3d.scene.LightSystem {
    return new h3d.scene.fwd.LightSystem@17067();
  }

  function createMaterial(): h3d.mat.Material {
    return new h3d.mat.Material@722(null);
  }

  function getDefaults(_: <none>): Dynamic {
    if (this.emptyMat == null) {
      this.emptyMat = this.createMaterial();
    }
    return this.emptyMat.props(kind);
  }

  function loadMaterialProps(_: h3d.mat.Material): Dynamic {
    // loadMatProps@24703
    return this.database.loadMatProps(material, this);
  }

  function saveMaterialProps(defaultProps: h3d.mat.Material, _: Dynamic) {
    // saveMatProps@24704
    this.database.saveMatProps(material, this, defaultProps);
  }

  function customMeshInit(_: h3d.scene.Mesh) {}
}

