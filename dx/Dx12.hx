// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.$IndexBufferView extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$VertexBufferView extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$ResourceBarrier extends hl.Class {

  dynamic function __constructor__() {
    this.type = 0;
  }
}

class dx.$RenderTargetViewDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$DepthStencilViewDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$SubresourceFootprint extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$PlacedSubresourceFootprint extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$TextureCopyLocation extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$SubResourceData extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$UAVTextureViewDesc extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.viewDimension = dim;
  }
}

class dx.$UAVBufferViewDesc extends hl.Class {

  dynamic function __constructor__() {
    this.viewDimension = 1;
  }
}

class dx.$ConstantBufferViewDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$Color extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$SamplerDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$Tex2DSRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 4;
  }
}

class dx.$BufferSRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 1;
  }
}

class dx.$Rect extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$Viewport extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$HeapProperties extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$CachedPipelineState extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$DxgiSampleDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$InputLayoutDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$DepthStencilOpDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$DepthStencilDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$RasterizerDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$RenderTargetBlendDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$BlendDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$GraphicsPipelineStateDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$ResourceDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$Range extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$Box extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$DescriptorHeapDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$DescriptorRange extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$RootParameterDescriptorTable extends hl.Class {

  dynamic function __constructor__() {
    this.parameterType = 0;
  }
}

class dx.$RootParameterConstants extends hl.Class {

  dynamic function __constructor__() {
    this.parameterType = 1;
  }
}

class dx.$RootParameterDescriptor extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.parameterType = t;
  }
}

class dx.$StaticSamplerDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$RootSignatureDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$SoDeclarationEntry extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$InputElementDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$ComputePipelineStateDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$Tex1DSRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 2;
  }
}

class dx.$Tex1DArraySRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 3;
  }
}

class dx.$Tex2DArraySRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 5;
  }
}

class dx.$Tex3DSRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 8;
  }
}

class dx.$TexCubeSRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 9;
  }
}

class dx.$TexCubeArraySRV extends hl.Class {

  dynamic function __constructor__() {
    this.dimension = 10;
  }
}

class dx.$IndirectArgumentDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$CommandSignatureDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$QueryHeapDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$QueryVideoMemoryInfo extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$InfoQueueFilterDesc extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.$InfoQueueFilter extends hl.Class {

  dynamic function __constructor__() {}
}

class dx._Dx12.$Resource_Impl_ extends hl.Class {

  dynamic function setName(name: <none>) {
    // resource_set_name@27711
    resource_set_name(this, name.bytes);
  }
}

class dx._Dx12.$GpuResource_Impl_ extends hl.Class {

  dynamic function to(): other {
    return this;
  }
}

class dx._Dx12.$CommandQueue_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // command_queue_create@27719
    return command_queue_create(type);
  }
}

class dx._Dx12.$CommandAllocator_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // command_allocator_create@27725
    return command_allocator_create(type);
  }
}

class dx._Dx12.$PrimitiveTopology_Impl_ extends hl.Class {
  var UNDEFINED: Int;
  var POINTLIST: Int;
  var LINELIST: Int;
  var LINESTRIP: Int;
  var TRIANGLELIST: Int;
  var TRIANGLESTRIP: Int;
  var LINELIST_ADJ: Int;
  var LINESTRIP_ADJ: Int;
  var TRIANGLELIST_ADJ: Int;
  var TRIANGLESTRIP_ADJ: Int;

  dynamic function controlPointPatchList(): Int {
    return 32 + count;
  }
}

class dx._Dx12.$CommandList_Impl_ extends hl.Class {

  dynamic function _hx_new(alloc: other, state: other): other {
    // command_list_create@27730
    return command_list_create(type, alloc, state);
  }
}

class dx._Dx12.$Fence_Impl_ extends hl.Class {

  dynamic function _hx_new(flags: Int): other {
    // fence_create@27772
    return fence_create(value, flags);
  }
}

class dx._Dx12.$WaitEvent_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // waitevent_create@27776
    return waitevent_create(state);
  }
}

class dx._Dx12.$Address_Impl_ extends hl.Class {

  dynamic function offset(delta: Int): other {
    return this + delta;
  }

  dynamic function get_value(): other {
    return this;
  }

  dynamic function _hx_new(): other {
    return v;
  }
}

class dx._Dx12.$ShaderCompiler_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    return compiler_create();
  }

  dynamic function compile(source: <none>, profile: <none>, args: hl.types.ArrayObj): haxe.io.Bytes {
    var outLen = 0;
    // alloc_array@333
    var nargs = alloc_array([missing expr], args.length);
    while (args.length > 0) {
      var i = 0;
      i++;
      if (args.length <= i) {
      }
      nargs[i] = args.array[i].bytes;
    }
    // compiler_compile@27785
    var bytes = compiler_compile(this, source.bytes, profile.bytes, nargs, outLen);
    return new haxe.io.Bytes@51(bytes, outLen);
  }
}

class dx._Dx12.$DescriptorHeap_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // descriptor_heap_create@27787
    return descriptor_heap_create(desc);
  }
}

class dx._Dx12.$RootSignature_Impl_ extends hl.Class {

  dynamic function _hx_new(len: Int): other {
    // rootsignature_create@27796
    return rootsignature_create(bytes, len);
  }
}

class dx._Dx12.$GraphicsPipelineState_Impl_ extends hl.Class {

  dynamic function toPS(): other {
    return this;
  }
}

class dx._Dx12.$ComputePipelineState_Impl_ extends hl.Class {

  dynamic function toPS(): other {
    return this;
  }
}

class dx._Dx12.$Bool32_Impl_ extends hl.Class {

  dynamic function fromBool(): Int {
    if (b) {
    }
    return 0;
  }

  dynamic function toBool(): Bool {
    if (this != 1) {
    }
    return false;
  }
}

class dx._Dx12.$DxgiFormat_Impl_ extends hl.Class {
  var UNKNOWN: Int;
  var R32G32B32A32_TYPELESS: Int;
  var R32G32B32A32_FLOAT: Int;
  var R32G32B32A32_UINT: Int;
  var R32G32B32A32_SINT: Int;
  var R32G32B32_TYPELESS: Int;
  var R32G32B32_FLOAT: Int;
  var R32G32B32_UINT: Int;
  var R32G32B32_SINT: Int;
  var R16G16B16A16_TYPELESS: Int;
  var R16G16B16A16_FLOAT: Int;
  var R16G16B16A16_UNORM: Int;
  var R16G16B16A16_UINT: Int;
  var R16G16B16A16_SNORM: Int;
  var R16G16B16A16_SINT: Int;
  var R32G32_TYPELESS: Int;
  var R32G32_FLOAT: Int;
  var R32G32_UINT: Int;
  var R32G32_SINT: Int;
  var R32G8X24_TYPELESS: Int;
  var D32_FLOAT_S8X24_UINT: Int;
  var R32_FLOAT_X8X24_TYPELESS: Int;
  var X32_TYPELESS_G8X24_UINT: Int;
  var R10G10B10A2_TYPELESS: Int;
  var R10G10B10A2_UNORM: Int;
  var R10G10B10A2_UINT: Int;
  var R11G11B10_FLOAT: Int;
  var R8G8B8A8_TYPELESS: Int;
  var R8G8B8A8_UNORM: Int;
  var R8G8B8A8_UNORM_SRGB: Int;
  var R8G8B8A8_UINT: Int;
  var R8G8B8A8_SNORM: Int;
  var R8G8B8A8_SINT: Int;
  var R16G16_TYPELESS: Int;
  var R16G16_FLOAT: Int;
  var R16G16_UNORM: Int;
  var R16G16_UINT: Int;
  var R16G16_SNORM: Int;
  var R16G16_SINT: Int;
  var R32_TYPELESS: Int;
  var D32_FLOAT: Int;
  var R32_FLOAT: Int;
  var R32_UINT: Int;
  var R32_SINT: Int;
  var R24G8_TYPELESS: Int;
  var D24_UNORM_S8_UINT: Int;
  var R24_UNORM_X8_TYPELESS: Int;
  var X24_TYPELESS_G8_UINT: Int;
  var R8G8_TYPELESS: Int;
  var R8G8_UNORM: Int;
  var R8G8_UINT: Int;
  var R8G8_SNORM: Int;
  var R8G8_SINT: Int;
  var R16_TYPELESS: Int;
  var R16_FLOAT: Int;
  var D16_UNORM: Int;
  var R16_UNORM: Int;
  var R16_UINT: Int;
  var R16_SNORM: Int;
  var R16_SINT: Int;
  var R8_TYPELESS: Int;
  var R8_UNORM: Int;
  var R8_UINT: Int;
  var R8_SNORM: Int;
  var R8_SINT: Int;
  var A8_UNORM: Int;
  var R1_UNORM: Int;
  var R9G9B9E5_SHAREDEXP: Int;
  var R8G8_B8G8_UNORM: Int;
  var G8R8_G8B8_UNORM: Int;
  var BC1_TYPELESS: Int;
  var BC1_UNORM: Int;
  var BC1_UNORM_SRGB: Int;
  var BC2_TYPELESS: Int;
  var BC2_UNORM: Int;
  var BC2_UNORM_SRGB: Int;
  var BC3_TYPELESS: Int;
  var BC3_UNORM: Int;
  var BC3_UNORM_SRGB: Int;
  var BC4_TYPELESS: Int;
  var BC4_UNORM: Int;
  var BC4_SNORM: Int;
  var BC5_TYPELESS: Int;
  var BC5_UNORM: Int;
  var BC5_SNORM: Int;
  var B5G6R5_UNORM: Int;
  var B5G5R5A1_UNORM: Int;
  var B8G8R8A8_UNORM: Int;
  var B8G8R8X8_UNORM: Int;
  var R10G10B10_XR_BIAS_A2_UNORM: Int;
  var B8G8R8A8_TYPELESS: Int;
  var B8G8R8A8_UNORM_SRGB: Int;
  var B8G8R8X8_TYPELESS: Int;
  var B8G8R8X8_UNORM_SRGB: Int;
  var BC6H_TYPELESS: Int;
  var BC6H_UF16: Int;
  var BC6H_SF16: Int;
  var BC7_TYPELESS: Int;
  var BC7_UNORM: Int;
  var BC7_UNORM_SRGB: Int;
  var AYUV: Int;
  var Y410: Int;
  var Y416: Int;
  var NV12: Int;
  var P010: Int;
  var P016: Int;
  var _420_OPAQUE: Int;
  var YUY2: Int;
  var Y210: Int;
  var Y216: Int;
  var NV11: Int;
  var AI44: Int;
  var IA44: Int;
  var P8: Int;
  var A8P8: Int;
  var B4G4R4A4_UNORM: Int;
  var P208: Int;
  var V208: Int;
  var V408: Int;

  dynamic function toInt(): Int {
    return this;
  }
}

class dx._Dx12.$GraphicsRTVFormats_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    return g;
  }

  dynamic function set(index: Int, v: Int) {
    switch (index) {
      default:
        // thrown@23
        throw thrown("assert")
        this.rtvFormat0 = v;
      case 1:
        this.rtvFormat1 = v;
      case 2:
        this.rtvFormat2 = v;
      case 3:
        this.rtvFormat3 = v;
      case 4:
        this.rtvFormat4 = v;
      case 5:
        this.rtvFormat5 = v;
      case 6:
        this.rtvFormat6 = v;
      case 7:
        this.rtvFormat7 = v;
    }
  }

  dynamic function get(index: Int): Int {
    switch (index) {
      default:
        // thrown@23
        throw thrown("assert")
        return this.rtvFormat0;
        return this.rtvFormat1;
        return this.rtvFormat2;
        return this.rtvFormat3;
        return this.rtvFormat4;
        return this.rtvFormat5;
        return this.rtvFormat6;
        return this.rtvFormat7;
    }
  }
}

class dx.GraphicsPipelineStateDesc {
  var rootSignature: other;
  var vs: other;
  var ps: other;
  var ds: other;
  var hs: other;
  var gs: other;
  var streamOutput: other;
  var blendState: other;
  var sampleMask: Int;
  var rasterizerState: other;
  var depthStencilDesc: other;
  var inputLayout: other;
  var ibStripCutValue: Int;
  var primitiveTopologyType: Int;
  var numRenderTargets: Int;
  var rtvFormat0: Int;
  var rtvFormat1: Int;
  var rtvFormat2: Int;
  var rtvFormat3: Int;
  var rtvFormat4: Int;
  var rtvFormat5: Int;
  var rtvFormat6: Int;
  var rtvFormat7: Int;
  var dsvFormat: Int;
  var sampleDesc: other;
  var nodeMask: Int;
  var cachedPSO: other;
  var flags: Int;

  static function __constructor__(_: other) {}

  function get_rtvFormats(): other {
    return this;
  }
}

class dx._Dx12.$BlendDescRenderTargets_Impl_ extends hl.Class {

  dynamic function get(index: Int): other {
    switch (index) {
      default:
        // thrown@23
        throw thrown("assert")
        return this.renderTarget0;
        return this.renderTarget1;
        return this.renderTarget2;
        return this.renderTarget3;
        return this.renderTarget4;
        return this.renderTarget5;
        return this.renderTarget6;
        return this.renderTarget7;
    }
  }

  dynamic function _hx_new(): other {
    return d;
  }
}

class dx.BlendDesc {
  var alphaToCoverage: Int;
  var independentBlendEnable: Int;
  var renderTarget0: other;
  var renderTarget1: other;
  var renderTarget2: other;
  var renderTarget3: other;
  var renderTarget4: other;
  var renderTarget5: other;
  var renderTarget6: other;
  var renderTarget7: other;

  static function __constructor__(_: other) {}

  function get_renderTargets(): other {
    return this;
  }
}

class dx._Dx12.$ShaderComponentMapping_Impl_ extends hl.Class {
  var DEFAULT: Int;

  dynamic function get_alpha(): Int {
    return this >> 9 && 7;
  }

  dynamic function set_alpha(v: Int): Int {
    return v;
  }

  dynamic function set_red(v: Int): Int {
    return v;
  }

  dynamic function _hx_new(): Int {
    return 4096;
  }

  dynamic function get_green(): Int {
    return this >> 3 && 7;
  }

  dynamic function set_blue(v: Int): Int {
    return v;
  }

  dynamic function get_blue(): Int {
    return this >> 6 && 7;
  }

  dynamic function get_red(): Int {
    return this && 7;
  }

  dynamic function set_green(v: Int): Int {
    return v;
  }
}

class dx.$Dx12 extends hl.Class {

  dynamic function create(flags: Int, deviceName: <none>): other {
    if (deviceName == null) {
    }
    // create@27834
    return create(win.win, flags, deviceName.bytes);
  }

  dynamic function listDevices(): hl.types.ArrayObj {
    var arr = list_devices();
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    while (arr.length > 0) {
      var i = 0;
      i++;
      if (arr[i] == null) {
        break;
      }
    }
    return out;
  }

  dynamic function getDeviceName(): <none> {
    return [missing expr];
  }
}

class dx.ClearValue {
  var format: Int;
  var color: other;

  function get_depth(): Float {
    return this.color.r;
  }

  function set_depth(_: Float): Float {
    this.color.r = v;
    return v;
  }

  function get_stencil(): Int {
    // floatToI32@16012
    return floatToI32(this.color.g);
  }

  function set_stencil(_: Int): Int {
    // i32ToFloat@22700
    this.color.g = i32ToFloat(v);
    return v;
  }
}

class dx.RenderTargetViewDesc {
  var format: Int;
  var viewDimension: Int;
  var int0: Int;
  var int1: Int;
  var int2: Int;
  var int3: Int;

  static function __constructor__(_: other) {}

  function get_firstElement(): Int {
    return this.int0;
  }

  function set_firstElement(_: Int): Int {
    this.int0 = v;
    return v;
  }

  function get_numElements(): Int {
    return this.int1;
  }

  function set_numElements(_: Int): Int {
    this.int1 = v;
    return v;
  }

  function get_mipSlice(): Int {
    return this.int0;
  }

  function set_mipSlice(_: Int): Int {
    this.int0 = v;
    return v;
  }

  function get_firstArraySlice(): Int {
    if (this.viewDimension == 7) {
      return this.int0;
    }
    return this.int1;
  }

  function set_firstArraySlice(_: Int): Int {
    if (this.viewDimension == 7) {
      this.int0 = v;
      return v;
    }
    this.int1 = v;
    return v;
  }

  function get_arraySize(): Int {
    if (this.viewDimension == 7) {
      return this.int1;
    }
    return this.int2;
  }

  function set_arraySize(_: Int): Int {
    if (this.viewDimension == 7) {
      this.int1 = v;
      return v;
    }
    this.int2 = v;
    return v;
  }

  function get_planeSlice(): Int {
    if (this.viewDimension == 4) {
      return this.int1;
    }
    return this.int3;
  }

  function set_planeSlice(_: Int): Int {
    if (this.viewDimension == 4) {
      this.int1 = v;
      return v;
    }
    this.int3 = v;
    return v;
  }
}

class dx.TextureCopyLocation {
  var res: other;
  var type: Int;
  var __unionPadding: Int;
  var placedFootprint: other;

  static function __constructor__(_: other) {}

  function get_subResourceIndex(): Int {
    return this.placedFootprint.offset && 255;
  }

  function set_subResourceIndex(_: Int): Int {
    this.placedFootprint.offset = v;
    return v;
  }
}

class dx.IndirectArgumentDesc {
  var type: Int;
  var rootParameterIndex: Int;
  var destOffsetIn32BitValues: Int;
  var num32BitValuesToSet: Int;

  static function __constructor__(_: other) {}

  function get_slot(): Int {
    return this.rootParameterIndex;
  }

  function set_slot(_: Int): Int {
    this.rootParameterIndex = v;
    return v;
  }
}

class dx.UAVTextureViewDesc extends dx.UnorderedAccessViewDesc {
  var int0: Int;
  var int1: Int;
  var int2: Int;
  var int3: Int;
  var padding1: other;
  var padding2: Int;

  static function __constructor__(dim: other, _: Int) {
    this.viewDimension = dim;
  }

  function get_mipSlice(): Int {
    return this.int0;
  }

  function set_mipSlice(_: Int): Int {
    this.int0 = v;
    return v;
  }

  function get_planeSlice(): Int {
    if (this.viewDimension == 5) {
      return this.int3;
    }
    return this.int1;
  }

  function set_planeSlice(_: Int): Int {
    if (this.viewDimension == 5) {
      this.int3 = v;
      return v;
    }
    this.int1 = v;
    return v;
  }

  function get_firstArraySlice(): Int {
    return this.int1;
  }

  function set_firstArraySlice(_: Int): Int {
    this.int1 = v;
    return v;
  }

  function get_arraySize(): Int {
    return this.int2;
  }

  function set_arraySize(_: Int): Int {
    this.int2 = v;
    return v;
  }

  function get_firstWSlice(): Int {
    return this.int1;
  }

  function set_firstWSlice(_: Int): Int {
    this.int1 = v;
    return v;
  }

  function get_wSlice(): Int {
    return this.int2;
  }

  function set_wSlice(_: Int): Int {
    this.int2 = v;
    return v;
  }
}

class dx.Dx12 {

  static function create(win: dx.Window, flags: Int, deviceName: <none>): other {
    if (deviceName == null) {
    }
    // create@27834
    return create(win.win, flags, deviceName.bytes);
  }

  static function listDevices(): hl.types.ArrayObj {
    var arr = list_devices();
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    while (arr.length > 0) {
      var i = 0;
      i++;
      if (arr[i] == null) {
        break;
      }
    }
    return out;
  }

  static function getDeviceName(): <none> {
    return [missing expr];
  }
}

