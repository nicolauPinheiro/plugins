-- @name: Cardapio
-- @commands: cardapio
-- @global: false

local CARDAPIO_URL = "https://questaocerta.com.br/cardapio/cardapio.jpeg"

function on_command(msg)

    local arquivo = bot.temp_file(".jpg")

    local sucesso, erro, mimetype, filename = bot.download_file(
        CARDAPIO_URL,
        arquivo
    )

    if not sucesso then
        bot.reply(
            msg.chat,
            "Erro ao baixar o cardapio.",
            msg.id,
            msg.sender
        )

        bot.log_error("Erro ao baixar cardapio: " .. tostring(erro))
        return
    end

    local enviado, erro_envio = bot.send_media(
        msg.chat,
        arquivo,
        "image"
    )

    if not enviado then
        bot.reply(
            msg.chat,
            "Erro ao enviar o cardapio.",
            msg.id,
            msg.sender
        )

        bot.log_error("Erro ao enviar cardapio: " .. tostring(erro_envio))
        return
    end

    bot.delete_file(arquivo)
end
