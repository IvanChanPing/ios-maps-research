; ModuleID = '/tmp/re004bc/Flyover__final_resolve_color.bc'
source_filename = "Flyover::final_resolve_color"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-ios27.2.0"

%"struct.FlyoverTileMemory::CompositeView.635" = type { float, float, float, float, float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
define <{ <4 x half> }> @"Flyover::final_resolve_color"(<4 x half> noundef %0, %"struct.FlyoverTileMemory::CompositeView.635" %1) local_unnamed_addr #0 {
  %3 = extractvalue %"struct.FlyoverTileMemory::CompositeView.635" %1, 0
  %4 = bitcast float %3 to i32
  %5 = tail call fast <4 x half> @air.unpack.unorm4x8.v4f16(i32 %4) #2
  %6 = extractelement <4 x half> %5, i64 0
  %7 = fcmp fast ult half %6, 0xH292D
  br i1 %7, label %12, label %8

8:                                                ; preds = %2
  %9 = fadd fast half %6, 0xH2B0A
  %10 = fmul fast half %9, 0xH3B96
  %11 = tail call fast half @air.pow.f16(half %10, half 0xH40CD) #2
  br label %14

12:                                               ; preds = %2
  %13 = fmul fast half %6, 0xH2CF4
  br label %14

14:                                               ; preds = %12, %8
  %15 = phi half [ %11, %8 ], [ %13, %12 ]
  %16 = extractelement <4 x half> %5, i64 1
  %17 = fcmp fast ult half %16, 0xH292D
  br i1 %17, label %22, label %18

18:                                               ; preds = %14
  %19 = fadd fast half %16, 0xH2B0A
  %20 = fmul fast half %19, 0xH3B96
  %21 = tail call fast half @air.pow.f16(half %20, half 0xH40CD) #2
  br label %24

22:                                               ; preds = %14
  %23 = fmul fast half %16, 0xH2CF4
  br label %24

24:                                               ; preds = %22, %18
  %25 = phi half [ %21, %18 ], [ %23, %22 ]
  %26 = extractelement <4 x half> %5, i64 2
  %27 = fcmp fast ult half %26, 0xH292D
  br i1 %27, label %32, label %28

28:                                               ; preds = %24
  %29 = fadd fast half %26, 0xH2B0A
  %30 = fmul fast half %29, 0xH3B96
  %31 = tail call fast half @air.pow.f16(half %30, half 0xH40CD) #2
  br label %34

32:                                               ; preds = %24
  %33 = fmul fast half %26, 0xH2CF4
  br label %34

34:                                               ; preds = %32, %28
  %35 = phi half [ %31, %28 ], [ %33, %32 ]
  %36 = insertelement <3 x half> undef, half %15, i64 0
  %37 = insertelement <3 x half> %36, half %25, i64 1
  %38 = insertelement <3 x half> %37, half %35, i64 2
  %39 = shufflevector <4 x half> %0, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %40 = extractelement <4 x half> %5, i64 3
  %41 = fsub fast half 0xH3C00, %40
  %42 = insertelement <3 x half> poison, half %41, i64 0
  %43 = shufflevector <3 x half> %42, <3 x half> poison, <3 x i32> zeroinitializer
  %44 = fmul fast <3 x half> %43, %39
  %45 = fadd fast <3 x half> %38, %44
  %46 = shufflevector <3 x half> %45, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %47 = insertelement <4 x half> %46, half 0xH3C00, i64 3
  %48 = insertvalue <{ <4 x half> }> undef, <4 x half> %47, 0
  ret <{ <4 x half> }> %48
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare half @air.pow.f16(half, half) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.unpack.unorm4x8.v4f16(i32) local_unnamed_addr #1

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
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
!15 = !{ptr @"Flyover::final_resolve_color", !16, !18}
!16 = !{!17}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!18 = !{!19, !20}
!19 = !{i32 0, !"air.render_target", i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"background"}
!20 = !{i32 1, !"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !21, !"air.imageblock_master", !22, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::CompositeView", !"air.arg_name", !"compositeData"}
!21 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", i32 4, i32 4, i32 0, !"float", !"user(field1)", i32 8, i32 4, i32 0, !"float", !"user(field2)", i32 12, i32 4, i32 0, !"float", !"user(field3)", i32 16, i32 4, i32 0, !"float", !"user(field4)"}
!22 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", !"air.raster_order_group", i32 0, i32 4, i32 4, i32 0, !"float", !"user(field1)", !"air.raster_order_group", i32 0, i32 8, i32 4, i32 0, !"float", !"user(field2)", !"air.raster_order_group", i32 0, i32 12, i32 4, i32 0, !"float", !"user(field3)", !"air.raster_order_group", i32 0, i32 16, i32 4, i32 0, !"float", !"user(field4)", !"air.raster_order_group", i32 0}
