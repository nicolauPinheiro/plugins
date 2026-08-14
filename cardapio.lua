-- @name: Cardapio
-- @commands: cardapio
-- @global: false

function on_command(msg)
    bot.reply(msg.chat, "Comando cardapio funcionando!", msg.id, msg.sender)
end
