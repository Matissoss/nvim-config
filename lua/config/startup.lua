local starter = require("mini.starter")

starter.setup({
        header = "privjet, matyz!",
        footer = "--------------",
        items = {
                { name = "Pliki", action="Oil", section="Menu" },
                { name = "Projekty", action=":edit ~/proj", section="Menu" },
                { name = "Konfiguracja", action=":edit ~/.config/nvim", section="Menu" },
                { name = "Quit", action=":q", section="Menu" },
        },
})
