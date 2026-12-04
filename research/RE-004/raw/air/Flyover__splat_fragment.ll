; ModuleID = '/tmp/re004bc/Flyover__splat_fragment.bc'
source_filename = "Flyover::splat_fragment"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-ios27.2.0"

%"struct.FlyoverTileMemory::CompositeView.635" = type { float, float, float, float, float }

@__metal_implicit_fc_pred_4.100 = internal addrspace(2) global i8 0, align 1
@__metal_implicit_fc_pred_5 = internal addrspace(2) global i8 0, align 1
@_ZN7FlyoverL30useManualBarycentricCoordinateE = internal unnamed_addr addrspace(2) global i8 0, align 1
@_ZN7Flyover29useMetalBarycentricCoordinateE.MTL_FC_INIT_1_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_Flyover.metal, ptr null }]
@llvm.compiler.used = appending global [2 x ptr] [ptr addrspacecast (ptr addrspace(2) @__metal_implicit_fc_pred_4.100 to ptr), ptr addrspacecast (ptr addrspace(2) @__metal_implicit_fc_pred_5 to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i8 @air.normalize_function_constant_predicate.i8(i8) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn
define internal void @_GLOBAL__sub_I_Flyover.metal() #1 section "air.static_init" {
  %1 = load i8, ptr addrspace(2) @_ZN7Flyover29useMetalBarycentricCoordinateE.MTL_FC_INIT_1_b, align 1, !tbaa !39, !range !43
  %2 = xor i8 %1, 1
  store i8 %2, ptr addrspace(2) @_ZN7FlyoverL30useManualBarycentricCoordinateE, align 1, !tbaa !39
  %3 = tail call i8 @air.normalize_function_constant_predicate.i8(i8 %2) #3
  store i8 %3, ptr addrspace(2) @__metal_implicit_fc_pred_4.100, align 1
  %4 = tail call i8 @air.normalize_function_constant_predicate.i8(i8 %1) #3
  store i8 %4, ptr addrspace(2) @__metal_implicit_fc_pred_5, align 1
  ret void
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(read)
define <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> @"Flyover::splat_fragment"(<4 x float> %0, <3 x float> %1, <4 x half> %2, half %3, half %4, ptr addrspace(2) nocapture noundef readnone align 8 dereferenceable(16) "air-buffer-no-alias" %5, <3 x float> noundef %6, <4 x half> noundef %7, %"struct.FlyoverTileMemory::CompositeView.635" %8) local_unnamed_addr #2 {
  %10 = load i8, ptr addrspace(2) @_ZN7FlyoverL30useManualBarycentricCoordinateE, align 1, !tbaa !39, !range !43
  %11 = icmp eq i8 %10, 0
  %12 = extractelement <4 x half> %2, i64 3
  %13 = fpext half %12 to float
  %14 = fpext half %3 to float
  %15 = fpext half %4 to float
  %16 = fmul fast float %14, %13
  br i1 %11, label %26, label %17

17:                                               ; preds = %9
  %18 = extractelement <3 x float> %1, i64 0
  %19 = extractelement <3 x float> %1, i64 1
  %20 = fmul fast float %18, %19
  %21 = extractelement <3 x float> %1, i64 2
  %22 = fmul fast float %20, %21
  %23 = tail call fast float @air.fast_powr.f32(float %22, float %15) #3
  %24 = fmul fast float %16, %23
  %25 = tail call fast float @air.fast_fmin.f32(float 0x3FEFAE1480000000, float %24) #3
  br label %35

26:                                               ; preds = %9
  %27 = extractelement <3 x float> %6, i64 0
  %28 = extractelement <3 x float> %6, i64 1
  %29 = fmul fast float %27, %28
  %30 = extractelement <3 x float> %6, i64 2
  %31 = fmul fast float %29, %30
  %32 = tail call fast float @air.fast_powr.f32(float %31, float %15) #3
  %33 = fmul fast float %16, %32
  %34 = tail call fast float @air.fast_fmin.f32(float 0x3FEFAE1480000000, float %33) #3
  br label %35

35:                                               ; preds = %26, %17
  %36 = phi float [ %25, %17 ], [ %34, %26 ]
  %37 = fptrunc float %36 to half
  %38 = extractelement <4 x float> %0, i64 2
  %39 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %8, 4
  %40 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %8, 3
  %41 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %8, 2
  %42 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %8, 1
  %43 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %8, 0
  %44 = fpext half %37 to float
  %45 = fmul fast float %40, %44
  %46 = bitcast float %43 to <2 x half>
  %47 = bitcast float %42 to <2 x half>
  %48 = fptrunc float %45 to half
  %49 = insertelement <2 x half> poison, half %48, i64 0
  %50 = shufflevector <2 x half> %49, <2 x half> poison, <2 x i32> zeroinitializer
  %51 = shufflevector <4 x half> %2, <4 x half> undef, <2 x i32> <i32 0, i32 1>
  %52 = fmul fast <2 x half> %50, %51
  %53 = fadd fast <2 x half> %52, %46
  %54 = extractelement <4 x half> %2, i64 2
  %55 = fmul fast half %54, %48
  %56 = extractelement <2 x half> %47, i64 0
  %57 = fadd fast half %55, %56
  %58 = insertelement <2 x half> %47, half %57, i64 0
  %59 = bitcast <2 x half> %53 to float
  %60 = bitcast <2 x half> %58 to float
  %61 = fmul fast float %45, %38
  %62 = fadd fast float %61, %41
  %63 = fsub fast float 1.000000e+00, %44
  %64 = fmul fast float %63, %40
  %65 = fadd fast float %45, %39
  %66 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" poison, float %59, 0
  %67 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %66, float %60, 1
  %68 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %67, float %62, 2
  %69 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %68, float %64, 3
  %70 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %69, float %65, 4
  %71 = insertvalue <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> undef, <4 x half> %7, 0
  %72 = insertvalue <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> %71, %"struct.FlyoverTileMemory::CompositeView.635" %70, 1
  ret <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> %72
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_powr.f32(float, float) local_unnamed_addr #0

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #1 = { mustprogress nofree nosync nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { mustprogress nofree nosync nounwind willreturn memory(read) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}
!air.function_constants = !{!38}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 27, i32 2]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{!"Apple metal version 32023.922 (metalfe-32023.922.4)"}
!10 = !{i32 2, i32 9, i32 0}
!11 = !{!"Metal", i32 4, i32 1, i32 0}
!12 = !{!"air.compile.denorms_disable"}
!13 = !{!"air.compile.fast_math_enable"}
!14 = !{!"air.compile.framebuffer_fetch_enable"}
!15 = !{ptr @"Flyover::splat_fragment", !16, !21}
!16 = !{!17, !18}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"fragColor"}
!18 = !{!"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !19, !"air.imageblock_master", !20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::SplatAccumView", !"air.arg_name", !"accumData"}
!19 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", i32 4, i32 4, i32 0, !"float", !"user(field1)", i32 8, i32 4, i32 0, !"float", !"user(field2)", i32 12, i32 4, i32 0, !"float", !"user(field3)", i32 16, i32 4, i32 0, !"float", !"user(field4)"}
!20 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", !"air.raster_order_group", i32 0, i32 4, i32 4, i32 0, !"float", !"user(field1)", !"air.raster_order_group", i32 0, i32 8, i32 4, i32 0, !"float", !"user(field2)", !"air.raster_order_group", i32 0, i32 12, i32 4, i32 0, !"float", !"user(field3)", !"air.raster_order_group", i32 0, i32 16, i32 4, i32 0, !"float", !"user(field4)", !"air.raster_order_group", i32 0}
!21 = !{!22, !23, !25, !26, !27, !28, !34, !36, !37}
!22 = !{i32 0, !"air.position", !"air.center", !"air.no_perspective", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!23 = !{i32 1, !"air.function_constant", !24, !"air.fragment_input", !"generated(11barycentricDv3_f)", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"barycentric"}
!24 = !{ptr addrspace(2) @__metal_implicit_fc_pred_4.100, !"bool", !"Flyover::useManualBarycentricCoordinate"}
!25 = !{i32 2, !"air.fragment_input", !"generated(5colorDv4_Dh)", !"air.flat", !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!26 = !{i32 3, !"air.fragment_input", !"generated(14alphaPreFactorDh)", !"air.flat", !"air.arg_type_name", !"half", !"air.arg_name", !"alphaPreFactor"}
!27 = !{i32 4, !"air.fragment_input", !"generated(18alphaConcentrationDh)", !"air.flat", !"air.arg_type_name", !"half", !"air.arg_name", !"alphaConcentration"}
!28 = !{i32 5, !"air.indirect_buffer", !"air.buffer_size", i32 16, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !29, !"air.arg_type_size", i32 16, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"Flyover::SharedSplatsArgumentBuffer", !"air.arg_name", !"sharedArgBuffer", !"air.arg_unused"}
!29 = !{i32 0, i32 8, i32 0, !"FlyoverCommon::SharedSplatsConstants", !"constants", !"air.indirect_argument", !30, i32 8, i32 8, i32 0, !"FlyoverCommon::SplatConstants", !"splatConstants", !"air.indirect_argument", !32}
!30 = !{i32 0, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !31, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"FlyoverCommon::SharedSplatsConstants", !"air.arg_name", !"constants"}
!31 = !{i32 0, i32 64, i32 0, !"float4x4", !"projection", i32 64, i32 4, i32 0, !"float", !"hue", i32 68, i32 4, i32 0, !"float", !"saturation", i32 72, i32 4, i32 0, !"float", !"brightness"}
!32 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !33, !"air.arg_type_size", i32 256, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"FlyoverCommon::SplatConstants", !"air.arg_name", !"splatConstants"}
!33 = !{i32 0, i32 64, i32 0, !"float4x4", !"modelView", i32 64, i32 16, i32 6, !"float4", !"clipPlanes", i32 160, i32 16, i32 0, !"float3", !"specularLight", i32 176, i32 16, i32 0, !"float3", !"lightDir", i32 192, i32 4, i32 0, !"int", !"splatID", i32 196, i32 4, i32 0, !"float", !"alphaConcentration", i32 200, i32 4, i32 0, !"float", !"alphaPreFactor", i32 204, i32 4, i32 0, !"float", !"specularWeightScale", i32 208, i32 4, i32 0, !"float", !"specularWeightOffset", i32 224, i32 16, i32 0, !"float3", !"posBoundsMin", i32 240, i32 16, i32 0, !"float3", !"posBoundsScale"}
!34 = !{i32 6, !"air.function_constant", !35, !"air.barycentric_coord", !"air.center", !"air.perspective", !"air.arg_type_name", !"float3", !"air.arg_name", !"barycentric"}
!35 = !{ptr addrspace(2) @__metal_implicit_fc_pred_5, !"bool", !"Flyover::useMetalBarycentricCoordinate"}
!36 = !{i32 7, !"air.render_target", i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!37 = !{i32 8, !"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !19, !"air.imageblock_master", !20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::SplatAccumView", !"air.arg_name", !"tileData"}
!38 = !{ptr addrspace(2) @_ZN7Flyover29useMetalBarycentricCoordinateE.MTL_FC_INIT_1_b, !"bool", !"Flyover::useMetalBarycentricCoordinate", i32 1, i1 true}
!39 = !{!40, !40, i64 0}
!40 = !{!"bool", !41, i64 0}
!41 = !{!"omnipotent char", !42, i64 0}
!42 = !{!"Simple C++ TBAA"}
!43 = !{i8 0, i8 2}
