-- by NaNe308
-- I hate NaN
-- I'm sorry
-- NaN is in everywhere
-- And my name is "NaN"e308 and it's fxxking overflowing!!!!!!!!
-- 这个大数库只能用table，并且显示层和实际层是分开的，因为作者是傻逼没办法
-- 每个数字作为一个table，然后只对这个table进行处理，显示的时候就只用那个number(),就中了,像那些js的库可以用字符串来表示，那种我真的学不来,我是傻逼，我是傻逼，我是傻逼
-- 而且我懒
-- 我要写一个能用的库
-- 能用就行
-- Not a Number,Is a Char,Is a 1/0,Is a sqrt(-1)
-- 我不知道为什么4个数字的table会被傻逼VSCode显示成颜色，然后一划整个函数就毁了
-- 在某些地方返回字符串并不会有错误,因为返回字符串的时候本身就出错了,不返回table是因为作者脑子有问题
-- number()函数有死循环问题,但是我知道一方面是我懒,第二个方面，这个地方的死循环只有在形参c = inf or NaN才会出现，而这不是出问题了吗？
-- 关于精度问题，那我问你，ee1000000+1 = ?
local Big = {}
Big.__index = Big

-- 科学计数法
function Big.scinumber(a)
    if math.abs(a) <= 10000 then return tostring(a) end
    local s = tostring(a)
    local exp = #s - 1
    local manti = s:sub(1,1) .. "." .. s:sub(2, math.min(#s, 6))
    return manti .. "e" .. exp
end

-- 渲染成字符串
function Big.number(t)
    local a, b, c, s = t[1], t[2], t[3], t[4]
    if s == nil then s = 1 end
    if s ~= 1 and s ~= -1 then
        return "NaNe308"
    end
    while c >= 10 do
        c = c / 10
        b = b + 1
    end
    while b >= 10^15 and b ~= 0 do
        b = math.log(b, 10)
        a = a + 1
    end
    if a == 0 and b <= 7 then
        return tostring((c * 10^b) * s)
    elseif a == 0 and b > 7 then
        return tostring(s * c) .. "e" .. Big.scinumber(b)
    end
    if a <= 4 then
        return tostring(c) .. string.rep("e", a) .. Big.scinumber(b)
    elseif a >= 5 and a <= 7 then
        return string.rep("e", a) .. Big.scinumber(b)
    else
        return tostring(s * c) .. "(e^" .. Big.scinumber(a) .. ")" .. Big.scinumber(b)
    end
end

-- 创建数字
function Big.num(a, b, c, s)
    return {a or 0, b or 0, c or 1, s or 1}
end

-- 加法
function Big.add(x, y)
    local lay, mul, num, sig = x[1], x[2], x[3], x[4]
    local l, m, n, s = y[1], y[2], y[3], y[4]
    
    if lay ~= l then
        if lay > l then
            return {lay, mul, num, sig}
        else
            return {l, m, n, s}
        end
    end
    
    if mul ~= m then
        if mul - 100 >= m then
            return {lay, mul, num, sig}
        elseif m - 100 >= mul then
            return {l, m, n, s}
        elseif mul - 100 <= m then
            local cha = mul - m
            n = n / 10^cha
            m = mul
        elseif m - 100 <= mul then
            local cha = m - mul
            num = num / 10^cha
            mul = m
        end
    end
    
    if m == mul then
        local result = num * sig + n * s
        if result >= 0 then
            return {lay, mul, result, 1}
        else
            return {lay, mul, -result, -1}
        end
    end
end

-- 减法
function Big.sub(x, y)
    local lay, mul, num, sig = x[1], x[2], x[3], x[4]
    local l, m, n, s = y[1], y[2], y[3], y[4]
    
    if lay ~= l then
        if lay > l then
            return {lay, mul, num, sig}
        else
            return {l, m, n, s}
        end
    end
    
    if mul ~= m then
        if mul - 100 >= m then
            return {lay, mul, num, sig}
        elseif m - 100 >= mul then
            return {l, m, n, s}
        elseif mul - 100 <= m then
            local cha = mul - m
            n = n / 10^cha
            m = mul
        elseif m - 100 <= mul then
            local cha = m - mul
            num = num / 10^cha
            mul = m
        end
    end
    
    if m == mul then
        local result = num * sig - n * s
        if result >= 0 then
            return {lay, mul, result, 1}
        else
            return {lay, mul, -result, -1}
        end
    end
end

-- 乘法
function Big.mul(x, y)
    local lay, mul, num, sig = x[1], x[2], x[3], x[4]
    local l, m, n, s = y[1], y[2], y[3], y[4]
    
    if lay > l then
        return {lay, mul, num, sig * s}
    elseif l > lay then
        return {l, m, n, s * sig}
    end
    return {lay, mul + m, num * n, sig * s}
end

-- 除法
function Big.div(x, y)
    local lay, mul, num, sig = x[1], x[2], x[3], x[4]
    local l, m, n, s = y[1], y[2], y[3], y[4]
    
    if n == 0 then return "NaNe308" end
    if lay > l then
        return {lay, mul, num, sig}
    elseif l > lay then
        return {l, m, n, s}
    end
    return {lay, mul - m, num / n, sig * s}
end

-- 乘方
function Big.pow(x, y)
    local lay, mul, num, sig = x[1], x[2], x[3], x[4]
    local l, m, n, s = y[1], y[2], y[3], y[4]
    
    -- 0次方 = 1
    if l == 0 and m == 0 and n == 1 then
        return {0, 0, 1, 1}
    end
    -- 1次方 = 本身
    if l == 0 and m == 0 and n == 1 and s == 1 then
        return {lay, mul, num, sig}
    end
    -- 指数是负数 = 倒数
    if s == -1 then
        local pos = Big.pow(x, {l, m, n, 1})
        return Big.div({0, 0, 1, 1}, pos)
    end
    -- 指数是普通数字 (l=0, m<=7)
    if l == 0 and m <= 7 then
        local exp = n * (10^m)
        if exp == 0 then return {0, 0, 1, 1} end
        if exp == 1 then return {lay, mul, num, sig} end
        
        local result = {0, 0, 1, 1}
        local base = {lay, mul, num, sig}
        while exp > 0 do
            if exp % 2 == 1 then
                result = Big.mul(result, base)
            end
            base = Big.mul(base, base)
            exp = math.floor(exp / 2)
        end
        return result
    end
    
    -- 指数很大：近似
    local logA = mul + math.log(num,10)
    local logR = logA * n * (10^m)
    local newMul = math.floor(logR)
    local newNum = 10^(logR - newMul)
    while newNum >= 10 do
        newNum = newNum / 10
        newMul = newMul + 1
    end
    return {math.max(lay, l) + 1, newMul, newNum, sig * s}
end
function comp(x, y)
    local lay, mul, num, sig = x[1], x[2], x[3], x[4]
    local l, m, n, s = y[1], y[2], y[3], y[4]
    if sig ~= s then return sig > s and 1 or -1 end
    if lay ~= l then return lay > l and 1 or -1 end
    if mul ~= m then return mul > m and 1 or -1 end
    if num ~= n then return num > n and 1 or -1 end
    return 0
end
_G.Big = Big
return Big