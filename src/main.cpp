#include <devkit/io/window.h> 
#include <devkit/gfx/frame_buffer.h>

int main()
{
    dk::io::Window window;
    window.open();

    while (window.isOpen())
    {
        const auto& frame = window.beginFrame();
        dk::gfx::backBuffer().clear(dk::gfx::Clear::Color, dk::colors::aqua);

        window.endFrame();
    }
}
