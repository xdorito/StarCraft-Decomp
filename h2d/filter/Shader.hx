// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Shader extends hl.Class {

  dynamic function __constructor__(textureParam: h3d.shader.ScreenShader, _: <none>) {
    if (textureParam == null) {
    }
    // __constructor__@3853
    __constructor__(this);
    var found = false;
    while (shader.shader.data.vars.length > 0) {
      if (shader.shader.data.vars.length <= 0) {
        var v = null;
      }
      v = shader.shader.data.vars.array[0];
      0++;
      if (v.name == "texture") {
        if (v.kind != [unknown enum variant]) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown(string(shader) + "." + "texture" + " should a shader parameter (@param)")
        }
        found = true;
        break;
      }
    }
    if (!found) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Shader does not have '" + "texture" + "' variable")
    }
    this.textureParam = "texture";
    this.pass = new h3d.pass.ScreenFx@972(shader, null);
  }
}

class h2d.filter.Shader extends h2d.filter.Filter {
  var pass: h3d.pass.ScreenFx;
  var nearest: Bool;
  var textureParam: <none>;

  static function __constructor__(shader: h2d.filter.Shader, textureParam: h3d.shader.ScreenShader, _: <none>) {
    if (textureParam == null) {
    }
    // __constructor__@3853
    __constructor__(this);
    var found = false;
    while (shader.shader.data.vars.length > 0) {
      if (shader.shader.data.vars.length <= 0) {
        var v = null;
      }
      v = shader.shader.data.vars.array[0];
      0++;
      if (v.name == "texture") {
        if (v.kind != [unknown enum variant]) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown(string(shader) + "." + "texture" + " should a shader parameter (@param)")
        }
        found = true;
        break;
      }
    }
    if (!found) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Shader does not have '" + "texture" + "' variable")
    }
    this.textureParam = "texture";
    this.pass = new h3d.pass.ScreenFx@972(shader, null);
  }

  function get_shader(): h3d.shader.ScreenShader {
    return this.pass.shader;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    // allocTileTarget@3743
    var out = allocTileTarget(ctx.textures, "shaderTmp", t, null, null);
    // pushTarget@2552
    pushTarget(ctx.engine, out, null, null, null);
    // get_shader@27086
    // __add__@21
    // setField@15989
    setField(this.get_shader(), this.textureParam + "__", t.innerTex);
    if (this.nearest) {
      // set_filter@2623
    }
    // render@6564
    this.pass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // fromTexture@8488
    return fromTexture(out);
  }
}

