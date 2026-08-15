if os.getenv("LOVE2D_TOOLS") then pcall(require, "_love2d_tools_bridge") end
--{
-- sorry,I want to make coding easy.
-- so,this is "easylove".
----------------------------------------------------------------------------------------------------------------------------------
---@diagnostic disable-next-line: undefined-global
----------------------------------------------------------------------------------------------------------------------------------
love = love  -- love is love!
key = key --key is key
-- ⬆️这看起来挺无厘头的，但这是为了让 IDE 不报警告。--------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
L = love
G = love.graphics
K= love.keyboard
W= love.window
M = math

----------------------------------------------------------------------------------------------------------------------------------
--some useful function ------------------------------------------------------------------------------------------------------
function L.add(x,y)
    return x+y --比正常写法要稍微简单一点的加法。
    --另外，如果想写减法，把另一个形参设为负数即可
end

function L.mul(x,y)
    local r=0
    for i=1,y,1 do
       r=r+x
--这个和上面那个同理(我为什么要把注释写在 for 循环里面？
--想要进行除法运算，就把形参改成一个分数，分号即为除号。
    end
    return r
end

-- 字体缓存
L._fonts = L._fonts or {}

function L.getFont(size)
    if not L._fonts[size] then
        L._fonts[size] = love.graphics.newFont(size)
    end
    return L._fonts[size]
end

function L.Eprint(str, x, y, size, limit,r,g,b,alpha)
    -- 参数默认值处理
    x = x or 0
    y = y or 0
    if r == nil then r = 1 end
    if g == nil then g = 1 end
    if b == nil then b = 1 end
    if alpha == nil then alpha = 1 end
    if size == nil then size = 15 end
    if limit == nil or limit == " " then limit = G.getWidth() end
    if str == nil or str == " " then str = "idiot, you forgot to input a string" end
    
    -- 设置字体（使用缓存的字体）
    love.graphics.setFont(L.getFont(size))
    
    -- 判断是否要水平居中
    local align = (x == "center") and "center" or "left"
    local printX = (x == "center") and 0 or (type(x) == "number" and x or 0)
    
    local printY
    if y == "center" then
        -- 垂直居中需要计算
        local font = L.getFont(size)
        local _, lines = font:getWrap(str, limit)
        local totalHeight = #lines * font:getHeight()
        printY = (G.getHeight() - totalHeight) / 2
    else
        printY = type(y) == "number" and y or 0
    end
    
    -- 用 printf 或者 print
    if align == "center" then
        G.setColor(r,g,b,alpha)
        love.graphics.printf(str, printX, printY, limit, align)
        G.setColor(1,1,1,1)
    else
        
        G.setColor(r,g,b,alpha)
        love.graphics.print(str, printX, printY)
        G.setColor(1,1,1,1)
    end
end
local Big = require("core.bignum")
-----------------------------------------------------------------------------------------------------------------------------
--}
function love.load()
    -- 递增测试
    -- 这是一个love2d的递增测试，只有lua打不开。
    lay_add = 0
    mul_add = 0
    num_add = 1
    lay = 0
    mul = 0
    num = 0
    sign = 1
    menuselect = 1
end

function love.update(dt)
    if menuselect==0 then
        menuselect = 1
    end
    if menuselect==4 then
        menuselect=3
    end
    number = {lay,mul,num,sign} 
    num = num+num_add
    mul = mul+mul_add
    lay = lay+lay_add
    
end
function love.keypressed(key)
    if key == "w" then
        menuselect = menuselect +1 
    end
    if key == "s" then
        menuselect = menuselect -1
    end
    if key == "z" then
        if menuselect == 1 then
            lay_add = lay_add + 1
        elseif menuselect==2 then
            mul_add = mul_add + 1
        elseif menuselect==3 then
            num_add = num_add + 1
        end
    end
    if key == "x" then
        if menuselect == 1 then
            lay_add = lay_add + -1
        elseif menuselect==2 then
            mul_add = mul_add + -1
        elseif menuselect==3 then
            num_add = num_add + -1
        end
    end
    if key == "c" then
        if key == "c" then
            sign = -sign  -- 直接取反
        end
    end
end
function love.draw()
    G.print("lay_add:"..lay_add, 0, 20)
    G.print("mul_add:"..mul_add, 0, 40)
    G.print("num_add:"..num_add, 0, 60)
    G.print("memu:"..menuselect, 0, 80)
    G.print("sign:".. sign,0,100)
    G.print(Big.number(number),0, 120)
end