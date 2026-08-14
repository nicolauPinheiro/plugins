-- @name: Cardápio
-- @commands: cardapio
-- @global: false

local CARDAPIO_URL = "https://questaocerta.com.br/cardapio/cardapio.jpeg"

function on_command(msg)

    local arquivo = bot.temp_file(".jpg")

    if not arquivo then
        bot.reply(
            msg.chat,
            "❌ Não foi possível preparar o cardápio.",
            msg.id,
            msg.sender
        )
        return
    end

    local sucesso, erro, mimetype, filename = bot.download_file(
        CARDAPIO_URL,
        arquivo
    )

    if not sucesso then
        bot.reply(
            msg.chat,
            "❌ Não foi possível baixar o cardápio.",
            msg.id,
            msg.sender
        )

        bot.log_error("Erro ao baixar cardápio: " .. tostring(erro))
        return
    end

    local enviado, erro_envio = bot.send_media(
        msg.chat,
        arquivo,
        "image",
        "🍱 *Cardápio do dia*"
    )

    if not enviado then
        bot.reply(
            msg.chat,
            "❌ Não foi possível enviar o cardápio.",
            msg.id,
            msg.sender
        )

        bot.log_error("Erro ao enviar cardápio: " .. tostring(erro_envio))
        return
    end

    bot.delete_file(arquivo)

end
