; ModuleID = '/tmp/re004bc/Flyover__intermediate_resolve_tile.bc'
source_filename = "Flyover::intermediate_resolve_tile"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-ios27.2.0"

%"struct.FlyoverTileMemory::CompositeView.635" = type { float, float, float, float, float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
define <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> @"Flyover::intermediate_resolve_tile"(<4 x half> noundef %0, %"struct.FlyoverTileMemory::CompositeView.635" %1) local_unnamed_addr #0 {
  %3 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %1, 4
  %4 = fcmp fast ogt float %3, 0.000000e+00
  br i1 %4, label %5, label %94

5:                                                ; preds = %2
  %6 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %1, 3
  %7 = fptrunc float %6 to half
  %8 = fsub fast half 0xH3C00, %7
  %9 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %1, 1
  %10 = bitcast float %9 to <2 x half>
  %11 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %1, 0
  %12 = bitcast float %11 to <2 x half>
  %13 = shufflevector <2 x half> %12, <2 x half> %10, <3 x i32> <i32 0, i32 1, i32 2>
  %14 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %1, 2
  %15 = fptrunc float %3 to half
  %16 = insertelement <3 x half> poison, half %15, i64 0
  %17 = shufflevector <3 x half> %16, <3 x half> poison, <3 x i32> zeroinitializer
  %18 = fdiv fast <3 x half> %13, %17
  %19 = fdiv fast float %14, %3
  %20 = extractelement <3 x half> %18, i64 0
  %21 = fcmp fast ult half %20, 0xH292D
  br i1 %21, label %26, label %22

22:                                               ; preds = %5
  %23 = fadd fast half %20, 0xH2B0A
  %24 = fmul fast half %23, 0xH3B96
  %25 = tail call fast half @air.pow.f16(half %24, half 0xH40CD) #2
  br label %28

26:                                               ; preds = %5
  %27 = fmul fast half %20, 0xH2CF4
  br label %28

28:                                               ; preds = %26, %22
  %29 = phi half [ %25, %22 ], [ %27, %26 ]
  %30 = extractelement <3 x half> %18, i64 1
  %31 = fcmp fast ult half %30, 0xH292D
  br i1 %31, label %36, label %32

32:                                               ; preds = %28
  %33 = fadd fast half %30, 0xH2B0A
  %34 = fmul fast half %33, 0xH3B96
  %35 = tail call fast half @air.pow.f16(half %34, half 0xH40CD) #2
  br label %38

36:                                               ; preds = %28
  %37 = fmul fast half %30, 0xH2CF4
  br label %38

38:                                               ; preds = %36, %32
  %39 = phi half [ %35, %32 ], [ %37, %36 ]
  %40 = extractelement <3 x half> %18, i64 2
  %41 = fcmp fast ult half %40, 0xH292D
  br i1 %41, label %46, label %42

42:                                               ; preds = %38
  %43 = fadd fast half %40, 0xH2B0A
  %44 = fmul fast half %43, 0xH3B96
  %45 = tail call fast half @air.pow.f16(half %44, half 0xH40CD) #2
  br label %48

46:                                               ; preds = %38
  %47 = fmul fast half %40, 0xH2CF4
  br label %48

48:                                               ; preds = %46, %42
  %49 = phi half [ %45, %42 ], [ %47, %46 ]
  %50 = insertelement <3 x half> undef, half %29, i64 0
  %51 = insertelement <3 x half> %50, half %39, i64 1
  %52 = insertelement <3 x half> %51, half %49, i64 2
  %53 = insertelement <3 x half> poison, half %8, i64 0
  %54 = shufflevector <3 x half> %53, <3 x half> poison, <3 x i32> zeroinitializer
  %55 = fmul fast <3 x half> %52, %54
  %56 = extractelement <3 x half> %55, i64 0
  %57 = fcmp fast ult half %56, 0xH1A69
  br i1 %57, label %62, label %58

58:                                               ; preds = %48
  %59 = tail call fast half @air.pow.f16(half %56, half 0xH36AA) #2
  %60 = fmul fast half %59, 0xH3C38
  %61 = fadd fast half %60, 0xHAB0A
  br label %64

62:                                               ; preds = %48
  %63 = fmul fast half %56, 0xH4A76
  br label %64

64:                                               ; preds = %62, %58
  %65 = phi half [ %61, %58 ], [ %63, %62 ]
  %66 = extractelement <3 x half> %55, i64 1
  %67 = fcmp fast ult half %66, 0xH1A69
  br i1 %67, label %72, label %68

68:                                               ; preds = %64
  %69 = tail call fast half @air.pow.f16(half %66, half 0xH36AA) #2
  %70 = fmul fast half %69, 0xH3C38
  %71 = fadd fast half %70, 0xHAB0A
  br label %74

72:                                               ; preds = %64
  %73 = fmul fast half %66, 0xH4A76
  br label %74

74:                                               ; preds = %72, %68
  %75 = phi half [ %71, %68 ], [ %73, %72 ]
  %76 = extractelement <3 x half> %55, i64 2
  %77 = fcmp fast ult half %76, 0xH1A69
  br i1 %77, label %82, label %78

78:                                               ; preds = %74
  %79 = tail call fast half @air.pow.f16(half %76, half 0xH36AA) #2
  %80 = fmul fast half %79, 0xH3C38
  %81 = fadd fast half %80, 0xHAB0A
  br label %84

82:                                               ; preds = %74
  %83 = fmul fast half %76, 0xH4A76
  br label %84

84:                                               ; preds = %82, %78
  %85 = phi half [ %81, %78 ], [ %83, %82 ]
  %86 = insertelement <3 x half> undef, half %65, i64 0
  %87 = insertelement <3 x half> %86, half %75, i64 1
  %88 = insertelement <3 x half> %87, half %85, i64 2
  %89 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %88) #2
  %90 = shufflevector <3 x float> %89, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %91 = fpext half %8 to float
  %92 = insertelement <4 x float> %90, float %91, i64 3
  %93 = tail call i32 @air.pack.unorm4x8.v4f32(<4 x float> %92) #2
  br label %96

94:                                               ; preds = %2
  %95 = tail call i32 @air.pack.unorm4x8.v4f32(<4 x float> zeroinitializer) #2
  br label %96

96:                                               ; preds = %94, %84
  %97 = phi i32 [ %93, %84 ], [ %95, %94 ]
  %98 = phi float [ %19, %84 ], [ 0.000000e+00, %94 ]
  %99 = bitcast i32 %97 to float
  %100 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" poison, float %99, 0
  %101 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %100, float %98, 1
  %102 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %101, float 0.000000e+00, 2
  %103 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %102, float 0.000000e+00, 3
  %104 = insertvalue %"struct.FlyoverTileMemory::CompositeView.635" %103, float 0.000000e+00, 4
  %105 = insertvalue <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> undef, <4 x half> %0, 0
  %106 = insertvalue <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> %105, %"struct.FlyoverTileMemory::CompositeView.635" %104, 1
  ret <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> %106
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i32 @air.pack.unorm4x8.v4f32(<4 x float>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.pow.f16(half, half) local_unnamed_addr #1

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #1 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #2 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.fragment = !{!15}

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
!15 = !{ptr @"Flyover::intermediate_resolve_tile", !16, !21}
!16 = !{!17, !18}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!18 = !{!"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !19, !"air.imageblock_master", !20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::CompositeView", !"air.arg_name", !"compositeData"}
!19 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", i32 4, i32 4, i32 0, !"float", !"user(field1)", i32 8, i32 4, i32 0, !"float", !"user(field2)", i32 12, i32 4, i32 0, !"float", !"user(field3)", i32 16, i32 4, i32 0, !"float", !"user(field4)"}
!20 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", !"air.raster_order_group", i32 0, i32 4, i32 4, i32 0, !"float", !"user(field1)", !"air.raster_order_group", i32 0, i32 8, i32 4, i32 0, !"float", !"user(field2)", !"air.raster_order_group", i32 0, i32 12, i32 4, i32 0, !"float", !"user(field3)", !"air.raster_order_group", i32 0, i32 16, i32 4, i32 0, !"float", !"user(field4)", !"air.raster_order_group", i32 0}
!21 = !{!22, !23}
!22 = !{i32 0, !"air.render_target", i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"backgroundColor"}
!23 = !{i32 1, !"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !19, !"air.imageblock_master", !20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::SplatAccumView", !"air.arg_name", !"accumData"}
