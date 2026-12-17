local themes = { }

-- ImGui color indexes shift between ImGui versions, so use the enums Ashita defines. The renamed
-- Tab*/NavHighlight slots point at their 4.30+ replacements.
themes.Elements =
{
    ImGuiCol_Text                  = ImGuiCol_Text;
    ImGuiCol_TextDisabled          = ImGuiCol_TextDisabled;
    ImGuiCol_WindowBg              = ImGuiCol_WindowBg; -- Background of normal windows
    ImGuiCol_ChildBg               = ImGuiCol_ChildBg; -- Background of child windows
    ImGuiCol_PopupBg               = ImGuiCol_PopupBg; -- Background of popups, menus, tooltips windows
    ImGuiCol_Border                = ImGuiCol_Border;
    ImGuiCol_BorderShadow          = ImGuiCol_BorderShadow;
    ImGuiCol_FrameBg               = ImGuiCol_FrameBg; -- Background of checkbox, radio button, plot, slider, text input
    ImGuiCol_FrameBgHovered        = ImGuiCol_FrameBgHovered;
    ImGuiCol_FrameBgActive         = ImGuiCol_FrameBgActive;
    ImGuiCol_TitleBg               = ImGuiCol_TitleBg;
    ImGuiCol_TitleBgActive         = ImGuiCol_TitleBgActive;
    ImGuiCol_TitleBgCollapsed      = ImGuiCol_TitleBgCollapsed;
    ImGuiCol_MenuBarBg             = ImGuiCol_MenuBarBg;
    ImGuiCol_ScrollbarBg           = ImGuiCol_ScrollbarBg;
    ImGuiCol_ScrollbarGrab         = ImGuiCol_ScrollbarGrab;
    ImGuiCol_ScrollbarGrabHovered  = ImGuiCol_ScrollbarGrabHovered;
    ImGuiCol_ScrollbarGrabActive   = ImGuiCol_ScrollbarGrabActive;
    ImGuiCol_CheckMark             = ImGuiCol_CheckMark;
    ImGuiCol_SliderGrab            = ImGuiCol_SliderGrab;
    ImGuiCol_SliderGrabActive      = ImGuiCol_SliderGrabActive;
    ImGuiCol_Button                = ImGuiCol_Button;
    ImGuiCol_ButtonHovered         = ImGuiCol_ButtonHovered;
    ImGuiCol_ButtonActive          = ImGuiCol_ButtonActive;
    ImGuiCol_Header                = ImGuiCol_Header; -- Header* colors are used for CollapsingHeader, TreeNode, Selectable, MenuItem
    ImGuiCol_HeaderHovered         = ImGuiCol_HeaderHovered;
    ImGuiCol_HeaderActive          = ImGuiCol_HeaderActive;
    ImGuiCol_Separator             = ImGuiCol_Separator;
    ImGuiCol_SeparatorHovered      = ImGuiCol_SeparatorHovered;
    ImGuiCol_SeparatorActive       = ImGuiCol_SeparatorActive;
    ImGuiCol_ResizeGrip            = ImGuiCol_ResizeGrip;
    ImGuiCol_ResizeGripHovered     = ImGuiCol_ResizeGripHovered;
    ImGuiCol_ResizeGripActive      = ImGuiCol_ResizeGripActive;
    ImGuiCol_Tab                   = ImGuiCol_Tab;
    ImGuiCol_TabHovered            = ImGuiCol_TabHovered;
    ImGuiCol_TabActive             = ImGuiCol_TabSelected;
    ImGuiCol_TabUnfocused          = ImGuiCol_TabDimmed;
    ImGuiCol_TabUnfocusedActive    = ImGuiCol_TabDimmedSelected;
    ImGuiCol_PlotLines             = ImGuiCol_PlotLines;
    ImGuiCol_PlotLinesHovered      = ImGuiCol_PlotLinesHovered;
    ImGuiCol_PlotHistogram         = ImGuiCol_PlotHistogram;
    ImGuiCol_PlotHistogramHovered  = ImGuiCol_PlotHistogramHovered;
    ImGuiCol_TableHeaderBg         = ImGuiCol_TableHeaderBg; -- Table header background
    ImGuiCol_TableBorderStrong     = ImGuiCol_TableBorderStrong; -- Table outer and header borders (prefer using Alpha=1.0 here)
    ImGuiCol_TableBorderLight      = ImGuiCol_TableBorderLight; -- Table inner borders (prefer using Alpha=1.0 here)
    ImGuiCol_TableRowBg            = ImGuiCol_TableRowBg; -- Table row background (even rows)
    ImGuiCol_TableRowBgAlt         = ImGuiCol_TableRowBgAlt; -- Table row background (odd rows)
    ImGuiCol_TextSelectedBg        = ImGuiCol_TextSelectedBg;
    ImGuiCol_DragDropTarget        = ImGuiCol_DragDropTarget;
    ImGuiCol_NavHighlight          = ImGuiCol_NavCursor; -- Gamepad/keyboard: current highlighted item
    ImGuiCol_NavWindowingHighlight = ImGuiCol_NavWindowingHighlight; -- Highlight window when using CTRL+TAB
    ImGuiCol_NavWindowingDimBg     = ImGuiCol_NavWindowingDimBg; -- Darken/colorize entire screen behind the CTRL+TAB window list, when active
    ImGuiCol_ModalWindowDimBg      = ImGuiCol_ModalWindowDimBg; -- Darken/colorize entire screen behind a modal window, when one is active
}

themes.Default =
{
    ImGuiCol_Text                   = {0.94, 0.94, 0.94, 1.00},
    ImGuiCol_TextDisabled           = {0.94, 0.94, 0.94, 0.29},
    ImGuiCol_WindowBg               = {0.18, 0.20, 0.23, 0.96},
    ImGuiCol_ChildBg                = {0.22, 0.24, 0.27, 0.96},
    ImGuiCol_PopupBg                = {0.05, 0.05, 0.10, 0.90},
    ImGuiCol_Border                 = {0.05, 0.05, 0.10, 0.80},
    ImGuiCol_BorderShadow           = {0.00, 0.00, 0.00, 0.00},
    ImGuiCol_FrameBg                = {0.16, 0.17, 0.20, 1.00},
    ImGuiCol_FrameBgHovered         = {0.14, 0.14, 0.14, 0.78},
    ImGuiCol_FrameBgActive          = {0.12, 0.12, 0.12, 1.00},
    ImGuiCol_TitleBg                = {0.83, 0.33, 0.28, 0.69},
    ImGuiCol_TitleBgActive          = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_TitleBgCollapsed       = {0.83, 0.33, 0.28, 0.50},
    ImGuiCol_MenuBarBg              = {0.12, 0.13, 0.17, 1.00},
    ImGuiCol_ScrollbarBg            = {0.12, 0.13, 0.17, 1.00},
    ImGuiCol_ScrollbarGrab          = {0.83, 0.33, 0.28, 0.69},
    ImGuiCol_ScrollbarGrabHovered   = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_ScrollbarGrabActive    = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_CheckMark              = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_SliderGrab             = {0.83, 0.33, 0.28, 0.69},
    ImGuiCol_SliderGrabActive       = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_Button                 = {0.83, 0.33, 0.28, 0.78},
    ImGuiCol_ButtonHovered          = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_ButtonActive           = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_Header                 = {0.83, 0.33, 0.28, 0.78},
    ImGuiCol_HeaderHovered          = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_HeaderActive           = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_Separator              = {0.43, 0.43, 0.50, 0.50},
    ImGuiCol_SeparatorHovered       = {0.10, 0.40, 0.75, 0.78},
    ImGuiCol_SeparatorActive        = {0.10, 0.40, 0.75, 1.00},
    ImGuiCol_ResizeGrip             = {0.05, 0.05, 0.05, 0.69},
    ImGuiCol_ResizeGripHovered      = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_ResizeGripActive       = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_Tab                    = {0.05, 0.05, 0.05, 0.69},
    ImGuiCol_TabHovered             = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_TabActive              = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_TabUnfocused           = {0.07, 0.10, 0.15, 0.97},
    ImGuiCol_TabUnfocusedActive     = {0.14, 0.26, 0.42, 1.00},
    ImGuiCol_PlotLines              = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_PlotLinesHovered       = {0.81, 0.81, 0.81, 1.00},
    ImGuiCol_PlotHistogram          = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_PlotHistogramHovered   = {0.81, 0.81, 0.81, 1.00},
    ImGuiCol_TableHeaderBg          = {0.05, 0.05, 0.05, 0.69},
    ImGuiCol_TableBorderStrong      = {0.10, 0.10, 0.10, 1.00},
    ImGuiCol_TableBorderLight       = {0.15, 0.15, 0.15, 1.00},
    ImGuiCol_TableRowBg             = {0.00, 0.00, 0.00, 0.00},
    ImGuiCol_TableRowBgAlt          = {1.00, 1.00, 1.00, 0.06},
    ImGuiCol_TextSelectedBg         = {0.83, 0.33, 0.28, 0.50},
    ImGuiCol_DragDropTarget         = {1.00, 1.00, 0.00, 0.90},
    ImGuiCol_NavHighlight           = {1.00, 1.00, 0.00, 1.00},
    ImGuiCol_NavWindowingHighlight  = {0.83, 0.33, 0.28, 1.00},
    ImGuiCol_NavWindowingDimBg      = {0.00, 0.00, 0.00, 0.60},
    ImGuiCol_ModalWindowDimBg       = {0.05, 0.05, 0.05, 0.78},
}

return themes
