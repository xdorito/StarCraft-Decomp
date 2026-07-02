// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.audio.$SoundObjectInfo extends hl.Class {
  var IS_ACTIVE: Bool;
  var ref: domkit.CompSoundObjectInfo;

  dynamic function fmt(): <none> {
    // string@388
    // htmlEscape@16268
    return htmlEscape(string(v), null);
  }

  dynamic function __constructor__(so: h3d.scene.Object, parent: shiro.audio.SoundObject, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@27167
      this.onClick = this.onClick;
    }
    this.elapsed = 0;
    // __constructor__@8355
    __constructor__(this, parent);
    this.s3d = s3d;
    this.so = so;
    this.eventId = null;
    this.params = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-object-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-object-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "eventId"});
    this.eventId = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("html-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "params"});
    this.params = tmp2.obj;
    // set_enableInteractive@8338
    // closure : <none>@27172
    this.interactive.onClick = this.<none>;
  }

  dynamic function formatParam(pinf: other, value: Dynamic): <none> {
    var formattedValue = if (pinf == null) {
      value;
    } else {
      // formatParam@8275
      formatParam(pinf, formattedValue);
    };
    // isOfType@387
    if (isOfType(formattedValue, hl.BaseType)) {
      // fmt@18094
      formattedValue = fmt(formattedValue);
    }
    var pval = formattedValue;
    // isOfType@387
    if (isOfType(pval, hl.BaseType)) {
      // fmt@18094
      pval = fmt(pval);
    }
    var pname = if (pinf == null) {
      // __add__@21
      "?" + pid;
    } else {
      if (pinf.paramId != null) {
      }
      pinf.id;
    };
    // __add__@21
    // __add__@21
    // fmt@27165
    if (formattedValue != pval) {
      // fmt@27165
      // __add__@21
    }
    // __add__@21
    // __add__@21
    return "" + pname + ": " + fmt(pval) + "";
  }
}

class shiro.audio.$SoundObjectInfoGroup extends hl.Class {
  var ref: domkit.CompSoundObjectInfoGroup;

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.soundObjectsInfos = <none>(alloc_array([missing expr], 0));
    // __constructor__@8355
    __constructor__(this, parent);
    this.groupTitle = null;
    this.count = null;
    this.params = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-object-info-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-object-info-group", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "groupTitle"});
    this.groupTitle = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "count"});
    this.count = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("html-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "params"});
    this.params = tmp4.obj;
  }
}

class shiro.audio.$SoundObjectInspector extends hl.Class {
  var CSS: hxd.res.Resource;
  var ref: domkit.CompSoundObjectInspector;

  dynamic function __constructor__(parent: h3d.scene.Object, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@27230
      this.onClick = this.onClick;
    }
    // alloc_array@333
    // <none>@334
    this.soGroupElts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.soElts = <none>(alloc_array([missing expr], 0));
    // __constructor__@8355
    __constructor__(this, parent);
    this.s3d = s3d;
    this.nbSoundObjects = null;
    this.globalParams = null;
    this.details = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-object-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-object-inspector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stats"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nbSoundObjects"});
    this.nbSoundObjects = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "global-params"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("html-text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "globalParams"});
    this.globalParams = tmp9.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "details";
    new dynobj@10325()["id"] = "details";
    // createNew@3842
    var tmp10 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.details = tmp10.obj;
  }
}

class shiro.audio.SoundObjectInfo extends h2d.Flow {
  var so: shiro.audio.SoundObject;
  var s3d: h3d.scene.Object;
  var elapsed: Float;
  var obj: h3d.scene.Mesh;
  var followTxt: h2d.Text;
  var eventId: h2d.Text;
  var params: h2d.HtmlText;
  var : other;
  static var IS_ACTIVE: Bool;
  static var ref: domkit.CompSoundObjectInfo;

  dynamic function onClick() {}

  static function fmt(v: Dynamic): <none> {
    // string@388
    // htmlEscape@16268
    return htmlEscape(string(v), null);
  }

  static function __constructor__(s3d: shiro.audio.SoundObjectInfo, so: h3d.scene.Object, parent: shiro.audio.SoundObject, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@27167
      this.onClick = this.onClick;
    }
    this.elapsed = 0;
    // __constructor__@8355
    __constructor__(this, parent);
    this.s3d = s3d;
    this.so = so;
    this.eventId = null;
    this.params = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-object-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-object-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "eventId"});
    this.eventId = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("html-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "params"});
    this.params = tmp2.obj;
    // set_enableInteractive@8338
    // closure : <none>@27172
    this.interactive.onClick = this.<none>;
  }

  static function formatParam(pid: <none>, pinf: other, value: Dynamic): <none> {
    var formattedValue = if (pinf == null) {
      value;
    } else {
      // formatParam@8275
      formatParam(pinf, formattedValue);
    };
    // isOfType@387
    if (isOfType(formattedValue, hl.BaseType)) {
      // fmt@18094
      formattedValue = fmt(formattedValue);
    }
    var pval = formattedValue;
    // isOfType@387
    if (isOfType(pval, hl.BaseType)) {
      // fmt@18094
      pval = fmt(pval);
    }
    var pname = if (pinf == null) {
      // __add__@21
      "?" + pid;
    } else {
      if (pinf.paramId != null) {
      }
      pinf.id;
    };
    // __add__@21
    // __add__@21
    // fmt@27165
    if (formattedValue != pval) {
      // fmt@27165
      // __add__@21
    }
    // __add__@21
    // __add__@21
    return "" + pname + ": " + fmt(pval) + "";
  }

  function sync(_: h2d.RenderContext) {
    // sync@8329
    this.sync(ctx);
    // toString@8252
    // studio_eventinstance_is_valid@27173
    if (studio_eventinstance_is_valid(this.so.inst)) {
      // studio_eventinstance_get_playback_state@27174
    }
    if (studio_eventinstance_get_playback_state(this.so.inst) == 2) {
      // removeDebugObj@27169
      this.removeDebugObj();
      // toggleClass@3797
      this.dom.toggleClass("inactive", true);
      // __add__@21
      this.elapsed = this.elapsed + ctx.elapsedTime;
      // isDown@15802
      if (!isDown(17)) {
        if (this.parent != null) {
          this.parent.visible(this);
        }
        return;
      }
    } else {
      if (this.so.attributes != null) {
        if (this.obj == null) {
          var spherePrim = new h3d.prim.Sphere@4977(null, null, null, null);
          spherePrim = new h3d.prim.Sphere@4977();
          this.obj = new h3d.scene.Mesh@794(spherePrim, null, this.s3d);
          if (this.obj.scaleX != this.obj.scaleX * 0.15) {
            if (true) {
              this.obj.flags = this.obj.flags || 1;
            } else {
              this.obj.flags = this.obj.flags && 1 ^ -1;
            }
            if (true) {
              if (this.obj.flags && 131072 != 0) {
                this.obj.flags = this.obj.flags || 262144;
              }
            }
          }
          this.obj.scaleX = this.obj.scaleX * 0.15;
          if (this.obj.scaleY != this.obj.scaleY * 0.15) {
            if (true) {
              this.obj.flags = this.obj.flags || 1;
            } else {
              this.obj.flags = this.obj.flags && 1 ^ -1;
            }
            if (true) {
              if (this.obj.flags && 131072 != 0) {
                this.obj.flags = this.obj.flags || 262144;
              }
            }
          }
          this.obj.scaleY = this.obj.scaleY * 0.15;
          if (this.obj.scaleZ != this.obj.scaleZ * 0.15) {
            if (true) {
              this.obj.flags = this.obj.flags || 1;
            } else {
              this.obj.flags = this.obj.flags && 1 ^ -1;
            }
            if (true) {
              if (this.obj.flags && 131072 != 0) {
                this.obj.flags = this.obj.flags || 262144;
              }
            }
          }
          this.obj.scaleZ = this.obj.scaleZ * 0.15;
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
          // set_castShadows@4571
          // setPassName@3465
          this.obj.material.passes.setPassName("afterTonemapping");
          // set_enableLights@3489
          this.obj.material.mshader.color__.x = 1;
          this.obj.material.mshader.color__.y = 1;
          this.obj.material.mshader.color__.z = 1;
          this.obj.material.mshader.color__.w = 0;
          var follow2d = new h2d.ObjectFollower@923(this.obj, [missing expr]);
          follow2d.offsetZ = 0.5;
          this.followTxt = new h2d.Text@1108(get(), follow2d);
        }
        var px = this.so.attributes.position.x;
        var py = -this.so.attributes.position.z;
        var pz = this.so.attributes.position.y;
        if (this.obj.x != px - this.s3d.x) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = px - this.s3d.x;
        if (this.obj.y != py - this.s3d.y) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = py - this.s3d.y;
        if (this.obj.z != pz - this.s3d.z) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = pz - this.s3d.z;
        if (fmod.$Api.cameraAttributes != null) {
        }
        var listenerPosition = if (null != null) {
          new h3d.VectorImpl@664(null.x, -null.z, null.y);
        } else {
          new h3d.VectorImpl@664(0, 0, 0);
        };
        // __add__@21
        // math_sqrt@15808
        // fmt@18094
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
      }
    }
    // alloc_array@333
    // <none>@334
    var params = <none>(alloc_array([missing expr], 0));
    if (this.so.currentParams != null) {
      while (this.so.currentParams.length > 0) {
        if (this.so.currentParams.length <= 0) {
          var p = null;
        }
        p = this.so.currentParams.array[0];
        0++;
        if (this.so.ref != null) {
          // getParam@8260
          var pinf = this.so.ref.getParam(p.id);
        }
        pinf = null;
        // formatParam@27164
        // push@64
      }
      if (this.so.ref != null) {
        // isDown@15802
        if (isDown(17)) {
          var unbound = this.so.ref.unbound;
          if (unbound != null) {
            if (unbound.length > 0) {
              // join@61
              // __add__@21
              // push@64
            }
          }
        }
      }
    }
    // join@61
    // set_text@8414
    if (this.followTxt != null) {
      // isDown@15802
      if (isDown(16)) {
        // join@61
        // __add__@21
        // __add__@21
      }
    }
  }

  function removeDebugObj() {
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
      this.obj = null;
    }
    if (this.followTxt != null) {
      if (this.followTxt != null) {
        if (this.followTxt.parent != null) {
          this.followTxt.parent.visible(this.followTxt);
        }
      }
      this.followTxt = null;
    }
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    // removeDebugObj@27169
    this.removeDebugObj();
  }
}

class shiro.audio.SoundObjectInfoGroup extends h2d.Flow {
  var soundObjectsInfos: hl.types.ArrayObj;
  var id: <none>;
  var groupTitle: h2d.Text;
  var count: h2d.Text;
  var params: h2d.HtmlText;
  var : other;
  static var ref: domkit.CompSoundObjectInfoGroup;

  static function __constructor__(parent: shiro.audio.SoundObjectInfoGroup, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.soundObjectsInfos = <none>(alloc_array([missing expr], 0));
    // __constructor__@8355
    __constructor__(this, parent);
    this.groupTitle = null;
    this.count = null;
    this.params = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-object-info-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-object-info-group", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "groupTitle"});
    this.groupTitle = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "count"});
    this.count = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("html-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "params"});
    this.params = tmp4.obj;
  }

  function get_id(): <none> {
    if (this.soundObjectsInfos.length > 0) {
      if (this.soundObjectsInfos.length <= 0) {
      }
      // toString@8252
      return this.soundObjectsInfos.array[0].so.toString();
    }
    return null;
  }

  function sync(_: h2d.RenderContext) {
    // sync@8329
    this.sync(ctx);
    var i = this.soundObjectsInfos.length;
    while (i > 0) {
      i--;
      if (this.soundObjectsInfos.length <= i) {
      }
      if (this.soundObjectsInfos.array[i].parent == null) {
        // splice@69
      }
    }
    if (this.soundObjectsInfos != null) {
    }
    if (this.soundObjectsInfos.length == 0) {
      return;
    }
    if (this.soundObjectsInfos.length <= 0) {
    }
    // toString@8252
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // isDown@15802
    if (isDown(16)) {
      while (this.soundObjectsInfos.length > 0) {
        if (this.soundObjectsInfos.length <= 0) {
          var s = null;
        }
        s = this.soundObjectsInfos.array[0];
        0++;
        // __add__@21
        // __add__@21
        // set_text@8414
      }
    }
  }
}

class shiro.audio.SoundObjectInspector extends h2d.Flow {
  var s3d: h3d.scene.Object;
  var soElts: hl.types.ArrayObj;
  var soGroupElts: hl.types.ArrayObj;
  var nbSoundObjects: h2d.Text;
  var globalParams: h2d.HtmlText;
  var details: h2d.Flow;
  var : other;
  static var CSS: hxd.res.Resource;
  static var ref: domkit.CompSoundObjectInspector;

  dynamic function onClick(_: shiro.audio.SoundObject) {}

  static function __constructor__(s3d: shiro.audio.SoundObjectInspector, parent: h3d.scene.Object, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@27230
      this.onClick = this.onClick;
    }
    // alloc_array@333
    // <none>@334
    this.soGroupElts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.soElts = <none>(alloc_array([missing expr], 0));
    // __constructor__@8355
    __constructor__(this, parent);
    this.s3d = s3d;
    this.nbSoundObjects = null;
    this.globalParams = null;
    this.details = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-object-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-object-inspector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stats"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nbSoundObjects"});
    this.nbSoundObjects = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "global-params"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("html-text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "globalParams"});
    this.globalParams = tmp9.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "details";
    new dynobj@10325()["id"] = "details";
    // createNew@3842
    var tmp10 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.details = tmp10.obj;
  }

  function sync(_: h2d.RenderContext) {
    // isDown@15802
    if (isDown(17)) {
      // sync@8329
      reg2.sync(ctx);
      return;
    }
    var soundObjects = fmod.$Api.objects;
    // itos@24
    // __alloc__@16
    // __add__@21
    while (soundObjects.length > 0) {
      if (soundObjects.length <= 0) {
        var o = null;
      }
      o = soundObjects.array[0];
      0++;
      // check@14
      if (shiro.audio.$SoundObject.check(o)) {
        var soundObject = o;
      }
      soundObject = null;
      if (soundObject == null) {
        continue;
      }
      while (this.soElts.length > 0) {
        if (this.soElts.length <= 0) {
          var s = null;
        }
        s = this.soElts.array[0];
        0++;
        if (s.so == soundObject) {
          soundObject = null;
          break;
        }
      }
      while (this.soGroupElts.length > 0) {
        if (this.soGroupElts.length <= 0) {
          s = null;
        }
        s = this.soGroupElts.array[0];
        0++;
        while (s.soundObjectsInfos.length > 0) {
          if (s.soundObjectsInfos.length <= 0) {
            var so = null;
          }
          so = s.soundObjectsInfos.array[0];
          0++;
          if (so.so == soundObject) {
            soundObject = null;
            break;
          }
        }
      }
      if (soundObject == null) {
        continue;
      }
      var elt = new shiro.audio.SoundObjectInfo@19241(this.s3d, soundObject, this.details);
      // closure capture
      <construct0>().0 = soundObject;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@27235
      elt.onClick = (_: other) -> {
        reg0.1.onClick(reg0.0);
      };
      // push@64
    }
    var i = this.soElts.length;
    while (i > 0) {
      i--;
      if (this.soElts.length <= i) {
      }
      if (this.soElts.array[i].parent == null) {
        // splice@69
      }
    }
    i = this.soGroupElts.length;
    while (i > 0) {
      i--;
      if (this.soGroupElts.length <= i) {
      }
      if (this.soGroupElts.array[i].soundObjectsInfos.length <= 1) {
        if (this.soGroupElts.length <= i) {
        }
        if (this.soGroupElts.array[i] != null) {
          if (this.soGroupElts.array[i].parent != null) {
            this.soGroupElts.array[i].parent.visible(this.soGroupElts.array[i]);
          }
        }
      }
      if (this.soGroupElts.length <= i) {
      }
      if (this.soGroupElts.array[i].parent == null) {
        // splice@69
      }
    }
    var globalParameters = shiro.audio.$SoundObject.globalParams;
    if (globalParameters != null) {
      // alloc_array@333
      // <none>@334
      var params = <none>(alloc_array([missing expr], 0));
      while (globalParameters.length > 0) {
        if (globalParameters.length <= 0) {
          var p = null;
        }
        p = globalParameters.array[0];
        0++;
        // get@532
        var pinf = shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.get(p.id);
        // formatParam@27164
        // push@64
      }
      // join@61
      // set_text@8414
    }
    // sync@8329
    reg2.sync(ctx);
    var groups = new haxe.ds.StringMap@137();
    while (this.soGroupElts.length > 0) {
      if (this.soGroupElts.length <= 0) {
        var e = null;
      }
      e = this.soGroupElts.array[0];
      0++;
      // get_id@27178
      if (e.get_id() != null) {
        // get_id@27178
        // set@533
        groups.set(e.get_id(), e);
      }
    }
    while (this.soElts.length > 0) {
      if (this.soElts.length <= 0) {
        e = null;
      }
      e = this.soElts.array[0];
      0++;
      // toString@8252
      var id = e.so.toString();
      // get@532
      var g = groups.get(id);
      if (g != null) {
        // push@64
        continue;
      }
      var group = new shiro.audio.SoundObjectInfoGroup@19251(this.details);
      // push@64
      // get_id@27178
      // set@533
      groups.set(group.get_id(), group);
    }
    // keys@536
    var gId = groups.keys();
    while (gId.hasNext()) {
      gId = gId.next();
      // get@532
      g = groups.get(gId);
      // contains@73
      if (!this.soGroupElts.contains(g)) {
        if (g.soundObjectsInfos.length > 1) {
          // push@64
        }
      }
      if (g.soundObjectsInfos.length <= 1) {
        if (g != null) {
          if (g.parent != null) {
            g.parent.visible(g);
          }
        }
        continue;
      }
      while (g.soundObjectsInfos.length > 0) {
        if (g.soundObjectsInfos.length <= 0) {
          var el = null;
        }
        el = g.soundObjectsInfos.array[0];
        0++;
        // remove@74
        // set_visible@3102
      }
    }
  }

  function onAdd() {
    // onAdd@3107
    this.onAdd();
    // set_PLAY_SILENT@8280
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    // set_PLAY_SILENT@8280
  }
}

static function <none>(_: shiro.audio.SoundObjectInfo, _: hxd.Event) {
  _.onClick();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.audio.SoundObjectInfo {
  return new shiro.audio.SoundObjectInfo@19241(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): shiro.audio.SoundObjectInfoGroup {
  return new shiro.audio.SoundObjectInfoGroup@19251(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.1.onClick(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.audio.SoundObjectInspector {
  return new shiro.audio.SoundObjectInspector@19329(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

