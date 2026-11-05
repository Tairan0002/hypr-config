-- Базовый Lua-конфиг для Hyprland

-- Мониторы (автоопределение)
vim.g.hyprland_config = {
    monitor = {
        ",preferred,auto,1"
    },
    
    -- Переменные
    ["$terminal"] = "kitty",
    ["$menu"] = "rofi -show drun",
    ["$mainMod"] = "SUPER",

    -- Автозапуск при старте
    exec_once = {
        "waybar &"
    },

    -- Настройки ввода и раскладки (English / Русский по Alt+Shift)
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
    },

    -- Горячие клавиши
    bind = {
        "$mainMod, Q, exec, $terminal",
        "$mainMod, C, killactive",
        "$mainMod, M, exit",
        "$mainMod, R, exec, $menu",
        "$mainMod, V, togglefloating",
        
        -- Перемещение фокуса стрелками
        "$mainMod, left, movefocus, l",
        "$mainMod, right, movefocus, r",
        "$mainMod, up, movefocus, u",
        "$mainMod, down, movefocus, d",
    }
}
