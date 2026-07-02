// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.$ResourceData extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl.$BufferData extends hl.Class {

  dynamic function __constructor__() {
    this.uViewStride = -1;
    this.uViewIndex = -1;
    this.sViewStride = -1;
    this.sViewIndex = -1;
    this.cViewIndex = -1;
    this.handle = null;
    // __constructor__@2734
    __constructor__(this);
  }
}

class h3d.impl.TextureData extends h3d.impl.ResourceData {
  var format: Int;
  var color: h3d.Vector4Impl;
  var clearColorChanges: Int;
  var cpuViewBits: Int;
  var cpuViewIndex: Int;
  var cpuViewsMap: haxe.ds.IntMap;

  static function __constructor__(_: h3d.impl.TextureData) {
    this.cpuViewIndex = -1;
    this.cpuViewBits = -1;
    // __constructor__@2734
    __constructor__(this);
  }

  function getView(_: Int): Int {
    if (this.cpuViewBits == bits) {
      return this.cpuViewIndex;
    }
    if (this.cpuViewsMap != null) {
      // get@2580
      var idx = this.cpuViewsMap.get(bits);
      if (idx != null) {
        return idx;
      }
      return -1;
    }
    return -1;
  }

  function setView(idx: Int, _: Int) {
    if (0 > this.cpuViewIndex) {
      this.cpuViewIndex = idx;
      this.cpuViewBits = bits;
      return;
    }
    if (this.cpuViewsMap == null) {
      this.cpuViewsMap = new haxe.ds.IntMap@344();
    }
    // set@2579
    this.cpuViewsMap.set(bits, idx);
  }

  function setClearColor(_: h3d.Vector4Impl): Bool {
    var color = this.color;
    if (this.clearColorChanges <= 10) {
    }
    if (color.x == c.x) {
      if (color.y == c.y) {
        if (color.z == c.z) {
          if (color.w == c.w) {
            return false;
          }
        }
      }
    }
    this.clearColorChanges++;
    this.clearColorChanges = this.clearColorChanges;
    color.x = c.x;
    color.y = c.y;
    color.z = c.z;
    color.w = c.w;
    return true;
  }

  function disposeViews(_: h3d.impl.BlockHeap) {
    if (0 <= this.cpuViewIndex) {
      // disposeIndex@18729
      heap.disposeIndex(this.cpuViewIndex);
      this.cpuViewIndex = -1;
      this.cpuViewBits = -1;
    }
    if (this.cpuViewsMap != null) {
      // iterator@2584
      var v = this.cpuViewsMap.iterator();
      while (v.hasNext()) {
        v = v.next();
        // disposeIndex@18729
        heap.disposeIndex(v);
      }
      this.cpuViewsMap = null;
    }
  }
}

class h3d.impl.BufferData extends h3d.impl.ResourceData {
  var view: other;
  var iview: other;
  var handle: h3d.BufferHandle;
  var cViewIndex: Int;
  var sViewIndex: Int;
  var sViewStride: Int;
  var sViewsMap: haxe.ds.IntMap;
  var uViewIndex: Int;
  var uViewStride: Int;
  var uViewsMap: haxe.ds.IntMap;
  var size: Int;

  static function __constructor__(_: h3d.impl.BufferData) {
    this.uViewStride = -1;
    this.uViewIndex = -1;
    this.sViewStride = -1;
    this.sViewIndex = -1;
    this.cViewIndex = -1;
    this.handle = null;
    // __constructor__@2734
    __constructor__(this);
  }

  function getSRV(_: Int): Int {
    if (this.sViewStride == stride) {
      return this.sViewIndex;
    }
    if (this.sViewsMap != null) {
      // get@2580
      var idx = this.sViewsMap.get(stride);
      if (idx != null) {
        return idx;
      }
      return -1;
    }
    return -1;
  }

  function setSRV(idx: Int, _: Int) {
    if (0 > this.sViewIndex) {
      this.sViewIndex = idx;
      this.sViewStride = stride;
      return;
    }
    if (this.sViewsMap == null) {
      this.sViewsMap = new haxe.ds.IntMap@344();
    }
    // set@2579
    this.sViewsMap.set(stride, idx);
  }

  function getUAV(_: Int): Int {
    if (this.uViewStride == stride) {
      return this.uViewIndex;
    }
    if (this.uViewsMap != null) {
      // get@2580
      var idx = this.uViewsMap.get(stride);
      if (idx != null) {
        return idx;
      }
      return -1;
    }
    return -1;
  }

  function setUAV(idx: Int, _: Int) {
    if (0 > this.uViewIndex) {
      this.uViewIndex = idx;
      this.uViewStride = stride;
      return;
    }
    if (this.uViewsMap == null) {
      this.uViewsMap = new haxe.ds.IntMap@344();
    }
    // set@2579
    this.uViewsMap.set(stride, idx);
  }

  function disposeViews(_: h3d.impl.BlockHeap) {
    if (this.cViewIndex != -1) {
      // disposeIndex@18729
      heap.disposeIndex(this.cViewIndex);
      this.cViewIndex = -1;
    }
    if (0 <= this.sViewIndex) {
      // disposeIndex@18729
      heap.disposeIndex(this.sViewIndex);
      this.sViewIndex = -1;
      this.sViewStride = -1;
    }
    if (this.sViewsMap != null) {
      // iterator@2584
      var v = this.sViewsMap.iterator();
      while (v.hasNext()) {
        v = v.next();
        // disposeIndex@18729
        heap.disposeIndex(v);
      }
      this.sViewsMap = null;
    }
    if (0 <= this.uViewIndex) {
      // disposeIndex@18729
      heap.disposeIndex(this.uViewIndex);
      this.uViewIndex = -1;
      this.uViewStride = -1;
    }
    if (this.uViewsMap != null) {
      // iterator@2584
      v = this.uViewsMap.iterator();
      while (v.hasNext()) {
        v = v.next();
        // disposeIndex@18729
        heap.disposeIndex(v);
      }
      this.uViewsMap = null;
    }
  }
}

class h3d.impl.$TextureData extends hl.Class {

  dynamic function __constructor__() {
    this.cpuViewIndex = -1;
    this.cpuViewBits = -1;
    // __constructor__@2734
    __constructor__(this);
  }
}

class h3d.impl.$QueryData extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl.$DX12Driver extends hl.Class {
  var COPY_BUFFER_SIZE: Int;
  var DEFAULT_DEPTH_FORMAT: other;
  var DEFAULT_DEPTH_VALUE: Float;
  var INITIAL_RT_COUNT: Int;
  var INITIAL_BINDLESS_SRV_COUNT: Int;
  var INITIAL_SRV_COUNT: Int;
  var INITIAL_BINDLESS_SAMPLER_COUNT: Int;
  var INITIAL_SAMPLER_COUNT: Int;
  var INITIAL_BUFFER_ALLOCATOR_SIZE: Int;
  var BUFFER_COUNT: Int;
  var DEVICE_NAME: <none>;
  var DEBUG: Bool;
  var SUPPRESSED_MESSAGE_IDS: hl.types.ArrayBytes_Int;
  var VERTEX_FORMATS: hl.types.ArrayObj;
  var SHADER_ARGS: hl.types.ArrayObj;
  var CULL: hl.types.ArrayBytes_Int;
  var BLEND_OP: hl.types.ArrayBytes_Int;
  var COMP: hl.types.ArrayBytes_Int;
  var BLEND: hl.types.ArrayBytes_Int;
  var BLEND_ALPHA: hl.types.ArrayBytes_Int;
  var STENCIL_OP: hl.types.ArrayBytes_Int;
  var QUERY_COUNT: Int;
  var dlssSettings: h3d.impl.DLSSSettings;
  var dlssOptions: other;
  var dlssConstants: other;
  var matCameraViewToClip: other;
  var matClipToCameraView: other;
  var matClipToLensClip: other;
  var matClipToPrevClip: other;
  var matPrevClipToClip: other;
  var vecCameraPos: other;
  var vecCameraUp: other;
  var vecCameraRight: other;
  var vecCameraFwd: other;

  dynamic function loadDlssVec(v: h3d.VectorImpl) {
    vec.x = v.x;
    vec.y = v.y;
    vec.z = v.z;
  }

  dynamic function allocCheck(): Dynamic {
    var ret = f();
    if (ret == null) {
      var mem = h3d.$Engine.CURRENT.mem;
      mem.garbage();
      ret = f();
      if (ret == null) {
        mem.errorOutOfMemory();
      }
    }
    return ret;
  }

  dynamic function loadDlssMat(m: h3d.MatrixImpl) {
    mat._11 = m._11;
    mat._12 = m._12;
    mat._13 = m._13;
    mat._14 = m._14;
    mat._21 = m._21;
    mat._22 = m._22;
    mat._23 = m._23;
    mat._24 = m._24;
    mat._31 = m._31;
    mat._32 = m._32;
    mat._33 = m._33;
    mat._34 = m._34;
    mat._41 = m._41;
    mat._42 = m._42;
    mat._43 = m._43;
    mat._44 = m._44;
  }

  dynamic function __constructor__() {
    this.asyncReadbackBufferSize = 0;
    // alloc_array@333
    // <none>@334
    this.currentRequests = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.asyncReadbackQueue = <none>(alloc_array([missing expr], 0));
    this.textureHandles = new haxe.ds.ObjectMap@347();
    this.useSM6_6 = false;
    this.useDepthClamp = false;
    this.needUAVBarrier = false;
    this.lastFragmentGlobalBind = -1;
    this.lastVertexGlobalBind = -1;
    this.curStencilRef = -1;
    this.depthEnabled = true;
    // alloc_array@333
    // <none>@334
    this.currentRenderTargets = <none>(alloc_array([missing expr], 0));
    this.compiledShaders = new haxe.ds.IntMap@344();
    this.fenceValue = 0;
    this.hasDeviceError = false;
    this.pipelineBuilder = new h3d.impl.PipelineBuilder@11444();
    // __constructor__@2871
    __constructor__(this);
    if (dx.$Window.windows.length <= 0) {
    }
    this.window = dx.$Window.windows.array[0];
    // reset@18546
    this.reset();
  }
}

class h3d.impl.$AsyncReadbackRequest extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl.$BufferAllocation extends hl.Class {

  dynamic function __constructor__() {
    this.byteSize = 0;
    this.offset = 0;
    this.cpuAddress = null;
    this.resource = null;
  }
}

class h3d.impl.$TempObjects extends hl.Class {

  dynamic function __constructor__() {
    this.needUAVBarrier = false;
    // alloc_bytes@25
    this.renderTargets = alloc_bytes(64);
    // alloc_bytes@25
    this.depthStencils = alloc_bytes(8);
    // alloc_bytes@25
    this.copyableInfosBytes = alloc_bytes(24);
    // alloc_carray@25691
    this.vertexViews = alloc_carray(dx.$VertexBufferView.__type__, 16);
    this.maxBarriers = 100;
    // alloc_carray@25691
    this.barriers = alloc_carray(dx.$ResourceBarrier.__type__, this.maxBarriers);
    // get_constant@27862
    var allSubresource = get_constant(3);
    while (this.maxBarriers > 0) {
      var i = 0;
      i++;
      this.barriers[i].subResource = allSubresource;
    }
    // alloc_array@333
    this.resourcesToTransition = alloc_array(dx.$ResourceBarrier.__type__, this.maxBarriers);
    this.barrierCount = 0;
    this.pass = new h3d.mat.Pass@687("default", null, null);
    this.pass.stencil = new h3d.mat.Stencil@688();
    this.bufferSRV.dimension = 1;
    this.bufferSRV.flags = 1;
    this.bufferSRV.shader4ComponentMapping = 5768;
    this.samplerDesc.comparisonFunc = 1;
    this.samplerDesc.maxLod = 1000000000000000000000000000000;
    // alloc_array@333
    this.descriptors2 = alloc_array(dx.$ResourceBarrier.__type__, 2);
    this.uavDesc.viewDimension = 1;
    this.barrier.subResource = -1;
  }
}

class h3d.impl.$ShaderRegisters extends hl.Class {

  dynamic function __constructor__() {
    // alloc_bytes@14396
    // allocI32@53
    this.lastTexturesBits = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.lastTextures = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.impl.$CompiledShader extends hl.Class {

  dynamic function __constructor__() {
    this.pipelines = _hx_new();
  }
}

class h3d.impl.$BaseHeap extends hl.Class {

  dynamic function __constructor__(size: Int, shaderVisible: other, _: other) {
    size = if (size == null) {
      8;
    } else {
      size;
    };
    shaderVisible = if (shaderVisible == null) {
      true;
    } else {
      shaderVisible;
    };
    if (this.onFree == null) {
      // closure : onFree@18721
      this.onFree = this.onFree;
    }
    this.type = type;
    if (shaderVisible) {
      if (type != 0) {
      }
    }
    if (type == 1) {
    }
    this.shaderVisible = false;
    // get_descriptor_handle_increment_size@27839
    this.stride = get_descriptor_handle_increment_size(type);
    this.allocHeap(size);
  }
}

class h3d.impl.$BlockHeap extends hl.Class {

  dynamic function __constructor__(size: Int, shaderVisible: Int, _: Bool) {
    if (shaderVisible) {
      // thrown@23
      throw thrown("BlockHeap cannot be shader visible as its content is copied on resize")
    }
    // __constructor__@18726
    __constructor__(this, type, size, false);
    // alloc_bytes@14396
    // allocI32@53
    while (reg9 > 0) {
      var i = 0;
      i++;
      // push@302
    }
    this.freeList = allocI32(alloc_bytes(0), 0);
  }
}

class h3d.impl.$ScratchHeap extends hl.Class {

  dynamic function __constructor__(size: Int, shaderVisible: other, _: other) {
    size = if (size == null) {
      8;
    } else {
      size;
    };
    shaderVisible = if (shaderVisible == null) {
      true;
    } else {
      shaderVisible;
    };
    // __constructor__@18726
    __constructor__(this, type, size, shaderVisible);
  }
}

class h3d.impl.$BufferAllocatorPage extends hl.Class {

  dynamic function __constructor__(flags: other, desc: Int, _: other) {
    this.offset = 0;
    this.unusedFrame = 0;
    this.capacity = desc.width;
    // closure capture
    <construct0>().0 = heap;
    // closure capture
    <construct0>().1 = flags;
    // closure capture
    <construct0>().2 = desc;
    // closure : <none>@29860
    if ((_: other) -> {
      // create_committed_resource@27853
      return create_committed_resource(reg0.0, reg0.1, reg0.2, 2755, null);
    } == null) {
    } else {
      // closure : <none>@29861
    }
    // allocCheck@16577
    this.resource = allocCheck((_: other) -> {
      // create_committed_resource@27853
      return create_committed_resource(reg0.0, reg0.1, reg0.2, 2755, null);
    }.<none>);
    // resource_map@27715
    this.cpuAddress = resource_map(this.resource, 0, null);
  }
}

class h3d.impl.$BufferAllocator extends hl.Class {
  var MAX_KEEP_FRAME: Int;

  dynamic function __constructor__(_: Int) {
    this.heap = new dx.HeapProperties@10118();
    this.heap.type = 2;
    this.desc = new dx.ResourceDesc@10119();
    this.desc.dimension = 1;
    this.desc.width = size;
    this.desc.height = 1;
    this.desc.depthOrArraySize = 1;
    this.desc.mipLevels = 1;
    this.desc.sampleDesc.count = 1;
    this.desc.layout = 1;
    this.flags = 0;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new h3d.impl.BufferAllocatorPage@22583(this.heap, this.flags, this.desc);
    // <none>@334
    this.pages = <none>(alloc_array([missing expr], 1));
  }
}

class h3d.impl.$ScratchHeapArray extends hl.Class {

  dynamic function __constructor__(size: Int, _: Int) {
    this.type = type;
    this.size = size;
    // alloc_array@333
    // <none>@334
    this.heaps = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.impl.$DxFrame extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.queriesPending = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.queryHeaps = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.bufHandlesToRelease = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.texHandlesToRelease = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toRelease = <none>(alloc_array([missing expr], 0));
    this.copyBufferCursor = 0;
  }
}

class h3d.impl.$TempBuffer extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl.DX12Driver extends h3d.impl.Driver {
  var pipelineBuilder: h3d.impl.PipelineBuilder;
  var driver: other;
  var hasDeviceError: Bool;
  var window: dx.Window;
  var onContextLost: Function;
  var frames: hl.types.ArrayObj;
  var frame: h3d.impl.DxFrame;
  var fence: other;
  var fenceEvent: other;
  var renderTargetViews: h3d.impl.ScratchHeap;
  var depthStenciViews: h3d.impl.ScratchHeap;
  var cpuSrvHeap: h3d.impl.BlockHeap;
  var cpuSamplerHeap: h3d.impl.ScratchHeap;
  var cpuSamplersIndex: haxe.ds.IntMap;
  var bindlessSrvHeap: h3d.impl.BlockHeap;
  var bindlessSamplerHeap: h3d.impl.BlockHeap;
  var indirectCommand: other;
  var currentFrame: Int;
  var fenceValue: other;
  var currentPass: h3d.mat.Pass;
  var currentWidth: Int;
  var currentHeight: Int;
  var currentShader: h3d.impl.CompiledShader;
  var compiledShaders: haxe.ds.IntMap;
  var compiler: other;
  var currentIndex: h3d.Buffer;
  var tmp: other;
  var currentRenderTargets: hl.types.ArrayObj;
  var currentDepth: h3d.mat.Texture;
  var defaultDepth: h3d.mat.Texture;
  var depthEnabled: Bool;
  var curStencilRef: Int;
  var lastRtvDesc: other;
  var rtWidth: Int;
  var rtHeight: Int;
  var frameCount: Int;
  var tsFreq: other;
  var heapCount: Int;
  var currentPipelineState: other;
  var lastVertexGlobalBind: Int;
  var lastFragmentGlobalBind: Int;
  var needUAVBarrier: Bool;
  var useDepthClamp: Bool;
  var useSM6_6: Bool;
  var errorTex: h3d.mat.Texture;
  var textureHandles: haxe.ds.ObjectMap;
  var copyQueue: other;
  var copyFence: other;
  var copyFenceValue: other;
  var asyncCopyCommandList: other;
  var asyncCopyAllocator: other;
  var asyncCopyEvent: haxe.Event;
  var waitingAsyncCopy: Bool;
  var asyncReadbackQueue: hl.types.ArrayObj;
  var currentRequests: hl.types.ArrayObj;
  var asyncReadbackBuffer: other;
  var asyncReadbackBufferSize: Int;
  var computeQueue: other;
  var computeFence: other;
  var computeFenceValue: other;
  var asyncComputeCommandList: other;
  var asyncComputeAllocator: other;
  var dlssReady: Bool;
  var dlssFrameToken: other;
  static var COPY_BUFFER_SIZE: Int;
  static var DEFAULT_DEPTH_FORMAT: other;
  static var DEFAULT_DEPTH_VALUE: Float;
  static var INITIAL_RT_COUNT: Int;
  static var INITIAL_BINDLESS_SRV_COUNT: Int;
  static var INITIAL_SRV_COUNT: Int;
  static var INITIAL_BINDLESS_SAMPLER_COUNT: Int;
  static var INITIAL_SAMPLER_COUNT: Int;
  static var INITIAL_BUFFER_ALLOCATOR_SIZE: Int;
  static var BUFFER_COUNT: Int;
  static var DEVICE_NAME: <none>;
  static var DEBUG: Bool;
  static var SUPPRESSED_MESSAGE_IDS: hl.types.ArrayBytes_Int;
  static var VERTEX_FORMATS: hl.types.ArrayObj;
  static var SHADER_ARGS: hl.types.ArrayObj;
  static var CULL: hl.types.ArrayBytes_Int;
  static var BLEND_OP: hl.types.ArrayBytes_Int;
  static var COMP: hl.types.ArrayBytes_Int;
  static var BLEND: hl.types.ArrayBytes_Int;
  static var BLEND_ALPHA: hl.types.ArrayBytes_Int;
  static var STENCIL_OP: hl.types.ArrayBytes_Int;
  static var QUERY_COUNT: Int;
  static var dlssSettings: h3d.impl.DLSSSettings;
  static var dlssOptions: other;
  static var dlssConstants: other;
  static var matCameraViewToClip: other;
  static var matClipToCameraView: other;
  static var matClipToLensClip: other;
  static var matClipToPrevClip: other;
  static var matPrevClipToClip: other;
  static var vecCameraPos: other;
  static var vecCameraUp: other;
  static var vecCameraRight: other;
  static var vecCameraFwd: other;

  static function loadDlssVec(vec: other, v: h3d.VectorImpl) {
    vec.x = v.x;
    vec.y = v.y;
    vec.z = v.z;
  }

  static function allocCheck(f: Function): Dynamic {
    var ret = f();
    if (ret == null) {
      var mem = h3d.$Engine.CURRENT.mem;
      mem.garbage();
      ret = f();
      if (ret == null) {
        mem.errorOutOfMemory();
      }
    }
    return ret;
  }

  static function loadDlssMat(mat: other, m: h3d.MatrixImpl) {
    mat._11 = m._11;
    mat._12 = m._12;
    mat._13 = m._13;
    mat._14 = m._14;
    mat._21 = m._21;
    mat._22 = m._22;
    mat._23 = m._23;
    mat._24 = m._24;
    mat._31 = m._31;
    mat._32 = m._32;
    mat._33 = m._33;
    mat._34 = m._34;
    mat._41 = m._41;
    mat._42 = m._42;
    mat._43 = m._43;
    mat._44 = m._44;
  }

  static function __constructor__(_: h3d.impl.DX12Driver) {
    this.asyncReadbackBufferSize = 0;
    // alloc_array@333
    // <none>@334
    this.currentRequests = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.asyncReadbackQueue = <none>(alloc_array([missing expr], 0));
    this.textureHandles = new haxe.ds.ObjectMap@347();
    this.useSM6_6 = false;
    this.useDepthClamp = false;
    this.needUAVBarrier = false;
    this.lastFragmentGlobalBind = -1;
    this.lastVertexGlobalBind = -1;
    this.curStencilRef = -1;
    this.depthEnabled = true;
    // alloc_array@333
    // <none>@334
    this.currentRenderTargets = <none>(alloc_array([missing expr], 0));
    this.compiledShaders = new haxe.ds.IntMap@344();
    this.fenceValue = 0;
    this.hasDeviceError = false;
    this.pipelineBuilder = new h3d.impl.PipelineBuilder@11444();
    // __constructor__@2871
    __constructor__(this);
    if (dx.$Window.windows.length <= 0) {
    }
    this.window = dx.$Window.windows.array[0];
    // reset@18546
    this.reset();
  }

  function getMemoryUsage(): other {
    var mem = new dx.QueryVideoMemoryInfo@10195();
    // query_video_memory_info@27870
    query_video_memory_info(0, mem);
    return {allocated: mem.currentUsage / 1024 * 1024, free: mem.budget - mem.currentUsage / 1024 * 1024, total: mem.budget / 1024 * 1024};
  }

  function hasFeature(_: other): Bool {
    switch (f.constructorIndex) {
      default:
        return true;
        return false;
        // enableBindless@18544
        return this.enableBindless();
    }
  }

  function isSupportedFormat(_: other): Bool {
    return true;
  }

  function enableBindless(): Bool {
    if (this.useSM6_6) {
      return true;
    }
    var hasSM6_6 = false;
    // alloc_bytes@25
    var shaderModel = alloc_bytes(4);
    shaderModel[0] = 106;
    // check_feature_support@27864
    check_feature_support(7, shaderModel, 4);
    hasSM6_6 = if (102 <= shaderModel[0]) {
      true;
    } else {
      false;
    };
    this.useSM6_6 = hasSM6_6;
    return this.useSM6_6;
  }

  function suppressDebugMessages() {
    var ids = h3d.impl.$DX12Driver.SUPPRESSED_MESSAGE_IDS;
    if (ids.length == 0) {
      return;
    }
    // alloc_bytes@25
    var buf = alloc_bytes(ids.length * 4);
    while (ids.length > 0) {
      var i = 0;
      i++;
      if (ids.length <= i) {
      }
      buf[i * 4] = ids.bytes[i << 2];
    }
    var filter = new dx.InfoQueueFilter@10145();
    filter.denyList.numIDs = ids.length;
    filter.denyList.idList = buf;
    // suppress_debug_messages@27838
    suppress_debug_messages(filter);
  }

  function reset() {
    // init@29864
    var result = init(false);
    if (result == 0) {
    }
    this.dlssReady = false;
    var flags = 0;
    if (h3d.impl.$DX12Driver.DEBUG) {
      flags = flags || 1;
    }
    // create@27833
    this.driver = create(this.window, flags, h3d.impl.$DX12Driver.DEVICE_NAME);
    if (h3d.impl.$DX12Driver.DEBUG) {
      // suppressDebugMessages@18545
      reg1.suppressDebugMessages();
    }
    // alloc_array@333
    // <none>@334
    this.frames = <none>(alloc_array([missing expr], 0));
    if (this.dlssReady) {
      var device = get_device();
      // set_device@29865
    }
    flags = 0;
    var heap = new dx.HeapProperties@10118();
    heap.type = 2;
    var desc = new dx.ResourceDesc@10119();
    desc.dimension = 1;
    desc.width = h3d.impl.$DX12Driver.COPY_BUFFER_SIZE;
    desc.height = 1;
    desc.depthOrArraySize = 1;
    desc.mipLevels = 1;
    desc.sampleDesc.count = 1;
    desc.layout = 1;
    var i = 0;
    while (h3d.impl.$DX12Driver.BUFFER_COUNT > i) {
      i++;
      var f = new h3d.impl.DxFrame@11446();
      f.backBuffer = new h3d.impl.ResourceData@341();
      // _hx_new@27724
      f.allocator = _hx_new(0);
      // _hx_new@27729
      f.commandList = _hx_new(0, f.allocator, null);
      // command_list_close@27731
      command_list_close(f.commandList);
      // _hx_new@27724
      f.copyAllocator = _hx_new(3);
      // _hx_new@27729
      f.copyCommandList = _hx_new(3, f.copyAllocator, null);
      // command_list_close@27731
      command_list_close(f.copyCommandList);
      f.srvHeapCache = new h3d.impl.ScratchHeapArray@11449(0, h3d.impl.$DX12Driver.INITIAL_SRV_COUNT + h3d.impl.$DX12Driver.INITIAL_BINDLESS_SRV_COUNT);
      f.samplerHeapCache = new h3d.impl.ScratchHeapArray@11449(1, h3d.impl.$DX12Driver.INITIAL_SAMPLER_COUNT + h3d.impl.$DX12Driver.INITIAL_BINDLESS_SAMPLER_COUNT);
      if (f.bufferAllocator != null) {
        // dispose@18740
        f.bufferAllocator.dispose();
      }
      f.bufferAllocator = new h3d.impl.BufferAllocator@11450(h3d.impl.$DX12Driver.INITIAL_BUFFER_ALLOCATOR_SIZE);
      // create_committed_resource@27853
      f.copyBuffer = create_committed_resource(heap, flags, desc, 2755, null);
      // push@64
    }
    // _hx_new@27771
    this.fence = _hx_new(0, 0);
    // _hx_new@27775
    this.fenceEvent = _hx_new(false);
    this.tmp = new h3d.impl.TempObjects@11454();
    // _hx_new@27718
    this.copyQueue = _hx_new(3);
    // _hx_new@27771
    this.copyFence = _hx_new(0, 0);
    this.copyFenceValue = 0;
    // _hx_new@27724
    this.asyncCopyAllocator = _hx_new(3);
    // _hx_new@27729
    this.asyncCopyCommandList = _hx_new(3, this.asyncCopyAllocator, null);
    // command_list_close@27731
    command_list_close(this.asyncCopyCommandList);
    // command_allocator_reset@27726
    command_allocator_reset(this.asyncCopyAllocator);
    // command_list_reset@27735
    command_list_reset(this.asyncCopyCommandList, this.asyncCopyAllocator, null);
    // _hx_new@27718
    this.computeQueue = _hx_new(2);
    // _hx_new@27771
    this.computeFence = _hx_new(0, 0);
    this.computeFenceValue = 0;
    // _hx_new@27724
    this.asyncComputeAllocator = _hx_new(2);
    // _hx_new@27729
    this.asyncComputeCommandList = _hx_new(2, this.asyncComputeAllocator, null);
    // command_list_close@27731
    command_list_close(this.asyncComputeCommandList);
    // command_allocator_reset@27726
    command_allocator_reset(this.asyncComputeAllocator);
    // command_list_reset@27735
    command_list_reset(this.asyncComputeCommandList, this.asyncComputeAllocator, null);
    this.renderTargetViews = new h3d.impl.ScratchHeap@11448(2, h3d.impl.$DX12Driver.INITIAL_RT_COUNT, null);
    this.depthStenciViews = new h3d.impl.ScratchHeap@11448(3, h3d.impl.$DX12Driver.INITIAL_RT_COUNT, null);
    // closure : <none>@29866
    this.renderTargetViews.onFree = this.<none>;
    // closure : <none>@29867
    this.depthStenciViews.onFree = this.<none>;
    this.cpuSrvHeap = new h3d.impl.BlockHeap@11451(0, h3d.impl.$DX12Driver.INITIAL_SRV_COUNT, false);
    // closure : <none>@29868
    this.cpuSrvHeap.onFree = this.<none>;
    this.cpuSamplerHeap = new h3d.impl.ScratchHeap@11448(1, h3d.impl.$DX12Driver.INITIAL_SAMPLER_COUNT, false);
    // closure : <none>@29869
    this.cpuSamplerHeap.onFree = this.<none>;
    this.cpuSamplersIndex = new haxe.ds.IntMap@344();
    alloc_array([missing expr], 0)[0] = [unknown enum variant];
    this.errorTex = new h3d.mat.Texture@340(1, 1, this.frames, [unknown enum variant]);
    desc = new dx.ResourceDesc@10119();
    flags = 0;
    this.bindlessSrvHeap = new h3d.impl.BlockHeap@11451(0, h3d.impl.$DX12Driver.INITIAL_BINDLESS_SRV_COUNT, false);
    // closure : <none>@29870
    this.bindlessSrvHeap.onFree = this.<none>;
    // getCpuTexView@18613
    var errorTexView = reg1.getCpuTexView(this.errorTex);
    while (this.bindlessSrvHeap.size > 0) {
      i = 0;
      i++;
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.bindlessSrvHeap.address + i * this.bindlessSrvHeap.stride, errorTexView, 0);
    }
    this.bindlessSamplerHeap = new h3d.impl.BlockHeap@11451(1, h3d.impl.$DX12Driver.INITIAL_BINDLESS_SAMPLER_COUNT, false);
    // closure : <none>@29871
    this.bindlessSamplerHeap.onFree = this.<none>;
    // getCpuSampler@18618
    var errorTexSampler = reg1.getCpuSampler(this.errorTex);
    while (this.bindlessSamplerHeap.size > 0) {
      i = 0;
      i++;
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.bindlessSamplerHeap.address + i * this.bindlessSamplerHeap.stride, errorTexSampler, 1);
    }
    if (h3d.$Engine.CURRENT != null) {
      this.defaultDepth = new h3d.mat.Texture@340(0, 0, null, h3d.impl.$DX12Driver.DEFAULT_DEPTH_FORMAT);
      this.currentDepth = this.defaultDepth;
    }
    desc = new dx.CommandSignatureDesc@10116();
    this.indirectCommand = null;
    this.tsFreq = get_timestamp_frequency();
    this.compiler = _hx_new();
  }

  function beginFrame() {
    this.frameCount = hxd.$Timer.frameCount;
    this.currentFrame = get_current_back_buffer_index();
    var prevFrame = this.frame;
    if (this.frames.length <= this.currentFrame) {
    }
    this.frame = this.frames.array[this.currentFrame];
    // command_allocator_reset@27726
    command_allocator_reset(this.frame.allocator);
    // command_list_reset@27735
    command_list_reset(this.frame.commandList, this.frame.allocator, null);
    // getSize@18742
    var forceDispose = true;
    forceDispose = false;
    // reset@18739
    this.frame.bufferAllocator.reset(forceDispose);
    // command_allocator_reset@27726
    command_allocator_reset(this.frame.copyAllocator);
    // command_list_reset@27735
    command_list_reset(this.frame.copyCommandList, this.frame.copyAllocator, null);
    this.frame.copyBufferCursor = 0;
    while (this.frame.toRelease.length > 0) {
      // pop@63
      // resource_release@27709
      resource_release(this.frame.toRelease.pop());
    }
    // getCpuSampler@18618
    var errorTexSampler = this.getCpuSampler(this.errorTex);
    // getCpuTexView@18613
    var errorTexView = this.getCpuTexView(this.errorTex);
    while (this.frame.texHandlesToRelease.length > 0) {
      // pop@63
      var h = this.frame.texHandlesToRelease.pop();
      if (h.handle != -1) {
        if (h.texture.t == null) {
          // copy_descriptors_simple@27863
          copy_descriptors_simple(1, this.bindlessSamplerHeap.address + h.handle >> 32 * this.bindlessSamplerHeap.stride, errorTexSampler, 1);
          // copy_descriptors_simple@27863
          copy_descriptors_simple(1, this.bindlessSrvHeap.address + h.handle * this.bindlessSrvHeap.stride, errorTexView, 0);
          if (h.texture.realloc == null) {
            // disposeIndex@18729
            this.bindlessSrvHeap.disposeIndex(h.handle);
            // disposeIndex@18729
            this.bindlessSamplerHeap.disposeIndex(h.handle >> 32);
            h.handle = -1;
          }
        }
      }
    }
    while (this.frame.bufHandlesToRelease.length > 0) {
      // pop@63
      h = this.frame.bufHandlesToRelease.pop();
      if (h.handle != -1) {
        // disposeIndex@18729
        this.bindlessSrvHeap.disposeIndex(h.handle);
        h.handle = -1;
      }
    }
    // beginQueries@18640
    this.beginQueries();
    // transition@18559
    this.transition(this.frame.backBuffer, 4);
    // command_list_ia_set_primitive_topology@27748
    command_list_ia_set_primitive_topology(this.frame.commandList, 4);
    // clear@18736
    this.renderTargetViews.clear();
    // clear@18736
    this.depthStenciViews.clear();
    this.curStencilRef = -1;
    this.currentIndex = null;
    // alloc@18734
    this.frame.backBufferView = this.renderTargetViews.alloc(1);
    // create_render_target_view@27845
    create_render_target_view(this.frame.backBuffer.res, null, this.frame.backBufferView);
    // setRenderTarget@18565
    setRenderTarget(this, null, null, null, null);
    // reset@18749
    this.frame.srvHeapCache.reset();
    // reset@18749
    this.frame.samplerHeapCache.reset();
    // flushHeaps@18644
    this.flushHeaps(null);
    if (this.dlssReady) {
      // get_new_frame_token@29872
      this.dlssFrameToken = get_new_frame_token(this.frameCount);
    }
  }

  function clear(depth: h3d.Vector4Impl, stencil: other, _: other) {
    // flushTransitions@18560
    reg4.flushTransitions();
    if (color != null) {
      var clear = this.tmp.clearColor;
      clear.r = color.x;
      clear.g = color.y;
      clear.b = color.z;
      clear.a = color.w;
      var count = this.currentRenderTargets.length;
      var needRebind = false;
      while (count > 0) {
        var i = 0;
        i++;
        if (this.currentRenderTargets.length <= i) {
          var tex = null;
        }
        tex = this.currentRenderTargets.array[i];
        if (tex != null) {
          // setClearColor@2877
          if (tex.t.setClearColor(color)) {
            needRebind = true;
            var prev = tex.t;
            // closure capture
            <construct0>().0 = tex;
            // closure capture
            <construct0>().1 = this;
            // closure : <none>@29873
            // allocCheck@16577
            tex.t = allocCheck((_: other) -> {
              // allocTexture@18598
              return reg0.1.allocTexture(reg0.0);
            });
            tex.t.clearColorChanges = prev.clearColorChanges;
            // push@64
            // create_render_target_view@27845
            create_render_target_view(tex.t.res, this.lastRtvDesc, this.tmp.renderTargets[i << 3]);
          }
        }
        tex.flags = tex.flags || 256;
        // command_list_clear_render_target_view@27733
        command_list_clear_render_target_view(this.frame.commandList, this.tmp.renderTargets[i << 3], clear);
      }
      if (needRebind) {
        if (this.depthEnabled) {
          if (this.currentRenderTargets.length <= 0) {
          }
          if (this.currentRenderTargets.length <= 0) {
          }
          if (this.currentRenderTargets.array[0].depthBuffer.t.state && 16 == 0) {
          }
          // getDepthViewFromTexture@18561
        }
        // command_list_om_set_render_targets@27754
        command_list_om_set_render_targets(this.frame.commandList, reg14, this.tmp.renderTargets, 1, null);
      }
      if (reg14 == 0) {
        // command_list_clear_render_target_view@27733
        command_list_clear_render_target_view(this.frame.commandList, this.frame.backBufferView, clear);
      }
    }
    if (depth == null) {
    }
    if (stencil != null) {
      if (depth != null) {
        if (stencil != null) {
        }
      }
      // command_list_clear_depth_stencil_view@27734
      command_list_clear_depth_stencil_view(this.frame.commandList, this.tmp.depthStencils[0 << 3], 2, depth, stencil);
    }
  }

  function waitCopy() {
    this.copyFenceValue++;
    this.copyFenceValue = this.copyFenceValue;
    // command_queue_signal@27722
    command_queue_signal(this.copyQueue, this.copyFence, this.copyFenceValue);
    // fence_set_event@27774
    fence_set_event(this.copyFence, this.copyFenceValue, this.fenceEvent);
    // waitevent_wait@27777
  }

  function waitCompute() {
    this.computeFenceValue++;
    this.computeFenceValue = this.computeFenceValue;
    // command_queue_signal@27722
    command_queue_signal(this.computeQueue, this.computeFence, this.computeFenceValue);
    // fence_set_event@27774
    fence_set_event(this.computeFence, this.computeFenceValue, this.fenceEvent);
    // waitevent_wait@27777
  }

  function waitGpu() {
    this.fenceValue++;
    this.fenceValue = this.fenceValue;
    // signal@27857
    signal(this.fence, this.fenceValue);
    // fence_set_event@27774
    fence_set_event(this.fence, this.fenceValue, this.fenceEvent);
    // waitevent_wait@27777
  }

  function resize(height: Int, _: Int) {
    if (this.defaultDepth != null) {
    }
    if (this.currentWidth == width) {
      if (this.currentHeight == height) {
        return;
      }
    }
    this.rtWidth = width;
    this.currentWidth = width;
    this.rtHeight = height;
    this.currentHeight = height;
    this.defaultDepth.width = width;
    this.defaultDepth.height = height;
    if (this.frame != null) {
      // flushFrame@18646
      this.flushFrame(true);
    }
    // waitCopy@18549
    this.waitCopy();
    // waitGpu@18551
    this.waitGpu();
    while (this.frames.length > 0) {
      if (this.frames.length <= 0) {
        var f = null;
      }
      f = this.frames.array[0];
      0++;
      if (f.backBuffer.res != null) {
        if (f.backBuffer.targetState != f.backBuffer.state) {
          // cancelTransition@18558
          this.cancelTransition(f.backBuffer);
        }
        // resource_release@27709
        resource_release(f.backBuffer.res);
      }
    }
    if (this.defaultDepth.t.res != null) {
      // resource_release@27709
      resource_release(this.defaultDepth.t.res);
      // disposeTextureViews@18600
      this.disposeTextureViews(this.defaultDepth.t);
    }
    // resize@27855
    resize(width, height, h3d.impl.$DX12Driver.BUFFER_COUNT, 28);
    // clear@18736
    this.renderTargetViews.clear();
    // clear@18736
    this.depthStenciViews.clear();
    while (this.frames.length > 0) {
      if (this.frames.length <= 0) {
        f = null;
      }
      f = this.frames.array[0];
      var i = 0;
      i++;
      // get_back_buffer@27843
      f.backBuffer.res = get_back_buffer(i);
      // itos@24
      // __alloc__@16
      // __add__@21
      // resource_set_name@27711
      resource_set_name(f.backBuffer.res, "Backbuffer#" + i.bytes);
      f.backBuffer.targetState = 0;
      f.backBuffer.state = 0;
    }
    var desc = new dx.ResourceDesc@10119();
    var flags = 0;
    desc.dimension = 3;
    desc.width = width;
    desc.height = height;
    desc.depthOrArraySize = 1;
    desc.mipLevels = 1;
    desc.sampleDesc.count = 1;
    // toDxgiDepthFormat@18566
    desc.format = this.toDxgiDepthFormat(this.defaultDepth.format);
    desc.flags = desc.flags || 2;
    this.tmp.heap.type = 1;
    this.tmp.clearValue.format = desc.format;
    this.tmp.clearValue.color.r = h3d.impl.$DX12Driver.DEFAULT_DEPTH_VALUE;
    // set_stencil@18703
    // create_committed_resource@27853
    this.defaultDepth.t.res = create_committed_resource(this.tmp.heap, flags, desc, 16, this.tmp.clearValue);
    // beginFrame@18547
    this.beginFrame();
  }

  function begin(_: Int) {}

  function isDisposed(): Bool {
    return this.hasDeviceError;
  }

  function init(forceSoftware: Function, _: other) {
    forceSoftware = if (forceSoftware == null) {
      false;
    } else {
      forceSoftware;
    };
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = onCreate;
    // closure : <none>@29874
    this.onContextLost = (_: other) -> {
      reg0.1(reg0.0);
    };
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = onCreate;
    // closure : <none>@29875
    // delay@2867
  }

  function getDriverName(_: Bool): <none> {
    var desc = "DX12";
    if (details) {
      // __add__@21
      // __add__@21
      desc = desc + " " + getDeviceName();
      var driver = get_driver_version();
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      desc = desc + "(" + driver >> 32 >> 16 + "." + driver >> 32 && 65535 + "." + driver >> 16 + "." + driver && 65535 + ")";
    }
    return desc;
  }

  function forceDeviceError() {
    this.hasDeviceError = true;
  }

  function cancelTransition(_: h3d.impl.ResourceData) {
    var found = false;
    while (this.tmp.barrierCount > 0) {
      var i = 0;
      i++;
      if (this.tmp.resourcesToTransition[i] == res) {
        this.tmp.barrierCount = this.tmp.barrierCount - 1;
        while (this.tmp.barrierCount > i) {
          var j = i;
          j++;
          this.tmp.resourcesToTransition[j] = this.tmp.resourcesToTransition[j + 1];
        }
        found = true;
        break;
      }
    }
    if (!found) {
      // thrown@23
      throw thrown("Resource not found")
    }
    res.targetState = res.state;
  }

  function transition(to: h3d.impl.ResourceData, _: Int) {
    if (res.targetState == to) {
      return;
    }
    if (res.state == to) {
      // cancelTransition@18558
      this.cancelTransition(res);
      return;
    }
    if (this.tmp.maxBarriers - 1 == this.tmp.barrierCount) {
      // flushTransitions@18560
      this.flushTransitions();
      this.tmp.maxBarriers = this.tmp.maxBarriers + 100;
      // alloc_carray@25691
      this.tmp.barriers = alloc_carray(dx.$ResourceBarrier.__type__, this.tmp.maxBarriers);
      // get_constant@27862
      var allSubresource = get_constant(3);
      while (this.tmp.maxBarriers > 0) {
        var i = 0;
        i++;
        this.tmp.barriers[i].subResource = allSubresource;
      }
      // alloc_array@333
      this.tmp.resourcesToTransition = alloc_array(dx.$ResourceBarrier.__type__, this.tmp.maxBarriers);
    }
    if (res.state == res.targetState) {
      reg5++;
      this.tmp.barrierCount = reg5;
      this.tmp.resourcesToTransition[this.tmp.barrierCount] = res;
    }
    res.targetState = to;
  }

  function flushTransitions() {
    var totalBarrier = 0;
    if (this.tmp.barrierCount > 0) {
      while (this.tmp.barrierCount > 0) {
        var i = 0;
        i++;
        var res = this.tmp.resourcesToTransition[i];
        if (res.res == null) {
          continue;
        }
        reg7++;
        var b = this.tmp.barriers[totalBarrier];
        b.resource = res.res;
        b.type = 0;
        b.stateBefore = res.state;
        b.stateAfter = res.targetState;
        res.state = res.targetState;
      }
      this.tmp.barrierCount = 0;
    }
    if (this.needUAVBarrier) {
      reg3++;
      b = this.tmp.barriers[reg7];
      b.resource = null;
      b.type = 2;
      this.needUAVBarrier = false;
    }
    if (reg3 > 0) {
      // command_list_resource_barriers@27737
      command_list_resource_barriers(this.frame.commandList, this.tmp.barriers, reg3);
    }
  }

  function getDepthViewFromTexture(readOnly: h3d.mat.Texture, _: Bool): hl.Bytes {
    if (tex != null) {
      if (tex.depthBuffer == null) {
        this.depthEnabled = false;
        return null;
      }
    }
    if (tex != null) {
      var w = tex.depthBuffer.width;
      var h = tex.depthBuffer.height;
      if (w == tex.width) {
      }
      if (h != tex.height) {
        // thrown@23
        throw thrown("Depth size mismatch")
      }
    }
    if (tex == null) {
    }
    // getDepthView@18562
    return this.getDepthView(tex.depthBuffer, readOnly);
  }

  function getDepthView(readOnly: h3d.mat.Texture, _: Bool): hl.Bytes {
    if (depthBuffer == null) {
      // getDefaultDepthBuffer@18563
      depthBuffer = this.getDefaultDepthBuffer();
    }
    // alloc@18734
    var depthView = this.depthStenciViews.alloc(1);
    var viewDesc = this.tmp.dstStencilViewDesc;
    viewDesc.arraySize = 1;
    viewDesc.mipSlice = 0;
    viewDesc.firstArraySlice = 0;
    // toDxgiDepthFormat@18566
    viewDesc.format = this.toDxgiDepthFormat(depthBuffer.format);
    viewDesc.viewDimension = 3;
    if (readOnly) {
      viewDesc.flags = viewDesc.flags || 1;
      viewDesc.flags = viewDesc.flags || 2;
    } else {
      viewDesc.flags = 0;
    }
    // create_depth_stencil_view@27846
    create_depth_stencil_view(depthBuffer.t.res, viewDesc, depthView);
    var depths = this.tmp.depthStencils;
    depths[0 << 3] = depthView;
    this.depthEnabled = true;
    var acceptedState = if (readOnly) {
      32 || 16;
    } else {
      16;
    };
    if (depthBuffer.t.state && acceptedState == 0) {
      if (readOnly) {
      }
      // transition@18559
      this.transition(depthBuffer.t, 16);
    }
    return depths;
  }

  function getDefaultDepthBuffer(): h3d.mat.Texture {
    return this.defaultDepth;
  }

  function initViewport(h: Int, _: Int) {
    this.rtWidth = w;
    this.rtHeight = h;
    this.tmp.viewport.width = w;
    this.tmp.viewport.height = h;
    this.tmp.viewport.maxDepth = 1;
    this.tmp.rect.top = 0;
    this.tmp.rect.left = 0;
    this.tmp.rect.right = w;
    this.tmp.rect.bottom = h;
    // command_list_rs_set_scissor_rects@27757
    command_list_rs_set_scissor_rects(this.frame.commandList, 1, this.tmp.rect);
    // command_list_rs_set_viewports@27756
    command_list_rs_set_viewports(this.frame.commandList, 1, this.tmp.viewport);
  }

  function setRenderTarget(layer: h3d.mat.Texture, mipLevel: other, depthBinding: other, _: other) {
    layer = if (layer == null) {
      0;
    } else {
      layer;
    };
    mipLevel = if (mipLevel == null) {
      0;
    } else {
      mipLevel;
    };
    if (depthBinding == null) {
    }
    if (tex != null) {
      if (tex.t == null) {
        // alloc@2601
        tex.alloc();
      }
      // set_lastFrame@2592
      // transition@18559
      this.transition(tex.t, 4);
    }
    if ([unknown enum variant] != [unknown enum variant]) {
    }
    this.depthEnabled = false;
    if (tex != null) {
      if (tex.flags && 2048 == 0) {
      }
    }
    var isArr = if (tex.flags && 2 != 0) {
      true;
    } else {
      false;
    };
    if (tex != null) {
    }
    var is3D = if (tex.flags && 32768 != 0) {
      true;
    } else {
      false;
    };
    var desc = null;
    if (layer == 0) {
      if (mipLevel == 0) {
        if (!isArr) {
        }
      }
    }
    if (is3D) {
      desc = this.tmp.rtvDesc;
      desc.format = tex.t.format;
      if (isArr) {
        desc.viewDimension = 5;
        desc.int0 = mipLevel;
        if (desc.viewDimension == 7) {
          desc.int0 = layer;
        } else {
          desc.int1 = layer;
        }
        if (desc.viewDimension == 7) {
          desc.int1 = 1;
        } else {
          desc.int2 = 1;
        }
        if (desc.viewDimension == 4) {
          desc.int1 = 0;
        } else {
          desc.int3 = 0;
        }
      } else {
        if (is3D) {
          desc.viewDimension = 8;
          desc.int0 = mipLevel;
          if (desc.viewDimension == 7) {
            desc.int0 = layer;
          } else {
            desc.int1 = layer;
          }
          if (desc.viewDimension == 7) {
            desc.int1 = 1;
          } else {
            desc.int2 = 1;
          }
          if (desc.viewDimension == 4) {
            desc.int1 = 0;
          } else {
            desc.int3 = 0;
          }
        } else {
          desc.viewDimension = 4;
          desc.int0 = mipLevel;
          if (desc.viewDimension == 4) {
            desc.int1 = 0;
          } else {
            desc.int3 = 0;
          }
        }
      }
    }
    this.lastRtvDesc = desc;
    if (tex != null) {
      // alloc@18734
      var texView = this.renderTargetViews.alloc(1);
      // create_render_target_view@27845
      create_render_target_view(tex.t.res, desc, texView);
      this.tmp.renderTargets[0 << 3] = texView;
    } else {
      this.tmp.renderTargets[0 << 3] = this.frame.backBufferView;
    }
    if (tex != null) {
      if (tex.flags && 256 == 0) {
        tex.flags = tex.flags || 256;
        var clear = this.tmp.clearColor;
        clear.r = 0;
        clear.g = 0;
        clear.b = 0;
        clear.a = 0;
        // flushTransitions@18560
        this.flushTransitions();
        // command_list_clear_render_target_view@27733
        command_list_clear_render_target_view(this.frame.commandList, this.tmp.renderTargets[0 << 3], clear);
      }
    }
    if (this.depthEnabled) {
      if ([unknown enum variant] == [unknown enum variant]) {
      }
      // getDepthViewFromTexture@18561
    }
    // command_list_om_set_render_targets@27754
    command_list_om_set_render_targets(this.frame.commandList, 1, this.tmp.renderTargets, 1, null);
    while (this.currentRenderTargets.length > 0) {
      // pop@63
    }
    if (tex != null) {
      // push@64
    }
    var w = if (tex == null) {
      this.currentWidth;
    } else {
      tex.width >> mipLevel;
    };
    var h = if (tex == null) {
      this.currentHeight;
    } else {
      tex.height >> mipLevel;
    };
    if (w == 0) {
      w = 1;
    }
    if (h == 0) {
      h = 1;
    }
    // initViewport@18564
    this.initViewport(w, h);
    var depthBuffer = if (tex == null) {
      this.defaultDepth;
    } else {
      tex.depthBuffer;
    };
    if (depthBuffer != null) {
      // set_lastFrame@2592
    }
    if (this.depthEnabled) {
    }
    // setRenderTarget@18757
    this.pipelineBuilder.setRenderTarget(tex, null);
  }

  function toDxgiDepthFormat(_: other): Int {
    if (format == null) {
      return 0;
    }
    switch (format.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported depth format " + string(format))
        return 55;
        return 45;
        return 40;
        return 20;
    }
  }

  function setRenderTargets(depthBinding: hl.types.ArrayObj, _: other) {
    if (depthBinding == null) {
    }
    while (this.currentRenderTargets.length > textures.length) {
      // pop@63
    }
    if ([unknown enum variant] != [unknown enum variant]) {
    }
    this.depthEnabled = false;
    this.lastRtvDesc = null;
    var t0 = if (textures.length <= 0) {
      null;
    } else {
      textures.array[0];
    };
    // alloc@18734
    var texViews = this.renderTargetViews.alloc(textures.length);
    while (textures.length > 0) {
      if (textures.length <= 0) {
        var t = null;
      }
      t = textures.array[0];
      var i = 0;
      i++;
      if (t.t == null) {
        // alloc@2601
        t.alloc();
        if (this.hasDeviceError) {
          return;
        }
      }
      // set_lastFrame@2592
      var view = texViews + this.renderTargetViews.stride * i;
      // create_render_target_view@27845
      create_render_target_view(t.t.res, null, view);
      this.tmp.renderTargets[i << 3] = view;
      if (this.currentRenderTargets.length <= i) {
        // __expand@84
        this.currentRenderTargets.__expand(i);
      }
      this.currentRenderTargets.array[i] = t;
      // transition@18559
      this.transition(t.t, 4);
      if (t.flags && 256 == 0) {
        t.flags = t.flags || 256;
        var clear = this.tmp.clearColor;
        clear.r = 0;
        clear.g = 0;
        clear.b = 0;
        clear.a = 0;
        // flushTransitions@18560
        this.flushTransitions();
        // command_list_clear_render_target_view@27733
        command_list_clear_render_target_view(this.frame.commandList, this.tmp.renderTargets[i << 3], clear);
      }
    }
    if (this.depthEnabled) {
      if ([unknown enum variant] == [unknown enum variant]) {
      }
      // getDepthViewFromTexture@18561
    }
    // command_list_om_set_render_targets@27754
    command_list_om_set_render_targets(this.frame.commandList, reg5.length, this.tmp.renderTargets, 1, null);
    // initViewport@18564
    this.initViewport(t0.width, t0.height);
    var depthBuffer = if (t0 == null) {
      this.defaultDepth;
    } else {
      t0.depthBuffer;
    };
    if (depthBuffer != null) {
      // set_lastFrame@2592
    }
    if (this.depthEnabled) {
    }
    // setRenderTargets@18760
    this.pipelineBuilder.setRenderTargets(reg5, null);
    this.currentDepth = reg19;
  }

  function setDepth(_: h3d.mat.Texture) {
    // getDepthView@18562
    var view = this.getDepthView(depthBuffer, false);
    this.depthEnabled = true;
    // command_list_om_set_render_targets@27754
    command_list_om_set_render_targets(this.frame.commandList, 0, null, 1, view);
    // set_lastFrame@2592
    while (this.currentRenderTargets.length > 0) {
      // pop@63
    }
    // initViewport@18564
    this.initViewport(depthBuffer.width, depthBuffer.height);
    // setDepth@18759
    this.pipelineBuilder.setDepth(depthBuffer);
    this.currentDepth = depthBuffer;
  }

  function setDepthClamp(_: Bool) {
    this.useDepthClamp = enabled;
  }

  function setDepthBias(slopeScaledBias: Float, _: Float) {
    // setDepthBias@18755
    this.pipelineBuilder.setDepthBias(depthBias, slopeScaledBias);
  }

  function setRenderZone(y: Int, width: Int, height: Int, _: Int) {
    if (0 > width) {
      if (0 > height) {
        if (x == 0) {
        }
      }
    }
    if (y == 0) {
      this.tmp.rect.left = 0;
      this.tmp.rect.top = 0;
      this.tmp.rect.right = this.rtWidth;
      this.tmp.rect.bottom = this.rtHeight;
    } else {
      this.tmp.rect.left = x;
      this.tmp.rect.top = y;
      this.tmp.rect.right = x + width;
      this.tmp.rect.bottom = y + height;
    }
    // command_list_rs_set_scissor_rects@27757
    command_list_rs_set_scissor_rects(this.frame.commandList, 1, this.tmp.rect);
  }

  function captureRenderBuffer(_: hxd.Pixels) {
    var rt = if (this.currentRenderTargets.length <= 0) {
      null;
    } else {
      this.currentRenderTargets.array[0];
    };
    if (rt == null) {
      // thrown@23
      throw thrown("Can't capture main render buffer in DirectX")
    }
    // captureTexPixels@18574
    captureTexPixels(this, pixels, rt, 0, 0, null, null);
  }

  function capturePixels(layer: h3d.mat.Texture, mipLevel: Int, region: Int, _: h2d.col.IBounds): hxd.Pixels {
    // alloc_array@333
    // <none>@334
    var oldRTs = <none>(alloc_array([missing expr], 0));
    while (this.currentRenderTargets.length > 0) {
      if (this.currentRenderTargets.length <= 0) {
        var rt = null;
      }
      rt = this.currentRenderTargets.array[0];
      0++;
      // push@64
    }
    if (region != null) {
      if (region.xMax > tex.width) {
        region.xMax = tex.width;
      }
      if (region.yMax > tex.height) {
        region.yMax = tex.height;
      }
      if (0 > region.xMin) {
        region.xMin = 0;
      }
      if (0 > region.yMin) {
        region.yMin = 0;
      }
      var w = region.xMax - region.xMin >> mipLevel;
      var h = region.yMax - region.yMin >> mipLevel;
      if (w == 0) {
        w = 1;
      }
      if (h == 0) {
        h = 1;
      }
      // alloc@2929
      var pixels = alloc(w, h, tex.format);
      // captureTexPixels@18574
      captureTexPixels(this, pixels, tex, layer, mipLevel, region.xMin, region.yMin);
    } else {
      w = tex.width >> mipLevel;
      h = tex.height >> mipLevel;
      if (w == 0) {
        w = 1;
      }
      if (h == 0) {
        h = 1;
      }
      // alloc@2929
      pixels = alloc(w, h, tex.format);
      // captureTexPixels@18574
      captureTexPixels(this, pixels, tex, layer, mipLevel, null, null);
    }
    if (oldRTs.length > 0) {
      // setRenderTargets@18567
      this.setRenderTargets(oldRTs, null);
    }
    return pixels;
  }

  function captureTexPixels(tex: hxd.Pixels, layer: h3d.mat.Texture, mipLevel: Int, x: Int, y: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    if (pixels.width != 0) {
    }
    if (pixels.height == 0) {
      return;
    }
    var totalSize = this.tmp.copyableInfosBytes;
    var src = this.tmp.srcTextureLocation;
    src.res = tex.t.res;
    src.type = 0;
    // get_mipLevels@2595
    src.placedFootprint.offset = mipLevel + layer * tex.get_mipLevels();
    // makeTextureDesc@18597
    var srcDesc = this.makeTextureDesc(tex);
    var dst = this.tmp.dstTextureLocation;
    dst.type = 1;
    // get_copyable_footprints@27851
    get_copyable_footprints(srcDesc, src.placedFootprint.offset && 255, 1, 0, dst.placedFootprint, null, null, totalSize);
    // allocGPU@18583
    var tmpBuf = allocGPU(this, totalSize[0 << 3], 3, 1024, null);
    var box = new dx.Box@10175();
    box.left = x;
    box.right = x + pixels.width;
    box.top = y;
    box.bottom = y + pixels.height;
    box.back = 1;
    // transition@18559
    this.transition(tex.t, 2048);
    // flushTransitions@18560
    this.flushTransitions();
    dst.res = tmpBuf;
    // command_list_copy_texture_region@27741
    command_list_copy_texture_region(this.frame.commandList, dst, 0, 0, 0, src, box);
    // flushFrame@18646
    this.flushFrame(null);
    // waitCopy@18549
    this.waitCopy();
    // waitGpu@18551
    this.waitGpu();
    // resource_map@27715
    var output = resource_map(tmpBuf, 0, null);
    // calcStride@2926
    var stride = calcStride(pixels.width, tex.format);
    var rowStride = dst.placedFootprint.footprint.rowPitch;
    if (rowStride == stride) {
      // bytes_blit@28
      bytes_blit(pixels.bytes.b, pixels.offset, output, 0, stride * pixels.height);
    } else {
      while (pixels.height > 0) {
        var i = 0;
        i++;
        // bytes_blit@28
        bytes_blit(pixels.bytes.b, pixels.offset + i * stride, output, i * rowStride, stride);
      }
    }
    // resource_unmap@27716
    resource_unmap(tmpBuf, 0, null);
    // resource_release@27709
    resource_release(tmpBuf);
    // beginFrame@18547
    this.beginFrame();
  }

  function getBinaryPayload(profile: <none>, _: <none>): haxe.io.Bytes {
    // indexOf@5
    var bin = code.indexOf("//BIN=", null);
    if (0 <= bin) {
      // indexOf@5
      var end = code.indexOf("#", bin);
      if (0 <= end) {
        // substr@8
        // decode@17822
        return decode(code.substr(bin + 6, end - bin - 6), null);
      }
    }
    if (this.shaderCache != null) {
      // resolveShaderBinary@2823
      return this.shaderCache.resolveShaderBinary(code, profile);
    }
    return null;
  }

  function compileSource(profile: hxsl.RuntimeShaderData, rootStr: <none>, _: <none>): haxe.io.Bytes {
    if (rootStr == null) {
    }
    var out = new hxsl.HlslOut@22718();
    if (sh.code == null) {
      // run@29901
      sh.code = out.run(sh.data);
      // __add__@21
      sh.code = "" + sh.code;
    }
    var key = profile;
    while (h3d.impl.$DX12Driver.SHADER_ARGS.length > 0) {
      if (h3d.impl.$DX12Driver.SHADER_ARGS.length <= 0) {
        var arg = null;
      }
      arg = h3d.impl.$DX12Driver.SHADER_ARGS.array[0];
      0++;
      // string@388
      // __add__@21
      key = string(key) + arg;
    }
    // getBinaryPayload@18575
    var bytes = this.getBinaryPayload(sh.code, key);
    if (bytes == null) {
      // compile@27784
      bytes = compile(this.compiler, sh.code, key, h3d.impl.$DX12Driver.SHADER_ARGS);
      if (this.shaderCache != null) {
        // saveCompiledShader@2824
        saveCompiledShader(this.shaderCache, sh.code, bytes, key, null);
      }
    }
    return bytes;
  }

  function getNativeShaderCode(_: hxsl.RuntimeShader): <none> {
    var out = new hxsl.HlslOut@22718();
    // run@29901
    var vsSource = out.run(shader.vertex.data);
    if (shader.mode == [unknown enum variant]) {
      return vsSource;
    }
    out = new hxsl.HlslOut@22718();
    // run@29901
    var psSource = out.run(shader.fragment.data);
    // __add__@21
    // __add__@21
    return vsSource + "



" + psSource;
  }

  function stringifyRootSignature(name: other, params: <none>, paramsCount: other, _: Int): <none> {
    // __add__@21
    // __add__@21
    var s = "#define " + name + " "RootFlags(";
    s = if (sign.flags == 0) {
      // __add__@21
      s + "0";
    } else {
      // getEnumConstructs@16347
      while (getEnumConstructs(dx.$RootSignatureFlag).length > 0) {
        if (getEnumConstructs(dx.$RootSignatureFlag).length <= 0) {
          var f = null;
        }
        f = getEnumConstructs(dx.$RootSignatureFlag).array[0];
        0++;
        // createEnum@16345
        if (sign.flags && 1 << createEnum(dx.$RootSignatureFlag, f, null).constructorIndex == 0) {
          continue;
        }
        // string@388
        // __add__@21
        // __add__@21
        s = s + string(f) + "|";
      }
      // substr@8
      s.substr(0, s.length - 1);
    };
    // __add__@21
    s = s + ")",";
    while (paramsCount > 0) {
      var i = 0;
      i++;
      var param = params[i];
      switch (param.shaderVisibility) {
        case 1:
        case 5:
      }
      // __add__@21
      var vis = "SHADER_VISIBILITY_" + "PIXEL";
      if (param.parameterType == 1) {
        var p = param;
        var shaderRegister = p.shaderRegister;
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        s = s + "RootConstants(num32BitConstants=" + p.num32BitValues + ",b" + shaderRegister + ", visibility=" + vis + "),";
        break;
      }
      try {
        p = param;
        if (p.descriptorRanges == null) {
          continue;
        }
        // __add__@21
        s = s + "DescriptorTable(";
        while (p.numDescriptorRanges > 0) {
          i = 0;
          i++;
          var descRange = p.descriptorRanges[i];
          var baseShaderRegister = descRange.baseShaderRegister;
          switch (descRange.rangeType) {
            case 0:
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // __add__@21
              s = s + "SRV(t" + baseShaderRegister + ", numDescriptors = " + descRange.numDescriptors + "),";
            case 1:
              var reg = descRange.baseShaderRegister;
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // __add__@21
              s = s + "UAV(u" + reg + ", numDescriptors = " + descRange.numDescriptors + "),";
            case 2:
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // __add__@21
              s = s + "CBV(b" + reg32 + ", numDescriptors = " + descRange.numDescriptors + "),";
            case 3:
              baseShaderRegister = descRange.baseShaderRegister;
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // __add__@21
              s = s + "Sampler(s" + baseShaderRegister + ", space=" + descRange.registerSpace + ", numDescriptors = " + descRange.numDescriptors + "),";
          }
        }
        // __add__@21
        // __add__@21
        // __add__@21
        s = s + "visibility = " + vis + "),";
        break;
      }
      continue;
    }
    // __add__@21
    s = s + "
";
    return s;
  }

  function unsafeCastTo(c: Dynamic, _: hl.Class): Dynamic {
    return v;
  }

  function computeRootSignature(_: hxsl.RuntimeShader): other {
    var allocatedParams = 16;
    // alloc_carray@25691
    var params = alloc_carray(dx.$RootParameterDescriptorTable.__type__, allocatedParams);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var paramsCount = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var regBufCount = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var regTexCount = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var regUAVCount = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var regSamplerCount = allocI32(alloc_bytes(4), 1);
    // alloc_array@333
    // <none>@334
    var ranges = <none>(alloc_array(dx.$RootParameterDescriptorTable.__type__, 0));
    // alloc_array@333
    alloc_array(dx.$RootParameterDescriptorTable.__type__, 1)[0] = false;
    // <none>@334
    var globalsParamsCBV = <none>(alloc_array(dx.$RootParameterDescriptorTable.__type__, 1));
    // alloc_array@333
    alloc_array(dx.$RootParameterDescriptorTable.__type__, 1)[0] = false;
    // <none>@334
    var vertexParamsCBV = <none>(alloc_array(dx.$RootParameterDescriptorTable.__type__, 1));
    // alloc_array@333
    alloc_array(dx.$RootParameterDescriptorTable.__type__, 1)[0] = false;
    // <none>@334
    var fragmentParamsCBV = <none>(alloc_array(dx.$RootParameterDescriptorTable.__type__, 1));
    // closure capture
    <construct0>().0 = params;
    // closure capture
    <construct0>().1 = paramsCount;
    // closure capture
    <construct0>().2 = ranges;
    // closure : <none>@29905
    var allocDescTable = (vis: other, rangeCount: Int, _: other) -> {
      rangeCount = if (reg2 == null) {
        1;
      } else {
        reg2;
      };
      if (vis.1.length <= 0) {
        // __expand@332
        vis.1.__expand(0);
      }
      reg10++;
      vis.1.bytes[0 << 2] = reg10;
      var p = vis.0[vis.1.bytes[0 << 2]];
      p.parameterType = 0;
      p.numDescriptorRanges = rangeCount;
      // alloc_carray@25691
      var rangeArr = alloc_carray(dx.$DescriptorRange.__type__, rangeCount);
      while (rangeCount > 0) {
        var i = 0;
        i++;
        var range = rangeArr[i];
        // get_constant@27862
        range.offsetInDescriptorsFromTableStart = get_constant(2);
        // push@64
      }
      p.descriptorRanges = rangeArr;
      p.shaderVisibility = rangeCount;
      return rangeArr;
    };
    // closure capture
    <construct0>().0 = params;
    // closure capture
    <construct0>().1 = paramsCount;
    // closure capture
    <construct0>().2 = regBufCount;
    // closure capture
    <construct0>().3 = allocDescTable;
    // closure : <none>@29906
    var allocConsts = (size: other, vis: Int, type: Int, _: other) -> {
      if (size.2.length <= 0) {
        // __expand@332
        size.2.__expand(0);
      }
      reg10++;
      size.2.bytes[0 << 2] = reg10;
      var reg = size.2.bytes[0 << 2];
      if (vis == 0) {
        return -1;
      }
      if (reg3 != null) {
        var pid = if (size.1.length <= 0) {
          0;
        } else {
          size.1.bytes[pid << 2];
        };
        var r = size.3(type, null)[0];
        r.rangeType = reg3;
        r.numDescriptors = 1;
        r.baseShaderRegister = reg;
        r.registerSpace = 0;
        return pid || 256;
      }
      if (size.1.length <= 0) {
        // __expand@332
        size.1.__expand(0);
      }
      pid = size.1.bytes[0 << 2];
      pid++;
      size.1.bytes[0 << 2] = pid;
      var p = size.0[pid];
      p.parameterType = 1;
      p.shaderRegister = reg;
      p.shaderVisibility = type;
      p.num32BitValues = vis << 2;
      return pid;
    };
    // closure capture
    <construct0>().0 = paramsCount;
    // closure capture
    <construct0>().1 = regBufCount;
    // closure capture
    <construct0>().2 = regTexCount;
    // closure capture
    <construct0>().3 = regUAVCount;
    // closure capture
    <construct0>().4 = regSamplerCount;
    // closure capture
    <construct0>().5 = globalsParamsCBV;
    // closure capture
    <construct0>().6 = vertexParamsCBV;
    // closure capture
    <construct0>().7 = fragmentParamsCBV;
    // closure capture
    <construct0>().8 = allocDescTable;
    // closure capture
    <construct0>().9 = allocConsts;
    // closure : <none>@29907
    var allocParams = (sh: other, _: hxsl.RuntimeShaderData) -> {
      switch (reg1.kind.constructorIndex) {
        default:
          var vis = 0;
        case 0:
          vis = 1;
        case 1:
          vis = 5;
      }
      if (sh.4.length <= 0) {
        // __expand@332
        sh.4.__expand(0);
      }
      sh.4.bytes[0 << 2] = 0;
      if (sh.3.length <= 0) {
        // __expand@332
        sh.3.__expand(0);
      }
      sh.3.bytes[0 << 2] = 0;
      if (sh.2.length <= 0) {
        // __expand@332
        sh.2.__expand(0);
      }
      sh.2.bytes[0 << 2] = 0;
      if (sh.1.length <= 0) {
        // __expand@332
        sh.1.__expand(0);
      }
      sh.1.bytes[0 << 2] = 0;
      var regs = new h3d.impl.ShaderRegisters@11453();
      if (sh.5.length <= 0) {
      }
      if (sh.5.array[0]) {
      }
      regs.globals = sh.9(reg1.globalsSize, vis, null);
      if (reg1.kind == [unknown enum variant]) {
        if (sh.7.length <= 0) {
        }
      } else {
        if (sh.6.length <= 0) {
        }
      }
      if (sh.6.array[0]) {
      }
      regs.params = sh.9(reg1.paramsSize, vis, null);
      if (sh.0.length <= 0) {
      }
      regs.buffers = sh.0.bytes[0 << 2];
      if (reg1.bufferCount > 0) {
        // alloc_array@333
        // <none>@334
        regs.bufferTypes = <none>(alloc_array([missing expr], 0));
        // alloc_bytes@14396
        // allocI32@53
        regs.bufferStrides = allocI32(alloc_bytes(0), 0);
        var uavCount = 0;
        var p = reg1.buffers;
        while (p != null) {
          if (p.type.constructorIndex == 16) {
            var type = p.type.0;
            var kind = p.type.2;
            // push@64
            switch (kind.constructorIndex) {
              case 0:
                regs.cbvCount++;
                regs.cbvCount = regs.cbvCount;
                // size@24919
                var stride = size(type) << 2;
              case 1:
                regs.storageCount++;
                regs.storageCount = regs.storageCount;
                switch (type.constructorIndex) {
                  case 1:
                }
                if (true) {
                }
                // size@24919
                stride = size(TVec(4, [unknown enum variant])) << 2;
              case 2:
                uavCount++;
                switch (reg31.constructorIndex) {
                  case 1:
                }
                if (true) {
                }
                // size@24919
                stride = size(TVec(4, [unknown enum variant])) << 2;
            }
            // push@302
          }
          // thrown@23
          throw thrown("assert")
          p = p.next;
        }
        var rangeCount = 0;
        if (regs.cbvCount > 0) {
        }
        rangeCount = rangeCount + 0;
        if (regs.storageCount > 0) {
        }
        rangeCount = rangeCount + 0;
        if (uavCount > 0) {
        }
        rangeCount = rangeCount + 0;
        var rangArr = sh.8(vis, rangeCount);
        var i = 0;
        if (regs.cbvCount > 0) {
          var r = rangArr[i];
          r.rangeType = 2;
          if (sh.1.length <= 0) {
          }
          r.baseShaderRegister = sh.1.bytes[0 << 2];
          r.registerSpace = 0;
          r.numDescriptors = regs.cbvCount;
          if (sh.1.length <= 0) {
            // __expand@332
            sh.1.__expand(0);
          }
          sh.1.bytes[0 << 2] = sh.1.bytes[0 << 2] + regs.cbvCount;
          i++;
        }
        if (regs.storageCount > 0) {
          r = rangArr[i];
          r.rangeType = 0;
          if (sh.2.length <= 0) {
          }
          r.baseShaderRegister = sh.2.bytes[0 << 2];
          r.registerSpace = 0;
          r.numDescriptors = regs.storageCount;
          if (sh.2.length <= 0) {
            // __expand@332
            sh.2.__expand(0);
          }
          sh.2.bytes[0 << 2] = sh.2.bytes[0 << 2] + regs.storageCount;
          i++;
        }
        if (uavCount > 0) {
          r = rangArr[i];
          r.rangeType = 1;
          if (sh.3.length <= 0) {
          }
          r.baseShaderRegister = sh.3.bytes[0 << 2];
          r.registerSpace = 0;
          r.numDescriptors = uavCount;
          if (sh.3.length <= 0) {
            // __expand@332
            sh.3.__expand(0);
          }
          sh.3.bytes[0 << 2] = sh.3.bytes[0 << 2] + uavCount;
          i++;
        }
      }
      if (reg1.texturesCount > 0) {
        // alloc_array@333
        // <none>@334
        regs.texturesTypes = <none>(alloc_array([missing expr], 0));
        uavCount = 0;
        p = reg1.data.vars;
        while (reg1.data.vars.length > 0) {
          if (reg1.data.vars.length <= 0) {
            var v = null;
          }
          v = reg1.data.vars.array[0];
          0++;
          if (v.type.constructorIndex == 15) {
            switch (v.type.0.constructorIndex) {
              case 10:
                if (v.type.1.constructorIndex == 0) {
                  var t = v.type.0;
                  var n = v.type.1.0;
                  i = 0;
                  while (n > i) {
                    i++;
                    // push@64
                  }
                  if (t.constructorIndex == 10) {
                    regs.texturesCount = regs.texturesCount + reg14;
                  }
                  uavCount = uavCount + reg14;
                }
              case 11:
                if (v.type.1.constructorIndex == 0) {
                  t = t;
                  n = v.type.1.0;
                  i = 0;
                  while (n > i) {
                    i++;
                    // push@64
                  }
                  if (t.constructorIndex == 10) {
                    regs.texturesCount = regs.texturesCount + reg14;
                  }
                  uavCount = uavCount + reg14;
                }
            }
          }
        }
        if (sh.0.length <= 0) {
        }
        regs.textures = sh.0.bytes[0 << 2];
        rangeCount = 0;
        if (regs.texturesCount > 0) {
        }
        rangeCount = rangeCount + 0;
        if (uavCount > 0) {
        }
        rangeCount = rangeCount + 0;
        var rangeArr = sh.8(vis, rangeCount);
        i = 0;
        if (regs.texturesCount > 0) {
          r = rangeArr[i];
          r.rangeType = 0;
          if (sh.2.length <= 0) {
          }
          r.baseShaderRegister = sh.2.bytes[0 << 2];
          r.registerSpace = 0;
          r.numDescriptors = regs.texturesCount;
          if (sh.2.length <= 0) {
            // __expand@332
            sh.2.__expand(0);
          }
          sh.2.bytes[0 << 2] = sh.2.bytes[0 << 2] + regs.texturesCount;
          i++;
          if (sh.0.length <= 0) {
          }
          regs.samplers = sh.0.bytes[0 << 2];
          r = sh.8(vis, null)[0];
          r.rangeType = 3;
          if (sh.4.length <= 0) {
          }
          r.baseShaderRegister = sh.4.bytes[0 << 2];
          r.registerSpace = 0;
          r.numDescriptors = regs.texturesCount;
          if (sh.4.length <= 0) {
            // __expand@332
            sh.4.__expand(0);
          }
          sh.4.bytes[0 << 2] = sh.4.bytes[0 << 2] + regs.texturesCount;
        }
        if (uavCount > 0) {
          r = rangeArr[i];
          r.rangeType = 1;
          if (sh.3.length <= 0) {
          }
          r.baseShaderRegister = sh.3.bytes[0 << 2];
          r.registerSpace = 0;
          r.numDescriptors = uavCount;
          if (sh.3.length <= 0) {
            // __expand@332
            sh.3.__expand(0);
          }
          sh.3.bytes[0 << 2] = sh.3.bytes[0 << 2] + uavCount;
          i++;
        }
      }
      return regs;
    };
    // closure : <none>@29908
    var calcSize = (sh: hxsl.RuntimeShaderData) -> {
      var s = sh.globalsSize + sh.paramsSize << 2;
      if (sh.texturesCount > 0) {
      }
      s = s + 0;
      if (sh.bufferCount > 0) {
      }
      s = s + 0;
      return s;
    };
    var totalVertex = calcSize(shader.vertex);
    var isCompute = if (shader.mode == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var totalFragment = if (isCompute) {
      0;
    } else {
      calcSize(shader.fragment);
    };
    var total = totalVertex + totalFragment;
    if (total > 64) {
      var vertexParamCostGain = 1 - shader.vertex.paramsSize << 2;
      var fragmentParamCostGain = if (isCompute) {
        0;
      } else {
        1 - shader.fragment.paramsSize << 2;
      };
      var withoutVP = total + vertexParamCostGain;
      var withoutFP = total + fragmentParamCostGain;
      if (withoutVP > 64) {
      }
      if (withoutFP > 64) {
        if (withoutVP > 64) {
          if (vertexParamsCBV.length <= 0) {
            // __expand@84
            vertexParamsCBV.__expand(0);
          }
          vertexParamsCBV.array[0] = true;
          total = withoutVP;
        }
      }
      if (total > 64) {
        if (!isCompute) {
          if (fragmentParamsCBV.length <= 0) {
            // __expand@84
            fragmentParamsCBV.__expand(0);
          }
          fragmentParamsCBV.array[0] = true;
          total = total + fragmentParamCostGain;
        }
      }
      if (total > 64) {
        if (globalsParamsCBV.length <= 0) {
          // __expand@84
          globalsParamsCBV.__expand(0);
        }
        globalsParamsCBV.array[0] = true;
        var vertexGlobalCostGain = 1 - shader.vertex.globalsSize << 2;
        var fragmentGlobalCostGain = if (isCompute) {
          0;
        } else {
          1 - shader.fragment.globalsSize << 2;
        };
        var withoutGlobal = total + vertexGlobalCostGain + fragmentGlobalCostGain;
        if (withoutGlobal > 64) {
          // thrown@23
          throw thrown("Too many params. Should not be possible if every params fall into descriptor table.")
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var regs = <none>(alloc_array(dx.$RootParameterDescriptorTable.__type__, 0));
    // getShaders@3561
    while (shader.getShaders().length > 0) {
      if (shader.getShaders().length <= 0) {
        var s = null;
      }
      s = shader.getShaders().array[0];
      0++;
      // push@64
    }
    if (paramsCount.length <= 0) {
    }
    if (paramsCount.bytes[0 << 2] > allocatedParams) {
      // thrown@23
      throw thrown("ASSERT : Too many parameters")
    }
    var sign = new dx.RootSignatureDesc@10140();
    if (shader.mode == [unknown enum variant]) {
      sign.flags = sign.flags || 32;
      sign.flags = sign.flags || 2;
    } else {
      sign.flags = sign.flags || 1;
    }
    if (!shader.vertex.hasBindless) {
    }
    if (shader.fragment != null) {
      if (shader.fragment.hasBindless) {
        sign.flags = sign.flags || 1024;
        sign.flags = sign.flags || 2048;
      }
    }
    sign.flags = sign.flags || 4;
    sign.flags = sign.flags || 8;
    sign.flags = sign.flags || 16;
    sign.flags = sign.flags || 256;
    sign.flags = sign.flags || 512;
    if (paramsCount.length <= 0) {
    }
    sign.numParameters = paramsCount.bytes[0 << 2];
    sign.parameters = params;
    if (paramsCount.length <= 0) {
    }
    return {params: params, paramsCount: paramsCount.bytes[0 << 2], ranges: ranges, registers: regs, sign: sign};
  }

  function compileShader(_: hxsl.RuntimeShader): h3d.impl.CompiledShader {
    if (!shader.vertex.hasBindless) {
    }
    if (shader.fragment != null) {
      if (shader.fragment.hasBindless) {
        if (!this.useSM6_6) {
          // thrown@23
          throw thrown("Shader using bindless detected, but Shader Model 6.6 is not used. Please call enableBindless().")
        }
      }
    }
    // computeRootSignature@18580
    var res = this.computeRootSignature(shader);
    var c = new h3d.impl.CompiledShader@11452();
    // stringifyRootSignature@18578
    var rootStr = stringifyRootSignature(this, res.sign, "ROOT_SIGNATURE", res.params, res.paramsCount);
    var vs = if (shader.mode == [unknown enum variant]) {
      null;
    } else {
      if (this.useSM6_6) {
      }
      // compileSource@18576
      this.compileSource(shader.vertex, "vs_6_1", rootStr);
    };
    var ps = if (shader.mode == [unknown enum variant]) {
      null;
    } else {
      if (this.useSM6_6) {
      }
      // compileSource@18576
      this.compileSource(shader.fragment, "ps_6_1", rootStr);
    };
    var cs = if (shader.mode == [unknown enum variant]) {
      if (this.useSM6_6) {
      }
      // compileSource@18576
      this.compileSource(shader.vertex, "cs_6_1", rootStr);
    } else {
      null;
    };
    var signSize = 0;
    // serialize_root_signature@27842
    var signBytes = serialize_root_signature(res.sign, 1, signSize);
    // _hx_new@27795
    var sign = _hx_new(signBytes, signSize);
    c.rootSignature = sign;
    c.shader = shader;
    if (shader.mode == [unknown enum variant]) {
      c.isCompute = true;
      var desc = new dx.ComputePipelineStateDesc@10142();
      desc.rootSignature = sign;
      desc.cs.shaderBytecode = cs.b;
      desc.cs.bytecodeLength = cs.length;
      // create_compute_pipeline_state@27841
      c.computePipeline = create_compute_pipeline_state(desc);
      if (res.registers.length <= 0) {
      }
      c.vertexRegisters = res.registers.array[0];
      return c;
    }
    if (res.registers.length <= 0) {
    }
    c.vertexRegisters = res.registers.array[0];
    if (res.registers.length <= 1) {
    }
    c.fragmentRegisters = res.registers.array[1];
    // alloc_array@333
    // <none>@334
    var inputs = <none>(alloc_array([missing expr], 0));
    while (shader.vertex.data.vars.length > 0) {
      if (shader.vertex.data.vars.length <= 0) {
        var v = null;
      }
      v = shader.vertex.data.vars.array[0];
      0++;
      if (v.kind.constructorIndex == 1) {
        // push@64
      }
    }
    // alloc_carray@25691
    var inputLayout = alloc_carray(dx.$InputElementDesc.__type__, inputs.length);
    // alloc_array@333
    // <none>@334
    var format = <none>(alloc_array(dx.$InputElementDesc.__type__, 0));
    var allNames = new haxe.ds.StringMap@137();
    var varNames = new haxe.ds.IntMap@344();
    while (inputs.length > 0) {
      if (inputs.length <= 0) {
        v = null;
      }
      v = inputs.array[0];
      var i = 0;
      i++;
      // varName@29902
    }
    while (reg37.length > 0) {
      if (reg37.length <= 0) {
      }
      reg28++;
      i = 0;
      v = reg37.array[0];
      var d = inputLayout[i];
      var perInst = 0;
      if (v.qualifiers != null) {
        while (v.qualifiers.length > 0) {
          if (v.qualifiers.length <= 0) {
            var q = null;
          }
          q = v.qualifiers.array[0];
          0++;
          if (q.constructorIndex == 9) {
            var k = q.0;
            perInst = k;
          }
        }
      }
      // get@2580
      // semanticName@29903
      // toUtf8@11
      d.semanticName = semanticName(varNames.get(v.id)).toUtf8();
      d.inputSlot = i;
      // push@64
      if (perInst > 0) {
        d.inputSlotClass = 1;
        d.instanceDataStepRate = perInst;
      }
      d.inputSlotClass = 0;
    }
    var p = new dx.GraphicsPipelineStateDesc@8908();
    p.rootSignature = sign;
    p.vs.bytecodeLength = vs.length;
    p.vs.shaderBytecode = vs.b;
    p.ps.bytecodeLength = ps.length;
    p.ps.shaderBytecode = ps.b;
    p.rasterizerState.fillMode = 3;
    p.rasterizerState.cullMode = 1;
    p.primitiveTopologyType = 3;
    p.numRenderTargets = 1;
    p.rtvFormat0 = 28;
    p.dsvFormat = 0;
    p.sampleDesc.count = 1;
    p.sampleMask = -1;
    p.inputLayout.inputElementDescs = inputLayout;
    p.inputLayout.numElements = reg37.length;
    // make@2726
    c.format = make(format);
    c.pipeline = p;
    c.inputLayout = inputLayout;
    c.inputCount = reg37.length;
    while (reg37.length > 0) {
      i = 0;
      i++;
      inputLayout[i].alignedByteOffset = 1;
    }
    return c;
  }

  function disposeResource(_: h3d.impl.ResourceData) {
    // push@64
    r.res = null;
    r.targetState = 0;
    r.state = 0;
  }

  function allocGPU(heapType: Int, state: Int, uav: Int, _: other): other {
    uav = if (uav == null) {
      false;
    } else {
      uav;
    };
    var desc = new dx.ResourceDesc@10119();
    var flags = 0;
    flags = flags || 4096;
    desc.dimension = 1;
    desc.width = size;
    desc.height = 1;
    desc.depthOrArraySize = 1;
    desc.mipLevels = 1;
    desc.sampleDesc.count = 1;
    desc.layout = 1;
    if (uav) {
      desc.flags = desc.flags || 4;
    }
    this.tmp.heap.type = heapType;
    // create_committed_resource@27853
    return create_committed_resource(this.tmp.heap, flags, desc, state, null);
  }

  function allocBuffer(_: h3d.Buffer): h3d.impl.BufferData {
    var size = m.vertices * m.format.strideBytes;
    var buf = new h3d.impl.BufferData@349();
    if (m.flags && 4 == 0) {
    }
    var bufSize = if (m.flags && 8 != 0) {
      // calcCBVSize@18607
      this.calcCBVSize(size);
    } else {
      size;
    };
    buf.targetState = 1024;
    buf.state = 1024;
    if (m.flags && 8 != 0) {
    }
    // allocGPU@18583
    buf.res = allocGPU(this, bufSize, 1, 0, false);
    if (buf.res == null) {
      return null;
    }
    if (m.flags && 4 == 0) {
      if (m.flags && 16 != 0) {
        var view = new dx.IndexBufferView@351();
        // resource_get_gpu_virtual_address@27713
        view.bufferLocation = resource_get_gpu_virtual_address(buf.res);
        if (m.format.strideBytes == 4) {
        }
        view.format = 57;
        view.sizeInBytes = bufSize;
        buf.iview = view;
      } else {
        view = new dx.VertexBufferView@350();
        // resource_get_gpu_virtual_address@27713
        view.bufferLocation = resource_get_gpu_virtual_address(buf.res);
        view.sizeInBytes = bufSize;
        view.strideInBytes = m.format.strideBytes;
        buf.view = view;
      }
    }
    buf.size = bufSize;
    return buf;
  }

  function allocInstanceBuffer(bytes: h3d.impl.InstanceBuffer, _: haxe.io.Bytes) {
    var dataSize = b.commandCount * 5 * 4;
    var buf = new h3d.impl.BufferData@349();
    buf.targetState = 1024;
    buf.state = 1024;
    // allocGPU@18583
    buf.res = allocGPU(this, dataSize, 1, 0, null);
    // allocDynamicBuffer@18608
    var alloc = this.allocDynamicBuffer(bytes.b, dataSize);
    // command_list_copy_buffer_region@27740
    command_list_copy_buffer_region(this.frame.commandList, buf.res, 0, alloc.resource, alloc.offset, dataSize);
    b.data = buf;
  }

  function uploadInstanceBufferBytes(startVertex: h3d.impl.InstanceBuffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, _: Int) {
    var strideBytes = 20;
    // bytes_offset@344
    // updateBuffer@18590
    updateBuffer(this, b.data, bytes_offset(buf.b, bufPos), startVertex * strideBytes, vertexCount * strideBytes);
  }

  function disposeBufferViews(_: h3d.impl.BufferData) {
    // disposeViews@2739
    b.disposeViews(this.cpuSrvHeap);
  }

  function disposeBuffer(_: h3d.Buffer) {
    // disposeResource@18582
    this.disposeResource(v.vbuf);
    // disposeBufferViews@18587
    this.disposeBufferViews(v.vbuf);
    var handle = v.vbuf.handle;
    if (handle != null) {
      // push@64
    }
  }

  function disposeInstanceBuffer(_: h3d.impl.InstanceBuffer) {
    // push@64
    // disposeBufferViews@18587
    this.disposeBufferViews(b.data);
    b.data = null;
  }

  function updateBuffer(bytes: h3d.impl.ResourceData, startByte: hl.Bytes, bytesCount: Int, _: Int) {
    if (this.hasDeviceError) {
      return;
    }
    if (b == null) {
      // thrown@23
      throw thrown("Updating buffer which was not allocated")
    }
    // allocDynamicBuffer@18608
    var alloc = this.allocDynamicBuffer(bytes, bytesCount);
    // transition@18559
    this.transition(b, 1024);
    // flushTransitions@18560
    this.flushTransitions();
    // command_list_copy_buffer_region@27740
    command_list_copy_buffer_region(this.frame.commandList, b.res, startByte, alloc.resource, alloc.offset, bytesCount);
  }

  function uploadIndexData(startIndice: h3d.Buffer, indiceCount: Int, buf: Int, bufPos: hl.types.ArrayBytes_hl_UI16, _: Int) {
    var bits = i.format.strideBytes >> 1;
    // bytes_offset@344
    // updateBuffer@18590
    updateBuffer(this, i.vbuf, bytes_offset(buf.bytes, bufPos << bits), startIndice << bits, indiceCount << bits);
  }

  function uploadBufferData(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: hl.types.ArrayBytes_hl_F32, _: Int) {
    // bytes_offset@344
    var data = bytes_offset(buf.bytes, bufPos << 2);
    // updateBuffer@18590
    updateBuffer(this, b.vbuf, data, startVertex * b.format.strideBytes, vertexCount * b.format.strideBytes);
  }

  function uploadBufferBytes(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, _: Int) {
    // bytes_offset@344
    // updateBuffer@18590
    updateBuffer(this, b.vbuf, bytes_offset(buf.b, bufPos), startVertex * b.format.strideBytes, vertexCount * b.format.strideBytes);
  }

  function readBufferBytes(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, _: Int) {
    var stride = b.format.strideBytes;
    var totalSize = vertexCount * stride;
    // allocGPU@18583
    var tmpBuf = allocGPU(this, totalSize, 3, 1024, null);
    // transition@18559
    this.transition(b.vbuf, 2048);
    // flushTransitions@18560
    this.flushTransitions();
    // command_list_copy_buffer_region@27740
    command_list_copy_buffer_region(this.frame.commandList, tmpBuf, 0, b.vbuf.res, startVertex * stride, totalSize);
    // flushFrame@18646
    this.flushFrame(null);
    // waitGpu@18551
    this.waitGpu();
    // resource_map@27715
    var output = resource_map(tmpBuf, 0, null);
    // bytes_blit@28
    bytes_blit(buf.b, bufPos, output, 0, totalSize);
    // resource_release@27709
    resource_release(tmpBuf);
    // beginFrame@18547
    this.beginFrame();
  }

  function readBufferBytesAsync(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, callback: Int, _: Function) {
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = startVertex;
    // closure capture
    <construct0>().2 = vertexCount;
    // closure capture
    <construct0>().3 = buf;
    // closure capture
    <construct0>().4 = bufPos;
    // closure capture
    <construct0>().5 = callback;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@29910
    // delay@2867
  }

  function getTextureFormat(_: h3d.mat.Texture): Int {
    switch (t.format.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported texture format " + string(t.format))
        return 28;
        return 10;
        return 2;
        return 61;
        return 54;
        return 41;
        return 49;
        return 34;
        return 16;
        return 6;
        return 29;
        return 24;
        return 26;
        return 56;
        return 35;
        return 11;
        var n = t.format.0;
        switch (n) {
          default:
            // thrown@23
            throw thrown("assert")
            return 71;
            return 74;
            return 77;
            return 80;
            return 83;
            return 95;
            return 98;
        }
    }
  }

  function makeTextureDesc(_: h3d.mat.Texture): other {
    var desc = new dx.ResourceDesc@10119();
    if (t.flags && 32768 != 0) {
    }
    desc.dimension = 3;
    desc.width = t.width;
    desc.height = t.height;
    desc.depthOrArraySize = t.t();
    // get_mipLevels@2595
    desc.mipLevels = t.get_mipLevels();
    desc.sampleDesc.count = 1;
    // getTextureFormat@18596
    desc.format = this.getTextureFormat(t);
    return desc;
  }

  function allocTexture(_: h3d.mat.Texture): h3d.impl.TextureData {
    if (t.format.constructorIndex == 22) {
      if (t.width && 3 == 0) {
      }
      if (t.height && 3 != 0) {
        // string@388
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown(string(t) + " is compressed " + t.width + "x" + t.height + " but should be a 4x4 multiple")
      }
    }
    var isRT = if (t.flags && 1 != 0) {
      true;
    } else {
      false;
    };
    if (1 > t.width) {
      t.width = 1;
    }
    if (1 > t.height) {
      t.height = 1;
    }
    // makeTextureDesc@18597
    var desc = this.makeTextureDesc(t);
    var td = new h3d.impl.TextureData@343();
    td.format = desc.format;
    this.tmp.heap.type = 1;
    var clear = null;
    var flags = 0;
    if (isRT) {
      if (t.t != null) {
      }
      var color = if (t.t.color == null) {
        new h3d.Vector4Impl@323(0, 0, 0, 0);
      } else {
        t.t.color;
      };
      clear = this.tmp.clearValue;
    } else {
      flags = flags || 4096;
    }
    if (t.flags && 16384 != 0) {
    }
    if (isRT) {
    }
    if (td.res == null) {
      return null;
    }
    if (t.name == null) {
    }
    var handles = thrown(string(t) + " is compressed " + t.width + "x" + t.height + " but should be a 4x4 multiple");
    var prevBits = t.bits;
    var prevTd = t.t;
    if (handles != null) {
      if (handles == null) {
      } else {
        if (handles. == null) {
        }
      }
      while (reg37.keys().hasNext()) {
        var bits = reg37.keys().next();
        var h = handles.get(bits);
        var srvIndex = h.handle;
        var samplerIndex = h.handle >> 32;
      }
    }
    return td;
  }

  function allocDepthBuffer(_: h3d.mat.Texture): h3d.impl.TextureData {
    var td = new h3d.impl.TextureData@343();
    var desc = new dx.ResourceDesc@10119();
    var flags = 0;
    flags = flags || 4096;
    desc.dimension = 3;
    desc.width = b.width;
    desc.height = b.height;
    desc.depthOrArraySize = 1;
    desc.mipLevels = 1;
    desc.sampleDesc.count = 1;
    // toDxgiDepthFormat@18566
    desc.format = this.toDxgiDepthFormat(b.format);
    desc.flags = desc.flags || 2;
    this.tmp.heap.type = 1;
    this.tmp.clearValue.format = desc.format;
    this.tmp.clearValue.color.r = h3d.impl.$DX12Driver.DEFAULT_DEPTH_VALUE;
    // set_stencil@18703
    td.targetState = 16;
    td.state = 16;
    // create_committed_resource@27853
    td.res = create_committed_resource(this.tmp.heap, flags, desc, 16, this.tmp.clearValue);
    return td;
  }

  function disposeTextureViews(_: h3d.impl.TextureData) {
    // disposeViews@2878
    t.disposeViews(this.cpuSrvHeap);
  }

  function disposeTexture(_: h3d.mat.Texture) {
    if (this.frameCount - 1 > t.lastFrame) {
      // resource_release@27709
      resource_release(t.t.res);
    } else {
      // disposeResource@18582
      this.disposeResource(t.t);
    }
    // disposeTextureViews@18600
    this.disposeTextureViews(t.t);
    // get@2568
    var handles = this.textureHandles.get(t);
    if (handles != null) {
      // iterator@2584
      var h = handles.iterator();
      while (h.hasNext()) {
        h = h.next();
        // push@64
      }
      if (t.realloc == null) {
        // remove@2570
      }
    }
    t.t = null;
  }

  function disposeDepthBuffer(_: h3d.mat.Texture) {
    // disposeResource@18582
    this.disposeResource(t.t);
    t.t = null;
  }

  function uploadTextureBitmap(bmp: h3d.mat.Texture, mipLevel: hxd.BitmapData, side: Int, _: Int) {
    // getPixels@2946
    var pixels = bmp.getPixels();
    // uploadTexturePixels@18604
    uploadTexturePixels(this, t, pixels, mipLevel, side);
    // dispose@2916
    pixels.dispose();
  }

  function uploadTexturePixels(pixels: h3d.mat.Texture, mipLevel: hxd.Pixels, side: Int, _: Int) {
    // convert@2911
    pixels.convert(t.format);
    // get_mipLevels@2595
    if (t.get_mipLevels() <= mipLevel) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // get_mipLevels@2595
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Mip level outside texture range : " + mipLevel + " (max = " + t.get_mipLevels() - 1 + ")")
    }
    var is3d = if (t.flags && 32768 != 0) {
      true;
    } else {
      false;
    };
    var subRes = if (is3d) {
      reg7;
    } else {
      // get_mipLevels@2595
      subRes + side * t.get_mipLevels();
    };
    // get_required_intermediate_size@27714
    var tmpSize = get_required_intermediate_size(t.t.res, subRes, 1);
    if (is3d) {
      tmpSize = tmpSize / t.t();
    }
    // get_constant@27862
    var textureAlignment = get_constant(1);
    if (t.t.state == 0) {
      if (t.t.targetState == 0) {
      }
    }
    var useCopy = if (tmpSize <= h3d.impl.$DX12Driver.COPY_BUFFER_SIZE) {
      true;
    } else {
      false;
    };
    var cmd = if (useCopy) {
      var offs = this.frame.copyBufferCursor % textureAlignment;
      if (offs != 0) {
        this.frame.copyBufferCursor = this.frame.copyBufferCursor + textureAlignment - offs;
      }
      if (this.frame.copyBufferCursor + tmpSize > h3d.impl.$DX12Driver.COPY_BUFFER_SIZE) {
        // command_list_close@27731
        command_list_close(this.frame.copyCommandList);
        // command_queue_execute_command_list@27720
        command_queue_execute_command_list(this.copyQueue, this.frame.copyCommandList);
        // waitCopy@18549
        this.waitCopy();
        // command_allocator_reset@27726
        command_allocator_reset(this.frame.copyAllocator);
        // command_list_reset@27735
        command_list_reset(this.frame.copyCommandList, this.frame.copyAllocator, null);
        this.frame.copyBufferCursor = 0;
      }
      var allocation = this.tmp.bufferAllocation;
      allocation.resource = this.frame.copyBuffer;
      allocation.offset = this.frame.copyBufferCursor;
      // resource_map@27715
      // bytes_offset@344
      allocation.cpuAddress = bytes_offset(resource_map(this.frame.copyBuffer, 0, null), this.frame.copyBufferCursor);
      this.frame.copyBufferCursor = this.frame.copyBufferCursor + tmpSize;
      this.frame.copyCommandList;
    } else {
      // transition@18559
      this.transition(t.t, 1024);
      // flushTransitions@18560
      this.flushTransitions();
      // alloc@18741
      allocation = this.frame.bufferAllocator.alloc(tmpSize, textureAlignment, this.tmp.bufferAllocation);
      this.frame.commandList;
    };
    var dst = this.tmp.dstTextureLocation;
    dst.res = t.t.res;
    dst.placedFootprint.offset = subRes;
    dst.type = 0;
    // makeTextureDesc@18597
    var dstDesc = this.makeTextureDesc(t);
    var src = this.tmp.srcTextureLocation;
    src.res = allocation.resource;
    src.type = 1;
    var numRow = this.tmp.copyableInfosBytes;
    // bytes_offset@344
    var rowSizeInBytes = bytes_offset(this.tmp.copyableInfosBytes, 8);
    // get_copyable_footprints@27851
    get_copyable_footprints(dstDesc, subRes, 1, allocation.offset, src.placedFootprint, numRow, rowSizeInBytes, null);
    var rowPitch = src.placedFootprint.footprint.rowPitch;
    // bytes_offset@344
    var data = bytes_offset(pixels.bytes.b, pixels.offset);
    numRow = numRow[0 << 3];
    rowSizeInBytes = rowSizeInBytes[0 << 3];
    while (numRow > 0) {
      var i = 0;
      i++;
      // bytes_blit@28
      bytes_blit(allocation.cpuAddress, rowPitch * i, data, rowSizeInBytes * i, rowSizeInBytes);
    }
    src.placedFootprint.footprint.depth = 1;
    if (is3d) {
    }
    // command_list_copy_texture_region@27741
    command_list_copy_texture_region(cmd, dst, 0, 0, 0, src, null);
    t.flags = t.flags || 256;
    // set_lastFrame@2592
  }

  function copyTexture(to: h3d.mat.Texture, _: h3d.mat.Texture): Bool {
    if (from.t != null) {
      if (from.format == to.format) {
        if (from.width == to.width) {
          if (from.height == to.height) {
            if (from.t() == to.t()) {
              // get_mipLevels@2595
              // get_mipLevels@2595
            }
          }
        }
      }
    }
    if (from.get_mipLevels() != to.get_mipLevels()) {
      return false;
    }
    if (to.t == null) {
      var prev = from.lastFrame;
      // preventAutoDispose@2605
      from.preventAutoDispose();
      // alloc@2601
      to.alloc();
      from.lastFrame = prev;
      if (from.t == null) {
        // thrown@23
        throw thrown("assert")
      }
      if (to.t == null) {
        return false;
      }
    }
    // set_lastFrame@2592
    // set_lastFrame@2592
    // transition@18559
    this.transition(from.t, 2048);
    // transition@18559
    this.transition(to.t, 1024);
    // flushTransitions@18560
    this.flushTransitions();
    var dst = this.tmp.dstTextureLocation;
    var src = this.tmp.srcTextureLocation;
    dst.res = to.t.res;
    src.res = from.t.res;
    if (dst.res != null) {
    }
    if (src.res == null) {
      // thrown@23
      throw thrown("assert")
    }
    dst.type = 0;
    src.type = 0;
    var is3d = if (to.flags && 32768 != 0) {
      true;
    } else {
      false;
    };
    var subResCount = if (is3d) {
      // get_mipLevels@2595
      to.get_mipLevels();
    } else {
      // get_mipLevels@2595
      to.t() * to.get_mipLevels();
    };
    while (subResCount > 0) {
      var i = 0;
      i++;
      dst.placedFootprint.offset = i;
      src.placedFootprint.offset = i;
      // command_list_copy_texture_region@27741
      command_list_copy_texture_region(this.frame.commandList, dst, 0, 0, 0, src, null);
    }
    to.flags = to.flags || 256;
    while (this.currentRenderTargets.length > 0) {
      if (this.currentRenderTargets.length <= 0) {
        var t = null;
      }
      t = this.currentRenderTargets.array[0];
      0++;
      if (t != to) {
      }
      if (t == from) {
        // transition@18559
        this.transition(t.t, 4);
      }
    }
    return true;
  }

  function uploadShaderBuffers(which: h3d.shader.Buffers, _: Int) {
    // uploadBuffers@18623
    uploadBuffers(this, buffers, buffers.vertex, which, this.currentShader.shader.vertex, this.currentShader.vertexRegisters);
    if (!this.currentShader.isCompute) {
      // uploadBuffers@18623
      uploadBuffers(this, buffers, buffers.fragment, which, this.currentShader.shader.fragment, this.currentShader.fragmentRegisters);
    }
  }

  function calcCBVSize(_: Int): Int {
    var sz = dataSize && -256;
    if (sz != dataSize) {
      sz = sz + 256;
    }
    return sz;
  }

  function allocDynamicBuffer(dataSize: hl.Bytes, _: Int): other {
    // alloc@18741
    var allocation = this.frame.bufferAllocator.alloc(dataSize, null, this.tmp.bufferAllocation);
    // bytes_blit@28
    bytes_blit(allocation.cpuAddress, 0, data, 0, dataSize);
    return allocation;
  }

  function hasTexturesChanged(regs: h3d.shader.ShaderBuffers, _: h3d.impl.ShaderRegisters): Bool {
    if (regs.lastHeapCount != this.heapCount) {
      return true;
    }
    while (regs.texturesTypes.length > 0) {
      var i = 0;
      i++;
      if (buf.tex.length <= i) {
        var t = null;
      }
      t = buf.tex.array[i];
      if (t != null) {
        var td = t.t;
      }
      td = null;
      if (t != null) {
        var bits = t.bits;
      }
      bits = -1;
      if (regs.lastTextures.length <= i) {
      }
      if (regs.lastTextures.array[i] == td) {
        if (regs.lastTexturesBits.length <= i) {
        }
      }
      if (regs.lastTexturesBits.bytes[i << 2] != bits) {
        return true;
      }
    }
    return false;
  }

  function toDepthFormat(_: other): Int {
    switch (format.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported depth format " + string(format))
        var fmt = 56;
      case 24:
        fmt = 46;
      case 26:
        fmt = 41;
      case 27:
        fmt = 21;
    }
    return fmt;
  }

  function fillTexViewDesc(srvDesc: h3d.mat.Texture, _: other) {
    if (t.slice > 0) {
      var desc = srvDesc;
      desc.format = t.t.format;
      desc.dimension = 5;
      desc.shader4ComponentMapping = 5768;
      desc.mostDetailedMip = t.__startingMip;
      desc.mipLevels = -1;
      desc.firstArraySlice = t.slice - 1;
      desc.arraySize = 1;
      desc.planeSlice = 0;
      desc.resourceMinLODClamp = 0;
    } else {
      if (t.flags && 2 != 0) {
        desc = srvDesc;
        desc.format = t.t.format;
        desc.dimension = 9;
        desc.shader4ComponentMapping = 5768;
        desc.mostDetailedMip = t.__startingMip;
        desc.mipLevels = -1;
        desc.resourceMinLODClamp = 0;
      } else {
        if (t.flags && 2048 != 0) {
          desc = srvDesc;
          desc.format = t.t.format;
          desc.dimension = 5;
          desc.shader4ComponentMapping = 5768;
          desc.mostDetailedMip = t.__startingMip;
          desc.mipLevels = -1;
          desc.firstArraySlice = 0;
          desc.arraySize = t.t();
          desc.planeSlice = 0;
          desc.resourceMinLODClamp = 0;
        } else {
          if (t.flags && 32768 != 0) {
            desc = srvDesc;
            desc.format = t.t.format;
            desc.dimension = 8;
            desc.shader4ComponentMapping = 5768;
            desc.mostDetailedMip = t.__startingMip;
            desc.mipLevels = -1;
            desc.resourceMinLODClamp = 0;
          } else {
            desc = srvDesc;
            // isDepth@2619
            if (t.isDepth()) {
              switch (t.format.constructorIndex) {
                default:
                  // string@388
                  // __add__@21
                  // thrown@23
                  throw thrown("Unsupported depth format " + string(t.format))
                case 24:
                case 26:
                case 27:
              }
            }
            desc.format = t.t.format;
            desc.dimension = 4;
            desc.shader4ComponentMapping = 5768;
            desc.mostDetailedMip = t.__startingMip;
            desc.mipLevels = -1;
            desc.planeSlice = 0;
            desc.resourceMinLODClamp = 0;
          }
        }
      }
    }
  }

  function fillSamplerDesc(samplerDesc: h3d.mat.Texture, _: other) {
    samplerDesc.comparisonFunc = 1;
    samplerDesc.maxLod = 1000000000000000000000000000000;
    switch (t.filter.constructorIndex) {
      case 0:
        switch (t.mipMap.constructorIndex) {
          case 0:
          case 2:
        }
      case 1:
        switch (t.mipMap.constructorIndex) {
          case 0:
          case 2:
        }
      case 2:
    }
    samplerDesc.filter = 85;
    switch (t.wrap.constructorIndex) {
      case 0:
      case 1:
      case 2:
    }
    samplerDesc.addressW = 2;
    samplerDesc.addressV = 2;
    samplerDesc.addressU = 2;
    // get_anisotropicMaxLevel@2598
    samplerDesc.maxAnisotropy = t.get_anisotropicMaxLevel();
    // get_lodBias@2596
    samplerDesc.mipLODBias = t.get_lodBias();
  }

  function getCpuTexView(_: h3d.mat.Texture): other {
    // getTexBits@18617
    var texBits = this.getTexBits(t);
    var texViewIdx = if (t.t.cpuViewBits == texBits) {
      t.t.cpuViewIndex;
    } else {
      if (t.t.cpuViewsMap != null) {
        // get@2580
        if (t.t.cpuViewsMap.get(texBits) != null) {
          t.t.cpuViewsMap.get(texBits);
        } else {
          -1;
        };
      } else {
        -1;
      };
    };
    if (0 <= texViewIdx) {
      return this.cpuSrvHeap.address + texViewIdx * this.cpuSrvHeap.stride;
    }
    // allocIndex@18728
    texViewIdx = this.cpuSrvHeap.allocIndex();
    // fillTexViewDesc@18611
    this.fillTexViewDesc(t, this.tmp.texViewDesc);
    var texView = this.cpuSrvHeap.address + texViewIdx * this.cpuSrvHeap.stride;
    // create_shader_resource_view@27849
    create_shader_resource_view(t.t.res, this.tmp.texViewDesc, texView);
    // setView@2876
    t.t.setView(texBits, texViewIdx);
    return texView;
  }

  function createTexView(srvAddr: h3d.mat.Texture, _: other) {
    // getCpuTexView@18613
    var texView = this.getCpuTexView(t);
    // copy_descriptors_simple@27863
    copy_descriptors_simple(1, srvAddr, texView, 0);
  }

  function getTexMask(): Int {
    return 2097088;
  }

  function getSamplerBits(_: h3d.mat.Texture): Int {
    // getTexMask@18615
    return t.bits && this.getTexMask() ^ -1;
  }

  function getTexBits(_: h3d.mat.Texture): Int {
    // getTexMask@18615
    var mask = this.getTexMask();
    return t.bits && mask;
  }

  function getCpuSampler(_: h3d.mat.Texture): other {
    // getSamplerBits@18616
    var samplerBits = this.getSamplerBits(t);
    // get@2580
    var samplerIdx = this.cpuSamplersIndex.get(samplerBits);
    if (samplerIdx != null) {
      return this.cpuSamplerHeap.address + samplerIdx * this.cpuSamplerHeap.stride;
    }
    // alloc@18734
    var sampler = this.cpuSamplerHeap.alloc(1);
    // fillSamplerDesc@18612
    this.fillSamplerDesc(t, this.tmp.samplerDesc);
    // create_sampler@27852
    create_sampler(this.tmp.samplerDesc, sampler);
    samplerIdx = sampler - this.cpuSamplerHeap.address / this.cpuSamplerHeap.stride;
    // set@2579
    this.cpuSamplersIndex.set(samplerBits, samplerIdx);
    return sampler;
  }

  function createSampler(samplerAddr: h3d.mat.Texture, _: other) {
    // getCpuSampler@18618
    var sampler = this.getCpuSampler(t);
    // copy_descriptors_simple@27863
    copy_descriptors_simple(1, samplerAddr, sampler, 1);
  }

  function createCBV(cbvAddr: h3d.impl.BufferData, _: other) {
    var desc = this.tmp.cbvDesc;
    // resource_get_gpu_virtual_address@27713
    desc.bufferLocation = resource_get_gpu_virtual_address(vbuf.res);
    desc.sizeInBytes = vbuf.size;
    // create_constant_buffer_view@27847
    create_constant_buffer_view(desc, cbvAddr);
  }

  function createBufferSRV(stride: h3d.impl.BufferData, srvAddr: Int, _: other) {
    var desc = this.tmp.bufferSRV;
    desc.numElements = vbuf.size / stride;
    desc.structureByteStride = stride;
    desc.flags = 0;
    // create_shader_resource_view@27849
    create_shader_resource_view(vbuf.res, desc, srvAddr);
  }

  function createBufferUAV(stride: h3d.impl.BufferData, uavAddr: Int, _: other) {
    var desc = this.tmp.uavDesc;
    desc.numElements = vbuf.size / stride;
    desc.structureSizeInBytes = stride;
    // create_unordered_access_view@27848
    create_unordered_access_view(vbuf.res, null, desc, uavAddr);
  }

  function uploadBuffers(buf: h3d.shader.Buffers, which: h3d.shader.ShaderBuffers, shader: Int, regs: hxsl.RuntimeShaderData, _: h3d.impl.ShaderRegisters) {
    switch (which) {
      case 0:
        var isFragment = if (shader.kind == [unknown enum variant]) {
          true;
        } else {
          false;
        };
        var bind = -1;
        if (shader.globalsSize > 0) {
          var data = buf.globals.bytes;
          var dataSize = shader.globalsSize << 4;
          if (regs.globals && 256 != 0) {
            // alloc@18734
            var srv = this.frame.srvHeap.alloc(1);
            // allocDynamicBuffer@18608
            var alloc = this.allocDynamicBuffer(data, dataSize);
            var desc = if (isFragment) {
              this.tmp.fragmentGlobalDesc;
            } else {
              this.tmp.vertexGlobalDesc;
            };
            // resource_get_gpu_virtual_address@27713
            desc.bufferLocation = resource_get_gpu_virtual_address(alloc.resource) + alloc.offset;
            desc.sizeInBytes = alloc.byteSize;
            // create_constant_buffer_view@27847
            create_constant_buffer_view(desc, srv);
            bind = regs.globals && 255;
            if (this.currentShader.isCompute) {
              // command_list_set_compute_root_descriptor_table@27767
              command_list_set_compute_root_descriptor_table(this.frame.commandList, bind, srv + this.frame.srvHeap.cpuToGpu);
            } else {
              // command_list_set_graphics_root_descriptor_table@27745
              command_list_set_graphics_root_descriptor_table(this.frame.commandList, bind, srv + this.frame.srvHeap.cpuToGpu);
            }
          } else {
            if (this.currentShader.isCompute) {
              // command_list_set_compute_root32_bit_constants@27765
              command_list_set_compute_root32_bit_constants(this.frame.commandList, regs.globals, dataSize >> 2, data, 0);
            } else {
              // command_list_set_graphics_root32_bit_constants@27743
              command_list_set_graphics_root32_bit_constants(this.frame.commandList, regs.globals, dataSize >> 2, data, 0);
            }
          }
          var state = if (isFragment) {
            128;
          } else {
            64;
          };
          var startIdx = shader.paramsTexHandleCount;
          var lastIdx = startIdx + shader.globalsTexHandleCount;
          while (lastIdx > startIdx) {
            var i = startIdx;
            i++;
            if (buf.texHandles.length <= i) {
              var handle = null;
            }
            handle = buf.texHandles.array[i];
            // transition@18559
            this.transition(handle.texture.t, state);
          }
          startIdx = shader.paramsBufHandleCount;
          lastIdx = startIdx + shader.globalsBufHandleCount;
          while (lastIdx > startIdx) {
            i = startIdx;
            i++;
            if (buf.bufHandles.length <= i) {
              handle = null;
            }
            handle = buf.bufHandles.array[i];
            // transition@18559
            this.transition(handle.buffer.vbuf, state);
          }
        }
        if (isFragment) {
          this.lastFragmentGlobalBind = bind;
        } else {
          this.lastVertexGlobalBind = bind;
        }
      case 1:
        if (shader.paramsSize > 0) {
          data = buf.params.bytes;
          dataSize = shader.paramsSize << 4;
          if (regs.params && 256 != 0) {
            // alloc@18734
            srv = this.frame.srvHeap.alloc(1);
            // allocDynamicBuffer@18608
            alloc = this.allocDynamicBuffer(data, dataSize);
            desc = this.tmp.cbvDesc;
            // resource_get_gpu_virtual_address@27713
            desc.bufferLocation = resource_get_gpu_virtual_address(alloc.resource) + alloc.offset;
            desc.sizeInBytes = alloc.byteSize;
            // create_constant_buffer_view@27847
            create_constant_buffer_view(desc, srv);
            if (this.currentShader.isCompute) {
              // command_list_set_compute_root_descriptor_table@27767
              command_list_set_compute_root_descriptor_table(this.frame.commandList, regs.params && 255, srv + this.frame.srvHeap.cpuToGpu);
            } else {
              // command_list_set_graphics_root_descriptor_table@27745
              command_list_set_graphics_root_descriptor_table(this.frame.commandList, regs.params && 255, srv + this.frame.srvHeap.cpuToGpu);
            }
          } else {
            if (this.currentShader.isCompute) {
              // command_list_set_compute_root32_bit_constants@27765
              command_list_set_compute_root32_bit_constants(this.frame.commandList, regs.params, dataSize >> 2, data, 0);
            } else {
              // command_list_set_graphics_root32_bit_constants@27743
              command_list_set_graphics_root32_bit_constants(this.frame.commandList, regs.params, dataSize >> 2, data, 0);
            }
          }
          state = if (shader.kind == [unknown enum variant]) {
            128;
          } else {
            64;
          };
          while (shader.paramsTexHandleCount > 0) {
            i = 0;
            i++;
            if (buf.texHandles.length <= i) {
              handle = null;
            }
            handle = buf.texHandles.array[i];
            // transition@18559
            this.transition(handle.texture.t, state);
          }
          while (shader.paramsBufHandleCount > 0) {
            i = 0;
            i++;
            if (buf.bufHandles.length <= i) {
              handle = null;
            }
            handle = buf.bufHandles.array[i];
            // transition@18559
            this.transition(handle.buffer.vbuf, state);
          }
        }
      case 2:
        if (shader.texturesCount > 0) {
          // hasTexturesChanged@18609
          if (this.hasTexturesChanged(buf, regs)) {
            regs.lastHeapCount = this.heapCount;
            // alloc@18734
            regs.srv = this.frame.srvHeap.alloc(shader.texturesCount);
            // alloc@18734
            regs.samplersView = this.frame.samplerHeap.alloc(regs.texturesCount);
            if (shader.texturesCount > regs.lastTextures.length) {
              // resize@83
              regs.lastTextures.resize(shader.texturesCount);
              // resize@321
              regs.lastTexturesBits.resize(shader.texturesCount);
            }
            var regIndex = regs.buffers + shader.bufferCount;
            var textureIndex = 0;
            var uavIndex = regs.texturesCount;
            while (shader.texturesCount > 0) {
              i = 0;
              i++;
              if (buf.tex.length <= i) {
                var t = null;
              }
              t = buf.tex.array[i];
              if (regs.texturesTypes.length <= i) {
                var pt = null;
              }
              pt = regs.texturesTypes.array[i];
              if (t != null) {
              }
              if (t.t == null) {
                // isDepth@2619
                if (!t.isDepth()) {
                }
                if (t.realloc == null) {
                  if (pt.constructorIndex == 10) {
                    if (pt.0.constructorIndex == 3) {
                      if (pt.1 == false) {
                        t = defaultCubeTexture();
                      }
                      t = this.errorTex;
                    }
                    if (pt.1 == false) {
                      var color = h3d.mat.$Defaults.loadingTextureColor;
                      // fromColor@2883
                      t = fromColor(color, color >> 24 / 255);
                    }
                    t = this.errorTex;
                  }
                  t = this.errorTex;
                }
              }
              if (t != null) {
                if (t.t == null) {
                  if (t.realloc != null) {
                    var s = this.currentShader;
                    // alloc@2601
                    t.alloc();
                    t.realloc();
                    if (this.hasDeviceError) {
                      return;
                    }
                    if (s != this.currentShader) {
                      this.currentShader = null;
                      // selectShader@18624
                      // uploadShaderBuffers@18606
                      this.uploadShaderBuffers(buffers, 0);
                      // uploadShaderBuffers@18606
                      this.uploadShaderBuffers(buffers, 1);
                      // uploadShaderBuffers@18606
                      this.uploadShaderBuffers(buffers, 2);
                      return;
                    }
                  }
                }
              }
              if (buf.tex.length <= i) {
              }
              if (buf.tex.array[i] != null) {
                if (buf.tex.length <= i) {
                }
              }
              if (regs.lastTextures.length <= i) {
                // __expand@84
                regs.lastTextures.__expand(i);
              }
              regs.lastTextures.array[i] = null;
              if (buf.tex.length <= i) {
              }
              if (buf.tex.array[i] != null) {
                if (buf.tex.length <= i) {
                }
              }
              if (regs.lastTexturesBits.length <= i) {
                // __expand@332
                regs.lastTexturesBits.__expand(i);
              }
              regs.lastTexturesBits.bytes[i << 2] = -1;
              // set_lastFrame@2592
              if (pt.constructorIndex == 11) {
                var dim = pt.0;
                var arr = pt.1;
                var chans = pt.2;
                if (t.flags && 2 != 0) {
                  var tdim = [unknown enum variant];
                }
                tdim = dim;
                if (t.flags && 2048 != 0) {
                }
                if (arr == false) {
                }
                if (tdim != tdim) {
                  // string@388
                  // __add__@21
                  // __add__@21
                  // string@388
                  // __add__@21
                  // __add__@21
                  // toString@26438
                  // __add__@21
                  // thrown@23
                  throw thrown("Texture format does not match: " + string(t) + "[" + string(t.format) + "] should be " + toString(pt))
                }
                // alloc@18734
                srv = this.frame.srvHeap.alloc(1);
                if (t.flags && 16384 == 0) {
                  // thrown@23
                  throw thrown("Texture was allocated without Writable flag")
                }
                // transition@18559
                this.transition(t.t, 8);
                desc = this.tmp.wtexDesc;
                // getTextureFormat@18596
                desc.format = this.getTextureFormat(t);
                switch (tdim.constructorIndex) {
                  default:
                    // string@388
                    // __add__@21
                    // thrown@23
                    throw thrown("Unsupported RWTexture " + string(t))
                    if (arr) {
                    }
                  case 1:
                    if (arr) {
                    }
                  case 2:
                    if (arr == false) {
                    }
                    // string@388
                    // __add__@21
                    // thrown@23
                    throw thrown("Unsupported RWTexture " + string(t))
                }
                desc.viewDimension = 8;
                desc.int0 = t.__startingMip;
                if (desc.viewDimension == 5) {
                  desc.int3 = 0;
                }
                desc.int1 = 0;
                if (t.flags && 32768 != 0) {
                  desc.int2 = t.t();
                }
                if (arr) {
                  desc.int1 = 0;
                  desc.int2 = 1;
                }
                // create_unordered_access_view@27848
                create_unordered_access_view(t.t.res, null, desc, regs.srv + uavIndex * this.frame.srvHeap.stride);
                uavIndex++;
                continue;
              }
              if (shader.kind == [unknown enum variant]) {
                state = 128;
              }
              state = 64;
              // transition@18559
              this.transition(t.t, state);
              // createTexView@18614
              this.createTexView(t, regs.srv + textureIndex * this.frame.srvHeap.stride);
              // createSampler@18619
              this.createSampler(t, regs.samplersView + textureIndex * this.frame.samplerHeap.stride);
              textureIndex++;
            }
          } else {
            while (shader.texturesCount > 0) {
              i = 0;
              i++;
              if (buf.tex.length <= i) {
                t = null;
              }
              t = buf.tex.array[i];
              if (t != null) {
              }
              if (t.t == null) {
                continue;
              }
              if (regs.texturesTypes.length <= i) {
                pt = null;
              }
              pt = regs.texturesTypes.array[i];
              if (pt.constructorIndex == 11) {
                state = 8;
              }
              if (shader.kind == [unknown enum variant]) {
                state = 128;
              }
              state = 64;
              // transition@18559
              this.transition(t.t, state);
            }
          }
          if (this.currentShader.isCompute) {
            // command_list_set_compute_root_descriptor_table@27767
            command_list_set_compute_root_descriptor_table(this.frame.commandList, regs.textures, regs.srv + this.frame.srvHeap.cpuToGpu);
            if (regs.texturesCount > 0) {
              // command_list_set_compute_root_descriptor_table@27767
              command_list_set_compute_root_descriptor_table(this.frame.commandList, regs.samplers, regs.samplersView + this.frame.samplerHeap.cpuToGpu);
            }
          } else {
            // command_list_set_graphics_root_descriptor_table@27745
            command_list_set_graphics_root_descriptor_table(this.frame.commandList, regs.textures, regs.srv + this.frame.srvHeap.cpuToGpu);
            if (regs.texturesCount > 0) {
              // command_list_set_graphics_root_descriptor_table@27745
              command_list_set_graphics_root_descriptor_table(this.frame.commandList, regs.samplers, regs.samplersView + this.frame.samplerHeap.cpuToGpu);
            }
          }
        }
      case 3:
        if (shader.bufferCount > 0) {
          // alloc@18734
          srv = this.frame.srvHeap.alloc(shader.bufferCount);
          var cbvIndex = 0;
          var storageIndex = regs.cbvCount;
          uavIndex = regs.cbvCount + regs.storageCount;
          while (shader.bufferCount > 0) {
            i = 0;
            i++;
            if (buf.buffers.length <= i) {
              var b = null;
            }
            b = buf.buffers.array[i];
            var cbv = b.vbuf;
            if (cbv != null) {
              if (regs.bufferTypes.length <= i) {
              }
              switch (regs.bufferTypes.array[i].constructorIndex) {
                default:
                  // thrown@23
                  throw thrown("assert")
                  if (cbv.view != null) {
                    // thrown@23
                    throw thrown("Buffer was allocated without UniformBuffer flag")
                  }
                  // transition@18559
                  this.transition(cbv, 1);
                  var cbvAddress = srv + cbvIndex * this.frame.srvHeap.stride;
                  var cViewIndex = cbv.cViewIndex;
                  if (cViewIndex == -1) {
                    // allocIndex@18728
                    cViewIndex = this.cpuSrvHeap.allocIndex();
                    cbv.cViewIndex = cViewIndex;
                    // createCBV@18620
                    this.createCBV(cbv, this.cpuSrvHeap.address + cViewIndex * this.cpuSrvHeap.stride);
                  }
                  // copy_descriptors_simple@27863
                  copy_descriptors_simple(1, cbvAddress, this.cpuSrvHeap.address + cViewIndex * this.cpuSrvHeap.stride, 0);
                  cbvIndex++;
                case 1:
                  if (shader.kind == [unknown enum variant]) {
                    state = 128;
                  }
                  state = 64;
                  // transition@18559
                  this.transition(cbv, state);
                  var srvAddress = srv + storageIndex * this.frame.srvHeap.stride;
                  if (regs.bufferStrides.length <= i) {
                    var stride = 0;
                  }
                  stride = regs.bufferStrides.bytes[i << 2];
                  if (cbv.sViewStride == stride) {
                    var sViewIndex = cbv.sViewIndex;
                  }
                  if (cbv.sViewsMap != null) {
                    // get@2580
                    if (cbv.sViewsMap.get(stride) != null) {
                    }
                    sViewIndex = -1;
                  }
                  sViewIndex = -1;
                  if (sViewIndex == -1) {
                    // allocIndex@18728
                    sViewIndex = this.cpuSrvHeap.allocIndex();
                    // createBufferSRV@18621
                    this.createBufferSRV(cbv, stride, this.cpuSrvHeap.address + sViewIndex * this.cpuSrvHeap.stride);
                    // setSRV@2736
                    cbv.setSRV(stride, sViewIndex);
                  }
                  // copy_descriptors_simple@27863
                  copy_descriptors_simple(1, srvAddress, this.cpuSrvHeap.address + sViewIndex * this.cpuSrvHeap.stride, 0);
                  storageIndex++;
                case 2:
                  if (b.flags && 8 == 0) {
                    // thrown@23
                    throw thrown("Buffer was allocated without ReadWriteBuffer flag")
                  }
                  // transition@18559
                  this.transition(cbv, 8);
                  var uavAddress = srv + uavIndex * this.frame.srvHeap.stride;
                  if (regs.bufferStrides.length <= i) {
                    stride = 0;
                  }
                  stride = regs.bufferStrides.bytes[i << 2];
                  if (cbv.uViewStride == stride) {
                    var uViewIndex = cbv.uViewIndex;
                  }
                  if (cbv.uViewsMap != null) {
                    // get@2580
                    if (cbv.uViewsMap.get(stride) != null) {
                    }
                    uViewIndex = -1;
                  }
                  uViewIndex = -1;
                  if (uViewIndex == -1) {
                    // allocIndex@18728
                    uViewIndex = this.cpuSrvHeap.allocIndex();
                    // createBufferUAV@18622
                    this.createBufferUAV(cbv, stride, this.cpuSrvHeap.address + uViewIndex * this.cpuSrvHeap.stride);
                    // setUAV@2738
                    cbv.setUAV(stride, uViewIndex);
                  }
                  // copy_descriptors_simple@27863
                  copy_descriptors_simple(1, uavAddress, this.cpuSrvHeap.address + uViewIndex * this.cpuSrvHeap.stride, 0);
                  uavIndex++;
              }
            }
          }
          if (this.currentShader.isCompute) {
            // command_list_set_compute_root_descriptor_table@27767
            command_list_set_compute_root_descriptor_table(this.frame.commandList, regs.buffers, srv + this.frame.srvHeap.cpuToGpu);
          } else {
            // command_list_set_graphics_root_descriptor_table@27745
            command_list_set_graphics_root_descriptor_table(this.frame.commandList, regs.buffers, srv + this.frame.srvHeap.cpuToGpu);
          }
        }
    }
  }

  function selectShader(_: hxsl.RuntimeShader): Bool {
    // get@2580
    var sh = this.compiledShaders.get(shader.id);
    if (sh == null) {
      // compileShader@18581
      sh = this.compileShader(shader);
      // set@2579
      this.compiledShaders.set(shader.id, sh);
    }
    if (this.currentShader == sh) {
      return false;
    }
    this.currentShader = sh;
    if (shader.mode != [unknown enum variant]) {
    }
    this.pipelineBuilder.needFlush = false;
    if (sh.isCompute) {
      // command_list_set_compute_root_signature@27764
      command_list_set_compute_root_signature(this.frame.commandList, this.currentShader.rootSignature);
      if (this.currentPipelineState != this.currentShader.computePipeline) {
        // command_list_set_pipeline_state@27738
        command_list_set_pipeline_state(this.frame.commandList, this.currentShader.computePipeline);
        this.currentPipelineState = this.currentShader.computePipeline;
      }
    } else {
      // command_list_set_graphics_root_signature@27742
      command_list_set_graphics_root_signature(this.frame.commandList, this.currentShader.rootSignature);
    }
    return true;
  }

  function selectMaterial(_: h3d.mat.Pass) {
    var depthClamp = pass.depthClamp;
    if (!depthClamp) {
    }
    if (!this.useDepthClamp) {
    }
    // set_depthClamp@3496
    // selectMaterial@18761
    this.pipelineBuilder.selectMaterial(pass);
    // set_depthClamp@3496
    var st = pass.stencil;
    if (st != null) {
      if (this.curStencilRef != st.reference) {
        this.curStencilRef = st.reference;
        // command_list_om_set_stencil_ref@27755
        command_list_om_set_stencil_ref(this.frame.commandList, st.reference);
      }
    }
  }

  function selectTextureHandles(_: hl.types.ArrayObj) {
    while (handles.length > 0) {
      if (handles.length <= 0) {
        var h = null;
      }
      h = handles.array[0];
      0++;
      var t = h.texture;
      if (h.handle == -1) {
        // thrown@23
        throw thrown("Handle is invalid")
      }
      if (t != null) {
        if (t.t == null) {
          if (t.realloc != null) {
            var s = this.currentShader;
            // alloc@2601
            t.alloc();
            t.realloc();
            if (this.hasDeviceError) {
              return;
            }
            if (s != this.currentShader) {
              // thrown@23
              throw thrown("Shader change detected.")
            }
          }
        }
      }
      // set_lastFrame@2592
      // transition@18559
      this.transition(t.t, 128);
    }
  }

  function selectBufferHandles(_: hl.types.ArrayObj) {
    while (handles.length > 0) {
      if (handles.length <= 0) {
        var h = null;
      }
      h = handles.array[0];
      0++;
      var vbuf = h.buffer.vbuf;
      if (h.handle == -1) {
        // thrown@23
        throw thrown("Handle is invalid")
      }
      // transition@18559
      this.transition(vbuf, 128);
    }
  }

  function selectBuffer(_: h3d.Buffer) {
    var views = this.tmp.vertexViews;
    var bview = buffer.vbuf.view;
    // resolveMapping@2704
    var map = buffer.format.resolveMapping(this.currentShader.format);
    var vbuf = buffer.vbuf;
    while (this.currentShader.inputCount > 0) {
      var i = 0;
      i++;
      var v = views[i];
      if (map.length <= i) {
        var inf = 0;
      }
      inf = map.bytes[i << 2];
      v.bufferLocation = bview.bufferLocation;
      v.sizeInBytes = bview.sizeInBytes;
      v.strideInBytes = bview.strideInBytes;
      if (256 <= inf >> 16) {
        // thrown@23
        throw thrown("assert")
      }
      this.pipelineBuilder.needFlush = true;
    }
    // transition@18559
    this.transition(vbuf, 1);
    // command_list_ia_set_vertex_buffers@27749
    command_list_ia_set_vertex_buffers(this.frame.commandList, 0, this.currentShader.inputCount, views[0]);
  }

  function selectMultiBuffers(buffers: hxd.MultiFormat, _: hl.types.ArrayObj) {
    var views = this.tmp.vertexViews;
    if (formats.mappings.length <= this.currentShader.format.uid) {
    }
    if (formats.mappings.array[this.currentShader.format.uid] == null) {
      // makeMapping@4888
    }
    var map = formats.makeMapping(this.currentShader.format);
    while (map.length > 0) {
      var i = 0;
      i++;
      var v = views[i];
      if (map.length <= i) {
        var inf = 0;
      }
      inf = map.bytes[i << 2];
      if (buffers.length <= inf >> 3 && 255) {
      }
      var vbuf = buffers.array[inf >> 3 && 255].vbuf;
      var bview = vbuf.view;
      v.bufferLocation = bview.bufferLocation;
      v.sizeInBytes = bview.sizeInBytes;
      v.strideInBytes = bview.strideInBytes;
      // transition@18559
      this.transition(vbuf, 1);
      if (256 <= inf >> 16) {
        // thrown@23
        throw thrown("assert")
      }
      this.pipelineBuilder.needFlush = true;
    }
    // command_list_ia_set_vertex_buffers@27749
    command_list_ia_set_vertex_buffers(this.frame.commandList, 0, map.length, views[0]);
  }

  function makePipeline(_: h3d.impl.CompiledShader): other {
    var p = shader.pipeline;
    // getCurrentPass@18763
    var pass = this.pipelineBuilder.getCurrentPass();
    // getDepthProps@18756
    var depth = this.pipelineBuilder.getDepthProps();
    if (pass.wireframe) {
      // set_culling@3494
    }
    var rtCount = this.currentRenderTargets.length;
    if (rtCount == 0) {
      rtCount = 1;
    }
    p.numRenderTargets = rtCount;
    if (h3d.impl.$DX12Driver.CULL.length <= pass.culling.constructorIndex) {
    }
    p.rasterizerState.cullMode = h3d.impl.$DX12Driver.CULL.bytes[pass.culling.constructorIndex << 2];
    if (pass.wireframe) {
    }
    p.rasterizerState.fillMode = 3;
    if (pass.depthTest != [unknown enum variant]) {
    }
    p.depthStencilDesc.depthEnable = 0;
    if (pass.depthWrite) {
    }
    if (!this.depthEnabled) {
    }
    p.depthStencilDesc.depthWriteMask = 1;
    if (h3d.impl.$DX12Driver.COMP.length <= pass.depthTest.constructorIndex) {
    }
    p.depthStencilDesc.depthFunc = h3d.impl.$DX12Driver.COMP.bytes[pass.depthTest.constructorIndex << 2];
    if (!pass.depthClamp) {
    }
    p.rasterizerState.depthClipEnable = 0;
    p.rasterizerState.depthBias = depth.bias;
    p.rasterizerState.slopeScaledDepthBias = depth.slopeScaledBias;
    var bl = p.blendState;
    while (rtCount > 0) {
      var i = 0;
      i++;
      switch (i) {
        default:
          // thrown@23
          throw thrown("assert")
          var t = bl.renderTarget0;
        case 1:
          t = bl.renderTarget1;
        case 2:
          t = bl.renderTarget2;
        case 3:
          t = bl.renderTarget3;
        case 4:
          t = bl.renderTarget4;
        case 5:
          t = bl.renderTarget5;
        case 6:
          t = bl.renderTarget6;
        case 7:
          t = bl.renderTarget7;
      }
      if (pass.blendSrc == [unknown enum variant]) {
      }
      if (pass.blendDst != [unknown enum variant]) {
      }
      t.blendEnable = 0;
      if (h3d.impl.$DX12Driver.BLEND.length <= pass.blendSrc.constructorIndex) {
      }
      t.srcBlend = h3d.impl.$DX12Driver.BLEND.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.BLEND.length <= pass.blendDst.constructorIndex) {
      }
      t.dstBlend = h3d.impl.$DX12Driver.BLEND.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.BLEND_ALPHA.length <= pass.blendAlphaSrc.constructorIndex) {
      }
      t.srcBlendAlpha = h3d.impl.$DX12Driver.BLEND_ALPHA.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.BLEND_ALPHA.length <= pass.blendAlphaDst.constructorIndex) {
      }
      t.dstBlendAlpha = h3d.impl.$DX12Driver.BLEND_ALPHA.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.BLEND_OP.length <= pass.blendOp.constructorIndex) {
      }
      t.blendOp = h3d.impl.$DX12Driver.BLEND_OP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.BLEND_OP.length <= pass.blendAlphaOp.constructorIndex) {
      }
      t.blendOpAlpha = h3d.impl.$DX12Driver.BLEND_OP.bytes[0 << 2];
      t.renderTargetWriteMask = pass.colorMask;
      if (this.currentRenderTargets.length <= i) {
        t = null;
      }
      t = this.currentRenderTargets.array[i];
      if (t == null) {
      }
      switch (i) {
        default:
          // thrown@23
          throw thrown("assert")
          p.rtvFormat0 = t.t.format;
        case 1:
          p.rtvFormat1 = t.t.format;
        case 2:
          p.rtvFormat2 = t.t.format;
        case 3:
          p.rtvFormat3 = t.t.format;
        case 4:
          p.rtvFormat4 = t.t.format;
        case 5:
          p.rtvFormat5 = t.t.format;
        case 6:
          p.rtvFormat6 = t.t.format;
        case 7:
          p.rtvFormat7 = t.t.format;
      }
    }
    // toDxgiDepthFormat@18566
    p.dsvFormat = this.toDxgiDepthFormat(depth.format);
    while (8 > reg26) {
      i = reg26;
      i++;
      switch (i) {
        default:
          // thrown@23
          throw thrown("assert")
          p.rtvFormat0 = 0;
        case 1:
          p.rtvFormat1 = 0;
        case 2:
          p.rtvFormat2 = 0;
        case 3:
          p.rtvFormat3 = 0;
        case 4:
          p.rtvFormat4 = 0;
        case 5:
          p.rtvFormat5 = 0;
        case 6:
          p.rtvFormat6 = 0;
        case 7:
          p.rtvFormat7 = 0;
      }
    }
    while (shader.inputCount > 0) {
      i = 0;
      i++;
      var d = shader.inputLayout[i];
      // getBufferInput@18764
      var inf = this.pipelineBuilder.getBufferInput(i);
      d.alignedByteOffset = inf >> 16;
      if (shader.format.inputs.length <= i) {
      }
      switch (shader.format.inputs.array[i].type) {
        default:
          // thrown@23
          throw thrown("assert")
          switch (inf && 7) {
            default:
              // thrown@23
              throw thrown("assert")
            case 1:
            case 2:
            case 3:
          }
        case 2:
          switch (inf && 7) {
            default:
              // thrown@23
              throw thrown("assert")
            case 1:
            case 2:
            case 3:
          }
        case 3:
          switch (inf && 7) {
            default:
              // thrown@23
              throw thrown("assert")
            case 1:
            case 2:
            case 3:
          }
        case 4:
          switch (inf && 7) {
            default:
              // thrown@23
              throw thrown("assert")
            case 1:
            case 2:
            case 3:
          }
        case 9:
      }
      d.format = 30;
    }
    var stencil = pass.stencil;
    var st = p.depthStencilDesc;
    if (stencil != null) {
    }
    st.stencilEnable = 0;
    if (stencil != null) {
      var front = st.frontFace;
      var back = st.backFace;
      st.stencilReadMask = stencil.readMask;
      st.stencilWriteMask = stencil.writeMask;
      if (h3d.impl.$DX12Driver.COMP.length <= stencil.frontTest.constructorIndex) {
      }
      front.stencilFunc = h3d.impl.$DX12Driver.COMP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.STENCIL_OP.length <= stencil.frontPass.constructorIndex) {
      }
      front.stencilPassOp = h3d.impl.$DX12Driver.STENCIL_OP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.STENCIL_OP.length <= stencil.frontSTfail.constructorIndex) {
      }
      front.stencilFailOp = h3d.impl.$DX12Driver.STENCIL_OP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.STENCIL_OP.length <= stencil.frontDPfail.constructorIndex) {
      }
      front.stencilDepthFailOp = h3d.impl.$DX12Driver.STENCIL_OP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.COMP.length <= stencil.backTest.constructorIndex) {
      }
      back.stencilFunc = h3d.impl.$DX12Driver.COMP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.STENCIL_OP.length <= stencil.backPass.constructorIndex) {
      }
      back.stencilPassOp = h3d.impl.$DX12Driver.STENCIL_OP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.STENCIL_OP.length <= stencil.backSTfail.constructorIndex) {
      }
      back.stencilFailOp = h3d.impl.$DX12Driver.STENCIL_OP.bytes[0 << 2];
      if (h3d.impl.$DX12Driver.STENCIL_OP.length <= stencil.backDPfail.constructorIndex) {
      }
      back.stencilDepthFailOp = h3d.impl.$DX12Driver.STENCIL_OP.bytes[0 << 2];
    }
    // create_graphics_pipeline_state@27840
    return create_graphics_pipeline_state(p);
  }

  function flushPipeline() {
    if (!this.pipelineBuilder.needFlush) {
      return;
    }
    // lookup@18766
    var cache = this.pipelineBuilder.lookup(this.currentShader.pipelines, this.currentShader.inputCount);
    if (cache.pipeline == null) {
      // makePipeline@18630
      cache.pipeline = this.makePipeline(this.currentShader);
    }
    if (this.currentPipelineState != cache.pipeline) {
      // command_list_set_pipeline_state@27738
      command_list_set_pipeline_state(this.frame.commandList, cache.pipeline);
      this.currentPipelineState = cache.pipeline;
    }
  }

  function beginEvent(_: <none>) {}

  function endEvent() {}

  function allocQuery(_: other): h3d.impl.QueryData {
    if (queryKind != [unknown enum variant]) {
      // thrown@23
      throw thrown("Not implemented")
    }
    return new h3d.impl.QueryData@2346();
  }

  function deleteQuery(_: h3d.impl.QueryData) {}

  function beginQuery(_: h3d.impl.QueryData) {}

  function endQuery(_: h3d.impl.QueryData) {
    var heap = if (this.frame.queryHeaps.length <= this.frame.queryCurrentHeap) {
      null;
    } else {
      this.frame.queryHeaps.array[this.frame.queryCurrentHeap];
    };
    if (heap == null) {
      var desc = new dx.QueryHeapDesc@10128();
      desc.type = 1;
      desc.count = 128;
      // create_query_heap@27850
      heap = create_query_heap(desc);
      if (this.frame.queryHeaps.length <= this.frame.queryCurrentHeap) {
        // __expand@84
        this.frame.queryHeaps.__expand(this.frame.queryCurrentHeap);
      }
      this.frame.queryHeaps.array[this.frame.queryCurrentHeap] = heap;
      if (this.frame.queryBuffer != null) {
        // resource_release@27709
        resource_release(this.frame.queryBuffer);
        this.frame.queryBuffer = null;
      }
    }
    reg5++;
    this.frame.queryHeapOffset = reg5;
    q.offset = this.frame.queryHeapOffset;
    q.heap = this.frame.queryCurrentHeap;
    // command_list_end_query@27761
    command_list_end_query(this.frame.commandList, heap, 2, q.offset);
    // push@64
    if (this.frame.queryHeapOffset == 128) {
      this.frame.queryHeapOffset = 0;
      this.frame.queryCurrentHeap++;
      this.frame.queryCurrentHeap = this.frame.queryCurrentHeap;
    }
  }

  function queryResultAvailable(_: h3d.impl.QueryData): Bool {
    if (0 > q.heap) {
    }
    return false;
  }

  function queryResult(_: h3d.impl.QueryData): Float {
    return q.result;
  }

  function beginQueries() {
    if (this.frame.queryBuffer != null) {
    }
    if (this.frame.queriesPending.length == 0) {
      return;
    }
    // resource_map@27715
    var ptr = resource_map(this.frame.queryBuffer, 0, null);
    while (true) {
      // pop@63
      var q = this.frame.queriesPending.pop();
      if (q == null) {
        break;
      }
      if (0 <= q.heap) {
        var position = q.heap * 128 + q.offset;
        var v = ptr[position << 3];
        q.result = v / this.tsFreq + v % this.tsFreq / this.tsFreq * 1000000000;
        q.heap = -1;
      }
    }
    // resource_unmap@27716
    resource_unmap(this.frame.queryBuffer, 0, null);
  }

  function flushQueries() {
    if (this.frame.queryHeapOffset > 0) {
      this.frame.queryCurrentHeap++;
      this.frame.queryCurrentHeap = this.frame.queryCurrentHeap;
    }
    if (this.frame.queryCurrentHeap == 0) {
      return;
    }
    if (this.frame.queryBuffer == null) {
      // allocGPU@18583
      this.frame.queryBuffer = allocGPU(this, this.frame.queryHeaps.length * 128 * 8, 3, 1024, null);
    }
    var position = 0;
    while (this.frame.queryCurrentHeap > 0) {
      var i = 0;
      i++;
      if (this.frame.queryCurrentHeap - 1 > i) {
        var count = 128;
      }
      count = this.frame.queryHeapOffset;
      if (this.frame.queryHeaps.length <= i) {
      }
      // command_list_resolve_query_data@27762
      command_list_resolve_query_data(this.frame.commandList, this.frame.queryHeaps.array[i], 2, 0, count, this.frame.queryBuffer, position);
      position = position + count * 8;
    }
    this.frame.queryCurrentHeap = 0;
    this.frame.queryHeapOffset = 0;
  }

  function draw(startIndex: h3d.Buffer, ntriangles: Int, _: Int) {
    if (this.tmp.rect.right - this.tmp.rect.left > 0) {
    }
    if (this.tmp.rect.bottom - this.tmp.rect.top <= 0) {
      return;
    }
    // flushPipeline@18631
    this.flushPipeline();
    if (this.currentIndex != ibuf) {
      this.currentIndex = ibuf;
      // transition@18559
      this.transition(ibuf.vbuf, 2);
      // command_list_ia_set_index_buffer@27750
      command_list_ia_set_index_buffer(this.frame.commandList, ibuf.vbuf.iview);
    }
    // flushTransitions@18560
    this.flushTransitions();
    // command_list_draw_indexed_instanced@27752
    command_list_draw_indexed_instanced(this.frame.commandList, ntriangles * 3, 1, startIndex, 0, 0);
  }

  function drawInstanced(commands: h3d.Buffer, _: h3d.impl.InstanceBuffer) {
    if (this.tmp.rect.right - this.tmp.rect.left > 0) {
    }
    if (this.tmp.rect.bottom - this.tmp.rect.top <= 0) {
      return;
    }
    // flushPipeline@18631
    this.flushPipeline();
    if (this.currentIndex != ibuf) {
      this.currentIndex = ibuf;
      // transition@18559
      this.transition(ibuf.vbuf, 2);
      // command_list_ia_set_index_buffer@27750
      command_list_ia_set_index_buffer(this.frame.commandList, ibuf.vbuf.iview);
    }
    if (commands.data != null) {
      // transition@18559
      this.transition(commands.data, 512);
      if (commands.countBuffer != null) {
        // transition@18559
        this.transition(commands.countBuffer, 512);
      }
      // flushTransitions@18560
      this.flushTransitions();
      if (commands.countBuffer != null) {
      }
      // command_list_execute_indirect@27753
      command_list_execute_indirect(this.frame.commandList, this.indirectCommand, commands.commandCount, commands.data.res, commands.offset * h3d.impl.$InstanceBuffer.ELEMENT_SIZE, null, commands.countOffset * 4);
    } else {
      // flushTransitions@18560
      this.flushTransitions();
      // command_list_draw_indexed_instanced@27752
      command_list_draw_indexed_instanced(this.frame.commandList, commands.indexCount, commands.commandCount, commands.startIndex, 0, 0);
    }
  }

  function flushHeaps(_: other) {
    rebind = if (rebind == null) {
      false;
    } else {
      rebind;
    };
    // next@18750
    this.frame.srvHeap = this.frame.srvHeapCache.next();
    // next@18750
    this.frame.samplerHeap = this.frame.samplerHeapCache.next();
    this.heapCount++;
    this.heapCount = this.heapCount;
    var arr = this.tmp.descriptors2;
    arr[0] = this.frame.srvHeap.heap;
    arr[1] = this.frame.samplerHeap.heap;
    // command_list_set_descriptor_heaps@27739
    command_list_set_descriptor_heaps(this.frame.commandList, arr);
    if (this.bindlessSrvHeap.freeList.length != this.bindlessSrvHeap.size) {
      // copy_descriptors_simple@27863
      copy_descriptors_simple(this.bindlessSrvHeap.size, this.frame.srvHeap.address, this.bindlessSrvHeap.address, 0);
    }
    if (this.bindlessSamplerHeap.freeList.length != this.bindlessSamplerHeap.size) {
      // copy_descriptors_simple@27863
      copy_descriptors_simple(this.bindlessSamplerHeap.size, this.frame.samplerHeap.address, this.bindlessSamplerHeap.address, 1);
    }
    this.frame.srvHeap.cursor = this.bindlessSrvHeap.size;
    this.frame.samplerHeap.cursor = this.bindlessSamplerHeap.size;
    if (rebind) {
      if (0 <= this.lastVertexGlobalBind) {
        // alloc@18734
        // create_constant_buffer_view@27847
        create_constant_buffer_view(this.tmp.vertexGlobalDesc, this.frame.srvHeap.alloc(1));
        if (this.currentShader.isCompute) {
          // command_list_set_compute_root_descriptor_table@27767
          command_list_set_compute_root_descriptor_table(this.frame.commandList, this.lastVertexGlobalBind, this.frame.srvHeap.alloc(1) + this.frame.srvHeap.cpuToGpu);
        } else {
          // command_list_set_graphics_root_descriptor_table@27745
          command_list_set_graphics_root_descriptor_table(this.frame.commandList, this.lastVertexGlobalBind, this.frame.srvHeap.alloc(1) + this.frame.srvHeap.cpuToGpu);
        }
      }
      if (0 <= this.lastFragmentGlobalBind) {
        // alloc@18734
        // create_constant_buffer_view@27847
        create_constant_buffer_view(this.tmp.fragmentGlobalDesc, this.frame.srvHeap.alloc(1));
        if (this.currentShader.isCompute) {
          // command_list_set_compute_root_descriptor_table@27767
          command_list_set_compute_root_descriptor_table(this.frame.commandList, this.lastFragmentGlobalBind, this.frame.srvHeap.alloc(1) + this.frame.srvHeap.cpuToGpu);
        } else {
          // command_list_set_graphics_root_descriptor_table@27745
          command_list_set_graphics_root_descriptor_table(this.frame.commandList, this.lastFragmentGlobalBind, this.frame.srvHeap.alloc(1) + this.frame.srvHeap.cpuToGpu);
        }
      }
      if (!this.currentShader.shader.vertex.hasBindless) {
      }
      if (this.currentShader.shader.fragment != null) {
        if (this.currentShader.shader.fragment.hasBindless) {
          if (this.currentShader.isCompute) {
            // command_list_set_compute_root_signature@27764
            command_list_set_compute_root_signature(this.frame.commandList, this.currentShader.rootSignature);
          } else {
            // command_list_set_graphics_root_signature@27742
            command_list_set_graphics_root_signature(this.frame.commandList, this.currentShader.rootSignature);
          }
          // command_list_set_pipeline_state@27738
          command_list_set_pipeline_state(this.frame.commandList, this.currentPipelineState);
        }
      }
    }
  }

  function flushShaderBuffers() {
    if (128 <= this.frame.srvHeap.size - this.frame.srvHeap.cursor) {
      if (64 > this.frame.samplerHeap.size - this.frame.samplerHeap.cursor) {
      }
    }
    if (true) {
      // flushHeaps@18644
      this.flushHeaps(true);
    }
  }

  function flushFrame(_: other) {
    onResize = if (onResize == null) {
      false;
    } else {
      onResize;
    };
    // flushQueries@18641
    this.flushQueries();
    // command_list_close@27731
    command_list_close(this.frame.commandList);
    // command_list_close@27731
    command_list_close(this.frame.copyCommandList);
    // command_queue_execute_command_list@27720
    command_queue_execute_command_list(this.copyQueue, this.frame.copyCommandList);
    this.copyFenceValue++;
    this.copyFenceValue = this.copyFenceValue;
    // command_queue_signal@27722
    command_queue_signal(this.copyQueue, this.copyFence, this.copyFenceValue);
    // wait@27858
    wait(this.copyFence, this.copyFenceValue);
    // command_list_execute@27732
    command_list_execute(this.frame.commandList);
    this.currentPipelineState = null;
    this.currentShader = null;
    flush_messages();
    this.fenceValue++;
    this.fenceValue = this.fenceValue;
    this.frame.fenceValue = this.fenceValue;
    // signal@27857
    signal(this.fence, this.frame.fenceValue);
  }

  function present() {
    // transition@18559
    this.transition(this.frame.backBuffer, 0);
    // flushTransitions@18560
    this.flushTransitions();
    // flushFrame@18646
    this.flushFrame(null);
    // present@27859
    present(this.window.vsync);
    // waitForFrame@18648
    this.waitForFrame(get_current_back_buffer_index());
    // beginFrame@18547
    this.beginFrame();
    if (this.hasDeviceError) {
      // println@454
      println("----------- OnContextLost ----------");
      this.hasDeviceError = false;
      // dispose@2751
      this.dispose();
      // reset@18546
      this.reset();
      this.onContextLost();
    }
  }

  function waitForFrame(_: Int) {
    var frame = if (this.frames.length <= index) {
      null;
    } else {
      this.frames.array[index];
    };
    // fence_get_completed_value@27773
    if (frame.fenceValue > fence_get_completed_value(this.fence)) {
      // fence_set_event@27774
      fence_set_event(this.fence, frame.fenceValue, this.fenceEvent);
      // waitevent_wait@27777
    }
  }

  function computeDispatch(y: other, z: other, barrier: other, _: other) {
    x = if (x == null) {
      1;
    } else {
      x;
    };
    y = if (y == null) {
      1;
    } else {
      y;
    };
    z = if (z == null) {
      1;
    } else {
      z;
    };
    barrier = if (barrier == null) {
      true;
    } else {
      barrier;
    };
    // flushTransitions@18560
    this.flushTransitions();
    // command_list_dispatch@27770
    command_list_dispatch(this.frame.commandList, x, y, z);
    if (barrier) {
      // memoryBarrier@18650
      this.memoryBarrier();
    }
  }

  function memoryBarrier() {
    this.needUAVBarrier = true;
  }

  function getTextureHandle(_: h3d.mat.Texture): h3d.mat.TextureHandle {
    var handle = null;
    if (t.t == null) {
      if (t.realloc != null) {
        // alloc@2601
        t.alloc();
        t.realloc();
      }
    }
    // get@2568
    var handles = this.textureHandles.get(t);
    if (handles == null) {
      handles = new haxe.ds.IntMap@344();
      // set@2567
      this.textureHandles.set(t, handles);
    }
    // get@2580
    handle = handles.get(t.bits);
    if (handle == null) {
      // getCpuSampler@18618
      var sampler = this.getCpuSampler(t);
      // getCpuTexView@18613
      var srv = this.getCpuTexView(t);
      // allocIndex@18728
      var srvIndex = this.bindlessSrvHeap.allocIndex();
      // allocIndex@18728
      var samplerIndex = this.bindlessSamplerHeap.allocIndex();
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.bindlessSrvHeap.address + srvIndex * this.bindlessSrvHeap.stride, srv, 0);
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.frame.srvHeap.address + srvIndex * this.frame.srvHeap.stride, srv, 0);
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.bindlessSamplerHeap.address + samplerIndex * this.bindlessSamplerHeap.stride, sampler, 1);
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.frame.samplerHeap.address + samplerIndex * this.frame.samplerHeap.stride, sampler, 1);
      handle = new h3d.mat.TextureHandle@11437(t, samplerIndex << 32 || srvIndex && haxe._Int64.$Int64_Impl_.MASK);
      // set@2579
      handles.set(t.bits, handle);
    }
    return handle;
  }

  function getBufferHandle(_: h3d.Buffer): h3d.BufferHandle {
    var vbuf = b.vbuf;
    var handle = vbuf.handle;
    if (handle == null) {
      // allocIndex@18728
      var viewIndex = this.bindlessSrvHeap.allocIndex();
      var srv = this.bindlessSrvHeap.address + viewIndex * this.bindlessSrvHeap.stride;
      // createBufferSRV@18621
      this.createBufferSRV(b.vbuf, 4, srv);
      // copy_descriptors_simple@27863
      copy_descriptors_simple(1, this.frame.srvHeap.address + viewIndex * this.frame.srvHeap.stride, srv, 0);
      handle = new h3d.BufferHandle@352(b, viewIndex);
      vbuf.handle = handle;
    }
    return handle;
  }

  function isDLSSSupported(_: other): Bool {
    framegen = if (framegen == null) {
      false;
    } else {
      framegen;
    };
    if (!this.dlssReady) {
      return false;
    }
    var adapter = get_adapter();
    var feature = if (framegen) {
      1;
    } else {
      0;
    };
    // is_feature_supported@29915
    var slResult = is_feature_supported(adapter, feature);
    if (slResult == 0) {
    }
    return false;
  }

  function getDLSSOptimalSettings(targetWidth: other, targetHeight: Int, _: Int): h3d.impl.DLSSSettings {
    if (!this.dlssReady) {
      return null;
    }
    switch (mode.constructorIndex) {
      case 0:
        h3d.impl.$DX12Driver.dlssOptions.mode = 0;
      case 1:
        h3d.impl.$DX12Driver.dlssOptions.mode = 1;
      case 2:
        h3d.impl.$DX12Driver.dlssOptions.mode = 2;
      case 3:
        h3d.impl.$DX12Driver.dlssOptions.mode = 3;
      case 4:
        h3d.impl.$DX12Driver.dlssOptions.mode = 4;
      case 5:
        h3d.impl.$DX12Driver.dlssOptions.mode = 5;
      case 6:
        h3d.impl.$DX12Driver.dlssOptions.mode = 6;
    }
    h3d.impl.$DX12Driver.dlssOptions.outputWidth = targetWidth;
    h3d.impl.$DX12Driver.dlssOptions.outputHeight = targetHeight;
    // get_optimal_settings@29917
    var optimalSettings = get_optimal_settings(h3d.impl.$DX12Driver.dlssOptions);
    h3d.impl.$DX12Driver.dlssSettings.optimalWidth = optimalSettings.optimalRenderWidth;
    h3d.impl.$DX12Driver.dlssSettings.optimalHeight = optimalSettings.optimalRenderHeight;
    return h3d.impl.$DX12Driver.dlssSettings;
  }

  function applyDLSS(constants: haxe.ds.EnumValueMap, quality: other, mode: other, _: other) {
    if (!this.dlssReady) {
      return;
    }
    switch (mode.constructorIndex) {
      case 0:
        h3d.impl.$DX12Driver.dlssOptions.mode = 0;
      case 1:
        h3d.impl.$DX12Driver.dlssOptions.mode = 1;
      case 2:
        h3d.impl.$DX12Driver.dlssOptions.mode = 2;
      case 3:
        h3d.impl.$DX12Driver.dlssOptions.mode = 3;
      case 4:
        h3d.impl.$DX12Driver.dlssOptions.mode = 4;
      case 5:
        h3d.impl.$DX12Driver.dlssOptions.mode = 5;
      case 6:
        h3d.impl.$DX12Driver.dlssOptions.mode = 6;
    }
    // get@13570
    var output = resources.get([unknown enum variant]);
    h3d.impl.$DX12Driver.dlssOptions.outputWidth = output.width;
    h3d.impl.$DX12Driver.dlssOptions.outputHeight = output.height;
    h3d.impl.$DX12Driver.dlssOptions.colorBufferHDR = constants.colorBufferHDR;
    switch (quality.constructorIndex) {
      case 0:
        h3d.impl.$DX12Driver.dlssOptions.preset = 11;
      case 1:
        h3d.impl.$DX12Driver.dlssOptions.preset = 13;
      case 2:
        h3d.impl.$DX12Driver.dlssOptions.preset = 12;
    }
    // set_options@29918
    var resCount = 0;
    // keys@13575
    var t = resources.keys();
    while (t.hasNext()) {
      t = t.next();
      resCount++;
    }
    // alloc_carray@25691
    var dlssResources = alloc_carray(heaps.dlss.$DLSSResource.__type__, resCount);
    var idx = 0;
    // keys@13575
    var type = resources.keys();
    while (type.hasNext()) {
      type = type.next();
      // get@13570
      t = resources.get(type);
      var res = dlssResources[idx];
      res.res = t.t.res;
      res.width = t.width;
      res.height = t.height;
      switch (type.constructorIndex) {
        case 0:
          res.type = 0;
        case 1:
          res.type = 1;
        case 2:
          res.type = 2;
        case 3:
          res.type = 3;
      }
      res.state = t.t.state;
      idx++;
    }
    // set_tag_for_frame@29920
    h3d.impl.$DX12Driver.matCameraViewToClip._11 = constants.cameraViewToClip._11;
    h3d.impl.$DX12Driver.matCameraViewToClip._12 = constants.cameraViewToClip._12;
    h3d.impl.$DX12Driver.matCameraViewToClip._13 = constants.cameraViewToClip._13;
    h3d.impl.$DX12Driver.matCameraViewToClip._14 = constants.cameraViewToClip._14;
    h3d.impl.$DX12Driver.matCameraViewToClip._21 = constants.cameraViewToClip._21;
    h3d.impl.$DX12Driver.matCameraViewToClip._22 = constants.cameraViewToClip._22;
    h3d.impl.$DX12Driver.matCameraViewToClip._23 = constants.cameraViewToClip._23;
    h3d.impl.$DX12Driver.matCameraViewToClip._24 = constants.cameraViewToClip._24;
    h3d.impl.$DX12Driver.matCameraViewToClip._31 = constants.cameraViewToClip._31;
    h3d.impl.$DX12Driver.matCameraViewToClip._32 = constants.cameraViewToClip._32;
    h3d.impl.$DX12Driver.matCameraViewToClip._33 = constants.cameraViewToClip._33;
    h3d.impl.$DX12Driver.matCameraViewToClip._34 = constants.cameraViewToClip._34;
    h3d.impl.$DX12Driver.matCameraViewToClip._41 = constants.cameraViewToClip._41;
    h3d.impl.$DX12Driver.matCameraViewToClip._42 = constants.cameraViewToClip._42;
    h3d.impl.$DX12Driver.matCameraViewToClip._43 = constants.cameraViewToClip._43;
    h3d.impl.$DX12Driver.matCameraViewToClip._44 = constants.cameraViewToClip._44;
    h3d.impl.$DX12Driver.matClipToCameraView._11 = constants.clipToCameraView._11;
    h3d.impl.$DX12Driver.matClipToCameraView._12 = constants.clipToCameraView._12;
    h3d.impl.$DX12Driver.matClipToCameraView._13 = constants.clipToCameraView._13;
    h3d.impl.$DX12Driver.matClipToCameraView._14 = constants.clipToCameraView._14;
    h3d.impl.$DX12Driver.matClipToCameraView._21 = constants.clipToCameraView._21;
    h3d.impl.$DX12Driver.matClipToCameraView._22 = constants.clipToCameraView._22;
    h3d.impl.$DX12Driver.matClipToCameraView._23 = constants.clipToCameraView._23;
    h3d.impl.$DX12Driver.matClipToCameraView._24 = constants.clipToCameraView._24;
    h3d.impl.$DX12Driver.matClipToCameraView._31 = constants.clipToCameraView._31;
    h3d.impl.$DX12Driver.matClipToCameraView._32 = constants.clipToCameraView._32;
    h3d.impl.$DX12Driver.matClipToCameraView._33 = constants.clipToCameraView._33;
    h3d.impl.$DX12Driver.matClipToCameraView._34 = constants.clipToCameraView._34;
    h3d.impl.$DX12Driver.matClipToCameraView._41 = constants.clipToCameraView._41;
    h3d.impl.$DX12Driver.matClipToCameraView._42 = constants.clipToCameraView._42;
    h3d.impl.$DX12Driver.matClipToCameraView._43 = constants.clipToCameraView._43;
    h3d.impl.$DX12Driver.matClipToCameraView._44 = constants.clipToCameraView._44;
    h3d.impl.$DX12Driver.matClipToPrevClip._11 = constants.clipToPrevClip._11;
    h3d.impl.$DX12Driver.matClipToPrevClip._12 = constants.clipToPrevClip._12;
    h3d.impl.$DX12Driver.matClipToPrevClip._13 = constants.clipToPrevClip._13;
    h3d.impl.$DX12Driver.matClipToPrevClip._14 = constants.clipToPrevClip._14;
    h3d.impl.$DX12Driver.matClipToPrevClip._21 = constants.clipToPrevClip._21;
    h3d.impl.$DX12Driver.matClipToPrevClip._22 = constants.clipToPrevClip._22;
    h3d.impl.$DX12Driver.matClipToPrevClip._23 = constants.clipToPrevClip._23;
    h3d.impl.$DX12Driver.matClipToPrevClip._24 = constants.clipToPrevClip._24;
    h3d.impl.$DX12Driver.matClipToPrevClip._31 = constants.clipToPrevClip._31;
    h3d.impl.$DX12Driver.matClipToPrevClip._32 = constants.clipToPrevClip._32;
    h3d.impl.$DX12Driver.matClipToPrevClip._33 = constants.clipToPrevClip._33;
    h3d.impl.$DX12Driver.matClipToPrevClip._34 = constants.clipToPrevClip._34;
    h3d.impl.$DX12Driver.matClipToPrevClip._41 = constants.clipToPrevClip._41;
    h3d.impl.$DX12Driver.matClipToPrevClip._42 = constants.clipToPrevClip._42;
    h3d.impl.$DX12Driver.matClipToPrevClip._43 = constants.clipToPrevClip._43;
    h3d.impl.$DX12Driver.matClipToPrevClip._44 = constants.clipToPrevClip._44;
    h3d.impl.$DX12Driver.matPrevClipToClip._11 = constants.prevClipToClip._11;
    h3d.impl.$DX12Driver.matPrevClipToClip._12 = constants.prevClipToClip._12;
    h3d.impl.$DX12Driver.matPrevClipToClip._13 = constants.prevClipToClip._13;
    h3d.impl.$DX12Driver.matPrevClipToClip._14 = constants.prevClipToClip._14;
    h3d.impl.$DX12Driver.matPrevClipToClip._21 = constants.prevClipToClip._21;
    h3d.impl.$DX12Driver.matPrevClipToClip._22 = constants.prevClipToClip._22;
    h3d.impl.$DX12Driver.matPrevClipToClip._23 = constants.prevClipToClip._23;
    h3d.impl.$DX12Driver.matPrevClipToClip._24 = constants.prevClipToClip._24;
    h3d.impl.$DX12Driver.matPrevClipToClip._31 = constants.prevClipToClip._31;
    h3d.impl.$DX12Driver.matPrevClipToClip._32 = constants.prevClipToClip._32;
    h3d.impl.$DX12Driver.matPrevClipToClip._33 = constants.prevClipToClip._33;
    h3d.impl.$DX12Driver.matPrevClipToClip._34 = constants.prevClipToClip._34;
    h3d.impl.$DX12Driver.matPrevClipToClip._41 = constants.prevClipToClip._41;
    h3d.impl.$DX12Driver.matPrevClipToClip._42 = constants.prevClipToClip._42;
    h3d.impl.$DX12Driver.matPrevClipToClip._43 = constants.prevClipToClip._43;
    h3d.impl.$DX12Driver.matPrevClipToClip._44 = constants.prevClipToClip._44;
    h3d.impl.$DX12Driver.vecCameraPos.x = constants.cameraPos.x;
    h3d.impl.$DX12Driver.vecCameraPos.y = constants.cameraPos.y;
    h3d.impl.$DX12Driver.vecCameraPos.z = constants.cameraPos.z;
    h3d.impl.$DX12Driver.vecCameraUp.x = constants.cameraUp.x;
    h3d.impl.$DX12Driver.vecCameraUp.y = constants.cameraUp.y;
    h3d.impl.$DX12Driver.vecCameraUp.z = constants.cameraUp.z;
    h3d.impl.$DX12Driver.vecCameraRight.x = constants.cameraRight.x;
    h3d.impl.$DX12Driver.vecCameraRight.y = constants.cameraRight.y;
    h3d.impl.$DX12Driver.vecCameraRight.z = constants.cameraRight.z;
    h3d.impl.$DX12Driver.vecCameraFwd.x = constants.cameraFwd.x;
    h3d.impl.$DX12Driver.vecCameraFwd.y = constants.cameraFwd.y;
    h3d.impl.$DX12Driver.vecCameraFwd.z = constants.cameraFwd.z;
    h3d.impl.$DX12Driver.dlssConstants.cameraViewToClip = h3d.impl.$DX12Driver.matCameraViewToClip;
    h3d.impl.$DX12Driver.dlssConstants.clipToCameraView = h3d.impl.$DX12Driver.matClipToCameraView;
    h3d.impl.$DX12Driver.dlssConstants.clipToLensClip = h3d.impl.$DX12Driver.matClipToLensClip;
    h3d.impl.$DX12Driver.dlssConstants.clipToPrevClip = h3d.impl.$DX12Driver.matClipToPrevClip;
    h3d.impl.$DX12Driver.dlssConstants.prevClipToClip = h3d.impl.$DX12Driver.matPrevClipToClip;
    h3d.impl.$DX12Driver.dlssConstants.jitterOffsetX = constants.jitterOffsetX;
    h3d.impl.$DX12Driver.dlssConstants.jitterOffsetY = constants.jitterOffsetY;
    h3d.impl.$DX12Driver.dlssConstants.mvecScaleX = constants.mvecScaleX;
    h3d.impl.$DX12Driver.dlssConstants.mvecScaleY = constants.mvecScaleY;
    h3d.impl.$DX12Driver.dlssConstants.cameraPinholeOffsetX = 0;
    h3d.impl.$DX12Driver.dlssConstants.cameraPinholeOffsetY = 0;
    h3d.impl.$DX12Driver.dlssConstants.cameraPos = h3d.impl.$DX12Driver.vecCameraPos;
    h3d.impl.$DX12Driver.dlssConstants.cameraUp = h3d.impl.$DX12Driver.vecCameraUp;
    h3d.impl.$DX12Driver.dlssConstants.cameraRight = h3d.impl.$DX12Driver.vecCameraRight;
    h3d.impl.$DX12Driver.dlssConstants.cameraFwd = h3d.impl.$DX12Driver.vecCameraFwd;
    h3d.impl.$DX12Driver.dlssConstants.cameraNear = constants.cameraNear;
    h3d.impl.$DX12Driver.dlssConstants.cameraFar = constants.cameraFar;
    h3d.impl.$DX12Driver.dlssConstants.cameraFOV = constants.cameraFOV;
    h3d.impl.$DX12Driver.dlssConstants.cameraAspectRatio = constants.cameraAspectRatio;
    h3d.impl.$DX12Driver.dlssConstants.motionVectorsInvalidValue = constants.motionVectorsInvalidValue;
    h3d.impl.$DX12Driver.dlssConstants.depthInverted = constants.depthInverted;
    h3d.impl.$DX12Driver.dlssConstants.cameraMotionIncluded = constants.cameraMotionIncluded;
    h3d.impl.$DX12Driver.dlssConstants.motionVectors3D = false;
    h3d.impl.$DX12Driver.dlssConstants.reset = constants.reset;
    h3d.impl.$DX12Driver.dlssConstants.orthographicProjection = constants.orthographicProjection;
    h3d.impl.$DX12Driver.dlssConstants.motionVectorsDilated = constants.motionVectorsDilated;
    h3d.impl.$DX12Driver.dlssConstants.motionVectorsJittered = constants.motionVectorsJittered;
    h3d.impl.$DX12Driver.dlssConstants.minRelativeLinearDepthObjectSeparation = 40;
    // set_constants@29921
    // evaluate_feature@29922
    // flushHeaps@18644
    this.flushHeaps(true);
  }
}

class h3d.impl.DxFrame {
  var backBuffer: h3d.impl.ResourceData;
  var backBufferView: other;
  var depthBuffer: other;
  var allocator: other;
  var commandList: other;
  var copyAllocator: other;
  var copyCommandList: other;
  var copyBuffer: other;
  var copyBufferCursor: Int;
  var fenceValue: other;
  var toRelease: hl.types.ArrayObj;
  var texHandlesToRelease: hl.types.ArrayObj;
  var bufHandlesToRelease: hl.types.ArrayObj;
  var srvHeap: h3d.impl.ScratchHeap;
  var samplerHeap: h3d.impl.ScratchHeap;
  var srvHeapCache: h3d.impl.ScratchHeapArray;
  var samplerHeapCache: h3d.impl.ScratchHeapArray;
  var queryHeaps: hl.types.ArrayObj;
  var queriesPending: hl.types.ArrayObj;
  var queryCurrentHeap: Int;
  var queryHeapOffset: Int;
  var queryBuffer: other;
  var bufferAllocator: h3d.impl.BufferAllocator;

  static function __constructor__(_: h3d.impl.DxFrame) {
    // alloc_array@333
    // <none>@334
    this.queriesPending = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.queryHeaps = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.bufHandlesToRelease = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.texHandlesToRelease = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toRelease = <none>(alloc_array([missing expr], 0));
    this.copyBufferCursor = 0;
  }

  function getSize(): Float {
    var size = 0;
    // getSize@18751
    size = size + this.srvHeapCache.getSize();
    // getSize@18751
    size = size + this.samplerHeapCache.getSize();
    size = size + h3d.impl.$DX12Driver.COPY_BUFFER_SIZE;
    return size;
  }
}

class h3d.impl.BaseHeap {
  var stride: Int;
  var size: Int;
  var address: other;
  var type: Int;
  var heap: other;
  var cpuToGpu: other;
  var shaderVisible: Bool;

  dynamic function onFree(prevSize: other, _: Int) {
    // thrown@23
    throw thrown("Too many buffers")
  }

  static function __constructor__(type: h3d.impl.BaseHeap, size: Int, shaderVisible: other, _: other) {
    size = if (size == null) {
      8;
    } else {
      size;
    };
    shaderVisible = if (shaderVisible == null) {
      true;
    } else {
      shaderVisible;
    };
    if (this.onFree == null) {
      // closure : onFree@18721
      this.onFree = this.onFree;
    }
    this.type = type;
    if (shaderVisible) {
      if (type != 0) {
      }
    }
    if (type == 1) {
    }
    this.shaderVisible = false;
    // get_descriptor_handle_increment_size@27839
    this.stride = get_descriptor_handle_increment_size(type);
    this.allocHeap(size);
  }

  function getSize(): Int {
    return this.size * this.stride;
  }

  function allocHeap(_: Int) {
    var desc = new dx.DescriptorHeapDesc@8896();
    desc.type = this.type;
    desc.numDescriptors = size;
    if (this.shaderVisible) {
      desc.flags = 1;
    }
    // closure : <none>@29863
    if (desc.<none> == null) {
    } else {
      // closure : <none>@29861
    }
    // allocCheck@16577
    this.heap = allocCheck(desc.<none>.<none>);
    this.size = size;
    // descriptor_heap_get_handle@27788
    this.address = descriptor_heap_get_handle(this.heap, false);
    if (desc.flags == 1) {
      // descriptor_heap_get_handle@27788
    }
    this.cpuToGpu = 0;
  }

  function toGPU(_: other): other {
    return address + this.cpuToGpu;
  }

  function getIndex(_: other): Int {
    return cpuAddress - this.address / this.stride;
  }

  function getCpuAddressAt(_: Int): other {
    return this.address + index * this.stride;
  }

  function getNextHeapSize(): Int {
    return this.size * 3 >> 1;
  }
}

class h3d.impl.ScratchHeap extends h3d.impl.BaseHeap {
  var cursor: Int;

  static function __constructor__(type: h3d.impl.ScratchHeap, size: Int, shaderVisible: other, _: other) {
    size = if (size == null) {
      8;
    } else {
      size;
    };
    shaderVisible = if (shaderVisible == null) {
      true;
    } else {
      shaderVisible;
    };
    // __constructor__@18726
    __constructor__(this, type, size, shaderVisible);
  }

  function allocHeap(_: Int) {
    this.cursor = 0;
    if (this.type == 1) {
      if (size > 2048) {
        // thrown@23
        throw thrown("Max heap size reached")
      }
    }
    // allocHeap@18720
    this.allocHeap(size);
  }

  function alloc(_: Int): other {
    if (this.cursor + count > this.size) {
      var prevCursor = this.cursor;
      this.cursor = 0;
      var prev = this.heap;
      // allocHeap@18733
      this.allocHeap(this.size * 3 >> 1);
      this.onFree(prev, prevCursor);
    }
    var pos = this.cursor;
    this.cursor = this.cursor + count;
    return this.address + pos * this.stride;
  }

  function get_available(): Int {
    return this.size - this.cursor;
  }

  function clear() {
    this.cursor = 0;
  }
}

class h3d.impl.ScratchHeapArray {
  var heaps: hl.types.ArrayObj;
  var type: Int;
  var size: Int;
  var cursor: Int;

  static function __constructor__(type: h3d.impl.ScratchHeapArray, size: Int, _: Int) {
    this.type = type;
    this.size = size;
    // alloc_array@333
    // <none>@334
    this.heaps = <none>(alloc_array([missing expr], 0));
  }

  function reset() {
    this.cursor = 0;
  }

  function next(): h3d.impl.ScratchHeap {
    reg3++;
    this.cursor = reg3;
    var h = if (this.heaps.length <= this.cursor) {
      null;
    } else {
      this.heaps.array[this.cursor];
    };
    if (h == null) {
      h = new h3d.impl.ScratchHeap@11448(this.type, this.size, null);
      // push@64
    } else {
      // clear@18736
      h.clear();
    }
    return h;
  }

  function getSize(): Float {
    var size = 0;
    while (this.heaps.length > 0) {
      if (this.heaps.length <= 0) {
        var h = null;
      }
      h = this.heaps.array[0];
      0++;
      // getSize@18719
      size = size + h.getSize();
    }
    return size;
  }
}

class h3d.impl.BufferAllocator {
  var pages: hl.types.ArrayObj;
  var heap: other;
  var desc: other;
  var flags: Int;
  static var MAX_KEEP_FRAME: Int;

  static function __constructor__(size: h3d.impl.BufferAllocator, _: Int) {
    this.heap = new dx.HeapProperties@10118();
    this.heap.type = 2;
    this.desc = new dx.ResourceDesc@10119();
    this.desc.dimension = 1;
    this.desc.width = size;
    this.desc.height = 1;
    this.desc.depthOrArraySize = 1;
    this.desc.mipLevels = 1;
    this.desc.sampleDesc.count = 1;
    this.desc.layout = 1;
    this.flags = 0;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new h3d.impl.BufferAllocatorPage@22583(this.heap, this.flags, this.desc);
    // <none>@334
    this.pages = <none>(alloc_array([missing expr], 1));
  }

  function reset(_: other) {
    forceDispose = if (forceDispose == null) {
      false;
    } else {
      forceDispose;
    };
    while (this.pages.length > 0) {
      if (this.pages.length <= 0) {
        var p = null;
      }
      p = this.pages.array[0];
      0++;
      // reset@18745
      p.reset();
    }
    var i = 1;
    while (this.pages.length > i) {
      if (this.pages.length <= i) {
        var page = null;
      }
      page = this.pages.array[i];
      if (page.unusedFrame <= 3600) {
      }
      if (forceDispose) {
        // dispose@18746
        page.dispose();
        if (this.pages.length <= this.pages.length - 1) {
        }
        if (this.pages.length <= i) {
          // __expand@84
          this.pages.__expand(i);
        }
        this.pages.array[i] = this.pages.array[this.pages.length - 1];
        // pop@63
        continue;
      }
      i++;
    }
  }

  function dispose() {
    while (this.pages.length > 0) {
      if (this.pages.length <= 0) {
        var p = null;
      }
      p = this.pages.array[0];
      0++;
      // dispose@18746
      p.dispose();
    }
  }

  function alloc(alignment: Int, allocation: other, _: other): other {
    alignment = if (alignment == null) {
      256;
    } else {
      alignment;
    };
    var sz = size && alignment - 1 ^ -1;
    if (sz != size) {
      sz = sz + alignment;
    }
    while (this.pages.length > 0) {
      if (this.pages.length <= 0) {
        var p = null;
      }
      p = this.pages.array[0];
      0++;
      // tryAlloc@18744
      if (p.tryAlloc(sz, alignment, allocation)) {
        return allocation;
      }
    }
    if (this.pages.length <= this.pages.length - 1) {
    }
    var lastCapacity = this.pages.array[this.pages.length - 1].capacity;
    if (sz > lastCapacity >> 1 * 3) {
    }
    this.desc.width = lastCapacity >> 1 * 3;
    p = new h3d.impl.BufferAllocatorPage@22583(this.heap, this.flags, this.desc);
    // tryAlloc@18744
    // push@64
    return allocation;
  }

  function getSize(): Float {
    var size = 0;
    while (this.pages.length > 0) {
      if (this.pages.length <= 0) {
        var p = null;
      }
      p = this.pages.array[0];
      0++;
      size = size + p.capacity;
    }
    return size;
  }
}

class h3d.impl.BlockHeap extends h3d.impl.BaseHeap {
  var freeList: hl.types.ArrayBytes_Int;

  static function __constructor__(type: h3d.impl.BlockHeap, size: Int, shaderVisible: Int, _: Bool) {
    if (shaderVisible) {
      // thrown@23
      throw thrown("BlockHeap cannot be shader visible as its content is copied on resize")
    }
    // __constructor__@18726
    __constructor__(this, type, size, false);
    // alloc_bytes@14396
    // allocI32@53
    while (reg9 > 0) {
      var i = 0;
      i++;
      // push@302
    }
    this.freeList = allocI32(alloc_bytes(0), 0);
  }

  function resize() {
    var prevSize = this.size;
    var prev = this.heap;
    // allocHeap@18720
    this.allocHeap(this.size * 3 >> 1);
    while (this.size > prevSize + 1) {
      var i = prevSize + 1;
      i++;
      // push@302
    }
    this.onFree(prev, prevSize);
  }

  function allocIndex(): Int {
    // pop@301
    var idx = this.freeList.pop();
    if (idx == null) {
      idx = this.size;
      // resize@18727
      this.resize();
    }
    return idx;
  }

  function disposeIndex(_: Int) {
    // push@302
  }

  function get_available(): Int {
    return this.freeList.length;
  }

  function isEmpty(): Bool {
    if (this.freeList.length == this.size) {
    }
    return false;
  }
}

class h3d.impl.TempBuffer {
  var next: h3d.impl.TempBuffer;
  var buffer: other;
  var size: Int;
  var lastUse: Int;

  static function __constructor__(_: h3d.impl.TempBuffer) {}

  function count(): Int {
    var b = this;
    var k = 0;
    while (b != null) {
      k++;
      b = b.next;
    }
    return k;
  }
}

class h3d.impl.BufferAllocatorPage {
  var capacity: Int;
  var unusedFrame: Int;
  var offset: Int;
  var resource: other;
  var cpuAddress: hl.Bytes;

  static function __constructor__(heap: h3d.impl.BufferAllocatorPage, flags: other, desc: Int, _: other) {
    this.offset = 0;
    this.unusedFrame = 0;
    this.capacity = desc.width;
    // closure capture
    <construct0>().0 = heap;
    // closure capture
    <construct0>().1 = flags;
    // closure capture
    <construct0>().2 = desc;
    // closure : <none>@29860
    if ((_: other) -> {
      // create_committed_resource@27853
      return create_committed_resource(reg0.0, reg0.1, reg0.2, 2755, null);
    } == null) {
    } else {
      // closure : <none>@29861
    }
    // allocCheck@16577
    this.resource = allocCheck((_: other) -> {
      // create_committed_resource@27853
      return create_committed_resource(reg0.0, reg0.1, reg0.2, 2755, null);
    }.<none>);
    // resource_map@27715
    this.cpuAddress = resource_map(this.resource, 0, null);
  }

  function tryAlloc(alignment: Int, allocation: other, _: other): Bool {
    alignment = if (alignment == null) {
      256;
    } else {
      alignment;
    };
    var offsetAligned = this.offset && alignment - 1 ^ -1;
    if (offsetAligned != this.offset) {
      offsetAligned = offsetAligned + alignment;
    }
    var newOffset = size + offsetAligned;
    if (newOffset > this.capacity) {
      return false;
    }
    allocation.byteSize = size;
    allocation.offset = offsetAligned;
    // bytes_offset@344
    allocation.cpuAddress = bytes_offset(this.cpuAddress, offsetAligned);
    allocation.resource = this.resource;
    this.offset = newOffset;
    return true;
  }

  function reset() {
    if (this.offset == 0) {
      this.unusedFrame++;
      this.unusedFrame = this.unusedFrame;
    } else {
      this.offset = 0;
      this.unusedFrame = 0;
    }
  }

  function dispose() {
    // resource_release@27709
    resource_release(this.resource);
    this.resource = null;
    this.cpuAddress = null;
  }
}

static function <none>(_: other): other {
  // create_committed_resource@27853
  return create_committed_resource(reg0.0, reg0.1, reg0.2, 2755, null);
}

static function <none>(_: Function): Dynamic {
  return reg0();
}

static function <none>(_: other): other {
  // _hx_new@27786
  return _hx_new(reg0);
}

static function <none>(prev: h3d.impl.DX12Driver, prevSize: other, _: Int) {
  // push@64
}

static function <none>(prev: h3d.impl.DX12Driver, prevSize: other, _: Int) {
  // push@64
}

static function <none>(prev: h3d.impl.DX12Driver, prevSize: other, _: Int) {
  // descriptor_heap_get_handle@27788
  // copy_descriptors_simple@27863
  copy_descriptors_simple(reg2, prev.cpuSrvHeap.address, descriptor_heap_get_handle(prevSize, false), 0);
  // resource_release@27709
  resource_release(prevSize);
}

static function <none>(prev: h3d.impl.DX12Driver, prevSize: other, _: Int) {
  // descriptor_heap_get_handle@27788
  // copy_descriptors_simple@27863
  copy_descriptors_simple(reg2, prev.cpuSamplerHeap.address, descriptor_heap_get_handle(prevSize, false), 1);
  prev.cpuSamplerHeap.cursor = reg2;
  // resource_release@27709
  resource_release(prevSize);
}

static function <none>(prev: h3d.impl.DX12Driver, prevSize: other, _: Int) {
  // descriptor_heap_get_handle@27788
  // copy_descriptors_simple@27863
  copy_descriptors_simple(reg2, prev.bindlessSrvHeap.address, descriptor_heap_get_handle(prevSize, false), 0);
  // resource_release@27709
  resource_release(prevSize);
  // flushHeaps@18644
  prev.flushHeaps(null);
}

static function <none>(prev: h3d.impl.DX12Driver, prevSize: other, _: Int) {
  // descriptor_heap_get_handle@27788
  // copy_descriptors_simple@27863
  copy_descriptors_simple(reg2, prev.bindlessSamplerHeap.address, descriptor_heap_get_handle(prevSize, false), 1);
  // resource_release@27709
  resource_release(prevSize);
  // flushHeaps@18644
  prev.flushHeaps(null);
}

static function <none>(_: other): h3d.impl.TextureData {
  // allocTexture@18598
  return reg0.1.allocTexture(reg0.0);
}

static function <none>(_: other) {
  reg0.1(reg0.0);
}

static function <none>(_: other) {
  reg0.1(reg0.0);
}

static function <none>(vis: other, rangeCount: Int, _: other): other {
  rangeCount = if (reg2 == null) {
    1;
  } else {
    reg2;
  };
  if (vis.1.length <= 0) {
    // __expand@332
    vis.1.__expand(0);
  }
  reg10++;
  vis.1.bytes[0 << 2] = reg10;
  var p = vis.0[vis.1.bytes[0 << 2]];
  p.parameterType = 0;
  p.numDescriptorRanges = rangeCount;
  // alloc_carray@25691
  var rangeArr = alloc_carray(dx.$DescriptorRange.__type__, rangeCount);
  while (rangeCount > 0) {
    var i = 0;
    i++;
    var range = rangeArr[i];
    // get_constant@27862
    range.offsetInDescriptorsFromTableStart = get_constant(2);
    // push@64
  }
  p.descriptorRanges = rangeArr;
  p.shaderVisibility = rangeCount;
  return rangeArr;
}

static function <none>(size: other, vis: Int, type: Int, _: other): Int {
  if (size.2.length <= 0) {
    // __expand@332
    size.2.__expand(0);
  }
  reg10++;
  size.2.bytes[0 << 2] = reg10;
  var reg = size.2.bytes[0 << 2];
  if (vis == 0) {
    return -1;
  }
  if (reg3 != null) {
    var pid = if (size.1.length <= 0) {
      0;
    } else {
      size.1.bytes[pid << 2];
    };
    var r = size.3(type, null)[0];
    r.rangeType = reg3;
    r.numDescriptors = 1;
    r.baseShaderRegister = reg;
    r.registerSpace = 0;
    return pid || 256;
  }
  if (size.1.length <= 0) {
    // __expand@332
    size.1.__expand(0);
  }
  pid = size.1.bytes[0 << 2];
  pid++;
  size.1.bytes[0 << 2] = pid;
  var p = size.0[pid];
  p.parameterType = 1;
  p.shaderRegister = reg;
  p.shaderVisibility = type;
  p.num32BitValues = vis << 2;
  return pid;
}

static function <none>(sh: other, _: hxsl.RuntimeShaderData): h3d.impl.ShaderRegisters {
  switch (reg1.kind.constructorIndex) {
    default:
      var vis = 0;
    case 0:
      vis = 1;
    case 1:
      vis = 5;
  }
  if (sh.4.length <= 0) {
    // __expand@332
    sh.4.__expand(0);
  }
  sh.4.bytes[0 << 2] = 0;
  if (sh.3.length <= 0) {
    // __expand@332
    sh.3.__expand(0);
  }
  sh.3.bytes[0 << 2] = 0;
  if (sh.2.length <= 0) {
    // __expand@332
    sh.2.__expand(0);
  }
  sh.2.bytes[0 << 2] = 0;
  if (sh.1.length <= 0) {
    // __expand@332
    sh.1.__expand(0);
  }
  sh.1.bytes[0 << 2] = 0;
  var regs = new h3d.impl.ShaderRegisters@11453();
  if (sh.5.length <= 0) {
  }
  if (sh.5.array[0]) {
  }
  regs.globals = sh.9(reg1.globalsSize, vis, null);
  if (reg1.kind == [unknown enum variant]) {
    if (sh.7.length <= 0) {
    }
  } else {
    if (sh.6.length <= 0) {
    }
  }
  if (sh.6.array[0]) {
  }
  regs.params = sh.9(reg1.paramsSize, vis, null);
  if (sh.0.length <= 0) {
  }
  regs.buffers = sh.0.bytes[0 << 2];
  if (reg1.bufferCount > 0) {
    // alloc_array@333
    // <none>@334
    regs.bufferTypes = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    regs.bufferStrides = allocI32(alloc_bytes(0), 0);
    var uavCount = 0;
    var p = reg1.buffers;
    while (p != null) {
      if (p.type.constructorIndex == 16) {
        var type = p.type.0;
        var kind = p.type.2;
        // push@64
        switch (kind.constructorIndex) {
          case 0:
            regs.cbvCount++;
            regs.cbvCount = regs.cbvCount;
            // size@24919
            var stride = size(type) << 2;
          case 1:
            regs.storageCount++;
            regs.storageCount = regs.storageCount;
            switch (type.constructorIndex) {
              case 1:
            }
            if (true) {
            }
            // size@24919
            stride = size(TVec(4, [unknown enum variant])) << 2;
          case 2:
            uavCount++;
            switch (reg31.constructorIndex) {
              case 1:
            }
            if (true) {
            }
            // size@24919
            stride = size(TVec(4, [unknown enum variant])) << 2;
        }
        // push@302
      }
      // thrown@23
      throw thrown("assert")
      p = p.next;
    }
    var rangeCount = 0;
    if (regs.cbvCount > 0) {
    }
    rangeCount = rangeCount + 0;
    if (regs.storageCount > 0) {
    }
    rangeCount = rangeCount + 0;
    if (uavCount > 0) {
    }
    rangeCount = rangeCount + 0;
    var rangArr = sh.8(vis, rangeCount);
    var i = 0;
    if (regs.cbvCount > 0) {
      var r = rangArr[i];
      r.rangeType = 2;
      if (sh.1.length <= 0) {
      }
      r.baseShaderRegister = sh.1.bytes[0 << 2];
      r.registerSpace = 0;
      r.numDescriptors = regs.cbvCount;
      if (sh.1.length <= 0) {
        // __expand@332
        sh.1.__expand(0);
      }
      sh.1.bytes[0 << 2] = sh.1.bytes[0 << 2] + regs.cbvCount;
      i++;
    }
    if (regs.storageCount > 0) {
      r = rangArr[i];
      r.rangeType = 0;
      if (sh.2.length <= 0) {
      }
      r.baseShaderRegister = sh.2.bytes[0 << 2];
      r.registerSpace = 0;
      r.numDescriptors = regs.storageCount;
      if (sh.2.length <= 0) {
        // __expand@332
        sh.2.__expand(0);
      }
      sh.2.bytes[0 << 2] = sh.2.bytes[0 << 2] + regs.storageCount;
      i++;
    }
    if (uavCount > 0) {
      r = rangArr[i];
      r.rangeType = 1;
      if (sh.3.length <= 0) {
      }
      r.baseShaderRegister = sh.3.bytes[0 << 2];
      r.registerSpace = 0;
      r.numDescriptors = uavCount;
      if (sh.3.length <= 0) {
        // __expand@332
        sh.3.__expand(0);
      }
      sh.3.bytes[0 << 2] = sh.3.bytes[0 << 2] + uavCount;
      i++;
    }
  }
  if (reg1.texturesCount > 0) {
    // alloc_array@333
    // <none>@334
    regs.texturesTypes = <none>(alloc_array([missing expr], 0));
    uavCount = 0;
    p = reg1.data.vars;
    while (reg1.data.vars.length > 0) {
      if (reg1.data.vars.length <= 0) {
        var v = null;
      }
      v = reg1.data.vars.array[0];
      0++;
      if (v.type.constructorIndex == 15) {
        switch (v.type.0.constructorIndex) {
          case 10:
            if (v.type.1.constructorIndex == 0) {
              var t = v.type.0;
              var n = v.type.1.0;
              i = 0;
              while (n > i) {
                i++;
                // push@64
              }
              if (t.constructorIndex == 10) {
                regs.texturesCount = regs.texturesCount + reg14;
              }
              uavCount = uavCount + reg14;
            }
          case 11:
            if (v.type.1.constructorIndex == 0) {
              t = t;
              n = v.type.1.0;
              i = 0;
              while (n > i) {
                i++;
                // push@64
              }
              if (t.constructorIndex == 10) {
                regs.texturesCount = regs.texturesCount + reg14;
              }
              uavCount = uavCount + reg14;
            }
        }
      }
    }
    if (sh.0.length <= 0) {
    }
    regs.textures = sh.0.bytes[0 << 2];
    rangeCount = 0;
    if (regs.texturesCount > 0) {
    }
    rangeCount = rangeCount + 0;
    if (uavCount > 0) {
    }
    rangeCount = rangeCount + 0;
    var rangeArr = sh.8(vis, rangeCount);
    i = 0;
    if (regs.texturesCount > 0) {
      r = rangeArr[i];
      r.rangeType = 0;
      if (sh.2.length <= 0) {
      }
      r.baseShaderRegister = sh.2.bytes[0 << 2];
      r.registerSpace = 0;
      r.numDescriptors = regs.texturesCount;
      if (sh.2.length <= 0) {
        // __expand@332
        sh.2.__expand(0);
      }
      sh.2.bytes[0 << 2] = sh.2.bytes[0 << 2] + regs.texturesCount;
      i++;
      if (sh.0.length <= 0) {
      }
      regs.samplers = sh.0.bytes[0 << 2];
      r = sh.8(vis, null)[0];
      r.rangeType = 3;
      if (sh.4.length <= 0) {
      }
      r.baseShaderRegister = sh.4.bytes[0 << 2];
      r.registerSpace = 0;
      r.numDescriptors = regs.texturesCount;
      if (sh.4.length <= 0) {
        // __expand@332
        sh.4.__expand(0);
      }
      sh.4.bytes[0 << 2] = sh.4.bytes[0 << 2] + regs.texturesCount;
    }
    if (uavCount > 0) {
      r = rangeArr[i];
      r.rangeType = 1;
      if (sh.3.length <= 0) {
      }
      r.baseShaderRegister = sh.3.bytes[0 << 2];
      r.registerSpace = 0;
      r.numDescriptors = uavCount;
      if (sh.3.length <= 0) {
        // __expand@332
        sh.3.__expand(0);
      }
      sh.3.bytes[0 << 2] = sh.3.bytes[0 << 2] + uavCount;
      i++;
    }
  }
  return regs;
}

static function <none>(sh: hxsl.RuntimeShaderData): Int {
  var s = sh.globalsSize + sh.paramsSize << 2;
  if (sh.texturesCount > 0) {
  }
  s = s + 0;
  if (sh.bufferCount > 0) {
  }
  s = s + 0;
  return s;
}

static function <none>(_: other) {
  if (!reg0.6.waitingAsyncCopy) {
    if (reg0.6.asyncReadbackQueue.length > 0) {
      var totalBatchSize = 0;
      while (reg0.6.asyncReadbackQueue.length > 0) {
        if (reg0.6.asyncReadbackQueue.length <= 0) {
          var request = null;
        }
        request = reg0.6.asyncReadbackQueue.array[0];
        0++;
        var stride = request.b.format.strideBytes;
        request.tmpBufOffset = totalBatchSize;
        request.tmpBufSize = request.vertexCount * stride;
        totalBatchSize = totalBatchSize + request.tmpBufSize;
      }
      if (reg0.6.asyncReadbackBuffer != null) {
      }
      if (totalBatchSize > reg0.6.asyncReadbackBufferSize) {
        if (reg0.6.asyncReadbackBuffer != null) {
          // resource_release@27709
          resource_release(reg0.6.asyncReadbackBuffer);
        }
        // allocGPU@18583
        reg0.6.asyncReadbackBuffer = allocGPU(reg0.6, totalBatchSize, 3, 1024, null);
        reg0.6.asyncReadbackBufferSize = totalBatchSize;
      }
      while (reg0.6.asyncReadbackQueue.length > 0) {
        if (reg0.6.asyncReadbackQueue.length <= 0) {
          request = null;
        }
        request = reg0.6.asyncReadbackQueue.array[0];
        0++;
        stride = request.b.format.strideBytes;
        request.b.vbuf.targetState = 0;
        var barrier = new dx.ResourceBarrier@10181();
        barrier.resource = request.b.vbuf.res;
        barrier.type = 0;
        barrier.stateBefore = request.b.vbuf.state;
        barrier.stateAfter = request.b.vbuf.targetState;
        request.b.vbuf.state = request.b.vbuf.targetState;
        request.barrier = barrier;
        // command_list_resource_barrier@27736
        command_list_resource_barrier(reg0.6.asyncComputeCommandList, barrier);
        // command_list_copy_buffer_region@27740
        command_list_copy_buffer_region(reg0.6.asyncCopyCommandList, reg0.6.asyncReadbackBuffer, request.tmpBufOffset, request.b.vbuf.res, request.startVertex * stride, request.tmpBufSize);
        // push@64
      }
      // resize@83
      reg0.6.asyncReadbackQueue.resize(0);
      // command_list_close@27731
      command_list_close(reg0.6.asyncComputeCommandList);
      // command_queue_execute_command_list@27720
      command_queue_execute_command_list(reg0.6.computeQueue, reg0.6.asyncComputeCommandList);
      reg0.6.computeFenceValue++;
      reg0.6.computeFenceValue = reg0.6.computeFenceValue;
      // command_queue_signal@27722
      command_queue_signal(reg0.6.computeQueue, reg0.6.computeFence, reg0.6.computeFenceValue);
      // waitCompute@18550
      reg0.6.waitCompute();
      // command_allocator_reset@27726
      command_allocator_reset(reg0.6.asyncComputeAllocator);
      // command_list_reset@27735
      command_list_reset(reg0.6.asyncComputeCommandList, reg0.6.asyncComputeAllocator, null);
      // command_list_close@27731
      command_list_close(reg0.6.asyncCopyCommandList);
      // command_queue_execute_command_list@27720
      command_queue_execute_command_list(reg0.6.copyQueue, reg0.6.asyncCopyCommandList);
      reg0.6.copyFenceValue++;
      reg0.6.copyFenceValue = reg0.6.copyFenceValue;
      // command_queue_signal@27722
      command_queue_signal(reg0.6.copyQueue, reg0.6.copyFence, reg0.6.copyFenceValue);
      reg0.6.waitingAsyncCopy = true;
    } else {
      // stop@2832
      reg0.6.asyncCopyEvent.stop();
      reg0.6.asyncCopyEvent = null;
    }
  } else {
    // fence_get_completed_value@27773
    if (reg0.6.copyFenceValue <= fence_get_completed_value(reg0.6.copyFence)) {
      // command_allocator_reset@27726
      command_allocator_reset(reg0.6.asyncCopyAllocator);
      // command_list_reset@27735
      command_list_reset(reg0.6.asyncCopyCommandList, reg0.6.asyncCopyAllocator, null);
      var mappedPtr = if (reg0.6.asyncReadbackBuffer != null) {
        // resource_map@27715
        resource_map(reg0.6.asyncReadbackBuffer, 0, null);
      } else {
        null;
      };
      while (reg0.6.currentRequests.length > 0) {
        if (reg0.6.currentRequests.length <= 0) {
          request = null;
        }
        request = reg0.6.currentRequests.array[0];
        0++;
        // bytes_blit@28
        bytes_blit(request.buf.b, request.bufPos, mappedPtr, request.tmpBufOffset, request.tmpBufSize);
        request.callback();
      }
      if (reg0.6.asyncReadbackBuffer != null) {
        // resource_unmap@27716
        resource_unmap(reg0.6.asyncReadbackBuffer, 0, null);
      }
      // resize@83
      reg0.6.currentRequests.resize(0);
      reg0.6.waitingAsyncCopy = false;
      if (reg0.6.asyncReadbackQueue.length == 0) {
        if (reg0.6.asyncReadbackBuffer != null) {
          // resource_release@27709
          resource_release(reg0.6.asyncReadbackBuffer);
        }
        reg0.6.asyncReadbackBuffer = null;
        reg0.6.asyncReadbackBufferSize = 0;
      }
    }
  }
}

static function <none>(_: other) {
  var rq = new h3d.impl.AsyncReadbackRequest@22628();
  rq.b = reg0.0;
  rq.startVertex = reg0.1;
  rq.vertexCount = reg0.2;
  rq.buf = reg0.3;
  rq.bufPos = reg0.4;
  rq.callback = reg0.5;
  // insert@72
  reg0.6.asyncReadbackQueue.insert(0, rq);
  if (reg0.6.asyncCopyEvent == null) {
    // closure : <none>@29911
    // add@16267
    reg0.6.asyncCopyEvent = add((_: other) -> {
      if (!reg0.6.waitingAsyncCopy) {
        if (reg0.6.asyncReadbackQueue.length > 0) {
          var totalBatchSize = 0;
          while (reg0.6.asyncReadbackQueue.length > 0) {
            if (reg0.6.asyncReadbackQueue.length <= 0) {
              var request = null;
            }
            request = reg0.6.asyncReadbackQueue.array[0];
            0++;
            var stride = request.b.format.strideBytes;
            request.tmpBufOffset = totalBatchSize;
            request.tmpBufSize = request.vertexCount * stride;
            totalBatchSize = totalBatchSize + request.tmpBufSize;
          }
          if (reg0.6.asyncReadbackBuffer != null) {
          }
          if (totalBatchSize > reg0.6.asyncReadbackBufferSize) {
            if (reg0.6.asyncReadbackBuffer != null) {
              // resource_release@27709
              resource_release(reg0.6.asyncReadbackBuffer);
            }
            // allocGPU@18583
            reg0.6.asyncReadbackBuffer = allocGPU(reg0.6, totalBatchSize, 3, 1024, null);
            reg0.6.asyncReadbackBufferSize = totalBatchSize;
          }
          while (reg0.6.asyncReadbackQueue.length > 0) {
            if (reg0.6.asyncReadbackQueue.length <= 0) {
              request = null;
            }
            request = reg0.6.asyncReadbackQueue.array[0];
            0++;
            stride = request.b.format.strideBytes;
            request.b.vbuf.targetState = 0;
            var barrier = new dx.ResourceBarrier@10181();
            barrier.resource = request.b.vbuf.res;
            barrier.type = 0;
            barrier.stateBefore = request.b.vbuf.state;
            barrier.stateAfter = request.b.vbuf.targetState;
            request.b.vbuf.state = request.b.vbuf.targetState;
            request.barrier = barrier;
            // command_list_resource_barrier@27736
            command_list_resource_barrier(reg0.6.asyncComputeCommandList, barrier);
            // command_list_copy_buffer_region@27740
            command_list_copy_buffer_region(reg0.6.asyncCopyCommandList, reg0.6.asyncReadbackBuffer, request.tmpBufOffset, request.b.vbuf.res, request.startVertex * stride, request.tmpBufSize);
            // push@64
          }
          // resize@83
          reg0.6.asyncReadbackQueue.resize(0);
          // command_list_close@27731
          command_list_close(reg0.6.asyncComputeCommandList);
          // command_queue_execute_command_list@27720
          command_queue_execute_command_list(reg0.6.computeQueue, reg0.6.asyncComputeCommandList);
          reg0.6.computeFenceValue++;
          reg0.6.computeFenceValue = reg0.6.computeFenceValue;
          // command_queue_signal@27722
          command_queue_signal(reg0.6.computeQueue, reg0.6.computeFence, reg0.6.computeFenceValue);
          // waitCompute@18550
          reg0.6.waitCompute();
          // command_allocator_reset@27726
          command_allocator_reset(reg0.6.asyncComputeAllocator);
          // command_list_reset@27735
          command_list_reset(reg0.6.asyncComputeCommandList, reg0.6.asyncComputeAllocator, null);
          // command_list_close@27731
          command_list_close(reg0.6.asyncCopyCommandList);
          // command_queue_execute_command_list@27720
          command_queue_execute_command_list(reg0.6.copyQueue, reg0.6.asyncCopyCommandList);
          reg0.6.copyFenceValue++;
          reg0.6.copyFenceValue = reg0.6.copyFenceValue;
          // command_queue_signal@27722
          command_queue_signal(reg0.6.copyQueue, reg0.6.copyFence, reg0.6.copyFenceValue);
          reg0.6.waitingAsyncCopy = true;
        } else {
          // stop@2832
          reg0.6.asyncCopyEvent.stop();
          reg0.6.asyncCopyEvent = null;
        }
      } else {
        // fence_get_completed_value@27773
        if (reg0.6.copyFenceValue <= fence_get_completed_value(reg0.6.copyFence)) {
          // command_allocator_reset@27726
          command_allocator_reset(reg0.6.asyncCopyAllocator);
          // command_list_reset@27735
          command_list_reset(reg0.6.asyncCopyCommandList, reg0.6.asyncCopyAllocator, null);
          var mappedPtr = if (reg0.6.asyncReadbackBuffer != null) {
            // resource_map@27715
            resource_map(reg0.6.asyncReadbackBuffer, 0, null);
          } else {
            null;
          };
          while (reg0.6.currentRequests.length > 0) {
            if (reg0.6.currentRequests.length <= 0) {
              request = null;
            }
            request = reg0.6.currentRequests.array[0];
            0++;
            // bytes_blit@28
            bytes_blit(request.buf.b, request.bufPos, mappedPtr, request.tmpBufOffset, request.tmpBufSize);
            request.callback();
          }
          if (reg0.6.asyncReadbackBuffer != null) {
            // resource_unmap@27716
            resource_unmap(reg0.6.asyncReadbackBuffer, 0, null);
          }
          // resize@83
          reg0.6.currentRequests.resize(0);
          reg0.6.waitingAsyncCopy = false;
          if (reg0.6.asyncReadbackQueue.length == 0) {
            if (reg0.6.asyncReadbackBuffer != null) {
              // resource_release@27709
              resource_release(reg0.6.asyncReadbackBuffer);
            }
            reg0.6.asyncReadbackBuffer = null;
            reg0.6.asyncReadbackBufferSize = 0;
          }
        }
      }
    }, null);
  }
}

