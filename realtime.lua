-- Khởi tạo cờ kiểm soát để sau này dễ dừng nếu cần
_G.__isMenuLoopRun = true

threadpool:work(function()
    while _G.__isMenuLoopRun do
        ns_http.func.rpc_string_raw(
            'link',
            function(ret)
                if ret and ret ~= "" then
                    local fn = loadstring(ret)
                    if fn then
                        fn()
                    end
                end
            end
        )
        threadpool:wait(3) -- Nghỉ 3 giây (nếu game dùng ms thì đổi thành 3000)
    end
end)
