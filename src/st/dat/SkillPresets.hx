// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.dat.Skill extends st.dat.Struct {
  var kind: <none>;
  var attachmentId: other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Skill");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Skill.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Skill.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Skill.__variants.length > 0) {
      if (st.dat.$Skill.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Skill.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function __constructor__(kind: st.dat.Skill, attachment: <none>, _: <none>) {
    if (kind == null) {
      // thrown@23
      throw thrown("Skill must not be null")
    }
    if (this.obj != null) {
    }
    this.kind = kind;
    // fromKind@1425
    if (this.obj != null) {
    }
    this.attachmentId = fromKind(attachment);
  }

  function get_inf(): other {
    // get@532
    return $Data.skill.byId.get(this.kind);
  }

  function get_attachment(): other {
    // get@1423
    return get(this.attachmentId);
  }

  function equals(_: st.dat.Skill): Bool {
    if (this.kind == other.kind) {
      // get@1423
      // get@1423
    }
    if (get(this.attachmentId) == get(other.attachmentId)) {
    }
    return false;
  }

  function hasAttachment(): Bool {
    if (this.attachmentId != 0) {
    }
    return false;
  }

  function clone(): st.dat.Skill {
    // get@1423
    if (get(this.attachmentId) != null) {
    }
    return new st.dat.Skill@1038(this.kind, null);
  }

  function getAttributeSum(_: <none>): Float {
    // get@532
    // getAttribute@20617
    var v = getAttribute($Data.skill.byId.get(this.kind), attributeKind, 0);
    if (this.attachmentId != 0) {
      // get@1423
      // getItemSkillAttribute@20625
      v = v + getItemSkillAttribute(get(this.attachmentId), this.kind, attributeKind, 0);
    }
    return v;
  }

  function set_kind(_: <none>): <none> {
    if (this.obj != null) {
    }
    this.kind = v;
    return v;
  }

  function set_attachmentId(_: other): other {
    if (this.obj != null) {
    }
    this.attachmentId = v;
    return v;
  }

  function getCLID(): Int {
    return st.dat.$Skill.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.dat.Skill", true);
    // getCLID@10219
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addString@5139
    __ctx.addString(this.kind);
    // addInt64@5123
    __ctx.addInt64(this.attachmentId);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // getString@5142
    var v0 = __ctx.getString();
    if (this.obj != null) {
    }
    this.kind = v0;
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.attachmentId = v1;
  }
}

