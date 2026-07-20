local _, ns = ...

local L = {
    CHAT_PREFIX = "Wrong Spec Alert:",
    USAGE = "%s: use /wsa",
    WARN_MESSAGE = "Wrong spec: %s is %s, you are %s",
}

local locales = {
    enGB = {},
    deDE = {
        CHAT_PREFIX = "Falsche Spezialisierungswarnung:",
        USAGE = "%s: benutze /wsa",
        WARN_MESSAGE = "Falsche Spezialisierung: %s ist %s, du bist %s",
    },
    esES = {
        CHAT_PREFIX = "Alerta de especialización incorrecta:",
        USAGE = "%s: usa /wsa",
        WARN_MESSAGE = "Especialización incorrecta: %s es %s, tú eres %s",
    },
    esMX = {
        CHAT_PREFIX = "Alerta de especialización incorrecta:",
        USAGE = "%s: usa /wsa",
        WARN_MESSAGE = "Especialización incorrecta: %s es %s, tú eres %s",
    },
    frFR = {
        CHAT_PREFIX = "Alerte mauvaise spécialisation :",
        USAGE = "%s : utilisez /wsa",
        WARN_MESSAGE = "Mauvaise spécialisation : %s est %s, vous êtes %s",
    },
    itIT = {
        CHAT_PREFIX = "Avviso specializzazione errata:",
        USAGE = "%s: usa /wsa",
        WARN_MESSAGE = "Specializzazione errata: %s è %s, tu sei %s",
    },
    ptBR = {
        CHAT_PREFIX = "Alerta de especialização errada:",
        USAGE = "%s: use /wsa",
        WARN_MESSAGE = "Especialização errada: %s é %s, você está como %s",
    },
    ruRU = {
        CHAT_PREFIX = "Оповещение о неверной специализации:",
        USAGE = "%s: используйте /wsa",
        WARN_MESSAGE = "Неверная специализация: %s — %s, вы — %s",
    },
    koKR = {
        CHAT_PREFIX = "잘못된 전문화 경고:",
        USAGE = "%s: /wsa 사용",
        WARN_MESSAGE = "잘못된 전문화: %s - %s, 당신은 %s입니다",
    },
    zhCN = {
        CHAT_PREFIX = "专精错误警报：",
        USAGE = "%s：使用 /wsa",
        WARN_MESSAGE = "专精错误：%s 是 %s，你是 %s",
    },
    zhTW = {
        CHAT_PREFIX = "專精錯誤警報：",
        USAGE = "%s：使用 /wsa",
        WARN_MESSAGE = "專精錯誤：%s 是 %s，你是 %s",
    },
}

for key, value in pairs(locales[GetLocale()] or {}) do
    L[key] = value
end

ns.L = L
