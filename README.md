# Pascal port of the GDExtension interface

## Quickstart

On Linux:

1. Install FreePascal
2. Download and unzip this source
3. Open a terminal in the folder and navigate to the `Examples/HelloWorld` folder
4. Run `fpc hello_world.pas`
5. Copy the resulting `libhello_world.so` to a folder in your Godot project named `bin`
6. Copy `hello_world.gdextension` to the root of your Godot project

Layout on disk should look like:
```
Godot Project Folder/
    -> bin/
        -> libhello_world.so
    -> hello_world.gdextension
    -> <the rest of your project files>
```

Now when you run and close Godot, you should see a message saying `Hello GDExtension from Pascal!`.

If you don't see it, or you're struggling to see if things work, then you can litter your code with debug `writeln('debug');` statements and run Godot in headless mode to see them (e.g., `godot --headless project.godot
`)

## Why?

I have a history of porting things to Pascal in order to run away from real life for 2 decades (Chipmunk physics engine, Renderman API, etc.), why stop now?!

## Next steps

Actually implement something visual inside the project
