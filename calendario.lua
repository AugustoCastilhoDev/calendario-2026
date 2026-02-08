-- Lista de feriados nacionais em 2026
local feriados = {
    ["2026-01-01"] = "Confraternização Universal",
    ["2026-02-16"] = "Carnaval",
    ["2026-02-17"] = "Carnaval",
    ["2026-04-03"] = "Sexta-feira Santa",
    ["2026-04-21"] = "Tiradentes",
    ["2026-05-01"] = "Dia do Trabalho",
    ["2026-06-04"] = "Corpus Christi",
    ["2026-09-07"] = "Independência do Brasil",
    ["2026-10-12"] = "Nossa Senhora Aparecida",
    ["2026-11-02"] = "Finados",
    ["2026-11-15"] = "Proclamação da República",
    ["2026-12-25"] = "Natal"
}

-- Função para gerar calendário em HTML
local function gerarCalendarioHTML(mes, ano)
    local primeiroDia = os.time{year=ano, month=mes, day=1}
    local diaSemana = tonumber(os.date("%w", primeiroDia)) -- 0 = domingo
    local diasNoMes = tonumber(os.date("%d", os.time{year=ano, month=mes+1, day=0}))
    local nomeMes = os.date("%B", primeiroDia)

    local html = "<div class='mes'>\n"
    html = html .. "<h2>" .. nomeMes .. " " .. ano .. "</h2>\n"
    html = html .. "<table>\n"
    html = html .. "<tr><th>Dom</th><th>Seg</th><th>Ter</th><th>Qua</th><th>Qui</th><th>Sex</th><th>Sáb</th></tr>\n<tr>"

    -- Espaços antes do primeiro dia
    for i = 1, diaSemana do
        html = html .. "<td></td>"
    end

    -- Dias do mês
    local feriadosMes = {}
    for dia = 1, diasNoMes do
        local dataStr = string.format("%04d-%02d-%02d", ano, mes, dia)
        local classe = ""
        if diaSemana == 0 or diaSemana == 6 then
            classe = " class='fimsemana'"
        end
        if feriados[dataStr] then
            classe = " class='feriado'"
            table.insert(feriadosMes, dia .. " - " .. feriados[dataStr])
        end
        html = html .. "<td" .. classe .. ">" .. dia .. "</td>"
        diaSemana = diaSemana + 1
        if diaSemana == 7 then
            diaSemana = 0
            html = html .. "</tr>\n<tr>"
        end
    end

    html = html .. "</tr>\n</table>\n"

    -- Legenda de feriados do mês
    if #feriadosMes > 0 then
        html = html .. "<p><strong>Feriados:</strong><br>"
        for _, f in ipairs(feriadosMes) do
            html = html .. f .. "<br>"
        end
        html = html .. "</p>\n"
    end

    html = html .. "</div>\n"
    return html
end

-- Função para gerar o ano inteiro em layout de 3 colunas
local function gerarAnoHTML(ano)
    local html = [[
<html>
<head>
<title>Calendário ]] .. ano .. [[</title>
<style>
body {
    font-family: Arial, sans-serif;
    margin: 20px;
    background: #f4f4f9;
    color: #333;
}
h1 {
    text-align: center;
    color: #444;
}
.container {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
}
.mes {
    width: 32%;
    margin-bottom: 20px;
    background: #fff;
    padding: 10px;
    box-shadow: 0 0 5px rgba(0,0,0,0.1);
}
h2 {
    text-align: center;
    color: #2c3e50;
}
table {
    border-collapse: collapse;
    width: 100%;
    background: #fff;
}
th {
    background: #3498db;
    color: white;
    padding: 5px;
    text-align: center;
}
td {
    border: 1px solid #ccc;
    text-align: center;
    padding: 8px;
    height: 30px;
}
td.fimsemana {
    background: #ecf0f1;
    color: #e74c3c;
    font-weight: bold;
}
td.feriado {
    background: #2ecc71;
    color: white;
    font-weight: bold;
}
p {
    font-size: 12px;
    margin-top: 5px;
}
</style>
</head>
<body>
<h1>Calendário de ]] .. ano .. [[</h1>
<div class="container">
]]

    for mes = 1, 12 do
        html = html .. gerarCalendarioHTML(mes, ano)
    end

    html = html .. "</div></body></html>"
    return html
end

-- Programa principal
print("Digite o ano que deseja visualizar (ex: 2026): ")
local ano = tonumber(io.read())
local conteudo = gerarAnoHTML(ano)

-- Salva em arquivo HTML
local arquivo = io.open("calendario.html", "w")
arquivo:write(conteudo)
arquivo:close()

print("Calendário em layout de 3 colunas gerado em 'calendario.html'. Abra no navegador para visualizar.")