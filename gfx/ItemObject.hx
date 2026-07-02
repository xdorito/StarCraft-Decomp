// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.ItemObject extends h3d.scene.Object {

  static function __constructor__(item: gfx.ItemObject, path: st.ItemBase, keepFX: <none>, parent: other, _: h3d.scene.Object) {
    if (keepFX == null) {
    }
    // __constructor__@3962
    __constructor__(this, parent);
    // getInfo@6670
    var inf = item.getInfo();
    if (path == null) {
      path = inf.visual.model;
    }
    if (path == null) {
      // loadCache@11798
      path = get_loader().loadCache("prefabs/MissingModelPlaceholder.prefab", hrt.prefab.$Resource).entry.<field10>();
    }
    // load@14468
    var model = load(path);
    // createObjectFromModel@11780
    var obj = createObjectFromModel(model);
    // addChild@3909
    this.addChild(obj);
    // get_extension@3432
    if (model.entry.get_extension() == "prefab") {
      // toPrefab@11790
    }
    // cleanPreviewObject@21617
    cleanPreviewObject(obj, null, false);
    // textureFromCDB@21120
    var grad = textureFromCDB(inf.visual.gradient, 64);
    // textureFromCDB@21120
    var gradA = textureFromCDB(inf.visual.gradientA, 64);
    // textureFromCDB@21120
    var gradB = textureFromCDB(inf.visual.gradientB, 64);
    if (grad == null) {
      if (gradA == null) {
      }
    }
    if (gradB != null) {
      while (obj.children(null, null).length > 0) {
        if (obj.children(null, null).length <= 0) {
          var m = null;
        }
        m = obj.children(null, null).array[0];
        0++;
        while (m.passes.shaders != m.passes.parentShaders) {
          var sh = m.passes.shaders.s;
          // check@14
          if (hrt.shader.$GradientMap.check(sh)) {
            var gr = sh;
          }
          gr = null;
          if (gr != null) {
            if (grad != null) {
              gr.gradient__ = grad;
            }
          }
          // check@14
          if (hxsl.$DynamicShader.check(sh)) {
            sh = sh;
          }
          sh = null;
          if (sh != null) {
            if (gradA != null) {
              // setVariable@21659
            }
            if (gradB != null) {
              // setVariable@21659
            }
          }
        }
      }
    }
    var texturePath = inf.visual.texture;
    if (texturePath == "") {
      texturePath = null;
    }
    if (texturePath != null) {
      // load@14468
      // toTexture@11785
      var texture = load(texturePath).toTexture();
      while (obj.children(null, null).length > 0) {
        if (obj.children(null, null).length <= 0) {
          var material = null;
        }
        material = obj.children(null, null).array[0];
        0++;
        while (material.passes.shaders != material.passes.parentShaders) {
          var shader = material.passes.shaders.s;
          // check@14
          if (hxsl.$DynamicShader.check(shader)) {
            var texShader = shader;
          }
          texShader = null;
          if (texShader != null) {
            // setVariable@21659
          }
        }
      }
    }
  }
}

