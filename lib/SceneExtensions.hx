// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.SceneExtensions {

  static function getSystemMatrix(o: h3d.scene.Object): h3d.MatrixImpl {
    // getAbsPos@3919
    // clone@4182
    var m = o.getAbsPos().clone();
    // getScene@3918
    var s3d = o.getScene();
    if (s3d != null) {
      m._41 = m._41 - s3d.x;
      m._42 = m._42 - s3d.y;
      m._43 = m._43 - s3d.z;
    }
    return m;
  }

  static function getSystemPos(o: h3d.scene.Object): h3d.VectorImpl {
    // getAbsPos@3919
    var p = new h3d.VectorImpl@664(0, 0, 0);
    p.x = o.getAbsPos()._41;
    p.y = o.getAbsPos()._42;
    p.z = o.getAbsPos()._43;
    // getScene@3918
    var s3d = o.getScene();
    if (s3d == null) {
      return p;
    }
    return new h3d.VectorImpl@664(p.x - s3d.x, p.y - s3d.y, p.z - s3d.z);
  }

  static function toScenePos(s3d: h3d.scene.Scene, p: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(p.x + s3d.x, p.y + s3d.y, p.z + s3d.z);
  }

  static function toSystemPos(s3d: h3d.scene.Scene, p: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(p.x - s3d.x, p.y - s3d.y, p.z - s3d.z);
  }
}

