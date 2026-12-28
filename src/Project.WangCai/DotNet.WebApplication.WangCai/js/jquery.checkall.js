(function ($) {
	$.fn.nCheckAll = function (settings) {
		var defaultSetting = { filter: null, checkButton: false, notCheckButton: false, toggleFun: false };
		var self = $(this);
		$.extend(defaultSetting, settings);
		var selectStr = defaultSetting.filter;
		var flagToggle = true;

		self.each(function () {
			this.checkAll = function (checked) {
				checkAll(checked);
			}
		});

		$(defaultSetting.filter).each(function () {
			this.check = function () {
				setAllCheckBoxState($(this).attr("checked") && isAllChecked(selectStr));
			}
		});

		function checkSub(checked) {
			$(defaultSetting.filter).each(function () {
				if (this.checkAll) this.checkAll(checked);
			});
		}

		function checkSup(checked) {
			self.each(function () {
				if (this.check) this.check();
			});
		}

		function isAllChecked(selectStr) {
			var res = true;
			$(selectStr).each(function () {
				if (!$(this).attr("checked")) {
					res = false;
					return false;
				}
			});
			return res;
		}

		function doToggle(flag) {
			if (defaultSetting.toggleFun) { defaultSetting.toggleFun(flag); flagToggle = !flag; }
		}

		function setAllCheckBoxState(checked) {
			doToggle(checked);
			setChecked(self, checked);
			checkSup(checked);
		}

		function setChecked(item, checked) {
			if (checked) item.attr("checked", true);
			else item.removeAttr("checked");
		}

		function setEventForchkAll(selectStr) {
			self.bind("click", function () {
				this.checkAll($(this).attr("checked"));
			});

			$(selectStr).bind("click", function () {
				this.check();
			});

			setAllCheckBoxState(isAllChecked(selectStr));
		}

		function checkAll(checked) {
			setChecked($(selectStr), checked);
			setAllCheckBoxState(checked);
			checkSub(checked);
		}

		setEventForchkAll(selectStr);

		if (defaultSetting.checkButton) $(defaultSetting.checkButton).bind("click", function (event) {
			event.preventDefault();
			checkAll(flagToggle);
		});

		if (defaultSetting.notCheckButton) $(defaultSetting.notCheckButton).bind("click", function (event) {
			event.preventDefault();
			checkAll(false);
		});
	}
})(jQuery);