; ModuleID = '/tmp/re004bc/Flyover__clear_tile.bc'
source_filename = "Flyover::clear_tile"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-ios27.2.0"

%"struct.FlyoverTileMemory::CompositeView.635" = type { float, float, float, float, float }

@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> @"Flyover::clear_tile"(<4 x half> noundef %0, %"struct.FlyoverTileMemory::CompositeView.635" %1) local_unnamed_addr #0 {
  %3 = insertvalue <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> undef, <4 x half> %0, 0
  %4 = insertvalue <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> %3, %"struct.FlyoverTileMemory::CompositeView.635" { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, 1
  ret <{ <4 x half>, %"struct.FlyoverTileMemory::CompositeView.635" }> %4
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="64" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }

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
!15 = !{ptr @"Flyover::clear_tile", !16, !21}
!16 = !{!17, !18}
!17 = !{!"air.render_target", i32 0, i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"fragColor"}
!18 = !{!"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !19, !"air.imageblock_master", !20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::SplatAccumView", !"air.arg_name", !"accumData"}
!19 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", i32 4, i32 4, i32 0, !"float", !"user(field1)", i32 8, i32 4, i32 0, !"float", !"user(field2)", i32 12, i32 4, i32 0, !"float", !"user(field3)", i32 16, i32 4, i32 0, !"float", !"user(field4)"}
!20 = !{i32 0, i32 4, i32 0, !"float", !"user(field0)", !"air.raster_order_group", i32 0, i32 4, i32 4, i32 0, !"float", !"user(field1)", !"air.raster_order_group", i32 0, i32 8, i32 4, i32 0, !"float", !"user(field2)", !"air.raster_order_group", i32 0, i32 12, i32 4, i32 0, !"float", !"user(field3)", !"air.raster_order_group", i32 0, i32 16, i32 4, i32 0, !"float", !"user(field4)", !"air.raster_order_group", i32 0}
!21 = !{!22, !23}
!22 = !{i32 0, !"air.render_target", i32 0, !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!23 = !{i32 1, !"air.imageblock_data", !"air.imageblock_data_size", i32 20, !"air.struct_type_info", !19, !"air.imageblock_master", !20, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverTileMemory::SplatAccumView", !"air.arg_name", !"tileData", !"air.arg_unused"}
