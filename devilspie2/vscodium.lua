if (get_window_class() == "Codium" or get_window_class() == "codium" or get_window_name() == "codium") then
    debug_print("Maximierung VSCodium...");
    set_window_geometry(0, 0, 2560, 1440);
    maximize();
    undecorate_window();
end
