require("full-border"):setup()

-- Statusline
function Status:mode()
    local mode = tostring(self._tab.mode):upper()

    local style = self:style()
    return ui.Line {
        ui.Span(th.status.sep_left.open):fg(style.main:bg()):bg(App.bg()),
        ui.Span(" " .. mode .. " "):style(style.main),
        ui.Span(th.status.sep_left.close):fg(style.main:bg()):bg(style.alt:bg()),
    }
end

-- Tabline
function Tabs:redraw()
    if self.height() < 1 then
        return {}
    end

    local style = self:style()
    local lines = {}

    local pos = 0
    local max = math.floor(self:inner_width() / #cx.tabs)
    for i = 1, #cx.tabs do
        local name = ui.truncate(string.format("%d %s", i, cx.tabs[i].name), { max = max })
        if i == cx.tabs.idx then
            if i == 1 then
                lines[#lines + 1] = ui.Line {
                    ui.Span(th.tabs.sep_inner.open):fg(style.active:bg()):bg(App.bg()),
                    ui.Span(name):style(style.active),
                    ui.Span(th.tabs.sep_inner.close):fg(style.active:bg()):bg(style.inactive:bg()),
                }
            elseif i == #cx.tabs then
                lines[#lines + 1] = ui.Line {
                    ui.Span(th.tabs.sep_inner.open):fg(style.active:bg()):bg(style.inactive:bg()),
                    ui.Span(name):style(style.active),
                    ui.Span(th.tabs.sep_inner.close):fg(style.active:bg()):bg(App.bg()),
                }
            else
                lines[#lines + 1] = ui.Line {
                    ui.Span(th.tabs.sep_inner.open):fg(style.active:bg()):bg(style.inactive:bg()),
                    ui.Span(name):style(style.active),
                    ui.Span(th.tabs.sep_inner.close):fg(style.active:bg()):bg(style.inactive:bg()),
                }
            end
        else
            if i == 1 then
                lines[#lines + 1] = ui.Line {
                    ui.Span(th.tabs.sep_inner.open):fg(style.inactive:bg()):bg(App.bg()),
                    ui.Span(name):style(style.inactive),
                    ui.Span(th.tabs.sep_inner.close):fg(style.inactive:bg()):bg(style.inactive:bg()),
                }
            elseif i == #cx.tabs then
                lines[#lines + 1] = ui.Line {
                    ui.Span(th.tabs.sep_inner.open):fg(style.inactive:bg()):bg(style.inactive:bg()),
                    ui.Span(name):style(style.inactive),
                    ui.Span(th.tabs.sep_inner.close):fg(style.inactive:bg()):bg(App.bg()),
                }
            else
                lines[#lines + 1] = ui.Line {
                    ui.Span(th.tabs.sep_inner.open):fg(style.inactive:bg()):bg(style.inactive:bg()),
                    ui.Span(name):style(style.inactive),
                    ui.Span(th.tabs.sep_inner.close):fg(style.inactive:bg()):bg(style.inactive:bg()),
                }
            end
        end
        self._offsets[i], pos = pos, pos + lines[#lines]:width()
    end

    return ui.Line(lines):area(self._area)
end

-- Header
function Header:redraw()
    return {}
end

function Root.layout(self)
    self._chunks = ui.Layout()
        :direction(ui.Layout.VERTICAL)
        :constraints({
            ui.Constraint.Length(0),
            ui.Constraint.Length(Tabs.height()),
            ui.Constraint.Fill(1),
            ui.Constraint.Length(1),
        })
        :split(self._area)
end
