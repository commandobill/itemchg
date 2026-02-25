addon.name    = 'itemchg'
addon.author  = 'CB'
addon.version = '1.0'
addon.desc    = 'A check to see when items move'

require('common')
local chat = require('chat')

CONTAINERS = {
    {id = 0, name = 'Inventory'},
    {id = 1, name = 'Safe'},
    {id = 2, name = 'Storage'},
    {id = 4, name = 'Locker'},
    {id = 5, name = 'Satchel'},
    {id = 6, name = 'Sack'},
    {id = 7, name = 'Case'},
    {id = 8, name = 'Wardrobe'},
    {id = 9, name = 'Hidden'},
    {id = 10, name = 'Wardrobe2'},
    {id = 11, name = 'Wardrobe3'},
    {id = 12, name = 'Wardrobe4'},
    {id = 13, name = 'Wardrobe5'},
    {id = 14, name = 'Wardrobe6'},
    {id = 15, name = 'Wardrobe7'},
    {id = 16, name = 'Wardrobe8'},
}


-- Capture inbound packets
ashita.events.register('packet_in', 'packet_in_cb', function(e)
    if e.id == 0x01E then
        print(chat.header(addon.name):append(chat.message(string.format('Inventory Change: 0x%02X', e.id))))
    end
end)

-- Capture outbound packets
ashita.events.register('packet_out', 'packet_out_cb', function(e)
    if e.id == 0x28 then
        print(chat.header(addon.name):append(chat.message(string.format('Item Dropped - Update Inventory'))))
    end
    if e.id == 0x29 then
        local srcCont = string.byte(e.data, 9)
        local dstCont = string.byte(e.data, 10)
        print(chat.header(addon.name):append(chat.message(string.format('Move packet → srcCont=%d dstCont=%d', srcCont, dstCont))))
    end
    if e.id == 0x33 then
        print(chat.header(addon.name):append(chat.message(string.format('Trade Complete - Update Inventory'))))
    end
    if e.id == 0x85 then
        print(chat.header(addon.name):append(chat.message(string.format('Item Sold - Update Inventory'))))
    end
    if e.id == 0x50 then
        print(chat.header(addon.name):append(chat.message(string.format('Equipment Changed'))))
    end
    if e.id == 0x3A then
        local containerId = string.byte(e.data, 5)
        local curContainer = CONTAINERS[containerId + 1]
        print(chat.header(addon.name):append(chat.message(string.format('Sort detected. Container ID: %s', curContainer['name']))))
    end
end)
