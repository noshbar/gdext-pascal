{ Originally in C from: https://github.com/gilzoide/hello-gdextension/blob/main/1.hello-c/hello-gdextension.c }

library hello_world;

{$MODE objfpc}{$H+}
{$UNITPATH ../../}

uses gdextension_interface;


type
    TString = Record
        godot_data_dont_touch_this : array [0..sizeof(Pointer)-1] of byte;
    end;

    TStringName = Record
        godot_data_dont_touch_this : array [0..sizeof(Pointer)-1] of byte;
    end;

    TVariant = Record
        godot_data_dont_touch_this : array [0..23] of byte;
    end;


// GDExtension interface function pointers
var
    string_new_with_utf8_chars : GDExtensionInterfaceStringNewWithUtf8Chars;
    variant_get_ptr_constructor : GDExtensionInterfaceVariantGetPtrConstructor;
    variant_get_ptr_destructor : GDExtensionInterfaceVariantGetPtrDestructor;
    get_variant_from_type_constructor : GDExtensionInterfaceGetVariantFromTypeConstructor;
    variant_get_ptr_utility_function : GDExtensionInterfaceVariantGetPtrUtilityFunction;
    variant_destroy : GDExtensionInterfaceVariantDestroy;
    // Godot API function pointers
    construct_StringName_from_String : GDExtensionPtrConstructor;
    construct_Variant_from_String : GDExtensionVariantFromTypeConstructorFunc;
    destroy_String : GDExtensionPtrDestructor;
    destroy_StringName : GDExtensionPtrDestructor;

    // here is our global "print" StringName
    print_StringName : TStringName;
    // and here is our global "print" function
    print_function : GDExtensionPtrUtilityFunction;


function construct_StringName_from_cstring(text : PChar) : TStringName; cdecl;
var
    _string : TString;
    constructor_arguments : array[0..0] of GDExtensionConstTypePtr;
    string_name : TStringName;
begin
    // 1. Construct a String from the C string
    string_new_with_utf8_chars(@_string, text);
    // 2. Construct a StringName from the String
    constructor_arguments[0] := @_string;
    construct_StringName_from_String(@string_name, constructor_arguments);

    // 3. Destroy the String, since it's not needed anymore
    destroy_String(@_string);

    construct_StringName_from_cstring := string_name;
end;

procedure print(text : PChar); cdecl;
var
    _string : TString;
    arg1 : TVariant;
    args : array [0..0] of GDExtensionConstVariantPtr;
begin
    // 1. Construct a String from the C string
    string_new_with_utf8_chars(@_string, text);

    // 2. Construct a Variant from the String
    construct_Variant_from_String(@arg1, @_string);

    // 3. Call the utility function
    // Since it's a void function, use "NULL" for the return pointer
    args[0] := @arg1;
    print_function(nil, args, 1);

    // 4. Clean up resources that are no longer needed
    variant_destroy(@arg1);
    destroy_String(@_string);
end;

procedure initialize(userdata : Pointer; p_level : GDExtensionInitializationLevel); cdecl;
begin
    if (p_level <> GDEXTENSION_INITIALIZATION_SCENE) then
    begin
        exit;
    end;

    // StringName constructor at index 2 is the one that receives String
    // You can find this information in `extension_api.json` file
    construct_StringName_from_String := variant_get_ptr_constructor(GDEXTENSION_VARIANT_TYPE_STRING_NAME, 2);
    construct_Variant_from_String := get_variant_from_type_constructor(GDEXTENSION_VARIANT_TYPE_STRING);
    destroy_String := variant_get_ptr_destructor(GDEXTENSION_VARIANT_TYPE_STRING);
    destroy_StringName := variant_get_ptr_destructor(GDEXTENSION_VARIANT_TYPE_STRING_NAME);

    // Initialize "print" StringName
    print_StringName := construct_StringName_from_cstring('print');
    // then fetch the "print" function pointer
    print_function := variant_get_ptr_utility_function(@print_StringName, 2648703342);

    print('Hello GDExtension from Pascal!');
end;

procedure deinitialize(userdata : Pointer; p_level : GDExtensionInitializationLevel); cdecl;
begin
    if (p_level <> GDEXTENSION_INITIALIZATION_SCENE) then
    begin
        exit;
    end;

    print('Goodbye GDExtension from Pascal!');

    // Destroy "print" StringName
    destroy_StringName(@print_StringName);
end;

function hello_extension_entry(p_get_proc_address : GDExtensionInterfaceGetProcAddress; p_library : GDExtensionClassLibraryPtr; var r_initialization : GDExtensionInitialization) : GDExtensionBool; cdecl;
begin
    r_initialization.initialize := @initialize;
    r_initialization.deinitialize := @deinitialize;
    // save the GDExtension API function pointers globally
    string_new_with_utf8_chars := GDExtensionInterfaceStringNewWithUtf8Chars(p_get_proc_address('string_new_with_utf8_chars'));
    variant_get_ptr_constructor := GDExtensionInterfaceVariantGetPtrConstructor(p_get_proc_address('variant_get_ptr_constructor'));
    variant_get_ptr_destructor := GDExtensionInterfaceVariantGetPtrDestructor(p_get_proc_address('variant_get_ptr_destructor'));
    get_variant_from_type_constructor := GDExtensionInterfaceGetVariantFromTypeConstructor(p_get_proc_address('get_variant_from_type_constructor'));
    variant_get_ptr_utility_function := GDExtensionInterfaceVariantGetPtrUtilityFunction(p_get_proc_address('variant_get_ptr_utility_function'));
    variant_destroy := GDExtensionInterfaceVariantDestroy(p_get_proc_address('variant_destroy'));
    Result := 1;
end;

exports
    hello_extension_entry;

begin
end.
