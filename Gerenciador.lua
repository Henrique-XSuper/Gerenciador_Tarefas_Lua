```lua
-- ====================================================================
--  Gerenciador de Tarefas em Lua ( versão interativa)
-- Permite ao usuário criar e gerenciar tarefas personalizadas.
-- ====================================================================

-- Classe Task 
local Task = {}
Task.__index = Task

function Task:new(func, ...)
    local self = setmetatable({}, Task)
    self.coroutine = coroutine.create(func)
    self.args = {...}
    self.status = "novo"
    return self
end

function Task:run()
    if self.status ~= "morto" then
        local ok, result = coroutine.resume(self.coroutine, table.unpack(self.args))
        self.status = coroutine.status(self.coroutine)
        self.args = {}
        return ok, result
    end
    return false, "Tarefa morta"
end

-- Classe TaskManager 
local TaskManager = {}
TaskManager.__index = TaskManager

function TaskManager:new()
    local self = setmetatable({}, TaskManager)
    self.tasks = {}
    self.next_id = 1
    return self
end

function TaskManager:addTask(func, ...)
    local t = Task:new(func, ...)
    self.tasks[self.next_id] = t
    print("✅ Tarefa adicionada com ID #" .. self.next_id)
    self.next_id = self.next_id + 1
end

function TaskManager:run()
    print("\n Iniciando o gerenciador de tarefas...\n")
    while next(self.tasks) do
        local finished = {}
        for id, task in pairs(self.tasks) do
            local ok, result = task:run()
            if not ok then
                print("⚠️  Erro na tarefa #" .. id .. ": " .. tostring(result))
                table.insert(finished, id)
            elseif task.status == "dead" then
                print("🟢 Tarefa #" .. id .. " concluída: " .. tostring(result or "sem retorno"))
                table.insert(finished, id)
            elseif result then
                print("🔄 Tarefa #" .. id .. " retornou: " .. tostring(result))
            end
        end
        for _, id in ipairs(finished) do
            self.tasks[id] = nil
        end
        os.execute("sleep 0.2") -- pausa leve entre ciclos
    end
    print("\n✅ Todas as tarefas foram concluídas!")
end


-- Funções utilitárias


local function criar_tarefa_personalizada()
    print("\n🧠 Digite o código da função da tarefa (sem 'function' nem 'end'):")
    print("Exemplo: for i=1,3 do coroutine.yield('Passo '..i) end return 'Concluído'")
    io.write("Código: ")
    local codigo = io.read("*line")

    local chunk, erro = load("return function(...) " .. codigo .. " end")
    if not chunk then
        print("❌ Erro ao criar função: " .. erro)
        return nil
    end
    return chunk()
end


-- Execução principal 


local scheduler = TaskManager:new()

print("=== Gerenciador de Tarefas Interativo ===")
while true do
    print("\n1️⃣  Adicionar tarefa")
    print("2️⃣  Executar tarefas")
    print("3️⃣  Sair")
    io.write("Escolha: ")
    local opcao = io.read("*line")

    if opcao == "1" then
        local func = criar_tarefa_personalizada()
        if func then scheduler:addTask(func) end
    elseif opcao == "2" then
        scheduler:run()
    elseif opcao == "3" then
        print("👋 Encerrando programa...")
        break
    else
        print("Opção inválida.")
    end
end

