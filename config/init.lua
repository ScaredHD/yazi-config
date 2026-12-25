function Tab:layout()
	-- 终端字体高宽比通常大于 2:1（约 2.2~2.4），全屏时 w/h 约 3.5~4.5，左右半屏时约 1.8~2.3
	if self._area.w >= self._area.h * 3 then
		-- 宽窗口：水平三栏（对应 yazi.toml 的 [1, 3, 4]）
		self._chunks = ui.Layout()
			:direction(ui.Layout.HORIZONTAL)
			:constraints({
				ui.Constraint.Ratio(1, 8),
				ui.Constraint.Ratio(3, 8),
				ui.Constraint.Ratio(4, 8),
			})
			:split(self._area)
	else
		-- 窄窗口：上下布局，预览放到下面
		local vertical = ui.Layout()
			:direction(ui.Layout.VERTICAL)
			:constraints({
				ui.Constraint.Ratio(1, 2), -- 上半部分：目录区
				ui.Constraint.Ratio(1, 2), -- 下半部分：预览区
			})
			:split(self._area)

		-- 上半部分再拆为“父目录 + 当前目录”
		local top = ui.Layout()
			:direction(ui.Layout.HORIZONTAL)
			:constraints({
				ui.Constraint.Ratio(1, 4),
				ui.Constraint.Ratio(3, 4),
			})
			:split(vertical[1])

		-- Yazi 固定按 { 父目录, 当前目录, 预览 } 的顺序读取 _chunks
		self._chunks = { top[1], top[2], vertical[2] }
	end
end
