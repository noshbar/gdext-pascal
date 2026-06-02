{**************************************************************************}
{*  gdextension_interface.pas                                             *}
{**************************************************************************}
{*                         This file is part of:                          *}
{*                             GODOT ENGINE                               *}
{*                        https://godotengine.org                         *}
{**************************************************************************}
{* Copyright (c) 2014-present Godot Engine contributors (see AUTHORS.md). *}
{* Copyright (c) 2007-2014 Juan Linietsky, Ariel Manzur.                  *}
{*                                                                        *}
{* Permission is hereby granted, free of charge, to any person obtaining  *}
{* a copy of this software and associated documentation files (the        *}
{* "Software"), to deal in the Software without restriction, including    *}
{* without limitation the rights to use, copy, modify, merge, publish,    *}
{* distribute, sublicense, and/or sell copies of the Software, and to     *}
{* permit persons to whom the Software is furnished to do so, subject to  *}
{* the following conditions:                                              *}
{*                                                                        *}
{* The above copyright notice and this permission notice shall be         *}
{* included in all copies or substantial portions of the Software.        *}
{*                                                                        *}
{* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,        *}
{* EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF     *}
{* MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. *}
{* IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY   *}
{* CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,   *}
{* TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE      *}
{* SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.                 *}
{**************************************************************************}

{ This is a Pascal translation of the C header `gdextension_interface.h`.
  Together with the JSON file (for hashes) that Godot 4.6 dumps you should be able to generate any binder.

  Translation notes:
  - All interface entry points are C function pointers, so every procedural type below is declared `cdecl` to match the platform C ABI.
  - C enums are represented as distinct 32-bit integer type aliases with `const` value blocks. 
    This keeps the C `int` size, and correctly handles bitfields and duplicate values (e.g. `GDEXTENSION_METHOD_FLAGS_DEFAULT` aliases
    `GDEXTENSION_METHOD_FLAG_NORMAL`), which native Pascal enumerations cannot express.
  - `($PACKRECORDS C)` is used so record layout matches the C structs. 
  - I also decided to not use traditional Pascal prefixes like TStruct so that examples "just work". Not sure about this decision yet. }

unit gdextension_interface;

{$IFDEF FPC}
  {$MODE OBJFPC}{$H+}
  {$PACKRECORDS C}
  {$MINENUMSIZE 4}
{$ENDIF}

interface

type
  { Fixed-width character types (see the C `char32_t`/`char16_t` typedefs). }
  char16_t = UInt16;
  char32_t = UInt32;
{$IFDEF MSWINDOWS}
  wchar_t = WideChar; { 2 bytes on Windows }
{$ELSE}
  wchar_t = UInt32;   { 4 bytes on most Unix platforms }
{$ENDIF}

  Pchar16_t = ^char16_t;
  Pchar32_t = ^char32_t;
  Pwchar_t = ^wchar_t;

  { -------------------------------------------------------------------------- }
  { GDExtensionVariantType                                                     }
  { -------------------------------------------------------------------------- }
  GDExtensionVariantType = Int32;
const
  GDEXTENSION_VARIANT_TYPE_NIL = 0;
  GDEXTENSION_VARIANT_TYPE_BOOL = 1;
  GDEXTENSION_VARIANT_TYPE_INT = 2;
  GDEXTENSION_VARIANT_TYPE_FLOAT = 3;
  GDEXTENSION_VARIANT_TYPE_STRING = 4;
  GDEXTENSION_VARIANT_TYPE_VECTOR2 = 5;
  GDEXTENSION_VARIANT_TYPE_VECTOR2I = 6;
  GDEXTENSION_VARIANT_TYPE_RECT2 = 7;
  GDEXTENSION_VARIANT_TYPE_RECT2I = 8;
  GDEXTENSION_VARIANT_TYPE_VECTOR3 = 9;
  GDEXTENSION_VARIANT_TYPE_VECTOR3I = 10;
  GDEXTENSION_VARIANT_TYPE_TRANSFORM2D = 11;
  GDEXTENSION_VARIANT_TYPE_VECTOR4 = 12;
  GDEXTENSION_VARIANT_TYPE_VECTOR4I = 13;
  GDEXTENSION_VARIANT_TYPE_PLANE = 14;
  GDEXTENSION_VARIANT_TYPE_QUATERNION = 15;
  GDEXTENSION_VARIANT_TYPE_AABB = 16;
  GDEXTENSION_VARIANT_TYPE_BASIS = 17;
  GDEXTENSION_VARIANT_TYPE_TRANSFORM3D = 18;
  GDEXTENSION_VARIANT_TYPE_PROJECTION = 19;
  GDEXTENSION_VARIANT_TYPE_COLOR = 20;
  GDEXTENSION_VARIANT_TYPE_STRING_NAME = 21;
  GDEXTENSION_VARIANT_TYPE_NODE_PATH = 22;
  GDEXTENSION_VARIANT_TYPE_RID = 23;
  GDEXTENSION_VARIANT_TYPE_OBJECT = 24;
  GDEXTENSION_VARIANT_TYPE_CALLABLE = 25;
  GDEXTENSION_VARIANT_TYPE_SIGNAL = 26;
  GDEXTENSION_VARIANT_TYPE_DICTIONARY = 27;
  GDEXTENSION_VARIANT_TYPE_ARRAY = 28;
  GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY = 29;
  GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY = 30;
  GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY = 31;
  GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY = 32;
  GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY = 33;
  GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY = 34;
  GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY = 35;
  GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY = 36;
  GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY = 37;
  GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY = 38;
  GDEXTENSION_VARIANT_TYPE_VARIANT_MAX = 39;

type
  { -------------------------------------------------------------------------- }
  { GDExtensionVariantOperator                                                 }
  { -------------------------------------------------------------------------- }
  GDExtensionVariantOperator = Int32;
const
  GDEXTENSION_VARIANT_OP_EQUAL = 0;
  GDEXTENSION_VARIANT_OP_NOT_EQUAL = 1;
  GDEXTENSION_VARIANT_OP_LESS = 2;
  GDEXTENSION_VARIANT_OP_LESS_EQUAL = 3;
  GDEXTENSION_VARIANT_OP_GREATER = 4;
  GDEXTENSION_VARIANT_OP_GREATER_EQUAL = 5;
  GDEXTENSION_VARIANT_OP_ADD = 6;
  GDEXTENSION_VARIANT_OP_SUBTRACT = 7;
  GDEXTENSION_VARIANT_OP_MULTIPLY = 8;
  GDEXTENSION_VARIANT_OP_DIVIDE = 9;
  GDEXTENSION_VARIANT_OP_NEGATE = 10;
  GDEXTENSION_VARIANT_OP_POSITIVE = 11;
  GDEXTENSION_VARIANT_OP_MODULE = 12;
  GDEXTENSION_VARIANT_OP_POWER = 13;
  GDEXTENSION_VARIANT_OP_SHIFT_LEFT = 14;
  GDEXTENSION_VARIANT_OP_SHIFT_RIGHT = 15;
  GDEXTENSION_VARIANT_OP_BIT_AND = 16;
  GDEXTENSION_VARIANT_OP_BIT_OR = 17;
  GDEXTENSION_VARIANT_OP_BIT_XOR = 18;
  GDEXTENSION_VARIANT_OP_BIT_NEGATE = 19;
  GDEXTENSION_VARIANT_OP_AND = 20;
  GDEXTENSION_VARIANT_OP_OR = 21;
  GDEXTENSION_VARIANT_OP_XOR = 22;
  GDEXTENSION_VARIANT_OP_NOT = 23;
  GDEXTENSION_VARIANT_OP_IN = 24;
  GDEXTENSION_VARIANT_OP_MAX = 25;

type
  { In this API there are multiple functions which expect the caller to pass a pointer
    on return value as parameter.
    In order to make it clear if the caller should initialize the return value or not
    we have two flavor of types:
    - `GDExtensionXXXPtr` for pointer on an initialized value
    - `GDExtensionUninitializedXXXPtr` for pointer on uninitialized value

    Notes:
    - Not respecting those requirements can seems harmless, but will lead to unexpected
    segfault or memory leak (for instance with a specific compiler/OS, or when two
    native extensions start doing ptrcall on each other).
    - Initialization must be done with the function pointer returned by `variant_get_ptr_constructor`,
    zero-initializing the variable should not be considered a valid initialization method here !
    - Some types have no destructor (see `extension_api.json`'s `has_destructor` field), for
    them it is always safe to skip the constructor for the return value if you are in a hurry ;-) }
  GDExtensionVariantPtr = Pointer;
  GDExtensionConstVariantPtr = Pointer;
  GDExtensionUninitializedVariantPtr = Pointer;
  GDExtensionStringNamePtr = Pointer;
  GDExtensionConstStringNamePtr = Pointer;
  GDExtensionUninitializedStringNamePtr = Pointer;
  GDExtensionStringPtr = Pointer;
  GDExtensionConstStringPtr = Pointer;
  GDExtensionUninitializedStringPtr = Pointer;
  GDExtensionObjectPtr = Pointer;
  GDExtensionConstObjectPtr = Pointer;
  GDExtensionUninitializedObjectPtr = Pointer;
  GDExtensionTypePtr = Pointer;
  GDExtensionConstTypePtr = Pointer;
  GDExtensionUninitializedTypePtr = Pointer;
  GDExtensionMethodBindPtr = Pointer;
  GDExtensionInt = Int64;
  GDExtensionBool = UInt8;
  GDObjectInstanceID = UInt64;
  GDExtensionRefPtr = Pointer;
  GDExtensionConstRefPtr = Pointer;

  PGDExtensionBool = ^GDExtensionBool;
  { Pointers to arrays of the opaque pointer types (the C `const GDExtensionConstXXXPtr *`). }
  PGDExtensionConstVariantPtr = ^GDExtensionConstVariantPtr;
  PGDExtensionVariantPtr = ^GDExtensionVariantPtr;
  PGDExtensionConstTypePtr = ^GDExtensionConstTypePtr;

  { -------------------------------------------------------------------------- }
  { GDExtensionCallErrorType                                                   }
  { -------------------------------------------------------------------------- }
  GDExtensionCallErrorType = Int32;
const
  GDEXTENSION_CALL_OK = 0;
  GDEXTENSION_CALL_ERROR_INVALID_METHOD = 1;
  { Expected a different variant type. }
  GDEXTENSION_CALL_ERROR_INVALID_ARGUMENT = 2;
  { Expected lower number of arguments. }
  GDEXTENSION_CALL_ERROR_TOO_MANY_ARGUMENTS = 3;
  { Expected higher number of arguments. }
  GDEXTENSION_CALL_ERROR_TOO_FEW_ARGUMENTS = 4;
  GDEXTENSION_CALL_ERROR_INSTANCE_IS_NULL = 5;
  { Used for const call. }
  GDEXTENSION_CALL_ERROR_METHOD_NOT_CONST = 6;

type
  GDExtensionCallError = record
    error: GDExtensionCallErrorType;
    argument: Int32;
    expected: Int32;
  end;
  PGDExtensionCallError = ^GDExtensionCallError;

  GDExtensionVariantFromTypeConstructorFunc = procedure(p1: GDExtensionUninitializedVariantPtr; p2: GDExtensionTypePtr); cdecl;
  GDExtensionTypeFromVariantConstructorFunc = procedure(p1: GDExtensionUninitializedTypePtr; p2: GDExtensionVariantPtr); cdecl;
  GDExtensionVariantGetInternalPtrFunc = function(p1: GDExtensionVariantPtr): Pointer; cdecl;
  GDExtensionPtrOperatorEvaluator = procedure(p_left: GDExtensionConstTypePtr; p_right: GDExtensionConstTypePtr; r_result: GDExtensionTypePtr); cdecl;
  GDExtensionPtrBuiltInMethod = procedure(p_base: GDExtensionTypePtr; p_args: PGDExtensionConstTypePtr; r_return: GDExtensionTypePtr; p_argument_count: Int32); cdecl;
  GDExtensionPtrConstructor = procedure(p_base: GDExtensionUninitializedTypePtr; p_args: PGDExtensionConstTypePtr); cdecl;
  GDExtensionPtrDestructor = procedure(p_base: GDExtensionTypePtr); cdecl;
  GDExtensionPtrSetter = procedure(p_base: GDExtensionTypePtr; p_value: GDExtensionConstTypePtr); cdecl;
  GDExtensionPtrGetter = procedure(p_base: GDExtensionConstTypePtr; r_value: GDExtensionTypePtr); cdecl;
  GDExtensionPtrIndexedSetter = procedure(p_base: GDExtensionTypePtr; p_index: GDExtensionInt; p_value: GDExtensionConstTypePtr); cdecl;
  GDExtensionPtrIndexedGetter = procedure(p_base: GDExtensionConstTypePtr; p_index: GDExtensionInt; r_value: GDExtensionTypePtr); cdecl;
  GDExtensionPtrKeyedSetter = procedure(p_base: GDExtensionTypePtr; p_key: GDExtensionConstTypePtr; p_value: GDExtensionConstTypePtr); cdecl;
  GDExtensionPtrKeyedGetter = procedure(p_base: GDExtensionTypePtr; p_key: GDExtensionConstTypePtr; r_value: GDExtensionTypePtr); cdecl;
  GDExtensionPtrKeyedChecker = function(p_base: GDExtensionConstVariantPtr; p_key: GDExtensionConstVariantPtr): UInt32; cdecl;
  GDExtensionPtrUtilityFunction = procedure(r_return: GDExtensionTypePtr; p_args: PGDExtensionConstTypePtr; p_argument_count: Int32); cdecl;
  GDExtensionClassConstructor = function(): GDExtensionObjectPtr; cdecl;

  GDExtensionInstanceBindingCreateCallback = function(p_token: Pointer; p_instance: Pointer): Pointer; cdecl;
  GDExtensionInstanceBindingFreeCallback = procedure(p_token: Pointer; p_instance: Pointer; p_binding: Pointer); cdecl;
  GDExtensionInstanceBindingReferenceCallback = function(p_token: Pointer; p_binding: Pointer; p_reference: GDExtensionBool): GDExtensionBool; cdecl;

  GDExtensionInstanceBindingCallbacks = record
    create_callback: GDExtensionInstanceBindingCreateCallback;
    free_callback: GDExtensionInstanceBindingFreeCallback;
    reference_callback: GDExtensionInstanceBindingReferenceCallback;
  end;
  PGDExtensionInstanceBindingCallbacks = ^GDExtensionInstanceBindingCallbacks;

  GDExtensionClassInstancePtr = Pointer;
  GDExtensionClassSet = function(p_instance: GDExtensionClassInstancePtr; p_name: GDExtensionConstStringNamePtr; p_value: GDExtensionConstVariantPtr): GDExtensionBool; cdecl;
  GDExtensionClassGet = function(p_instance: GDExtensionClassInstancePtr; p_name: GDExtensionConstStringNamePtr; r_ret: GDExtensionVariantPtr): GDExtensionBool; cdecl;
  GDExtensionClassGetRID = function(p_instance: GDExtensionClassInstancePtr): UInt64; cdecl;

  GDExtensionPropertyInfo = record
    &type: GDExtensionVariantType;
    name: GDExtensionStringNamePtr;
    class_name: GDExtensionStringNamePtr;
    { Bitfield of `PropertyHint` (defined in `extension_api.json`). }
    hint: UInt32;
    hint_string: GDExtensionStringPtr;
    { Bitfield of `PropertyUsageFlags` (defined in `extension_api.json`). }
    usage: UInt32;
  end;
  PGDExtensionPropertyInfo = ^GDExtensionPropertyInfo;

  GDExtensionMethodInfo = record
    name: GDExtensionStringNamePtr;
    return_value: GDExtensionPropertyInfo;
    { Bitfield of `GDExtensionClassMethodFlags`. }
    flags: UInt32;
    id: Int32;
    { Arguments: `default_arguments` is an array of size `argument_count`. }
    argument_count: UInt32;
    arguments: PGDExtensionPropertyInfo;
    { Default arguments: `default_arguments` is an array of size `default_argument_count`. }
    default_argument_count: UInt32;
    default_arguments: PGDExtensionVariantPtr;
  end;
  PGDExtensionMethodInfo = ^GDExtensionMethodInfo;

  GDExtensionClassGetPropertyList = function(p_instance: GDExtensionClassInstancePtr; r_count: PUInt32): PGDExtensionPropertyInfo; cdecl;
  GDExtensionClassFreePropertyList = procedure(p_instance: GDExtensionClassInstancePtr; p_list: PGDExtensionPropertyInfo); cdecl;
  GDExtensionClassFreePropertyList2 = procedure(p_instance: GDExtensionClassInstancePtr; p_list: PGDExtensionPropertyInfo; p_count: UInt32); cdecl;
  GDExtensionClassPropertyCanRevert = function(p_instance: GDExtensionClassInstancePtr; p_name: GDExtensionConstStringNamePtr): GDExtensionBool; cdecl;
  GDExtensionClassPropertyGetRevert = function(p_instance: GDExtensionClassInstancePtr; p_name: GDExtensionConstStringNamePtr; r_ret: GDExtensionVariantPtr): GDExtensionBool; cdecl;
  GDExtensionClassValidateProperty = function(p_instance: GDExtensionClassInstancePtr; p_property: PGDExtensionPropertyInfo): GDExtensionBool; cdecl;
  GDExtensionClassNotification = procedure(p_instance: GDExtensionClassInstancePtr; p_what: Int32); cdecl; { Deprecated in Godot 4.2. Use `GDExtensionClassNotification2` instead. }
  GDExtensionClassNotification2 = procedure(p_instance: GDExtensionClassInstancePtr; p_what: Int32; p_reversed: GDExtensionBool); cdecl;
  GDExtensionClassToString = procedure(p_instance: GDExtensionClassInstancePtr; r_is_valid: PGDExtensionBool; p_out: GDExtensionStringPtr); cdecl;
  GDExtensionClassReference = procedure(p_instance: GDExtensionClassInstancePtr); cdecl;
  GDExtensionClassUnreference = procedure(p_instance: GDExtensionClassInstancePtr); cdecl;
  GDExtensionClassCallVirtual = procedure(p_instance: GDExtensionClassInstancePtr; p_args: PGDExtensionConstTypePtr; r_ret: GDExtensionTypePtr); cdecl;
  GDExtensionClassCreateInstance = function(p_class_userdata: Pointer): GDExtensionObjectPtr; cdecl;
  GDExtensionClassCreateInstance2 = function(p_class_userdata: Pointer; p_notify_postinitialize: GDExtensionBool): GDExtensionObjectPtr; cdecl;
  GDExtensionClassFreeInstance = procedure(p_class_userdata: Pointer; p_instance: GDExtensionClassInstancePtr); cdecl;
  GDExtensionClassRecreateInstance = function(p_class_userdata: Pointer; p_object: GDExtensionObjectPtr): GDExtensionClassInstancePtr; cdecl;
  GDExtensionClassGetVirtual = function(p_class_userdata: Pointer; p_name: GDExtensionConstStringNamePtr): GDExtensionClassCallVirtual; cdecl;
  GDExtensionClassGetVirtual2 = function(p_class_userdata: Pointer; p_name: GDExtensionConstStringNamePtr; p_hash: UInt32): GDExtensionClassCallVirtual; cdecl;
  GDExtensionClassGetVirtualCallData = function(p_class_userdata: Pointer; p_name: GDExtensionConstStringNamePtr): Pointer; cdecl;
  GDExtensionClassGetVirtualCallData2 = function(p_class_userdata: Pointer; p_name: GDExtensionConstStringNamePtr; p_hash: UInt32): Pointer; cdecl;
  GDExtensionClassCallVirtualWithData = procedure(p_instance: GDExtensionClassInstancePtr; p_name: GDExtensionConstStringNamePtr; p_virtual_call_userdata: Pointer; p_args: PGDExtensionConstTypePtr; r_ret: GDExtensionTypePtr); cdecl;

  GDExtensionClassCreationInfo = record
    is_virtual: GDExtensionBool;
    is_abstract: GDExtensionBool;
    set_func: GDExtensionClassSet;
    get_func: GDExtensionClassGet;
    get_property_list_func: GDExtensionClassGetPropertyList;
    free_property_list_func: GDExtensionClassFreePropertyList;
    property_can_revert_func: GDExtensionClassPropertyCanRevert;
    property_get_revert_func: GDExtensionClassPropertyGetRevert;
    notification_func: GDExtensionClassNotification;
    to_string_func: GDExtensionClassToString;
    reference_func: GDExtensionClassReference;
    unreference_func: GDExtensionClassUnreference;
    { (Default) constructor; mandatory. If the class is not instantiable, consider making it virtual or abstract. }
    create_instance_func: GDExtensionClassCreateInstance;
    { Destructor; mandatory. }
    free_instance_func: GDExtensionClassFreeInstance;
    { Queries a virtual function by name and returns a callback to invoke the requested virtual function. }
    get_virtual_func: GDExtensionClassGetVirtual;
    get_rid_func: GDExtensionClassGetRID;
    { Per-class user data, later accessible in instance bindings. }
    class_userdata: Pointer;
  end; { Deprecated in Godot 4.2. Use `GDExtensionClassCreationInfo4` instead. }
  PGDExtensionClassCreationInfo = ^GDExtensionClassCreationInfo;

  GDExtensionClassCreationInfo2 = record
    is_virtual: GDExtensionBool;
    is_abstract: GDExtensionBool;
    is_exposed: GDExtensionBool;
    set_func: GDExtensionClassSet;
    get_func: GDExtensionClassGet;
    get_property_list_func: GDExtensionClassGetPropertyList;
    free_property_list_func: GDExtensionClassFreePropertyList;
    property_can_revert_func: GDExtensionClassPropertyCanRevert;
    property_get_revert_func: GDExtensionClassPropertyGetRevert;
    validate_property_func: GDExtensionClassValidateProperty;
    notification_func: GDExtensionClassNotification2;
    to_string_func: GDExtensionClassToString;
    reference_func: GDExtensionClassReference;
    unreference_func: GDExtensionClassUnreference;
    { (Default) constructor; mandatory. If the class is not instantiable, consider making it virtual or abstract. }
    create_instance_func: GDExtensionClassCreateInstance;
    { Destructor; mandatory. }
    free_instance_func: GDExtensionClassFreeInstance;
    recreate_instance_func: GDExtensionClassRecreateInstance;
    { Queries a virtual function by name and returns a callback to invoke the requested virtual function. }
    get_virtual_func: GDExtensionClassGetVirtual;
    { Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for extensions that
      need or benefit from extra data when calling virtual functions.
      Returns user data that will be passed to `call_virtual_with_data_func`.
      Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      Data returned from this function should be managed by the extension and must be valid until the extension is deinitialized.
      You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with `call_virtual_with_data_func`. }
    get_virtual_call_data_func: GDExtensionClassGetVirtualCallData;
    { Used to call virtual functions when `get_virtual_call_data_func` is not null. }
    call_virtual_with_data_func: GDExtensionClassCallVirtualWithData;
    get_rid_func: GDExtensionClassGetRID;
    { Per-class user data, later accessible in instance bindings. }
    class_userdata: Pointer;
  end; { Deprecated in Godot 4.3. Use `GDExtensionClassCreationInfo4` instead. }
  PGDExtensionClassCreationInfo2 = ^GDExtensionClassCreationInfo2;

  GDExtensionClassCreationInfo3 = record
    is_virtual: GDExtensionBool;
    is_abstract: GDExtensionBool;
    is_exposed: GDExtensionBool;
    is_runtime: GDExtensionBool;
    set_func: GDExtensionClassSet;
    get_func: GDExtensionClassGet;
    get_property_list_func: GDExtensionClassGetPropertyList;
    free_property_list_func: GDExtensionClassFreePropertyList2;
    property_can_revert_func: GDExtensionClassPropertyCanRevert;
    property_get_revert_func: GDExtensionClassPropertyGetRevert;
    validate_property_func: GDExtensionClassValidateProperty;
    notification_func: GDExtensionClassNotification2;
    to_string_func: GDExtensionClassToString;
    reference_func: GDExtensionClassReference;
    unreference_func: GDExtensionClassUnreference;
    { (Default) constructor; mandatory. If the class is not instantiable, consider making it virtual or abstract. }
    create_instance_func: GDExtensionClassCreateInstance;
    { Destructor; mandatory. }
    free_instance_func: GDExtensionClassFreeInstance;
    recreate_instance_func: GDExtensionClassRecreateInstance;
    { Queries a virtual function by name and returns a callback to invoke the requested virtual function. }
    get_virtual_func: GDExtensionClassGetVirtual;
    { Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for extensions that
      need or benefit from extra data when calling virtual functions.
      Returns user data that will be passed to `call_virtual_with_data_func`.
      Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      Data returned from this function should be managed by the extension and must be valid until the extension is deinitialized.
      You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with `call_virtual_with_data_func`. }
    get_virtual_call_data_func: GDExtensionClassGetVirtualCallData;
    { Used to call virtual functions when `get_virtual_call_data_func` is not null. }
    call_virtual_with_data_func: GDExtensionClassCallVirtualWithData;
    get_rid_func: GDExtensionClassGetRID;
    { Per-class user data, later accessible in instance bindings. }
    class_userdata: Pointer;
  end; { Deprecated in Godot 4.4. Use `GDExtensionClassCreationInfo4` instead. }
  PGDExtensionClassCreationInfo3 = ^GDExtensionClassCreationInfo3;

  GDExtensionClassCreationInfo4 = record
    is_virtual: GDExtensionBool;
    is_abstract: GDExtensionBool;
    is_exposed: GDExtensionBool;
    is_runtime: GDExtensionBool;
    icon_path: GDExtensionConstStringPtr;
    set_func: GDExtensionClassSet;
    get_func: GDExtensionClassGet;
    get_property_list_func: GDExtensionClassGetPropertyList;
    free_property_list_func: GDExtensionClassFreePropertyList2;
    property_can_revert_func: GDExtensionClassPropertyCanRevert;
    property_get_revert_func: GDExtensionClassPropertyGetRevert;
    validate_property_func: GDExtensionClassValidateProperty;
    notification_func: GDExtensionClassNotification2;
    to_string_func: GDExtensionClassToString;
    reference_func: GDExtensionClassReference;
    unreference_func: GDExtensionClassUnreference;
    { (Default) constructor; mandatory. If the class is not instantiable, consider making it virtual or abstract. }
    create_instance_func: GDExtensionClassCreateInstance2;
    { Destructor; mandatory. }
    free_instance_func: GDExtensionClassFreeInstance;
    recreate_instance_func: GDExtensionClassRecreateInstance;
    { Queries a virtual function by name and returns a callback to invoke the requested virtual function. }
    get_virtual_func: GDExtensionClassGetVirtual2;
    { Paired with `call_virtual_with_data_func`, this is an alternative to `get_virtual_func` for extensions that
      need or benefit from extra data when calling virtual functions.
      Returns user data that will be passed to `call_virtual_with_data_func`.
      Returning `NULL` from this function signals to Godot that the virtual function is not overridden.
      Data returned from this function should be managed by the extension and must be valid until the extension is deinitialized.
      You should supply either `get_virtual_func`, or `get_virtual_call_data_func` with `call_virtual_with_data_func`. }
    get_virtual_call_data_func: GDExtensionClassGetVirtualCallData2;
    { Used to call virtual functions when `get_virtual_call_data_func` is not null. }
    call_virtual_with_data_func: GDExtensionClassCallVirtualWithData;
    { Per-class user data, later accessible in instance bindings. }
    class_userdata: Pointer;
  end;
  PGDExtensionClassCreationInfo4 = ^GDExtensionClassCreationInfo4;

  GDExtensionClassCreationInfo5 = GDExtensionClassCreationInfo4;
  PGDExtensionClassCreationInfo5 = ^GDExtensionClassCreationInfo5;

  GDExtensionClassLibraryPtr = Pointer;
  { Passed a pointer to a PackedStringArray that should be filled with the classes that may be used by the GDExtension. }
  GDExtensionEditorGetClassesUsedCallback = procedure(p_packed_string_array: GDExtensionTypePtr); cdecl;

  { -------------------------------------------------------------------------- }
  { GDExtensionClassMethodFlags                                                }
  { -------------------------------------------------------------------------- }
  GDExtensionClassMethodFlags = Int32;
const
  GDEXTENSION_METHOD_FLAG_NORMAL = 1;
  GDEXTENSION_METHOD_FLAG_EDITOR = 2;
  GDEXTENSION_METHOD_FLAG_CONST = 4;
  GDEXTENSION_METHOD_FLAG_VIRTUAL = 8;
  GDEXTENSION_METHOD_FLAG_VARARG = 16;
  GDEXTENSION_METHOD_FLAG_STATIC = 32;
  GDEXTENSION_METHOD_FLAG_VIRTUAL_REQUIRED = 128;
  GDEXTENSION_METHOD_FLAGS_DEFAULT = 1;

type
  { -------------------------------------------------------------------------- }
  { GDExtensionClassMethodArgumentMetadata                                     }
  { -------------------------------------------------------------------------- }
  GDExtensionClassMethodArgumentMetadata = Int32;
  PGDExtensionClassMethodArgumentMetadata = ^GDExtensionClassMethodArgumentMetadata;
const
  GDEXTENSION_METHOD_ARGUMENT_METADATA_NONE = 0;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT8 = 1;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT16 = 2;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT32 = 3;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_INT64 = 4;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT8 = 5;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT16 = 6;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT32 = 7;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_UINT64 = 8;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_REAL_IS_FLOAT = 9;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_REAL_IS_DOUBLE = 10;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_CHAR16 = 11;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_INT_IS_CHAR32 = 12;
  GDEXTENSION_METHOD_ARGUMENT_METADATA_OBJECT_IS_REQUIRED = 13;

type
  GDExtensionClassMethodCall = procedure(method_userdata: Pointer; p_instance: GDExtensionClassInstancePtr; p_args: PGDExtensionConstVariantPtr; p_argument_count: GDExtensionInt; r_return: GDExtensionVariantPtr; r_error: PGDExtensionCallError); cdecl;
  GDExtensionClassMethodValidatedCall = procedure(method_userdata: Pointer; p_instance: GDExtensionClassInstancePtr; p_args: PGDExtensionConstVariantPtr; r_return: GDExtensionVariantPtr); cdecl;
  GDExtensionClassMethodPtrCall = procedure(method_userdata: Pointer; p_instance: GDExtensionClassInstancePtr; p_args: PGDExtensionConstTypePtr; r_ret: GDExtensionTypePtr); cdecl;

  GDExtensionClassMethodInfo = record
    name: GDExtensionStringNamePtr;
    method_userdata: Pointer;
    call_func: GDExtensionClassMethodCall;
    ptrcall_func: GDExtensionClassMethodPtrCall;
    { Bitfield of `GDExtensionClassMethodFlags`. }
    method_flags: UInt32;
    { If `has_return_value` is false, `return_value_info` and `return_value_metadata` are ignored.

      @todo Consider dropping `has_return_value` and making the other two properties match `GDExtensionMethodInfo` and `GDExtensionClassVirtualMethod` for consistency in future version of this struct. }
    has_return_value: GDExtensionBool;
    return_value_info: PGDExtensionPropertyInfo;
    return_value_metadata: GDExtensionClassMethodArgumentMetadata;
    { Arguments: `arguments_info` and `arguments_metadata` are array of size `argument_count`.
      Name and hint information for the argument can be omitted in release builds. Class name should always be present if it applies.

      @todo Consider renaming `arguments_info` to `arguments` for consistency in future version of this struct. }
    argument_count: UInt32;
    arguments_info: PGDExtensionPropertyInfo;
    arguments_metadata: PGDExtensionClassMethodArgumentMetadata;
    { Default arguments: `default_arguments` is an array of size `default_argument_count`. }
    default_argument_count: UInt32;
    default_arguments: PGDExtensionVariantPtr;
  end;
  PGDExtensionClassMethodInfo = ^GDExtensionClassMethodInfo;

  GDExtensionClassVirtualMethodInfo = record
    name: GDExtensionStringNamePtr;
    { Bitfield of `GDExtensionClassMethodFlags`. }
    method_flags: UInt32;
    return_value: GDExtensionPropertyInfo;
    return_value_metadata: GDExtensionClassMethodArgumentMetadata;
    argument_count: UInt32;
    arguments: PGDExtensionPropertyInfo;
    arguments_metadata: PGDExtensionClassMethodArgumentMetadata;
  end;
  PGDExtensionClassVirtualMethodInfo = ^GDExtensionClassVirtualMethodInfo;

  GDExtensionCallableCustomCall = procedure(callable_userdata: Pointer; p_args: PGDExtensionConstVariantPtr; p_argument_count: GDExtensionInt; r_return: GDExtensionVariantPtr; r_error: PGDExtensionCallError); cdecl;
  GDExtensionCallableCustomIsValid = function(callable_userdata: Pointer): GDExtensionBool; cdecl;
  GDExtensionCallableCustomFree = procedure(callable_userdata: Pointer); cdecl;
  GDExtensionCallableCustomHash = function(callable_userdata: Pointer): UInt32; cdecl;
  GDExtensionCallableCustomEqual = function(callable_userdata_a: Pointer; callable_userdata_b: Pointer): GDExtensionBool; cdecl;
  GDExtensionCallableCustomLessThan = function(callable_userdata_a: Pointer; callable_userdata_b: Pointer): GDExtensionBool; cdecl;
  GDExtensionCallableCustomToString = procedure(callable_userdata: Pointer; r_is_valid: PGDExtensionBool; r_out: GDExtensionStringPtr); cdecl;
  GDExtensionCallableCustomGetArgumentCount = function(callable_userdata: Pointer; r_is_valid: PGDExtensionBool): GDExtensionInt; cdecl;

  { Only `call_func` and `token` are strictly required, however, `object_id` should be passed if its not a static method.

    `token` should point to an address that uniquely identifies the GDExtension (for example, the
    `GDExtensionClassLibraryPtr` passed to the entry symbol function.

    `hash_func`, `equal_func`, and `less_than_func` are optional. If not provided both `call_func` and
    `callable_userdata` together are used as the identity of the callable for hashing and comparison purposes.

    The hash returned by `hash_func` is cached, `hash_func` will not be called more than once per callable.

    `is_valid_func` is necessary if the validity of the callable can change before destruction.

    `free_func` is necessary if `callable_userdata` needs to be cleaned up when the callable is freed. }
  GDExtensionCallableCustomInfo = record
    callable_userdata: Pointer;
    token: Pointer;
    object_id: GDObjectInstanceID;
    call_func: GDExtensionCallableCustomCall;
    is_valid_func: GDExtensionCallableCustomIsValid;
    free_func: GDExtensionCallableCustomFree;
    hash_func: GDExtensionCallableCustomHash;
    equal_func: GDExtensionCallableCustomEqual;
    less_than_func: GDExtensionCallableCustomLessThan;
    to_string_func: GDExtensionCallableCustomToString;
  end; { Deprecated in Godot 4.3. Use `GDExtensionCallableCustomInfo2` instead. }
  PGDExtensionCallableCustomInfo = ^GDExtensionCallableCustomInfo;

  { Only `call_func` and `token` are strictly required, however, `object_id` should be passed if its not a static method.

    `token` should point to an address that uniquely identifies the GDExtension (for example, the
    `GDExtensionClassLibraryPtr` passed to the entry symbol function.

    `hash_func`, `equal_func`, and `less_than_func` are optional. If not provided both `call_func` and
    `callable_userdata` together are used as the identity of the callable for hashing and comparison purposes.

    The hash returned by `hash_func` is cached, `hash_func` will not be called more than once per callable.

    `is_valid_func` is necessary if the validity of the callable can change before destruction.

    `free_func` is necessary if `callable_userdata` needs to be cleaned up when the callable is freed. }
  GDExtensionCallableCustomInfo2 = record
    callable_userdata: Pointer;
    token: Pointer;
    object_id: GDObjectInstanceID;
    call_func: GDExtensionCallableCustomCall;
    is_valid_func: GDExtensionCallableCustomIsValid;
    free_func: GDExtensionCallableCustomFree;
    hash_func: GDExtensionCallableCustomHash;
    equal_func: GDExtensionCallableCustomEqual;
    less_than_func: GDExtensionCallableCustomLessThan;
    to_string_func: GDExtensionCallableCustomToString;
    get_argument_count_func: GDExtensionCallableCustomGetArgumentCount;
  end;
  PGDExtensionCallableCustomInfo2 = ^GDExtensionCallableCustomInfo2;

  { Pointer to custom ScriptInstance native implementation. }
  GDExtensionScriptInstanceDataPtr = Pointer;
  GDExtensionScriptInstanceSet = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr; p_value: GDExtensionConstVariantPtr): GDExtensionBool; cdecl;
  GDExtensionScriptInstanceGet = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr; r_ret: GDExtensionVariantPtr): GDExtensionBool; cdecl;
  GDExtensionScriptInstanceGetPropertyList = function(p_instance: GDExtensionScriptInstanceDataPtr; r_count: PUInt32): PGDExtensionPropertyInfo; cdecl;
  GDExtensionScriptInstanceFreePropertyList = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_list: PGDExtensionPropertyInfo); cdecl; { Deprecated in Godot 4.3. Use `GDExtensionScriptInstanceFreePropertyList2` instead. }
  GDExtensionScriptInstanceFreePropertyList2 = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_list: PGDExtensionPropertyInfo; p_count: UInt32); cdecl;
  GDExtensionScriptInstanceGetClassCategory = function(p_instance: GDExtensionScriptInstanceDataPtr; p_class_category: PGDExtensionPropertyInfo): GDExtensionBool; cdecl;
  GDExtensionScriptInstanceGetPropertyType = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr; r_is_valid: PGDExtensionBool): GDExtensionVariantType; cdecl;
  GDExtensionScriptInstanceValidateProperty = function(p_instance: GDExtensionScriptInstanceDataPtr; p_property: PGDExtensionPropertyInfo): GDExtensionBool; cdecl;
  GDExtensionScriptInstancePropertyCanRevert = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr): GDExtensionBool; cdecl;
  GDExtensionScriptInstancePropertyGetRevert = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr; r_ret: GDExtensionVariantPtr): GDExtensionBool; cdecl;
  GDExtensionScriptInstanceGetOwner = function(p_instance: GDExtensionScriptInstanceDataPtr): GDExtensionObjectPtr; cdecl;
  GDExtensionScriptInstancePropertyStateAdd = procedure(p_name: GDExtensionConstStringNamePtr; p_value: GDExtensionConstVariantPtr; p_userdata: Pointer); cdecl;
  GDExtensionScriptInstanceGetPropertyState = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_add_func: GDExtensionScriptInstancePropertyStateAdd; p_userdata: Pointer); cdecl;
  GDExtensionScriptInstanceGetMethodList = function(p_instance: GDExtensionScriptInstanceDataPtr; r_count: PUInt32): PGDExtensionMethodInfo; cdecl;
  GDExtensionScriptInstanceFreeMethodList = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_list: PGDExtensionMethodInfo); cdecl; { Deprecated in Godot 4.3. Use `GDExtensionScriptInstanceFreeMethodList2` instead. }
  GDExtensionScriptInstanceFreeMethodList2 = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_list: PGDExtensionMethodInfo; p_count: UInt32); cdecl;
  GDExtensionScriptInstanceHasMethod = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr): GDExtensionBool; cdecl;
  GDExtensionScriptInstanceGetMethodArgumentCount = function(p_instance: GDExtensionScriptInstanceDataPtr; p_name: GDExtensionConstStringNamePtr; r_is_valid: PGDExtensionBool): GDExtensionInt; cdecl;
  GDExtensionScriptInstanceCall = procedure(p_self: GDExtensionScriptInstanceDataPtr; p_method: GDExtensionConstStringNamePtr; p_args: PGDExtensionConstVariantPtr; p_argument_count: GDExtensionInt; r_return: GDExtensionVariantPtr; r_error: PGDExtensionCallError); cdecl;
  GDExtensionScriptInstanceNotification = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_what: Int32); cdecl; { Deprecated in Godot 4.2. Use `GDExtensionScriptInstanceNotification2` instead. }
  GDExtensionScriptInstanceNotification2 = procedure(p_instance: GDExtensionScriptInstanceDataPtr; p_what: Int32; p_reversed: GDExtensionBool); cdecl;
  GDExtensionScriptInstanceToString = procedure(p_instance: GDExtensionScriptInstanceDataPtr; r_is_valid: PGDExtensionBool; r_out: GDExtensionStringPtr); cdecl;
  GDExtensionScriptInstanceRefCountIncremented = procedure(p_instance: GDExtensionScriptInstanceDataPtr); cdecl;
  GDExtensionScriptInstanceRefCountDecremented = function(p_instance: GDExtensionScriptInstanceDataPtr): GDExtensionBool; cdecl;
  GDExtensionScriptInstanceGetScript = function(p_instance: GDExtensionScriptInstanceDataPtr): GDExtensionObjectPtr; cdecl;
  GDExtensionScriptInstanceIsPlaceholder = function(p_instance: GDExtensionScriptInstanceDataPtr): GDExtensionBool; cdecl;
  GDExtensionScriptLanguagePtr = Pointer;
  GDExtensionScriptInstanceGetLanguage = function(p_instance: GDExtensionScriptInstanceDataPtr): GDExtensionScriptLanguagePtr; cdecl;
  GDExtensionScriptInstanceFree = procedure(p_instance: GDExtensionScriptInstanceDataPtr); cdecl;
  { Pointer to ScriptInstance. }
  GDExtensionScriptInstancePtr = Pointer;

  GDExtensionScriptInstanceInfo = record
    set_func: GDExtensionScriptInstanceSet;
    get_func: GDExtensionScriptInstanceGet;
    get_property_list_func: GDExtensionScriptInstanceGetPropertyList;
    free_property_list_func: GDExtensionScriptInstanceFreePropertyList;
    property_can_revert_func: GDExtensionScriptInstancePropertyCanRevert;
    property_get_revert_func: GDExtensionScriptInstancePropertyGetRevert;
    get_owner_func: GDExtensionScriptInstanceGetOwner;
    get_property_state_func: GDExtensionScriptInstanceGetPropertyState;
    get_method_list_func: GDExtensionScriptInstanceGetMethodList;
    free_method_list_func: GDExtensionScriptInstanceFreeMethodList;
    get_property_type_func: GDExtensionScriptInstanceGetPropertyType;
    has_method_func: GDExtensionScriptInstanceHasMethod;
    call_func: GDExtensionScriptInstanceCall;
    notification_func: GDExtensionScriptInstanceNotification;
    to_string_func: GDExtensionScriptInstanceToString;
    refcount_incremented_func: GDExtensionScriptInstanceRefCountIncremented;
    refcount_decremented_func: GDExtensionScriptInstanceRefCountDecremented;
    get_script_func: GDExtensionScriptInstanceGetScript;
    is_placeholder_func: GDExtensionScriptInstanceIsPlaceholder;
    set_fallback_func: GDExtensionScriptInstanceSet;
    get_fallback_func: GDExtensionScriptInstanceGet;
    get_language_func: GDExtensionScriptInstanceGetLanguage;
    free_func: GDExtensionScriptInstanceFree;
  end; { Deprecated in Godot 4.2. Use `GDExtensionScriptInstanceInfo3` instead. }
  PGDExtensionScriptInstanceInfo = ^GDExtensionScriptInstanceInfo;

  GDExtensionScriptInstanceInfo2 = record
    set_func: GDExtensionScriptInstanceSet;
    get_func: GDExtensionScriptInstanceGet;
    get_property_list_func: GDExtensionScriptInstanceGetPropertyList;
    free_property_list_func: GDExtensionScriptInstanceFreePropertyList;
    { Optional. Set to NULL for the default behavior. }
    get_class_category_func: GDExtensionScriptInstanceGetClassCategory;
    property_can_revert_func: GDExtensionScriptInstancePropertyCanRevert;
    property_get_revert_func: GDExtensionScriptInstancePropertyGetRevert;
    get_owner_func: GDExtensionScriptInstanceGetOwner;
    get_property_state_func: GDExtensionScriptInstanceGetPropertyState;
    get_method_list_func: GDExtensionScriptInstanceGetMethodList;
    free_method_list_func: GDExtensionScriptInstanceFreeMethodList;
    get_property_type_func: GDExtensionScriptInstanceGetPropertyType;
    validate_property_func: GDExtensionScriptInstanceValidateProperty;
    has_method_func: GDExtensionScriptInstanceHasMethod;
    call_func: GDExtensionScriptInstanceCall;
    notification_func: GDExtensionScriptInstanceNotification2;
    to_string_func: GDExtensionScriptInstanceToString;
    refcount_incremented_func: GDExtensionScriptInstanceRefCountIncremented;
    refcount_decremented_func: GDExtensionScriptInstanceRefCountDecremented;
    get_script_func: GDExtensionScriptInstanceGetScript;
    is_placeholder_func: GDExtensionScriptInstanceIsPlaceholder;
    set_fallback_func: GDExtensionScriptInstanceSet;
    get_fallback_func: GDExtensionScriptInstanceGet;
    get_language_func: GDExtensionScriptInstanceGetLanguage;
    free_func: GDExtensionScriptInstanceFree;
  end; { Deprecated in Godot 4.3. Use `GDExtensionScriptInstanceInfo3` instead. }
  PGDExtensionScriptInstanceInfo2 = ^GDExtensionScriptInstanceInfo2;

  GDExtensionScriptInstanceInfo3 = record
    set_func: GDExtensionScriptInstanceSet;
    get_func: GDExtensionScriptInstanceGet;
    get_property_list_func: GDExtensionScriptInstanceGetPropertyList;
    free_property_list_func: GDExtensionScriptInstanceFreePropertyList2;
    { Optional. Set to NULL for the default behavior. }
    get_class_category_func: GDExtensionScriptInstanceGetClassCategory;
    property_can_revert_func: GDExtensionScriptInstancePropertyCanRevert;
    property_get_revert_func: GDExtensionScriptInstancePropertyGetRevert;
    get_owner_func: GDExtensionScriptInstanceGetOwner;
    get_property_state_func: GDExtensionScriptInstanceGetPropertyState;
    get_method_list_func: GDExtensionScriptInstanceGetMethodList;
    free_method_list_func: GDExtensionScriptInstanceFreeMethodList2;
    get_property_type_func: GDExtensionScriptInstanceGetPropertyType;
    validate_property_func: GDExtensionScriptInstanceValidateProperty;
    has_method_func: GDExtensionScriptInstanceHasMethod;
    get_method_argument_count_func: GDExtensionScriptInstanceGetMethodArgumentCount;
    call_func: GDExtensionScriptInstanceCall;
    notification_func: GDExtensionScriptInstanceNotification2;
    to_string_func: GDExtensionScriptInstanceToString;
    refcount_incremented_func: GDExtensionScriptInstanceRefCountIncremented;
    refcount_decremented_func: GDExtensionScriptInstanceRefCountDecremented;
    get_script_func: GDExtensionScriptInstanceGetScript;
    is_placeholder_func: GDExtensionScriptInstanceIsPlaceholder;
    set_fallback_func: GDExtensionScriptInstanceSet;
    get_fallback_func: GDExtensionScriptInstanceGet;
    get_language_func: GDExtensionScriptInstanceGetLanguage;
    free_func: GDExtensionScriptInstanceFree;
  end;
  PGDExtensionScriptInstanceInfo3 = ^GDExtensionScriptInstanceInfo3;

  GDExtensionWorkerThreadPoolGroupTask = procedure(p1: Pointer; p2: UInt32); cdecl;
  GDExtensionWorkerThreadPoolTask = procedure(p1: Pointer); cdecl;

  { -------------------------------------------------------------------------- }
  { GDExtensionInitializationLevel                                             }
  { -------------------------------------------------------------------------- }
  GDExtensionInitializationLevel = Int32;
const
  GDEXTENSION_INITIALIZATION_CORE = 0;
  GDEXTENSION_INITIALIZATION_SERVERS = 1;
  GDEXTENSION_INITIALIZATION_SCENE = 2;
  GDEXTENSION_INITIALIZATION_EDITOR = 3;
  GDEXTENSION_MAX_INITIALIZATION_LEVEL = 4;

type
  GDExtensionInitializeCallback = procedure(p_userdata: Pointer; p_level: GDExtensionInitializationLevel); cdecl;
  GDExtensionDeinitializeCallback = procedure(p_userdata: Pointer; p_level: GDExtensionInitializationLevel); cdecl;

  GDExtensionInitialization = record
    { Minimum initialization level required.
      If Core or Servers, the extension needs editor or game restart to take effect }
    minimum_initialization_level: GDExtensionInitializationLevel;
    { Up to the user to supply when initializing }
    userdata: Pointer;
    { This function will be called multiple times for each initialization level. }
    initialize: GDExtensionInitializeCallback;
    deinitialize: GDExtensionDeinitializeCallback;
  end;
  PGDExtensionInitialization = ^GDExtensionInitialization;

  GDExtensionInterfaceFunctionPtr = procedure(); cdecl;
  GDExtensionInterfaceGetProcAddress = function(p_function_name: PAnsiChar): GDExtensionInterfaceFunctionPtr; cdecl;
  { Each GDExtension should define a C function that matches the signature of GDExtensionInitializationFunction,
    and export it so that it can be loaded via dlopen() or equivalent for the given platform.

    For example:

      GDExtensionBool my_extension_init(GDExtensionInterfaceGetProcAddress p_get_proc_address, GDExtensionClassLibraryPtr p_library, GDExtensionInitialization *r_initialization);

    This function's name must be specified as the 'entry_symbol' in the .gdextension file.

    This makes it the entry point of the GDExtension and will be called on initialization.

    The GDExtension can then modify the r_initialization structure, setting the minimum initialization level,
    and providing pointers to functions that will be called at various stages of initialization/shutdown.

    The rest of the GDExtension's interface to Godot consists of function pointers that can be loaded
    by calling p_get_proc_address("...") with the name of the function.

    For example:

      GDExtensionInterfaceGetGodotVersion get_godot_version = (GDExtensionInterfaceGetGodotVersion)p_get_proc_address("get_godot_version");

    (Note that snippet may cause "cast between incompatible function types" on some compilers, you can
    silence this by adding an intermediary `void*` cast.)

    You can then call it like a normal function:

      GDExtensionGodotVersion godot_version;
      get_godot_version(&godot_version);
      printf("Godot v%d.%d.%d\n", godot_version.major, godot_version.minor, godot_version.patch);

    All of these interface functions are described below, together with the name that's used to load it,
    and the function pointer typedef that shows its signature. }
  GDExtensionInitializationFunction = function(p_get_proc_address: GDExtensionInterfaceGetProcAddress; p_library: GDExtensionClassLibraryPtr; r_initialization: PGDExtensionInitialization): GDExtensionBool; cdecl;

  GDExtensionGodotVersion = record
    major: UInt32;
    minor: UInt32;
    patch: UInt32;
    &string: PAnsiChar;
  end;
  PGDExtensionGodotVersion = ^GDExtensionGodotVersion;

  GDExtensionGodotVersion2 = record
    major: UInt32;
    minor: UInt32;
    patch: UInt32;
    { Full version encoded as hexadecimal with one byte (2 hex digits) per number (e.g. for "3.1.12" it would be 0x03010C) }
    hex: UInt32;
    { (e.g. "stable", "beta", "rc1", "rc2") }
    status: PAnsiChar;
    { (e.g. "custom_build") }
    build: PAnsiChar;
    { Full Git commit hash. }
    hash: PAnsiChar;
    { Git commit date UNIX timestamp in seconds, or 0 if unavailable. }
    timestamp: UInt64;
    { (e.g. "Godot v3.1.4.stable.official.mono") }
    &string: PAnsiChar;
  end;
  PGDExtensionGodotVersion2 = ^GDExtensionGodotVersion2;

  { Called when starting the main loop. }
  GDExtensionMainLoopStartupCallback = procedure(); cdecl;
  { Called when shutting down the main loop. }
  GDExtensionMainLoopShutdownCallback = procedure(); cdecl;
  { Called for every frame iteration of the main loop. }
  GDExtensionMainLoopFrameCallback = procedure(); cdecl;

  GDExtensionMainLoopCallbacks = record
    { Will be called after Godot is started and is fully initialized. }
    startup_func: GDExtensionMainLoopStartupCallback;
    { Will be called before Godot is shutdown when it is still fully initialized. }
    shutdown_func: GDExtensionMainLoopShutdownCallback;
    { Will be called for each process frame. This will run after all `_process()` methods on Node, and before `ScriptServer::frame()`.
      This is intended to be the equivalent of `ScriptLanguage::frame()` for GDExtension language bindings that don't use the script API. }
    frame_func: GDExtensionMainLoopFrameCallback;
  end;
  PGDExtensionMainLoopCallbacks = ^GDExtensionMainLoopCallbacks;

  { @name get_godot_version
    @since 4.1
    @deprecated Deprecated in Godot 4.5. Use `get_godot_version2` instead.

    Gets the Godot version that the GDExtension was loaded into.

    @param r_godot_version A pointer to the structure to write the version information into. }
  GDExtensionInterfaceGetGodotVersion = procedure(r_godot_version: PGDExtensionGodotVersion); cdecl;

  { @name get_godot_version2
    @since 4.5

    Gets the Godot version that the GDExtension was loaded into.

    @param r_godot_version A pointer to the structure to write the version information into. }
  GDExtensionInterfaceGetGodotVersion2 = procedure(r_godot_version: PGDExtensionGodotVersion2); cdecl;

  { @name mem_alloc
    @since 4.1
    @deprecated Deprecated in Godot 4.6. Does not allow explicitly requesting padding. Use `mem_alloc2` instead.

    Allocates memory.

    @param p_bytes The amount of memory to allocate in bytes.

    @return A pointer to the allocated memory, or NULL if unsuccessful. }
  GDExtensionInterfaceMemAlloc = function(p_bytes: SizeUInt): Pointer; cdecl;

  { @name mem_realloc
    @since 4.1
    @deprecated Deprecated in Godot 4.6. Does not allow explicitly requesting padding. Use `mem_realloc2` instead.

    Reallocates memory.

    @param p_ptr A pointer to the previously allocated memory.
    @param p_bytes The number of bytes to resize the memory block to.

    @return A pointer to the allocated memory, or NULL if unsuccessful. }
  GDExtensionInterfaceMemRealloc = function(p_ptr: Pointer; p_bytes: SizeUInt): Pointer; cdecl;

  { @name mem_free
    @since 4.1
    @deprecated Deprecated in Godot 4.6. Does not allow explicitly requesting padding. Use `mem_free2` instead.

    Frees memory.

    @param p_ptr A pointer to the previously allocated memory. }
  GDExtensionInterfaceMemFree = procedure(p_ptr: Pointer); cdecl;

  { @name mem_alloc2
    @since 4.6

    Allocates memory.

    @param p_bytes The amount of memory to allocate in bytes.
    @param p_pad_align If true, the returned memory will have prepadding of at least 8 bytes.

    @return A pointer to the allocated memory, or NULL if unsuccessful. }
  GDExtensionInterfaceMemAlloc2 = function(p_bytes: SizeUInt; p_pad_align: GDExtensionBool): Pointer; cdecl;

  { @name mem_realloc2
    @since 4.6

    Reallocates memory.

    @param p_ptr A pointer to the previously allocated memory.
    @param p_bytes The number of bytes to resize the memory block to.
    @param p_pad_align If true, the returned memory will have prepadding of at least 8 bytes.

    @return A pointer to the allocated memory, or NULL if unsuccessful. }
  GDExtensionInterfaceMemRealloc2 = function(p_ptr: Pointer; p_bytes: SizeUInt; p_pad_align: GDExtensionBool): Pointer; cdecl;

  { @name mem_free2
    @since 4.6

    Frees memory.

    @param p_ptr A pointer to the previously allocated memory.
    @param p_pad_align If true, the given memory was allocated with prepadding. }
  GDExtensionInterfaceMemFree2 = procedure(p_ptr: Pointer; p_pad_align: GDExtensionBool); cdecl;

  { @name print_error
    @since 4.1

    Logs an error to Godot's built-in debugger and to the OS terminal.

    @param p_description The code triggering the error.
    @param p_function The function name where the error occurred.
    @param p_file The file where the error occurred.
    @param p_line The line where the error occurred.
    @param p_editor_notify Whether or not to notify the editor. }
  GDExtensionInterfacePrintError = procedure(p_description: PAnsiChar; p_function: PAnsiChar; p_file: PAnsiChar; p_line: Int32; p_editor_notify: GDExtensionBool); cdecl;

  { @name print_error_with_message
    @since 4.1

    Logs an error with a message to Godot's built-in debugger and to the OS terminal.

    @param p_description The code triggering the error.
    @param p_message The message to show along with the error.
    @param p_function The function name where the error occurred.
    @param p_file The file where the error occurred.
    @param p_line The line where the error occurred.
    @param p_editor_notify Whether or not to notify the editor. }
  GDExtensionInterfacePrintErrorWithMessage = procedure(p_description: PAnsiChar; p_message: PAnsiChar; p_function: PAnsiChar; p_file: PAnsiChar; p_line: Int32; p_editor_notify: GDExtensionBool); cdecl;

  { @name print_warning
    @since 4.1

    Logs a warning to Godot's built-in debugger and to the OS terminal.

    @param p_description The code triggering the warning.
    @param p_function The function name where the warning occurred.
    @param p_file The file where the warning occurred.
    @param p_line The line where the warning occurred.
    @param p_editor_notify Whether or not to notify the editor. }
  GDExtensionInterfacePrintWarning = procedure(p_description: PAnsiChar; p_function: PAnsiChar; p_file: PAnsiChar; p_line: Int32; p_editor_notify: GDExtensionBool); cdecl;

  { @name print_warning_with_message
    @since 4.1

    Logs a warning with a message to Godot's built-in debugger and to the OS terminal.

    @param p_description The code triggering the warning.
    @param p_message The message to show along with the warning.
    @param p_function The function name where the warning occurred.
    @param p_file The file where the warning occurred.
    @param p_line The line where the warning occurred.
    @param p_editor_notify Whether or not to notify the editor. }
  GDExtensionInterfacePrintWarningWithMessage = procedure(p_description: PAnsiChar; p_message: PAnsiChar; p_function: PAnsiChar; p_file: PAnsiChar; p_line: Int32; p_editor_notify: GDExtensionBool); cdecl;

  { @name print_script_error
    @since 4.1

    Logs a script error to Godot's built-in debugger and to the OS terminal.

    @param p_description The code triggering the error.
    @param p_function The function name where the error occurred.
    @param p_file The file where the error occurred.
    @param p_line The line where the error occurred.
    @param p_editor_notify Whether or not to notify the editor. }
  GDExtensionInterfacePrintScriptError = procedure(p_description: PAnsiChar; p_function: PAnsiChar; p_file: PAnsiChar; p_line: Int32; p_editor_notify: GDExtensionBool); cdecl;

  { @name print_script_error_with_message
    @since 4.1

    Logs a script error with a message to Godot's built-in debugger and to the OS terminal.

    @param p_description The code triggering the error.
    @param p_message The message to show along with the error.
    @param p_function The function name where the error occurred.
    @param p_file The file where the error occurred.
    @param p_line The line where the error occurred.
    @param p_editor_notify Whether or not to notify the editor. }
  GDExtensionInterfacePrintScriptErrorWithMessage = procedure(p_description: PAnsiChar; p_message: PAnsiChar; p_function: PAnsiChar; p_file: PAnsiChar; p_line: Int32; p_editor_notify: GDExtensionBool); cdecl;

  { @name get_native_struct_size
    @since 4.1

    Gets the size of a native struct (ex. ObjectID) in bytes.

    @param p_name A pointer to a StringName identifying the struct name.

    @return The size in bytes. }
  GDExtensionInterfaceGetNativeStructSize = function(p_name: GDExtensionConstStringNamePtr): UInt64; cdecl;

  { @name variant_new_copy
    @since 4.1

    Copies one Variant into a another.

    @param r_dest A pointer to the destination Variant.
    @param p_src A pointer to the source Variant. }
  GDExtensionInterfaceVariantNewCopy = procedure(r_dest: GDExtensionUninitializedVariantPtr; p_src: GDExtensionConstVariantPtr); cdecl;

  { @name variant_new_nil
    @since 4.1

    Creates a new Variant containing nil.

    @param r_dest A pointer to the destination Variant. }
  GDExtensionInterfaceVariantNewNil = procedure(r_dest: GDExtensionUninitializedVariantPtr); cdecl;

  { @name variant_destroy
    @since 4.1

    Destroys a Variant.

    @param p_self A pointer to the Variant to destroy. }
  GDExtensionInterfaceVariantDestroy = procedure(p_self: GDExtensionVariantPtr); cdecl;

  { @name variant_call
    @since 4.1

    Calls a method on a Variant.

    @param p_self A pointer to the Variant.
    @param p_method A pointer to a StringName identifying the method.
    @param p_args A pointer to a C array of Variant.
    @param p_argument_count The number of arguments.
    @param r_return A pointer a Variant which will be assigned the return value.
    @param r_error A pointer the structure which will hold error information.

    @see Variant::callp() }
  GDExtensionInterfaceVariantCall = procedure(p_self: GDExtensionVariantPtr; p_method: GDExtensionConstStringNamePtr; p_args: PGDExtensionConstVariantPtr; p_argument_count: GDExtensionInt; r_return: GDExtensionUninitializedVariantPtr; r_error: PGDExtensionCallError); cdecl;

  { @name variant_call_static
    @since 4.1

    Calls a static method on a Variant.

    @param p_type The variant type.
    @param p_method A pointer to a StringName identifying the method.
    @param p_args A pointer to a C array of Variant.
    @param p_argument_count The number of arguments.
    @param r_return A pointer a Variant which will be assigned the return value.
    @param r_error A pointer the structure which will be updated with error information.

    @see Variant::call_static() }
  GDExtensionInterfaceVariantCallStatic = procedure(p_type: GDExtensionVariantType; p_method: GDExtensionConstStringNamePtr; p_args: PGDExtensionConstVariantPtr; p_argument_count: GDExtensionInt; r_return: GDExtensionUninitializedVariantPtr; r_error: PGDExtensionCallError); cdecl;

  { @name variant_evaluate
    @since 4.1

    Evaluate an operator on two Variants.

    @param p_op The operator to evaluate.
    @param p_a The first Variant.
    @param p_b The second Variant.
    @param r_return A pointer a Variant which will be assigned the return value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @see Variant::evaluate() }
  GDExtensionInterfaceVariantEvaluate = procedure(p_op: GDExtensionVariantOperator; p_a: GDExtensionConstVariantPtr; p_b: GDExtensionConstVariantPtr; r_return: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_set
    @since 4.1

    Sets a key on a Variant to a value.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a Variant representing the key.
    @param p_value A pointer to a Variant representing the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @see Variant::set() }
  GDExtensionInterfaceVariantSet = procedure(p_self: GDExtensionVariantPtr; p_key: GDExtensionConstVariantPtr; p_value: GDExtensionConstVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_set_named
    @since 4.1

    Sets a named key on a Variant to a value.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a StringName representing the key.
    @param p_value A pointer to a Variant representing the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @see Variant::set_named() }
  GDExtensionInterfaceVariantSetNamed = procedure(p_self: GDExtensionVariantPtr; p_key: GDExtensionConstStringNamePtr; p_value: GDExtensionConstVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_set_keyed
    @since 4.1

    Sets a keyed property on a Variant to a value.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a Variant representing the key.
    @param p_value A pointer to a Variant representing the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @see Variant::set_keyed() }
  GDExtensionInterfaceVariantSetKeyed = procedure(p_self: GDExtensionVariantPtr; p_key: GDExtensionConstVariantPtr; p_value: GDExtensionConstVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_set_indexed
    @since 4.1

    Sets an index on a Variant to a value.

    @param p_self A pointer to the Variant.
    @param p_index The index.
    @param p_value A pointer to a Variant representing the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.
    @param r_oob A pointer to a boolean which will be set to true if the index is out of bounds. }
  GDExtensionInterfaceVariantSetIndexed = procedure(p_self: GDExtensionVariantPtr; p_index: GDExtensionInt; p_value: GDExtensionConstVariantPtr; r_valid: PGDExtensionBool; r_oob: PGDExtensionBool); cdecl;

  { @name variant_get
    @since 4.1

    Gets the value of a key from a Variant.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a Variant representing the key.
    @param r_ret A pointer to a Variant which will be assigned the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid. }
  GDExtensionInterfaceVariantGet = procedure(p_self: GDExtensionConstVariantPtr; p_key: GDExtensionConstVariantPtr; r_ret: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_get_named
    @since 4.1

    Gets the value of a named key from a Variant.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a StringName representing the key.
    @param r_ret A pointer to a Variant which will be assigned the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid. }
  GDExtensionInterfaceVariantGetNamed = procedure(p_self: GDExtensionConstVariantPtr; p_key: GDExtensionConstStringNamePtr; r_ret: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_get_keyed
    @since 4.1

    Gets the value of a keyed property from a Variant.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a Variant representing the key.
    @param r_ret A pointer to a Variant which will be assigned the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid. }
  GDExtensionInterfaceVariantGetKeyed = procedure(p_self: GDExtensionConstVariantPtr; p_key: GDExtensionConstVariantPtr; r_ret: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_get_indexed
    @since 4.1

    Gets the value of an index from a Variant.

    @param p_self A pointer to the Variant.
    @param p_index The index.
    @param r_ret A pointer to a Variant which will be assigned the value.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.
    @param r_oob A pointer to a boolean which will be set to true if the index is out of bounds. }
  GDExtensionInterfaceVariantGetIndexed = procedure(p_self: GDExtensionConstVariantPtr; p_index: GDExtensionInt; r_ret: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool; r_oob: PGDExtensionBool); cdecl;

  { @name variant_iter_init
    @since 4.1

    Initializes an iterator over a Variant.

    @param p_self A pointer to the Variant.
    @param r_iter A pointer to a Variant which will be assigned the iterator.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @return true if the operation is valid; otherwise false.

    @see Variant::iter_init() }
  GDExtensionInterfaceVariantIterInit = function(p_self: GDExtensionConstVariantPtr; r_iter: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool): GDExtensionBool; cdecl;

  { @name variant_iter_next
    @since 4.1

    Gets the next value for an iterator over a Variant.

    @param p_self A pointer to the Variant.
    @param r_iter A pointer to a Variant which will be assigned the iterator.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @return true if the operation is valid; otherwise false.

    @see Variant::iter_next() }
  GDExtensionInterfaceVariantIterNext = function(p_self: GDExtensionConstVariantPtr; r_iter: GDExtensionVariantPtr; r_valid: PGDExtensionBool): GDExtensionBool; cdecl;

  { @name variant_iter_get
    @since 4.1

    Gets the next value for an iterator over a Variant.

    @param p_self A pointer to the Variant.
    @param r_iter A pointer to a Variant which will be assigned the iterator.
    @param r_ret A pointer to a Variant which will be assigned false if the operation is invalid.
    @param r_valid A pointer to a boolean which will be set to false if the operation is invalid.

    @see Variant::iter_get() }
  GDExtensionInterfaceVariantIterGet = procedure(p_self: GDExtensionConstVariantPtr; r_iter: GDExtensionVariantPtr; r_ret: GDExtensionUninitializedVariantPtr; r_valid: PGDExtensionBool); cdecl;

  { @name variant_hash
    @since 4.1

    Gets the hash of a Variant.

    @param p_self A pointer to the Variant.

    @return The hash value.

    @see Variant::hash() }
  GDExtensionInterfaceVariantHash = function(p_self: GDExtensionConstVariantPtr): GDExtensionInt; cdecl;

  { @name variant_recursive_hash
    @since 4.1

    Gets the recursive hash of a Variant.

    @param p_self A pointer to the Variant.
    @param p_recursion_count The number of recursive loops so far.

    @return The hash value.

    @see Variant::recursive_hash() }
  GDExtensionInterfaceVariantRecursiveHash = function(p_self: GDExtensionConstVariantPtr; p_recursion_count: GDExtensionInt): GDExtensionInt; cdecl;

  { @name variant_hash_compare
    @since 4.1

    Compares two Variants by their hash.

    @param p_self A pointer to the Variant.
    @param p_other A pointer to the other Variant to compare it to.

    @return The hash value.

    @see Variant::hash_compare() }
  GDExtensionInterfaceVariantHashCompare = function(p_self: GDExtensionConstVariantPtr; p_other: GDExtensionConstVariantPtr): GDExtensionBool; cdecl;

  { @name variant_booleanize
    @since 4.1

    Converts a Variant to a boolean.

    @param p_self A pointer to the Variant.

    @return The boolean value of the Variant. }
  GDExtensionInterfaceVariantBooleanize = function(p_self: GDExtensionConstVariantPtr): GDExtensionBool; cdecl;

  { @name variant_duplicate
    @since 4.1

    Duplicates a Variant.

    @param p_self A pointer to the Variant.
    @param r_ret A pointer to a Variant to store the duplicated value.
    @param p_deep Whether or not to duplicate deeply (when supported by the Variant type). }
  GDExtensionInterfaceVariantDuplicate = procedure(p_self: GDExtensionConstVariantPtr; r_ret: GDExtensionVariantPtr; p_deep: GDExtensionBool); cdecl;

  { @name variant_stringify
    @since 4.1

    Converts a Variant to a string.

    @param p_self A pointer to the Variant.
    @param r_ret A pointer to a String to store the resulting value. }
  GDExtensionInterfaceVariantStringify = procedure(p_self: GDExtensionConstVariantPtr; r_ret: GDExtensionStringPtr); cdecl;

  { @name variant_get_type
    @since 4.1

    Gets the type of a Variant.

    @param p_self A pointer to the Variant.

    @return The variant type. }
  GDExtensionInterfaceVariantGetType = function(p_self: GDExtensionConstVariantPtr): GDExtensionVariantType; cdecl;

  { @name variant_has_method
    @since 4.1

    Checks if a Variant has the given method.

    @param p_self A pointer to the Variant.
    @param p_method A pointer to a StringName with the method name.

    @return true if the variant has the given method; otherwise false. }
  GDExtensionInterfaceVariantHasMethod = function(p_self: GDExtensionConstVariantPtr; p_method: GDExtensionConstStringNamePtr): GDExtensionBool; cdecl;

  { @name variant_has_member
    @since 4.1

    Checks if a type of Variant has the given member.

    @param p_type The Variant type.
    @param p_member A pointer to a StringName with the member name.

    @return true if the variant has the given method; otherwise false. }
  GDExtensionInterfaceVariantHasMember = function(p_type: GDExtensionVariantType; p_member: GDExtensionConstStringNamePtr): GDExtensionBool; cdecl;

  { @name variant_has_key
    @since 4.1

    Checks if a Variant has a key.

    @param p_self A pointer to the Variant.
    @param p_key A pointer to a Variant representing the key.
    @param r_valid A pointer to a boolean which will be set to false if the key doesn't exist.

    @return true if the key exists; otherwise false. }
  GDExtensionInterfaceVariantHasKey = function(p_self: GDExtensionConstVariantPtr; p_key: GDExtensionConstVariantPtr; r_valid: PGDExtensionBool): GDExtensionBool; cdecl;

  { @name variant_get_object_instance_id
    @since 4.4

    Gets the object instance ID from a variant of type GDEXTENSION_VARIANT_TYPE_OBJECT.

    If the variant isn't of type GDEXTENSION_VARIANT_TYPE_OBJECT, then zero will be returned.
    The instance ID will be returned even if the object is no longer valid - use `object_get_instance_by_id()` to check if the object is still valid.

    @param p_self A pointer to the Variant.

    @return The instance ID for the contained object. }
  GDExtensionInterfaceVariantGetObjectInstanceId = function(p_self: GDExtensionConstVariantPtr): GDObjectInstanceID; cdecl;

  { @name variant_get_type_name
    @since 4.1

    Gets the name of a Variant type.

    @param p_type The Variant type.
    @param r_name A pointer to a String to store the Variant type name. }
  GDExtensionInterfaceVariantGetTypeName = procedure(p_type: GDExtensionVariantType; r_name: GDExtensionUninitializedStringPtr); cdecl;

  { @name variant_can_convert
    @since 4.1

    Checks if Variants can be converted from one type to another.

    @param p_from The Variant type to convert from.
    @param p_to The Variant type to convert to.

    @return true if the conversion is possible; otherwise false. }
  GDExtensionInterfaceVariantCanConvert = function(p_from: GDExtensionVariantType; p_to: GDExtensionVariantType): GDExtensionBool; cdecl;

  { @name variant_can_convert_strict
    @since 4.1

    Checks if Variant can be converted from one type to another using stricter rules.

    @param p_from The Variant type to convert from.
    @param p_to The Variant type to convert to.

    @return true if the conversion is possible; otherwise false. }
  GDExtensionInterfaceVariantCanConvertStrict = function(p_from: GDExtensionVariantType; p_to: GDExtensionVariantType): GDExtensionBool; cdecl;

  { @name get_variant_from_type_constructor
    @since 4.1

    Gets a pointer to a function that can create a Variant of the given type from a raw value.

    @param p_type The Variant type.

    @return A pointer to a function that can create a Variant of the given type from a raw value. }
  GDExtensionInterfaceGetVariantFromTypeConstructor = function(p_type: GDExtensionVariantType): GDExtensionVariantFromTypeConstructorFunc; cdecl;

  { @name get_variant_to_type_constructor
    @since 4.1

    Gets a pointer to a function that can get the raw value from a Variant of the given type.

    @param p_type The Variant type.

    @return A pointer to a function that can get the raw value from a Variant of the given type. }
  GDExtensionInterfaceGetVariantToTypeConstructor = function(p_type: GDExtensionVariantType): GDExtensionTypeFromVariantConstructorFunc; cdecl;

  { @name variant_get_ptr_internal_getter
    @since 4.4

    Provides a function pointer for retrieving a pointer to a variant's internal value.

    Access to a variant's internal value can be used to modify it in-place, or to retrieve its value without the overhead of variant conversion functions.
    It is recommended to cache the getter for all variant types in a function table to avoid retrieval overhead upon use.

    Each function assumes the variant's type has already been determined and matches the function.
    Invoking the function with a variant of a mismatched type has undefined behavior, and may lead to a segmentation fault.

    @param p_type The Variant type.

    @return A pointer to a type-specific function that returns a pointer to the internal value of a variant. Check the implementation of this function (gdextension_variant_get_ptr_internal_getter) for pointee type info of each variant type. }
  GDExtensionInterfaceGetVariantGetInternalPtrFunc = function(p_type: GDExtensionVariantType): GDExtensionVariantGetInternalPtrFunc; cdecl;

  { @name variant_get_ptr_operator_evaluator
    @since 4.1

    Gets a pointer to a function that can evaluate the given Variant operator on the given Variant types.

    @param p_operator The variant operator.
    @param p_type_a The type of the first Variant.
    @param p_type_b The type of the second Variant.

    @return A pointer to a function that can evaluate the given Variant operator on the given Variant types. }
  GDExtensionInterfaceVariantGetPtrOperatorEvaluator = function(p_operator: GDExtensionVariantOperator; p_type_a: GDExtensionVariantType; p_type_b: GDExtensionVariantType): GDExtensionPtrOperatorEvaluator; cdecl;

  { @name variant_get_ptr_builtin_method
    @since 4.1

    Gets a pointer to a function that can call a builtin method on a type of Variant.

    @param p_type The Variant type.
    @param p_method A pointer to a StringName with the method name.
    @param p_hash A hash representing the method signature.

    @return A pointer to a function that can call a builtin method on a type of Variant. }
  GDExtensionInterfaceVariantGetPtrBuiltinMethod = function(p_type: GDExtensionVariantType; p_method: GDExtensionConstStringNamePtr; p_hash: GDExtensionInt): GDExtensionPtrBuiltInMethod; cdecl;

  { @name variant_get_ptr_constructor
    @since 4.1

    Gets a pointer to a function that can call one of the constructors for a type of Variant.

    @param p_type The Variant type.
    @param p_constructor The index of the constructor.

    @return A pointer to a function that can call one of the constructors for a type of Variant. }
  GDExtensionInterfaceVariantGetPtrConstructor = function(p_type: GDExtensionVariantType; p_constructor: Int32): GDExtensionPtrConstructor; cdecl;

  { @name variant_get_ptr_destructor
    @since 4.1

    Gets a pointer to a function than can call the destructor for a type of Variant.

    @param p_type The Variant type.

    @return A pointer to a function than can call the destructor for a type of Variant. }
  GDExtensionInterfaceVariantGetPtrDestructor = function(p_type: GDExtensionVariantType): GDExtensionPtrDestructor; cdecl;

  { @name variant_construct
    @since 4.1

    Constructs a Variant of the given type, using the first constructor that matches the given arguments.

    @param p_type The Variant type.
    @param r_base A pointer to a Variant to store the constructed value.
    @param p_args A pointer to a C array of Variant pointers representing the arguments for the constructor.
    @param p_argument_count The number of arguments to pass to the constructor.
    @param r_error A pointer the structure which will be updated with error information. }
  GDExtensionInterfaceVariantConstruct = procedure(p_type: GDExtensionVariantType; r_base: GDExtensionUninitializedVariantPtr; p_args: PGDExtensionConstVariantPtr; p_argument_count: Int32; r_error: PGDExtensionCallError); cdecl;

  { @name variant_get_ptr_setter
    @since 4.1

    Gets a pointer to a function that can call a member's setter on the given Variant type.

    @param p_type The Variant type.
    @param p_member A pointer to a StringName with the member name.

    @return A pointer to a function that can call a member's setter on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrSetter = function(p_type: GDExtensionVariantType; p_member: GDExtensionConstStringNamePtr): GDExtensionPtrSetter; cdecl;

  { @name variant_get_ptr_getter
    @since 4.1

    Gets a pointer to a function that can call a member's getter on the given Variant type.

    @param p_type The Variant type.
    @param p_member A pointer to a StringName with the member name.

    @return A pointer to a function that can call a member's getter on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrGetter = function(p_type: GDExtensionVariantType; p_member: GDExtensionConstStringNamePtr): GDExtensionPtrGetter; cdecl;

  { @name variant_get_ptr_indexed_setter
    @since 4.1

    Gets a pointer to a function that can set an index on the given Variant type.

    @param p_type The Variant type.

    @return A pointer to a function that can set an index on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrIndexedSetter = function(p_type: GDExtensionVariantType): GDExtensionPtrIndexedSetter; cdecl;

  { @name variant_get_ptr_indexed_getter
    @since 4.1

    Gets a pointer to a function that can get an index on the given Variant type.

    @param p_type The Variant type.

    @return A pointer to a function that can get an index on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrIndexedGetter = function(p_type: GDExtensionVariantType): GDExtensionPtrIndexedGetter; cdecl;

  { @name variant_get_ptr_keyed_setter
    @since 4.1

    Gets a pointer to a function that can set a key on the given Variant type.

    @param p_type The Variant type.

    @return A pointer to a function that can set a key on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrKeyedSetter = function(p_type: GDExtensionVariantType): GDExtensionPtrKeyedSetter; cdecl;

  { @name variant_get_ptr_keyed_getter
    @since 4.1

    Gets a pointer to a function that can get a key on the given Variant type.

    @param p_type The Variant type.

    @return A pointer to a function that can get a key on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrKeyedGetter = function(p_type: GDExtensionVariantType): GDExtensionPtrKeyedGetter; cdecl;

  { @name variant_get_ptr_keyed_checker
    @since 4.1

    Gets a pointer to a function that can check a key on the given Variant type.

    @param p_type The Variant type.

    @return A pointer to a function that can check a key on the given Variant type. }
  GDExtensionInterfaceVariantGetPtrKeyedChecker = function(p_type: GDExtensionVariantType): GDExtensionPtrKeyedChecker; cdecl;

  { @name variant_get_constant_value
    @since 4.1

    Gets the value of a constant from the given Variant type.

    @param p_type The Variant type.
    @param p_constant A pointer to a StringName with the constant name.
    @param r_ret A pointer to a Variant to store the value. }
  GDExtensionInterfaceVariantGetConstantValue = procedure(p_type: GDExtensionVariantType; p_constant: GDExtensionConstStringNamePtr; r_ret: GDExtensionUninitializedVariantPtr); cdecl;

  { @name variant_get_ptr_utility_function
    @since 4.1

    Gets a pointer to a function that can call a Variant utility function.

    @param p_function A pointer to a StringName with the function name.
    @param p_hash A hash representing the function signature.

    @return A pointer to a function that can call a Variant utility function. }
  GDExtensionInterfaceVariantGetPtrUtilityFunction = function(p_function: GDExtensionConstStringNamePtr; p_hash: GDExtensionInt): GDExtensionPtrUtilityFunction; cdecl;

  { @name string_new_with_latin1_chars
    @since 4.1

    Creates a String from a Latin-1 encoded C string.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a Latin-1 encoded C string (null terminated). }
  GDExtensionInterfaceStringNewWithLatin1Chars = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: PAnsiChar); cdecl;

  { @name string_new_with_utf8_chars
    @since 4.1

    Creates a String from a UTF-8 encoded C string.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-8 encoded C string (null terminated). }
  GDExtensionInterfaceStringNewWithUtf8Chars = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: PAnsiChar); cdecl;

  { @name string_new_with_utf16_chars
    @since 4.1

    Creates a String from a UTF-16 encoded C string.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-16 encoded C string (null terminated). }
  GDExtensionInterfaceStringNewWithUtf16Chars = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pchar16_t); cdecl;

  { @name string_new_with_utf32_chars
    @since 4.1

    Creates a String from a UTF-32 encoded C string.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-32 encoded C string (null terminated). }
  GDExtensionInterfaceStringNewWithUtf32Chars = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pchar32_t); cdecl;

  { @name string_new_with_wide_chars
    @since 4.1

    Creates a String from a wide C string.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a wide C string (null terminated). }
  GDExtensionInterfaceStringNewWithWideChars = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pwchar_t); cdecl;

  { @name string_new_with_latin1_chars_and_len
    @since 4.1

    Creates a String from a Latin-1 encoded C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a Latin-1 encoded C string.
    @param p_size The number of characters (= number of bytes). }
  GDExtensionInterfaceStringNewWithLatin1CharsAndLen = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: PAnsiChar; p_size: GDExtensionInt); cdecl;

  { @name string_new_with_utf8_chars_and_len
    @since 4.1
    @deprecated Deprecated in Godot 4.3. Use `string_new_with_utf8_chars_and_len2` instead.

    Creates a String from a UTF-8 encoded C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-8 encoded C string.
    @param p_size The number of bytes (not code units). }
  GDExtensionInterfaceStringNewWithUtf8CharsAndLen = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: PAnsiChar; p_size: GDExtensionInt); cdecl;

  { @name string_new_with_utf8_chars_and_len2
    @since 4.3

    Creates a String from a UTF-8 encoded C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-8 encoded C string.
    @param p_size The number of bytes (not code units).

    @return Error code signifying if the operation successful. }
  GDExtensionInterfaceStringNewWithUtf8CharsAndLen2 = function(r_dest: GDExtensionUninitializedStringPtr; p_contents: PAnsiChar; p_size: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_new_with_utf16_chars_and_len
    @since 4.1
    @deprecated Deprecated in Godot 4.3. Use `string_new_with_utf16_chars_and_len2` instead.

    Creates a String from a UTF-16 encoded C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-16 encoded C string.
    @param p_char_count The number of characters (not bytes). }
  GDExtensionInterfaceStringNewWithUtf16CharsAndLen = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pchar16_t; p_char_count: GDExtensionInt); cdecl;

  { @name string_new_with_utf16_chars_and_len2
    @since 4.3

    Creates a String from a UTF-16 encoded C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-16 encoded C string.
    @param p_char_count The number of characters (not bytes).
    @param p_default_little_endian If true, UTF-16 use little endian.

    @return Error code signifying if the operation successful. }
  GDExtensionInterfaceStringNewWithUtf16CharsAndLen2 = function(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pchar16_t; p_char_count: GDExtensionInt; p_default_little_endian: GDExtensionBool): GDExtensionInt; cdecl;

  { @name string_new_with_utf32_chars_and_len
    @since 4.1

    Creates a String from a UTF-32 encoded C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a UTF-32 encoded C string.
    @param p_char_count The number of characters (not bytes). }
  GDExtensionInterfaceStringNewWithUtf32CharsAndLen = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pchar32_t; p_char_count: GDExtensionInt); cdecl;

  { @name string_new_with_wide_chars_and_len
    @since 4.1

    Creates a String from a wide C string with the given length.

    @param r_dest A pointer to a Variant to hold the newly created String.
    @param p_contents A pointer to a wide C string.
    @param p_char_count The number of characters (not bytes). }
  GDExtensionInterfaceStringNewWithWideCharsAndLen = procedure(r_dest: GDExtensionUninitializedStringPtr; p_contents: Pwchar_t; p_char_count: GDExtensionInt); cdecl;

  { @name string_to_latin1_chars
    @since 4.1

    Converts a String to a Latin-1 encoded C string.

    It doesn't write a null terminator.

    @param p_self A pointer to the String.
    @param r_text A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be computed.
    @param p_max_write_length The maximum number of characters that can be written to r_text. It has no affect on the return value.

    @return The resulting encoded string length in characters (not bytes), not including a null terminator. }
  GDExtensionInterfaceStringToLatin1Chars = function(p_self: GDExtensionConstStringPtr; r_text: PAnsiChar; p_max_write_length: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_to_utf8_chars
    @since 4.1

    Converts a String to a UTF-8 encoded C string.

    It doesn't write a null terminator.

    @param p_self A pointer to the String.
    @param r_text A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be computed.
    @param p_max_write_length The maximum number of characters that can be written to r_text. It has no affect on the return value.

    @return The resulting encoded string length in characters (not bytes), not including a null terminator. }
  GDExtensionInterfaceStringToUtf8Chars = function(p_self: GDExtensionConstStringPtr; r_text: PAnsiChar; p_max_write_length: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_to_utf16_chars
    @since 4.1

    Converts a String to a UTF-16 encoded C string.

    It doesn't write a null terminator.

    @param p_self A pointer to the String.
    @param r_text A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be computed.
    @param p_max_write_length The maximum number of characters that can be written to r_text. It has no affect on the return value.

    @return The resulting encoded string length in characters (not bytes), not including a null terminator. }
  GDExtensionInterfaceStringToUtf16Chars = function(p_self: GDExtensionConstStringPtr; r_text: Pchar16_t; p_max_write_length: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_to_utf32_chars
    @since 4.1

    Converts a String to a UTF-32 encoded C string.

    It doesn't write a null terminator.

    @param p_self A pointer to the String.
    @param r_text A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be computed.
    @param p_max_write_length The maximum number of characters that can be written to r_text. It has no affect on the return value.

    @return The resulting encoded string length in characters (not bytes), not including a null terminator. }
  GDExtensionInterfaceStringToUtf32Chars = function(p_self: GDExtensionConstStringPtr; r_text: Pchar32_t; p_max_write_length: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_to_wide_chars
    @since 4.1

    Converts a String to a wide C string.

    It doesn't write a null terminator.

    @param p_self A pointer to the String.
    @param r_text A pointer to the buffer to hold the resulting data. If NULL is passed in, only the length will be computed.
    @param p_max_write_length The maximum number of characters that can be written to r_text. It has no affect on the return value.

    @return The resulting encoded string length in characters (not bytes), not including a null terminator. }
  GDExtensionInterfaceStringToWideChars = function(p_self: GDExtensionConstStringPtr; r_text: Pwchar_t; p_max_write_length: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_operator_index
    @since 4.1

    Gets a pointer to the character at the given index from a String.

    @param p_self A pointer to the String.
    @param p_index The index.

    @return A pointer to the requested character. }
  GDExtensionInterfaceStringOperatorIndex = function(p_self: GDExtensionStringPtr; p_index: GDExtensionInt): Pchar32_t; cdecl;

  { @name string_operator_index_const
    @since 4.1

    Gets a const pointer to the character at the given index from a String.

    @param p_self A pointer to the String.
    @param p_index The index.

    @return A const pointer to the requested character. }
  GDExtensionInterfaceStringOperatorIndexConst = function(p_self: GDExtensionConstStringPtr; p_index: GDExtensionInt): Pchar32_t; cdecl;

  { @name string_operator_plus_eq_string
    @since 4.1

    Appends another String to a String.

    @param p_self A pointer to the String.
    @param p_b A pointer to the other String to append. }
  GDExtensionInterfaceStringOperatorPlusEqString = procedure(p_self: GDExtensionStringPtr; p_b: GDExtensionConstStringPtr); cdecl;

  { @name string_operator_plus_eq_char
    @since 4.1

    Appends a character to a String.

    @param p_self A pointer to the String.
    @param p_b A pointer to the character to append. }
  GDExtensionInterfaceStringOperatorPlusEqChar = procedure(p_self: GDExtensionStringPtr; p_b: char32_t); cdecl;

  { @name string_operator_plus_eq_cstr
    @since 4.1

    Appends a Latin-1 encoded C string to a String.

    @param p_self A pointer to the String.
    @param p_b A pointer to a Latin-1 encoded C string (null terminated). }
  GDExtensionInterfaceStringOperatorPlusEqCstr = procedure(p_self: GDExtensionStringPtr; p_b: PAnsiChar); cdecl;

  { @name string_operator_plus_eq_wcstr
    @since 4.1

    Appends a wide C string to a String.

    @param p_self A pointer to the String.
    @param p_b A pointer to a wide C string (null terminated). }
  GDExtensionInterfaceStringOperatorPlusEqWcstr = procedure(p_self: GDExtensionStringPtr; p_b: Pwchar_t); cdecl;

  { @name string_operator_plus_eq_c32str
    @since 4.1

    Appends a UTF-32 encoded C string to a String.

    @param p_self A pointer to the String.
    @param p_b A pointer to a UTF-32 encoded C string (null terminated). }
  GDExtensionInterfaceStringOperatorPlusEqC32str = procedure(p_self: GDExtensionStringPtr; p_b: Pchar32_t); cdecl;

  { @name string_resize
    @since 4.2

    Resizes the underlying string data to the given number of characters.

    Space needs to be allocated for the null terminating character ('\0') which
    also must be added manually, in order for all string functions to work correctly.

    Warning: This is an error-prone operation - only use it if there's no other
    efficient way to accomplish your goal.

    @param p_self A pointer to the String.
    @param p_resize The new length for the String.

    @return Error code signifying if the operation successful. }
  GDExtensionInterfaceStringResize = function(p_self: GDExtensionStringPtr; p_resize: GDExtensionInt): GDExtensionInt; cdecl;

  { @name string_name_new_with_latin1_chars
    @since 4.2

    Creates a StringName from a Latin-1 encoded C string.

    If `p_is_static` is true, then:
    - The StringName will reuse the `p_contents` buffer instead of copying it.
    - You must guarantee that the buffer remains valid for the duration of the application (e.g. string literal).
    - You must not call a destructor for this StringName. Incrementing the initial reference once should achieve this.

    `p_is_static` is purely an optimization and can easily introduce undefined behavior if used wrong. In case of doubt, set it to false.

    @param r_dest A pointer to uninitialized storage, into which the newly created StringName is constructed.
    @param p_contents A pointer to a C string (null terminated and Latin-1 or ASCII encoded).
    @param p_is_static Whether the StringName reuses the buffer directly (see above). }
  GDExtensionInterfaceStringNameNewWithLatin1Chars = procedure(r_dest: GDExtensionUninitializedStringNamePtr; p_contents: PAnsiChar; p_is_static: GDExtensionBool); cdecl;

  { @name string_name_new_with_utf8_chars
    @since 4.2

    Creates a StringName from a UTF-8 encoded C string.

    @param r_dest A pointer to uninitialized storage, into which the newly created StringName is constructed.
    @param p_contents A pointer to a C string (null terminated and UTF-8 encoded). }
  GDExtensionInterfaceStringNameNewWithUtf8Chars = procedure(r_dest: GDExtensionUninitializedStringNamePtr; p_contents: PAnsiChar); cdecl;

  { @name string_name_new_with_utf8_chars_and_len
    @since 4.2

    Creates a StringName from a UTF-8 encoded string with a given number of characters.

    @param r_dest A pointer to uninitialized storage, into which the newly created StringName is constructed.
    @param p_contents A pointer to a C string (null terminated and UTF-8 encoded).
    @param p_size The number of bytes (not UTF-8 code points). }
  GDExtensionInterfaceStringNameNewWithUtf8CharsAndLen = procedure(r_dest: GDExtensionUninitializedStringNamePtr; p_contents: PAnsiChar; p_size: GDExtensionInt); cdecl;

  { @name xml_parser_open_buffer
    @since 4.1

    Opens a raw XML buffer on an XMLParser instance.

    @param p_instance A pointer to an XMLParser object.
    @param p_buffer A pointer to the buffer.
    @param p_size The size of the buffer.

    @return A Godot error code (ex. OK, ERR_INVALID_DATA, etc).

    @see XMLParser::open_buffer() }
  GDExtensionInterfaceXmlParserOpenBuffer = function(p_instance: GDExtensionObjectPtr; p_buffer: PByte; p_size: SizeUInt): GDExtensionInt; cdecl;

  { @name file_access_store_buffer
    @since 4.1

    Stores the given buffer using an instance of FileAccess.

    @param p_instance A pointer to a FileAccess object.
    @param p_src A pointer to the buffer.
    @param p_length The size of the buffer.

    @see FileAccess::store_buffer() }
  GDExtensionInterfaceFileAccessStoreBuffer = procedure(p_instance: GDExtensionObjectPtr; p_src: PByte; p_length: UInt64); cdecl;

  { @name file_access_get_buffer
    @since 4.1

    Reads the next p_length bytes into the given buffer using an instance of FileAccess.

    @param p_instance A pointer to a FileAccess object.
    @param p_dst A pointer to the buffer to store the data.
    @param p_length The requested number of bytes to read.

    @return The actual number of bytes read (may be less than requested). }
  GDExtensionInterfaceFileAccessGetBuffer = function(p_instance: GDExtensionConstObjectPtr; p_dst: PByte; p_length: UInt64): UInt64; cdecl;

  { @name image_ptrw
    @since 4.3

    Returns writable pointer to internal Image buffer.

    @param p_instance A pointer to a Image object.

    @return Pointer to internal Image buffer.

    @see Image::ptrw() }
  GDExtensionInterfaceImagePtrw = function(p_instance: GDExtensionObjectPtr): PByte; cdecl;

  { @name image_ptr
    @since 4.3

    Returns read only pointer to internal Image buffer.

    @param p_instance A pointer to a Image object.

    @return Pointer to internal Image buffer.

    @see Image::ptr() }
  GDExtensionInterfaceImagePtr = function(p_instance: GDExtensionObjectPtr): PByte; cdecl;

  { @name worker_thread_pool_add_native_group_task
    @since 4.1

    Adds a group task to an instance of WorkerThreadPool.

    @param p_instance A pointer to a WorkerThreadPool object.
    @param p_func A pointer to a function to run in the thread pool.
    @param p_userdata A pointer to arbitrary data which will be passed to p_func.
    @param p_elements The number of element needed in the group.
    @param p_tasks The number of tasks needed in the group.
    @param p_high_priority Whether or not this is a high priority task.
    @param p_description A pointer to a String with the task description.

    @return The task group ID.

    @see WorkerThreadPool::add_group_task() }
  GDExtensionInterfaceWorkerThreadPoolAddNativeGroupTask = function(p_instance: GDExtensionObjectPtr; p_func: GDExtensionWorkerThreadPoolGroupTask; p_userdata: Pointer; p_elements: Int32; p_tasks: Int32; p_high_priority: GDExtensionBool; p_description: GDExtensionConstStringPtr): Int64; cdecl;

  { @name worker_thread_pool_add_native_task
    @since 4.1

    Adds a task to an instance of WorkerThreadPool.

    @param p_instance A pointer to a WorkerThreadPool object.
    @param p_func A pointer to a function to run in the thread pool.
    @param p_userdata A pointer to arbitrary data which will be passed to p_func.
    @param p_high_priority Whether or not this is a high priority task.
    @param p_description A pointer to a String with the task description.

    @return The task ID. }
  GDExtensionInterfaceWorkerThreadPoolAddNativeTask = function(p_instance: GDExtensionObjectPtr; p_func: GDExtensionWorkerThreadPoolTask; p_userdata: Pointer; p_high_priority: GDExtensionBool; p_description: GDExtensionConstStringPtr): Int64; cdecl;

  { @name packed_byte_array_operator_index
    @since 4.1

    Gets a pointer to a byte in a PackedByteArray.

    @param p_self A pointer to a PackedByteArray object.
    @param p_index The index of the byte to get.

    @return A pointer to the requested byte. }
  GDExtensionInterfacePackedByteArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): PByte; cdecl;

  { @name packed_byte_array_operator_index_const
    @since 4.1

    Gets a const pointer to a byte in a PackedByteArray.

    @param p_self A const pointer to a PackedByteArray object.
    @param p_index The index of the byte to get.

    @return A const pointer to the requested byte. }
  GDExtensionInterfacePackedByteArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): PByte; cdecl;

  { @name packed_float32_array_operator_index
    @since 4.1

    Gets a pointer to a 32-bit float in a PackedFloat32Array.

    @param p_self A pointer to a PackedFloat32Array object.
    @param p_index The index of the float to get.

    @return A pointer to the requested 32-bit float. }
  GDExtensionInterfacePackedFloat32ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): PSingle; cdecl;

  { @name packed_float32_array_operator_index_const
    @since 4.1

    Gets a const pointer to a 32-bit float in a PackedFloat32Array.

    @param p_self A const pointer to a PackedFloat32Array object.
    @param p_index The index of the float to get.

    @return A const pointer to the requested 32-bit float. }
  GDExtensionInterfacePackedFloat32ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): PSingle; cdecl;

  { @name packed_float64_array_operator_index
    @since 4.1

    Gets a pointer to a 64-bit float in a PackedFloat64Array.

    @param p_self A pointer to a PackedFloat64Array object.
    @param p_index The index of the float to get.

    @return A pointer to the requested 64-bit float. }
  GDExtensionInterfacePackedFloat64ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): PDouble; cdecl;

  { @name packed_float64_array_operator_index_const
    @since 4.1

    Gets a const pointer to a 64-bit float in a PackedFloat64Array.

    @param p_self A const pointer to a PackedFloat64Array object.
    @param p_index The index of the float to get.

    @return A const pointer to the requested 64-bit float. }
  GDExtensionInterfacePackedFloat64ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): PDouble; cdecl;

  { @name packed_int32_array_operator_index
    @since 4.1

    Gets a pointer to a 32-bit integer in a PackedInt32Array.

    @param p_self A pointer to a PackedInt32Array object.
    @param p_index The index of the integer to get.

    @return A pointer to the requested 32-bit integer. }
  GDExtensionInterfacePackedInt32ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): PInteger; cdecl;

  { @name packed_int32_array_operator_index_const
    @since 4.1

    Gets a const pointer to a 32-bit integer in a PackedInt32Array.

    @param p_self A const pointer to a PackedInt32Array object.
    @param p_index The index of the integer to get.

    @return A const pointer to the requested 32-bit integer. }
  GDExtensionInterfacePackedInt32ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): PInteger; cdecl;

  { @name packed_int64_array_operator_index
    @since 4.1

    Gets a pointer to a 64-bit integer in a PackedInt64Array.

    @param p_self A pointer to a PackedInt64Array object.
    @param p_index The index of the integer to get.

    @return A pointer to the requested 64-bit integer. }
  GDExtensionInterfacePackedInt64ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): PInt64; cdecl;

  { @name packed_int64_array_operator_index_const
    @since 4.1

    Gets a const pointer to a 64-bit integer in a PackedInt64Array.

    @param p_self A const pointer to a PackedInt64Array object.
    @param p_index The index of the integer to get.

    @return A const pointer to the requested 64-bit integer. }
  GDExtensionInterfacePackedInt64ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): PInt64; cdecl;

  { @name packed_string_array_operator_index
    @since 4.1

    Gets a pointer to a string in a PackedStringArray.

    @param p_self A pointer to a PackedStringArray object.
    @param p_index The index of the String to get.

    @return A pointer to the requested String. }
  GDExtensionInterfacePackedStringArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): GDExtensionStringPtr; cdecl;

  { @name packed_string_array_operator_index_const
    @since 4.1

    Gets a const pointer to a string in a PackedStringArray.

    @param p_self A const pointer to a PackedStringArray object.
    @param p_index The index of the String to get.

    @return A const pointer to the requested String. }
  GDExtensionInterfacePackedStringArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): GDExtensionStringPtr; cdecl;

  { @name packed_vector2_array_operator_index
    @since 4.1

    Gets a pointer to a Vector2 in a PackedVector2Array.

    @param p_self A pointer to a PackedVector2Array object.
    @param p_index The index of the Vector2 to get.

    @return A pointer to the requested Vector2. }
  GDExtensionInterfacePackedVector2ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_vector2_array_operator_index_const
    @since 4.1

    Gets a const pointer to a Vector2 in a PackedVector2Array.

    @param p_self A const pointer to a PackedVector2Array object.
    @param p_index The index of the Vector2 to get.

    @return A const pointer to the requested Vector2. }
  GDExtensionInterfacePackedVector2ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_vector3_array_operator_index
    @since 4.1

    Gets a pointer to a Vector3 in a PackedVector3Array.

    @param p_self A pointer to a PackedVector3Array object.
    @param p_index The index of the Vector3 to get.

    @return A pointer to the requested Vector3. }
  GDExtensionInterfacePackedVector3ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_vector3_array_operator_index_const
    @since 4.1

    Gets a const pointer to a Vector3 in a PackedVector3Array.

    @param p_self A const pointer to a PackedVector3Array object.
    @param p_index The index of the Vector3 to get.

    @return A const pointer to the requested Vector3. }
  GDExtensionInterfacePackedVector3ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_vector4_array_operator_index
    @since 4.3

    Gets a pointer to a Vector4 in a PackedVector4Array.

    @param p_self A pointer to a PackedVector4Array object.
    @param p_index The index of the Vector4 to get.

    @return A pointer to the requested Vector4. }
  GDExtensionInterfacePackedVector4ArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_vector4_array_operator_index_const
    @since 4.3

    Gets a const pointer to a Vector4 in a PackedVector4Array.

    @param p_self A const pointer to a PackedVector4Array object.
    @param p_index The index of the Vector4 to get.

    @return A const pointer to the requested Vector4. }
  GDExtensionInterfacePackedVector4ArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_color_array_operator_index
    @since 4.1

    Gets a pointer to a color in a PackedColorArray.

    @param p_self A pointer to a PackedColorArray object.
    @param p_index The index of the Color to get.

    @return A pointer to the requested Color. }
  GDExtensionInterfacePackedColorArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name packed_color_array_operator_index_const
    @since 4.1

    Gets a const pointer to a color in a PackedColorArray.

    @param p_self A const pointer to a PackedColorArray object.
    @param p_index The index of the Color to get.

    @return A const pointer to the requested Color. }
  GDExtensionInterfacePackedColorArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): GDExtensionTypePtr; cdecl;

  { @name array_operator_index
    @since 4.1

    Gets a pointer to a Variant in an Array.

    @param p_self A pointer to an Array object.
    @param p_index The index of the Variant to get.

    @return A pointer to the requested Variant. }
  GDExtensionInterfaceArrayOperatorIndex = function(p_self: GDExtensionTypePtr; p_index: GDExtensionInt): GDExtensionVariantPtr; cdecl;

  { @name array_operator_index_const
    @since 4.1

    Gets a const pointer to a Variant in an Array.

    @param p_self A const pointer to an Array object.
    @param p_index The index of the Variant to get.

    @return A const pointer to the requested Variant. }
  GDExtensionInterfaceArrayOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_index: GDExtensionInt): GDExtensionVariantPtr; cdecl;

  { @name array_ref
    @since 4.1
    @deprecated Deprecated in Godot 4.5. Removed from interface. Use copy constructor instead.

    Sets an Array to be a reference to another Array object.

    @param p_self A pointer to the Array object to update.
    @param p_from A pointer to the Array object to reference. }
  GDExtensionInterfaceArrayRef = procedure(p_self: GDExtensionTypePtr; p_from: GDExtensionConstTypePtr); cdecl;

  { @name array_set_typed
    @since 4.1

    Makes an Array into a typed Array.

    @param p_self A pointer to the Array.
    @param p_type The type of Variant the Array will store.
    @param p_class_name A pointer to a StringName with the name of the object (if p_type is GDEXTENSION_VARIANT_TYPE_OBJECT).
    @param p_script A pointer to a Script object (if p_type is GDEXTENSION_VARIANT_TYPE_OBJECT and the base class is extended by a script). }
  GDExtensionInterfaceArraySetTyped = procedure(p_self: GDExtensionTypePtr; p_type: GDExtensionVariantType; p_class_name: GDExtensionConstStringNamePtr; p_script: GDExtensionConstVariantPtr); cdecl;

  { @name dictionary_operator_index
    @since 4.1

    Gets a pointer to a Variant in a Dictionary with the given key.

    @param p_self A pointer to a Dictionary object.
    @param p_key A pointer to a Variant representing the key.

    @return A pointer to a Variant representing the value at the given key. }
  GDExtensionInterfaceDictionaryOperatorIndex = function(p_self: GDExtensionTypePtr; p_key: GDExtensionConstVariantPtr): GDExtensionVariantPtr; cdecl;

  { @name dictionary_operator_index_const
    @since 4.1

    Gets a const pointer to a Variant in a Dictionary with the given key.

    @param p_self A const pointer to a Dictionary object.
    @param p_key A pointer to a Variant representing the key.

    @return A const pointer to a Variant representing the value at the given key. }
  GDExtensionInterfaceDictionaryOperatorIndexConst = function(p_self: GDExtensionConstTypePtr; p_key: GDExtensionConstVariantPtr): GDExtensionVariantPtr; cdecl;

  { @name dictionary_set_typed
    @since 4.4

    Makes a Dictionary into a typed Dictionary.

    @param p_self A pointer to the Dictionary.
    @param p_key_type The type of Variant the Dictionary key will store.
    @param p_key_class_name A pointer to a StringName with the name of the object (if p_key_type is GDEXTENSION_VARIANT_TYPE_OBJECT).
    @param p_key_script A pointer to a Script object (if p_key_type is GDEXTENSION_VARIANT_TYPE_OBJECT and the base class is extended by a script).
    @param p_value_type The type of Variant the Dictionary value will store.
    @param p_value_class_name A pointer to a StringName with the name of the object (if p_value_type is GDEXTENSION_VARIANT_TYPE_OBJECT).
    @param p_value_script A pointer to a Script object (if p_value_type is GDEXTENSION_VARIANT_TYPE_OBJECT and the base class is extended by a script). }
  GDExtensionInterfaceDictionarySetTyped = procedure(p_self: GDExtensionTypePtr; p_key_type: GDExtensionVariantType; p_key_class_name: GDExtensionConstStringNamePtr; p_key_script: GDExtensionConstVariantPtr; p_value_type: GDExtensionVariantType; p_value_class_name: GDExtensionConstStringNamePtr; p_value_script: GDExtensionConstVariantPtr); cdecl;

  { @name object_method_bind_call
    @since 4.1

    Calls a method on an Object.

    @param p_method_bind A pointer to the MethodBind representing the method on the Object's class.
    @param p_instance A pointer to the Object.
    @param p_args A pointer to a C array of Variants representing the arguments.
    @param p_arg_count The number of arguments.
    @param r_ret A pointer to Variant which will receive the return value.
    @param r_error A pointer to a GDExtensionCallError struct that will receive error information. }
  GDExtensionInterfaceObjectMethodBindCall = procedure(p_method_bind: GDExtensionMethodBindPtr; p_instance: GDExtensionObjectPtr; p_args: PGDExtensionConstVariantPtr; p_arg_count: GDExtensionInt; r_ret: GDExtensionUninitializedVariantPtr; r_error: PGDExtensionCallError); cdecl;

  { @name object_method_bind_ptrcall
    @since 4.1

    Calls a method on an Object (using a "ptrcall").

    @param p_method_bind A pointer to the MethodBind representing the method on the Object's class.
    @param p_instance A pointer to the Object.
    @param p_args A pointer to a C array representing the arguments.
    @param r_ret A pointer to the Object that will receive the return value. }
  GDExtensionInterfaceObjectMethodBindPtrcall = procedure(p_method_bind: GDExtensionMethodBindPtr; p_instance: GDExtensionObjectPtr; p_args: PGDExtensionConstTypePtr; r_ret: GDExtensionTypePtr); cdecl;

  { @name object_destroy
    @since 4.1

    Destroys an Object.

    @param p_o A pointer to the Object. }
  GDExtensionInterfaceObjectDestroy = procedure(p_o: GDExtensionObjectPtr); cdecl;

  { @name global_get_singleton
    @since 4.1

    Gets a global singleton by name.

    @param p_name A pointer to a StringName with the singleton name.

    @return A pointer to the singleton Object. }
  GDExtensionInterfaceGlobalGetSingleton = function(p_name: GDExtensionConstStringNamePtr): GDExtensionObjectPtr; cdecl;

  { @name object_get_instance_binding
    @since 4.1

    Gets a pointer representing an Object's instance binding.

    @param p_o A pointer to the Object.
    @param p_token A token the library received by the GDExtension's entry point function.
    @param p_callbacks A pointer to a GDExtensionInstanceBindingCallbacks struct.

    @return A pointer to the instance binding. }
  GDExtensionInterfaceObjectGetInstanceBinding = function(p_o: GDExtensionObjectPtr; p_token: Pointer; p_callbacks: PGDExtensionInstanceBindingCallbacks): Pointer; cdecl;

  { @name object_set_instance_binding
    @since 4.1

    Sets an Object's instance binding.

    @param p_o A pointer to the Object.
    @param p_token A token the library received by the GDExtension's entry point function.
    @param p_binding A pointer to the instance binding.
    @param p_callbacks A pointer to a GDExtensionInstanceBindingCallbacks struct. }
  GDExtensionInterfaceObjectSetInstanceBinding = procedure(p_o: GDExtensionObjectPtr; p_token: Pointer; p_binding: Pointer; p_callbacks: PGDExtensionInstanceBindingCallbacks); cdecl;

  { @name object_free_instance_binding
    @since 4.2

    Free an Object's instance binding.

    @param p_o A pointer to the Object.
    @param p_token A token the library received by the GDExtension's entry point function. }
  GDExtensionInterfaceObjectFreeInstanceBinding = procedure(p_o: GDExtensionObjectPtr; p_token: Pointer); cdecl;

  { @name object_set_instance
    @since 4.1

    Sets an extension class instance on a Object.

    `p_classname` should be a registered extension class and should extend the `p_o` Object's class.

    @param p_o A pointer to the Object.
    @param p_classname A pointer to a StringName with the registered extension class's name.
    @param p_instance A pointer to the extension class instance. }
  GDExtensionInterfaceObjectSetInstance = procedure(p_o: GDExtensionObjectPtr; p_classname: GDExtensionConstStringNamePtr; p_instance: GDExtensionClassInstancePtr); cdecl;

  { @name object_get_class_name
    @since 4.1

    Gets the class name of an Object.

    If the GDExtension wraps the Godot object in an abstraction specific to its class, this is the
    function that should be used to determine which wrapper to use.

    @param p_object A pointer to the Object.
    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param r_class_name A pointer to a String to receive the class name.

    @return true if successful in getting the class name; otherwise false. }
  GDExtensionInterfaceObjectGetClassName = function(p_object: GDExtensionConstObjectPtr; p_library: GDExtensionClassLibraryPtr; r_class_name: GDExtensionUninitializedStringNamePtr): GDExtensionBool; cdecl;

  { @name object_cast_to
    @since 4.1

    Casts an Object to a different type.

    @param p_object A pointer to the Object.
    @param p_class_tag A pointer uniquely identifying a built-in class in the ClassDB.

    @return Returns a pointer to the Object, or NULL if it can't be cast to the requested type. }
  GDExtensionInterfaceObjectCastTo = function(p_object: GDExtensionConstObjectPtr; p_class_tag: Pointer): GDExtensionObjectPtr; cdecl;

  { @name object_get_instance_from_id
    @since 4.1

    Gets an Object by its instance ID.

    @param p_instance_id The instance ID.

    @return A pointer to the Object. }
  GDExtensionInterfaceObjectGetInstanceFromId = function(p_instance_id: GDObjectInstanceID): GDExtensionObjectPtr; cdecl;

  { @name object_get_instance_id
    @since 4.1

    Gets the instance ID from an Object.

    @param p_object A pointer to the Object.

    @return The instance ID. }
  GDExtensionInterfaceObjectGetInstanceId = function(p_object: GDExtensionConstObjectPtr): GDObjectInstanceID; cdecl;

  { @name object_has_script_method
    @since 4.3

    Checks if this object has a script with the given method.

    @param p_object A pointer to the Object.
    @param p_method A pointer to a StringName identifying the method.

    @return true if the object has a script and that script has a method with the given name. Returns false if the object has no script. }
  GDExtensionInterfaceObjectHasScriptMethod = function(p_object: GDExtensionConstObjectPtr; p_method: GDExtensionConstStringNamePtr): GDExtensionBool; cdecl;

  { @name object_call_script_method
    @since 4.3

    Call the given script method on this object.

    @param p_object A pointer to the Object.
    @param p_method A pointer to a StringName identifying the method.
    @param p_args A pointer to a C array of Variant.
    @param p_argument_count The number of arguments.
    @param r_return A pointer a Variant which will be assigned the return value.
    @param r_error A pointer the structure which will hold error information. }
  GDExtensionInterfaceObjectCallScriptMethod = procedure(p_object: GDExtensionObjectPtr; p_method: GDExtensionConstStringNamePtr; p_args: PGDExtensionConstVariantPtr; p_argument_count: GDExtensionInt; r_return: GDExtensionUninitializedVariantPtr; r_error: PGDExtensionCallError); cdecl;

  { @name ref_get_object
    @since 4.1

    Gets the Object from a reference.

    @param p_ref A pointer to the reference.

    @return A pointer to the Object from the reference or NULL. }
  GDExtensionInterfaceRefGetObject = function(p_ref: GDExtensionConstRefPtr): GDExtensionObjectPtr; cdecl;

  { @name ref_set_object
    @since 4.1

    Sets the Object referred to by a reference.

    @param p_ref A pointer to the reference.
    @param p_object A pointer to the Object to refer to. }
  GDExtensionInterfaceRefSetObject = procedure(p_ref: GDExtensionRefPtr; p_object: GDExtensionObjectPtr); cdecl;

  { @name script_instance_create
    @since 4.1
    @deprecated Deprecated in Godot 4.2. Use `script_instance_create3` instead.

    Creates a script instance that contains the given info and instance data.

    @param p_info A pointer to a GDExtensionScriptInstanceInfo struct.
    @param p_instance_data A pointer to a data representing the script instance in the GDExtension. This will be passed to all the function pointers on p_info.

    @return A pointer to a ScriptInstanceExtension object. }
  GDExtensionInterfaceScriptInstanceCreate = function(p_info: PGDExtensionScriptInstanceInfo; p_instance_data: GDExtensionScriptInstanceDataPtr): GDExtensionScriptInstancePtr; cdecl;

  { @name script_instance_create2
    @since 4.2
    @deprecated Deprecated in Godot 4.3. Use `script_instance_create3` instead.

    Creates a script instance that contains the given info and instance data.

    @param p_info A pointer to a GDExtensionScriptInstanceInfo2 struct.
    @param p_instance_data A pointer to a data representing the script instance in the GDExtension. This will be passed to all the function pointers on p_info.

    @return A pointer to a ScriptInstanceExtension object. }
  GDExtensionInterfaceScriptInstanceCreate2 = function(p_info: PGDExtensionScriptInstanceInfo2; p_instance_data: GDExtensionScriptInstanceDataPtr): GDExtensionScriptInstancePtr; cdecl;

  { @name script_instance_create3
    @since 4.3

    Creates a script instance that contains the given info and instance data.

    @param p_info A pointer to a GDExtensionScriptInstanceInfo3 struct.
    @param p_instance_data A pointer to a data representing the script instance in the GDExtension. This will be passed to all the function pointers on p_info.

    @return A pointer to a ScriptInstanceExtension object. }
  GDExtensionInterfaceScriptInstanceCreate3 = function(p_info: PGDExtensionScriptInstanceInfo3; p_instance_data: GDExtensionScriptInstanceDataPtr): GDExtensionScriptInstancePtr; cdecl;

  { @name placeholder_script_instance_create
    @since 4.2

    Creates a placeholder script instance for a given script and instance.

    This interface is optional as a custom placeholder could also be created with script_instance_create().

    @param p_language A pointer to a ScriptLanguage.
    @param p_script A pointer to a Script.
    @param p_owner A pointer to an Object.

    @return A pointer to a PlaceHolderScriptInstance object. }
  GDExtensionInterfacePlaceHolderScriptInstanceCreate = function(p_language: GDExtensionObjectPtr; p_script: GDExtensionObjectPtr; p_owner: GDExtensionObjectPtr): GDExtensionScriptInstancePtr; cdecl;

  { @name placeholder_script_instance_update
    @since 4.2

    Updates a placeholder script instance with the given properties and values.

    The passed in placeholder must be an instance of PlaceHolderScriptInstance
    such as the one returned by placeholder_script_instance_create().

    @param p_placeholder A pointer to a PlaceHolderScriptInstance.
    @param p_properties A pointer to an Array of Dictionary representing PropertyInfo.
    @param p_values A pointer to a Dictionary mapping StringName to Variant values. }
  GDExtensionInterfacePlaceHolderScriptInstanceUpdate = procedure(p_placeholder: GDExtensionScriptInstancePtr; p_properties: GDExtensionConstTypePtr; p_values: GDExtensionConstTypePtr); cdecl;

  { @name object_get_script_instance
    @since 4.2

    Get the script instance data attached to this object.

    @param p_object A pointer to the Object.
    @param p_language A pointer to the language expected for this script instance.

    @return A GDExtensionScriptInstanceDataPtr that was attached to this object as part of script_instance_create. }
  GDExtensionInterfaceObjectGetScriptInstance = function(p_object: GDExtensionConstObjectPtr; p_language: GDExtensionObjectPtr): GDExtensionScriptInstanceDataPtr; cdecl;

  { @name object_set_script_instance
    @since 4.5

    Set the script instance data attached to this object.

    @param p_object A pointer to the Object.
    @param p_script_instance A pointer to the script instance data to attach to this object. }
  GDExtensionInterfaceObjectSetScriptInstance = procedure(p_object: GDExtensionObjectPtr; p_script_instance: GDExtensionScriptInstanceDataPtr); cdecl;

  { @name callable_custom_create
    @since 4.2
    @deprecated Deprecated in Godot 4.3. Use `callable_custom_create2` instead.

    Creates a custom Callable object from a function pointer.

    Provided struct can be safely freed once the function returns.

    @param r_callable A pointer that will receive the new Callable.
    @param p_callable_custom_info The info required to construct a Callable. }
  GDExtensionInterfaceCallableCustomCreate = procedure(r_callable: GDExtensionUninitializedTypePtr; p_callable_custom_info: PGDExtensionCallableCustomInfo); cdecl;

  { @name callable_custom_create2
    @since 4.3

    Creates a custom Callable object from a function pointer.

    Provided struct can be safely freed once the function returns.

    @param r_callable A pointer that will receive the new Callable.
    @param p_callable_custom_info The info required to construct a Callable. }
  GDExtensionInterfaceCallableCustomCreate2 = procedure(r_callable: GDExtensionUninitializedTypePtr; p_callable_custom_info: PGDExtensionCallableCustomInfo2); cdecl;

  { @name callable_custom_get_userdata
    @since 4.2

    Retrieves the userdata pointer from a custom Callable.

    If the Callable is not a custom Callable or the token does not match the one provided to callable_custom_create() via GDExtensionCallableCustomInfo then NULL will be returned.

    @param p_callable A pointer to a Callable.
    @param p_token A pointer to an address that uniquely identifies the GDExtension.

    @return The userdata pointer given when creating this custom Callable. }
  GDExtensionInterfaceCallableCustomGetUserData = function(p_callable: GDExtensionConstTypePtr; p_token: Pointer): Pointer; cdecl;

  { @name classdb_construct_object
    @since 4.1
    @deprecated Deprecated in Godot 4.4. Use `classdb_construct_object2` instead.

    Constructs an Object of the requested class.

    The passed class must be a built-in godot class, or an already-registered extension class. In both cases, object_set_instance() should be called to fully initialize the object.

    @param p_classname A pointer to a StringName with the class name.

    @return A pointer to the newly created Object. }
  GDExtensionInterfaceClassdbConstructObject = function(p_classname: GDExtensionConstStringNamePtr): GDExtensionObjectPtr; cdecl;

  { @name classdb_construct_object2
    @since 4.4

    Constructs an Object of the requested class.

    The passed class must be a built-in godot class, or an already-registered extension class. In both cases, object_set_instance() should be called to fully initialize the object.

    "NOTIFICATION_POSTINITIALIZE" must be sent after construction.

    @param p_classname A pointer to a StringName with the class name.

    @return A pointer to the newly created Object. }
  GDExtensionInterfaceClassdbConstructObject2 = function(p_classname: GDExtensionConstStringNamePtr): GDExtensionObjectPtr; cdecl;

  { @name classdb_get_method_bind
    @since 4.1

    Gets a pointer to the MethodBind in ClassDB for the given class, method and hash.

    @param p_classname A pointer to a StringName with the class name.
    @param p_methodname A pointer to a StringName with the method name.
    @param p_hash A hash representing the function signature.

    @return A pointer to the MethodBind from ClassDB. }
  GDExtensionInterfaceClassdbGetMethodBind = function(p_classname: GDExtensionConstStringNamePtr; p_methodname: GDExtensionConstStringNamePtr; p_hash: GDExtensionInt): GDExtensionMethodBindPtr; cdecl;

  { @name classdb_get_class_tag
    @since 4.1

    Gets a pointer uniquely identifying the given built-in class in the ClassDB.

    @param p_classname A pointer to a StringName with the class name.

    @return A pointer uniquely identifying the built-in class in the ClassDB. }
  GDExtensionInterfaceClassdbGetClassTag = function(p_classname: GDExtensionConstStringNamePtr): Pointer; cdecl;

  { @name classdb_register_extension_class
    @since 4.1
    @deprecated Deprecated in Godot 4.2. Use `classdb_register_extension_class5` instead.

    Registers an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_parent_class_name A pointer to a StringName with the parent class name.
    @param p_extension_funcs A pointer to a GDExtensionClassCreationInfo struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClass = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_parent_class_name: GDExtensionConstStringNamePtr; p_extension_funcs: PGDExtensionClassCreationInfo); cdecl;

  { @name classdb_register_extension_class2
    @since 4.2
    @deprecated Deprecated in Godot 4.3. Use `classdb_register_extension_class5` instead.

    Registers an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_parent_class_name A pointer to a StringName with the parent class name.
    @param p_extension_funcs A pointer to a GDExtensionClassCreationInfo2 struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClass2 = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_parent_class_name: GDExtensionConstStringNamePtr; p_extension_funcs: PGDExtensionClassCreationInfo2); cdecl;

  { @name classdb_register_extension_class3
    @since 4.3
    @deprecated Deprecated in Godot 4.4. Use `classdb_register_extension_class5` instead.

    Registers an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_parent_class_name A pointer to a StringName with the parent class name.
    @param p_extension_funcs A pointer to a GDExtensionClassCreationInfo3 struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClass3 = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_parent_class_name: GDExtensionConstStringNamePtr; p_extension_funcs: PGDExtensionClassCreationInfo3); cdecl;

  { @name classdb_register_extension_class4
    @since 4.4
    @deprecated Deprecated in Godot 4.5. Use `classdb_register_extension_class5` instead.

    Registers an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_parent_class_name A pointer to a StringName with the parent class name.
    @param p_extension_funcs A pointer to a GDExtensionClassCreationInfo4 struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClass4 = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_parent_class_name: GDExtensionConstStringNamePtr; p_extension_funcs: PGDExtensionClassCreationInfo4); cdecl;

  { @name classdb_register_extension_class5
    @since 4.5

    Registers an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_parent_class_name A pointer to a StringName with the parent class name.
    @param p_extension_funcs A pointer to a GDExtensionClassCreationInfo5 struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClass5 = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_parent_class_name: GDExtensionConstStringNamePtr; p_extension_funcs: PGDExtensionClassCreationInfo5); cdecl;

  { @name classdb_register_extension_class_method
    @since 4.1

    Registers a method on an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_method_info A pointer to a GDExtensionClassMethodInfo struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClassMethod = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_method_info: PGDExtensionClassMethodInfo); cdecl;

  { @name classdb_register_extension_class_virtual_method
    @since 4.3

    Registers a virtual method on an extension class in ClassDB, that can be implemented by scripts or other extensions.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_method_info A pointer to a GDExtensionClassMethodInfo struct. }
  GDExtensionInterfaceClassdbRegisterExtensionClassVirtualMethod = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_method_info: PGDExtensionClassVirtualMethodInfo); cdecl;

  { @name classdb_register_extension_class_integer_constant
    @since 4.1

    Registers an integer constant on an extension class in the ClassDB.

    Note about registering bitfield values (if p_is_bitfield is true): even though p_constant_value is signed, language bindings are
    advised to treat bitfields as uint64_t, since this is generally clearer and can prevent mistakes like using -1 for setting all bits.
    Language APIs should thus provide an abstraction that registers bitfields (uint64_t) separately from regular constants (int64_t).

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_enum_name A pointer to a StringName with the enum name.
    @param p_constant_name A pointer to a StringName with the constant name.
    @param p_constant_value The constant value.
    @param p_is_bitfield Whether or not this constant is part of a bitfield. }
  GDExtensionInterfaceClassdbRegisterExtensionClassIntegerConstant = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_enum_name: GDExtensionConstStringNamePtr; p_constant_name: GDExtensionConstStringNamePtr; p_constant_value: GDExtensionInt; p_is_bitfield: GDExtensionBool); cdecl;

  { @name classdb_register_extension_class_property
    @since 4.1

    Registers a property on an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_info A pointer to a GDExtensionPropertyInfo struct.
    @param p_setter A pointer to a StringName with the name of the setter method.
    @param p_getter A pointer to a StringName with the name of the getter method. }
  GDExtensionInterfaceClassdbRegisterExtensionClassProperty = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_info: PGDExtensionPropertyInfo; p_setter: GDExtensionConstStringNamePtr; p_getter: GDExtensionConstStringNamePtr); cdecl;

  { @name classdb_register_extension_class_property_indexed
    @since 4.2

    Registers an indexed property on an extension class in the ClassDB.

    Provided struct can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_info A pointer to a GDExtensionPropertyInfo struct.
    @param p_setter A pointer to a StringName with the name of the setter method.
    @param p_getter A pointer to a StringName with the name of the getter method.
    @param p_index The index to pass as the first argument to the getter and setter methods. }
  GDExtensionInterfaceClassdbRegisterExtensionClassPropertyIndexed = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_info: PGDExtensionPropertyInfo; p_setter: GDExtensionConstStringNamePtr; p_getter: GDExtensionConstStringNamePtr; p_index: GDExtensionInt); cdecl;

  { @name classdb_register_extension_class_property_group
    @since 4.1

    Registers a property group on an extension class in the ClassDB.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_group_name A pointer to a String with the group name.
    @param p_prefix A pointer to a String with the prefix used by properties in this group. }
  GDExtensionInterfaceClassdbRegisterExtensionClassPropertyGroup = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_group_name: GDExtensionConstStringPtr; p_prefix: GDExtensionConstStringPtr); cdecl;

  { @name classdb_register_extension_class_property_subgroup
    @since 4.1

    Registers a property subgroup on an extension class in the ClassDB.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_subgroup_name A pointer to a String with the subgroup name.
    @param p_prefix A pointer to a String with the prefix used by properties in this subgroup. }
  GDExtensionInterfaceClassdbRegisterExtensionClassPropertySubgroup = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_subgroup_name: GDExtensionConstStringPtr; p_prefix: GDExtensionConstStringPtr); cdecl;

  { @name classdb_register_extension_class_signal
    @since 4.1

    Registers a signal on an extension class in the ClassDB.

    Provided structs can be safely freed once the function returns.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name.
    @param p_signal_name A pointer to a StringName with the signal name.
    @param p_argument_info A pointer to a GDExtensionPropertyInfo struct.
    @param p_argument_count The number of arguments the signal receives. }
  GDExtensionInterfaceClassdbRegisterExtensionClassSignal = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr; p_signal_name: GDExtensionConstStringNamePtr; p_argument_info: PGDExtensionPropertyInfo; p_argument_count: GDExtensionInt); cdecl;

  { @name classdb_unregister_extension_class
    @since 4.1

    Unregisters an extension class in the ClassDB.

    Unregistering a parent class before a class that inherits it will result in failure. Inheritors must be unregistered first.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_class_name A pointer to a StringName with the class name. }
  GDExtensionInterfaceClassdbUnregisterExtensionClass = procedure(p_library: GDExtensionClassLibraryPtr; p_class_name: GDExtensionConstStringNamePtr); cdecl;

  { @name get_library_path
    @since 4.1

    Gets the path to the current GDExtension library.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param r_path A pointer to a String which will receive the path. }
  GDExtensionInterfaceGetLibraryPath = procedure(p_library: GDExtensionClassLibraryPtr; r_path: GDExtensionUninitializedStringPtr); cdecl;

  { @name editor_add_plugin
    @since 4.1

    Adds an editor plugin.

    It's safe to call during initialization.

    @param p_class_name A pointer to a StringName with the name of a class (descending from EditorPlugin) which is already registered with ClassDB. }
  GDExtensionInterfaceEditorAddPlugin = procedure(p_class_name: GDExtensionConstStringNamePtr); cdecl;

  { @name editor_remove_plugin
    @since 4.1

    Removes an editor plugin.

    @param p_class_name A pointer to a StringName with the name of a class that was previously added as an editor plugin. }
  GDExtensionInterfaceEditorRemovePlugin = procedure(p_class_name: GDExtensionConstStringNamePtr); cdecl;

  { @name editor_help_load_xml_from_utf8_chars
    @since 4.3

    Loads new XML-formatted documentation data in the editor.

    The provided pointer can be immediately freed once the function returns.

    @param p_data A pointer to a UTF-8 encoded C string (null terminated). }
  GDExtensionsInterfaceEditorHelpLoadXmlFromUtf8Chars = procedure(p_data: PAnsiChar); cdecl;

  { @name editor_help_load_xml_from_utf8_chars_and_len
    @since 4.3

    Loads new XML-formatted documentation data in the editor.

    The provided pointer can be immediately freed once the function returns.

    @param p_data A pointer to a UTF-8 encoded C string.
    @param p_size The number of bytes (not code units). }
  GDExtensionsInterfaceEditorHelpLoadXmlFromUtf8CharsAndLen = procedure(p_data: PAnsiChar; p_size: GDExtensionInt); cdecl;

  { @name editor_register_get_classes_used_callback
    @since 4.5

    Registers a callback that Godot can call to get the list of all classes (from ClassDB) that may be used by the calling GDExtension.

    This is used by the editor to generate a build profile (in "Tools" > "Engine Compilation Configuration Editor..." > "Detect from project"),
    in order to recompile Godot with only the classes used.
    In the provided callback, the GDExtension should provide the list of classes that _may_ be used statically, thus the time of invocation shouldn't matter.
    If a GDExtension doesn't register a callback, Godot will assume that it could be using any classes.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_callback The callback to retrieve the list of classes used. }
  GDExtensionInterfaceEditorRegisterGetClassesUsedCallback = procedure(p_library: GDExtensionClassLibraryPtr; p_callback: GDExtensionEditorGetClassesUsedCallback); cdecl;

  { @name register_main_loop_callbacks
    @since 4.5

    Registers callbacks to be called at different phases of the main loop.

    @param p_library A pointer the library received by the GDExtension's entry point function.
    @param p_callbacks A pointer to the structure that contains the callbacks. }
  GDExtensionInterfaceRegisterMainLoopCallbacks = procedure(p_library: GDExtensionClassLibraryPtr; p_callbacks: PGDExtensionMainLoopCallbacks); cdecl;

implementation

end.
