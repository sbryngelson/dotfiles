" Vim syntax file
" Language: Metal Shading Language (C++-based)

if exists("b:current_syntax")
  finish
endif

runtime! syntax/cpp.vim
unlet! b:current_syntax

" Function qualifiers and address spaces
syn keyword metalQualifier kernel vertex fragment visible stitchable intersection object mesh
syn keyword metalQualifier device constant threadgroup threadgroup_imageblock thread ray_data object_data

" Scalar and vector types
syn keyword metalType half bfloat uint ushort uchar size_t ptrdiff_t
syn match   metalType "\<\(bool\|char\|uchar\|short\|ushort\|int\|uint\|long\|ulong\|half\|bfloat\|float\)[234]\>"
syn match   metalType "\<\(half\|bfloat\|float\)[234]x[234]\>"
syn match   metalType "\<packed_\(char\|uchar\|short\|ushort\|int\|uint\|half\|bfloat\|float\)[234]\>"
syn match   metalType "\<simd_\(float\|half\|int\|uint\)[234]\?\>"

" Resource and object types
syn keyword metalType sampler atomic_int atomic_uint atomic_bool atomic_float atomic
syn match   metalType "\<texture\(1d\|1d_array\|2d\|2d_array\|2d_ms\|2d_ms_array\|3d\|cube\|cube_array\|_buffer\)\>"
syn match   metalType "\<depth\(2d\|2d_array\|2d_ms\|2d_ms_array\|cube\|cube_array\)\>"
syn keyword metalType array array_ref imageblock visible_function_table intersection_function_table
syn keyword metalType acceleration_structure primitive_acceleration_structure instance_acceleration_structure
syn keyword metalType simdgroup_matrix simdgroup_float8x8 simdgroup_half8x8 simdgroup_bfloat8x8
syn keyword metalType tensor tensor_inline tensor_handle

" Enum-like access/sampling values
syn keyword metalConstant access read write read_write sample
syn keyword metalConstant coord normalized pixel filter nearest linear address clamp_to_edge clamp_to_zero clamp_to_border repeat mirrored_repeat
syn keyword metalConstant memory_order_relaxed memory_order_seq_cst
syn keyword metalConstant mem_flags mem_none mem_device mem_threadgroup mem_texture mem_threadgroup_imageblock

" Namespaces
syn keyword metalNamespace metal simd fast precise

" Attributes: [[buffer(0)]], [[thread_position_in_grid]], ...
syn region metalAttribute matchgroup=metalAttrDelim start="\[\[" end="\]\]" contains=cNumber,cOperator,metalAttrName
syn keyword metalAttrName contained buffer texture sampler threadgroup stage_in position point_size clip_distance
syn keyword metalAttrName contained vertex_id instance_id base_vertex base_instance amplification_id amplification_count
syn keyword metalAttrName contained color depth stencil sample_id sample_mask front_facing point_coord render_target_array_index viewport_array_index primitive_id barycentric_coord
syn keyword metalAttrName contained thread_position_in_grid thread_position_in_threadgroup threadgroup_position_in_grid
syn keyword metalAttrName contained threads_per_grid threads_per_threadgroup threadgroups_per_grid thread_index_in_threadgroup
syn keyword metalAttrName contained thread_index_in_simdgroup thread_index_in_quadgroup simdgroup_index_in_threadgroup quadgroup_index_in_threadgroup
syn keyword metalAttrName contained threads_per_simdgroup simdgroups_per_threadgroup dispatch_threads_per_threadgroup grid_origin grid_size
syn keyword metalAttrName contained attribute user flat center_perspective center_no_perspective centroid_perspective sample_perspective
syn keyword metalAttrName contained function_constant max_total_threads_per_threadgroup early_fragment_tests raster_order_group id payload host_name

" Common built-in functions
syn keyword metalBuiltin threadgroup_barrier simdgroup_barrier atomic_load_explicit atomic_store_explicit
syn keyword metalBuiltin atomic_fetch_add_explicit atomic_fetch_sub_explicit atomic_fetch_min_explicit atomic_fetch_max_explicit atomic_exchange_explicit atomic_compare_exchange_weak_explicit
syn keyword metalBuiltin simd_sum simd_prefix_inclusive_sum simd_prefix_exclusive_sum simd_max simd_min simd_broadcast simd_shuffle simd_shuffle_down simd_shuffle_up simd_shuffle_xor simd_ballot simd_all simd_any
syn keyword metalBuiltin simdgroup_load simdgroup_store simdgroup_multiply simdgroup_multiply_accumulate
syn keyword metalBuiltin as_type dot cross normalize length distance mix saturate fma clamp discard_fragment

hi def link metalQualifier  StorageClass
hi def link metalType       Type
hi def link metalConstant   Constant
hi def link metalNamespace  Identifier
hi def link metalAttrDelim  PreProc
hi def link metalAttribute  PreProc
hi def link metalAttrName   Special
hi def link metalBuiltin    Function

let b:current_syntax = "metal"
