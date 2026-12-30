/*!
 * ZUI: 标签页管理器 - v1.8.1 - 2018-01-18
 * 本地定制版（MainTabs.aspx 加载，2026-12-30 由 zui.tabs.2018.js 更名为 zui.tabs.2027.js）：已适配 ZUI 1.10.0 contextmenu 接口与 jQuery 3.7.1
 * http://zui.sexy
 * GitHub: https://github.com/easysoft/zui.git 
 * Copyright (c) 2018 cnezsoft.com; Licensed MIT
 */

/* ========================================================================
 * ZUI: tabs.js
 * http://zui.sexy
 * ========================================================================
 * Copyright (c) 2017-2018 cnezsoft.com; Licensed MIT
 * ======================================================================== */


(function($) {
    'use strict';

    /**
     * Tab object
     * @param {Object | String} tab
     */
    var Tab = function(tab) {
        var that = this;
        if(typeof tab === 'string') {
            that.url = tab;
        } else if($.isPlainObject(tab)) {
            $.extend(that, tab);
        }
        if(!that.id) {
            that.id = $.zui.uuid();
        }
        if(!that.type) {
            if(that.iframe) {
                that.type = 'iframe';
                that.url = that.url || that.iframe;
            } else if(that.ajax) {
                that.type = 'ajax';
                that.url = that.url || ($.isPlainObject(that.ajax) ? that.ajax.url : that.ajax);
            } else if(that.url) {
                that.type = that.ajax ? 'ajax' : 'iframe';
            } else {
                that.type = 'custom';
            }
        }
        that.createTime = new Date().getTime();
        that.openTime = 0;
        that.onCreate && that.onCreate.call(that);
    };

    Tab.prototype.open = function() {
        var that = this;
        that.openTime = new Date().getTime();
        that.onOpen && that.onOpen.call(that);
    };

    Tab.prototype.close = function() {
        var that = this;
        that.openTime = 0;
        that.loaded = 0;
        that.onClose && that.onClose.call(that);
    };

    Tab.create = function(data) {
        if (data instanceof Tab) {
            return data;
        }
        return new Tab(data);
    };

    var NAME = 'zui.tabs'; // model name
    var DEFAULTS = {
        tabs: [],
        defaultTabIcon: 'icon-window',
        contextMenu: true,
        errorTemplate: '<div class="alert alert-block alert-danger with-icon"><i class="icon-warning-sign"></i><div class="content">{0}</div></div>',
        // messagerOptions: null,
        showMessage: true,
        navTemplate: '<nav class="tabs-navbar"></nav>',
        containerTemplate: '<div class="tabs-container"></div>'
    };

    var LANG = {
        zh_cn: {
            reload: '重新加载',
            close: '关闭当前标签页',
            closeOthers: '关闭其他标签页',
            closeLeft: '关闭左侧标签页',
            closeRight: '关闭右侧标签页',
            closeAll: '关闭所有标签页',
            reopenLast: '恢复上次关闭的标签页',
            errorCannotFetchFromRemote: '无法从远程服务器（{0}）获取内容。'
        },
        zh_tw: {
            reload: '重新加載',
            close: '關閉',
            closeOthers: '關閉其他標籤頁',
            closeLeft: '關閉左側標籤頁',
            closeRight: '關閉右側標籤頁',
            closeAll: '關閉所有',
            reopenLast: '恢復上次關閉的標籤頁',
            errorCannotFetchFromRemote: '無法從遠程服務器（{0}）獲取內容。'
        },
        en: {
            reload: 'Reload',
            close: 'Close',
            closeOthers: 'Close others',
            closeLeft: 'Close left',
            closeRight: 'Close right',
            closeAll: 'Close all',
            reopenLast: 'Reopen last',
            errorCannotFetchFromRemote: 'Cannot fetch data from remote server {0}.'
        }
    };

    // The tabs model class
    var Tabs = function(element, options) {
        var that = this;
        that.name = NAME;
        that.$ = $(element);

        options = that.options = $.extend({}, DEFAULTS, this.$.data(), options);
        var lang   = options.lang || 'zh_cn';
        that.lang  = $.isPlainObject(lang) ? ($.extend(true, {}, LANG[lang.lang || $.zui.clientLang()] || LANG.zh_cn, lang)) : (LANG[lang] || LANG.zh_cn);

        // Initialize here
        var $navbar = that.$.find('.tabs-navbar');
        if (!$navbar.length) {
            $navbar = $(options.navTemplate).appendTo(that.$);
        }
        that.$navbar = $navbar;

        var $nav = $navbar.find('.tabs-nav');
        if (!$nav.length) {
            $nav = $('<ul class="tabs-nav nav nav-tabs"></ul>').appendTo($navbar);
        }
        that.$nav = $nav;

        var $tabs = that.$.find('.tabs-container');
        if (!$tabs.length) {
            $tabs = $(options.containerTemplate).appendTo(that.$);
        }
        that.$tabs = $tabs;

        that.activeTabId = options.defaultTab;
        var tabs = options.tabs || [];
        that.tabs = {};
        $.each(tabs, function(index, item) {
            var tab = Tab.create(item);
            that.tabs[tab.id] = tab;

            if (!that.activeTabId) {
                that.activeTabId = tab.id;
            }

            that.renderTab(tab);
        });
        that.closedTabs = [];
        //无初始标签时不要调用 open(null)，否则会生成一个无标题的幽灵标签
        var activeTab = that.getActiveTab();
        activeTab && that.open(activeTab, false);

        $nav.on('click.' + NAME, '.tab-nav-link', function () {
            var tab = that.getTab($(this).attr('data-id'));
            if (tab) that.open(tab, false);
        }).on('click.' + NAME, '.tab-nav-close', function (e) {
            that.close($(this).closest('.tab-nav-link').attr('data-id'));
            e.stopPropagation();
        }).on('resize.' + NAME, function () {
            that.adjustNavs();
        });

        if (options.contextMenu) {
            // ZUI 1.10.0 的 contextmenu 使用 items(options) 动态生成菜单项，
            // 旧版 itemsCreator 已不再被识别；同时保留 itemsCreator 以兼容旧核心。
            var getContextMenuItems = function (e) {
                var $link = $(e && e.target ? e.target : this).closest('.tab-nav-link');
                var tab = that.getTab($link.attr('data-id'));
                return tab ? that.createMenuItems(tab) : [];
            };
            $nav.contextmenu({
                selector: '.tab-nav-link',
                itemsCreator: function (e) {
                    return getContextMenuItems.call(this, e);
                },
                items: function (opts) {
                    return getContextMenuItems(opts && opts.event);
                },
                onShow: function () {
                    that.$.addClass('tabs-show-contextmenu');
                },
                onHide: function () {
                    that.$.removeClass('tabs-show-contextmenu');
                }
            });
        }
    };

    Tabs.prototype.createMenuItems = function (tab) {
        var that = this;
        if (!tab) return [];
        var lang = that.lang;
        //判断候选导航项中是否存在“可关闭”（非 forbidClose）的标签，避免左侧/右侧只剩禁止关闭标签时菜单仍可点
        var hasClosable = function ($items, excludeId) {
            var found = false;
            $items.each(function () {
                var id = String($(this).attr('data-id'));
                if (excludeId !== undefined && id === String(excludeId)) return;
                var t = that.getTab(id);
                if (t && !t.forbidClose) {
                    found = true;
                    return false;
                }
            });
            return found;
        };
        var $visibleNavs = that.$nav.find('.tab-nav-item:not(.hidden)');
        var $targetNav = that.getTabNav(tab.id);
        var items = [{
            label: lang.reload,
            onClick: function () {
                that.open(tab, true);
            }
        }, '-', {
            label: lang.close,
            disabled: tab.forbidClose,
            onClick: function () {
                that.close(tab.id);
            }
        }, {
            label: lang.closeOthers,
            disabled: !hasClosable($visibleNavs, tab.id),
            onClick: function () {
                that.closeOthers(tab.id);
            }
        }, {
            label: lang.closeLeft,
            disabled: !hasClosable($targetNav.prevAll('.tab-nav-item:not(.hidden)')),
            onClick: function () {
                that.closeLeft(tab.id);
            }
        }, {
            label: lang.closeRight,
            disabled: !hasClosable($targetNav.nextAll('.tab-nav-item:not(.hidden)')),
            onClick: function () {
                that.closeRight(tab.id);
            }
        }, {
            label: lang.closeAll,
            disabled: !hasClosable($visibleNavs),
            onClick: function () {
                that.closeAll();
            }
        }, '-', {
            label: lang.reopenLast,
            disabled: !that.closedTabs.length,
            onClick: function () {
                that.reopen();
            }
        }];
        // ZUI 1.10.0 的 contextmenu 仅对禁用项加灰显样式，点击仍会触发 onClick；移除禁用项回调避免误操作
        $.each(items, function (index, item) {
            if (item && item.disabled) delete item.onClick;
        });
        return items;
    };

    Tabs.prototype.adjustNavs = function (immediately) {
        var that = this;
        if (!immediately) {
            if (that.adjustNavsTimer) {
                clearTimeout(that.adjustNavsTimer);
            }
            that.adjustNavsTimer = setTimeout(function() {
                that.adjustNavs(true);
            }, 50);
            return;
        }
        if (that.adjustNavsTimer) {
            that.adjustNavsTimer = null;
        }
        var $nav = that.$nav;
        var $navItems = $nav.find('.tab-nav-item:not(.hidden)');
        var totalCount = $navItems.length;
        if (!totalCount) {
            return;
        }
        var totalWidth = $nav.width();
        var maxWidth;
        if (totalCount === 1) {
            maxWidth = totalWidth;
        } else {
            maxWidth = Math.floor(totalWidth / totalCount);
            if (maxWidth < 96) {
                maxWidth = Math.floor((totalWidth - 96) / (totalCount - 1));
            }
        }
        maxWidth = Math.max(50, maxWidth);
        $nav.toggleClass('tab-nav-condensed', maxWidth <= 50);
        $navItems.css('max-width', maxWidth);
    };

    Tabs.prototype.renderTab = function(tab, beforeTabId) {
        var that = this;
        var $nav = that.$nav;
        var $tabNav = that.getTabNav(tab.id);
        if (!$tabNav.length) {
            var $a = $('<a class="tab-nav-link"><i class="icon"></i><span class="title"></span><i class="close tab-nav-close" title="' + that.lang.close + '">&times;</i></a>').attr({
                href: '#tabs-item-' + tab.id,
                'data-id': tab.id
            });
            $tabNav = $('<li class="tab-nav-item" data-id="' + tab.id + '" id="tab-nav-item-' + tab.id + '" />').append($a).appendTo(that.$nav);
            if (beforeTabId) {
                var $before$nav = that.getTabNav(beforeTabId);
                if ($before$nav.length) {
                    $tabNav.insertAfter($before$nav);
                }
            }
            that.adjustNavs();
        }
        var $a = $tabNav.find('a').attr('title', tab.desc).toggleClass('not-closable', !!tab.forbidClose);
        $a.find('.icon').attr('class', 'icon ' + (tab.icon || that.options.defaultTabIcon));
        $a.find('.title').text(tab.title || tab.defaultTitle || '');
        return $tabNav;
    };

    //按 id 在实例内查找导航项与内容面板，避免全局 $('#...') 在 id 含特殊字符时报错、多实例同 id 串扰或 data-id 数字/字符串差异
    Tabs.prototype.getTabNav = function(tabId) {
        var that = this;
        return that.$nav.children('.tab-nav-item').filter(function() {
            return String($(this).attr('data-id')) === String(tabId);
        }).first();
    };

    Tabs.prototype.getTabPane = function(tabId) {
        var that = this;
        return that.$tabs.children('.tab-pane').filter(function() {
            return this.id === 'tab-' + tabId;
        }).first();
    };

    Tabs.prototype.getActiveTab = function() {
        var that = this;
        return that.activeTabId ? that.tabs[that.activeTabId] : null;
    };

    Tabs.prototype.getTab = function(tabId) {
        var that = this;
        if (!tabId) {
            return that.getActiveTab();
        }
        if (typeof tabId === 'object') {
            tabId = tabId.id;
        }
        return that.tabs[tabId];
    };

    Tabs.prototype.close = function(tabId, forceClose) {
        var that = this;
        var tab = that.getTab(tabId);
        if (tab && (forceClose || !tab.forbidClose)) {
            that.getTabNav(tab.id).remove();
            that.getTabPane(tab.id).remove();
            tab.close();
            delete that.tabs[tab.id];
            that.closedTabs.push(tab);
            that.$.callComEvent(that, 'onClose', tab);

            var lastTab;
            $.each(that.tabs, function (tabId, tab) {
                if (!lastTab || lastTab.openTime < tab.openTime) {
                    lastTab = tab;
                }
            });
            that.activeTabId = lastTab ? lastTab.id : null;
            lastTab && that.open(lastTab);
        }
    };

    Tabs.prototype.open = function(tab, forceReload) {
        var that = this;

        if (!(tab instanceof Tab)) {
            tab = Tab.create(tab);
        }

        var $tabNav = that.renderTab(tab);
        that.$nav.find('.tab-nav-item.active').removeClass('active');
        $tabNav.addClass('active');

        var $tabPane = that.getTabPane(tab.id);
        if (!$tabPane.length) {
            $tabPane = $('<div class="tab-pane" id="tab-' + tab.id + '" />').appendTo(that.$tabs);
        }
        that.$tabs.find('.tab-pane.active').removeClass('active');
        $tabPane.addClass('active');

        tab.open();
        that.activeTabId = tab.id;
        that.tabs[tab.id] = tab;
        //重新打开同一 id 的标签时清理已关闭栈中的过期记录，避免“恢复上次关闭”覆盖当前标签
        if (that.closedTabs && that.closedTabs.length) {
            that.closedTabs = $.grep(that.closedTabs, function (closed) {
                return String(closed.id) !== String(tab.id);
            });
        }

        if (forceReload || !tab.loaded) {
            that.reload(tab);
        }

        that.$.callComEvent(that, 'onOpen', tab);
    };

    Tabs.prototype.showMessage = function (message, type) {
        $.zui.messager.show(message, $.extend({
            placement: 'center'
        }, this.options.messagerOptions, {
            type: type
        }));
    };

    Tabs.prototype.reload = function(tab) {
        var that = this;

        if (typeof tab === 'string') {
            tab = that.getTab(tab);
        } else if (!tab) {
            tab = that.getActiveTab();
        }

        if (!tab) {
            return;
        }

        if (!tab.openTime) {
            return that.open(tab);
        }

        var $tabNav = that.getTabNav(tab.id).addClass('loading').removeClass('has-error');
        var $tabPane = that.getTabPane(tab.id).addClass('loading').removeClass('has-error');
        var afterRefresh = function (content, error) {
            if (!tab.openTime) {
                return;
            }
            $tabNav.removeClass('loading');
            $tabPane.removeClass('loading');
            that.$.callComEvent(that, 'onLoad', tab);
            if(typeof content === 'string' || content instanceof $) {
                if (tab.contentConverter) {
                    content = tab.contentConverter(content, tab);
                }
                $tabPane.empty().append(content);
                if (!tab.title) {
                    content = $tabPane.text().replace(/\n/g, '');
                    tab.title = content.length > 10 ? content.substr(0, 10) : content;
                    that.renderTab(tab);
                }
            }
            if (error) {
                $tabNav.addClass('has-error');
                $tabPane.addClass('has-error');
                var showMessage = that.options.showMessage;
                if (showMessage) {
                    if ($.isFunction(showMessage)) {
                        error = showMessage(error);
                    }
                    that.showMessage(error, 'danger');
                }
                if (!content) {
                    $tabPane.html(that.options.errorTemplate.format(error));
                }
            }
            tab.loaded = new Date().getTime();
        };
        if (tab.type === 'ajax') {
            var ajaxOption = {
                type: 'get',
                url: tab.url,
                error: function(jqXHR, textStatus, errorThrown) {
                    afterRefresh(false, that.lang.errorCannotFetchFromRemote.format(tab.url));
                },
                success: function(data) {
                    afterRefresh(data);
                }
            };
            if($.isPlainObject(tab.ajax)) {
                ajaxOption = $.extend(ajaxOption, tab.ajax);
            }
            $.ajax(ajaxOption);
        } else if (tab.type === 'iframe') {
            try {
                var iframeName = 'tab-iframe-' + tab.id;
                var $iframe = $('<iframe frameborder="no" allowfullscreen="true" mozallowfullscreen="true" webkitallowfullscreen="true" allowtransparency="true" scrolling="auto" style="width: 100%; height: 100%; left: 0px;"></iframe>').attr({
                    id: iframeName,
                    name: iframeName,
                    src: tab.url
                });
                $iframe.appendTo($tabPane.empty());
                $('<div class="tab-iframe-cover" />').appendTo($tabPane);
                var frame = $iframe[0];
                var frameLoaded = false;
                frame.onload = frame.onreadystatechange = function() {
                    if (this.readyState && this.readyState != 'complete') return;
                    if (frameLoaded) return;
                    frameLoaded = true;
                    afterRefresh();
                    var contentDocument = frame.contentDocument;
                    if (contentDocument && !tab.title) {
                        tab.title = contentDocument.title;
                        that.renderTab(tab);
                    }
                };
            } catch (e) {
                afterRefresh();
            }
        } else {
            var content = tab.content || tab.custom;
            if (typeof content === 'function') {
                content = content(tab, afterRefresh, that);
                if (content !== true) {
                    afterRefresh(content);
                }
            } else {
                afterRefresh(content);
            }
        }
    };

    Tabs.prototype.closeOthers = function(tabId) {
        var that = this;
        var targetTab = that.getTab(tabId);
        if (!targetTab) return;
        var targetId = String(targetTab.id);
        //先收集再逐个关闭，统一转为字符串比较，避免 jQuery .data() 把数字字符串转成数字导致 !== 误判关闭当前标签
        var ids = [];
        that.$nav.find('.tab-nav-link:not(.hidden)').each(function () {
            var thisTabId = String($(this).attr('data-id'));
            if (thisTabId !== targetId) {
                ids.push(thisTabId);
            }
        });
        $.each(ids, function (index, id) {
            that.close(id);
        });
        //确保目标标签保持激活（close 会按 openTime 激活其他剩余标签）
        that.open(targetTab, false);
    };

    Tabs.prototype.closeLeft = function (tabId) {
        var that = this;
        var targetTab = that.getTab(tabId);
        var ids = [];
        that.getTabNav(tabId).prevAll('.tab-nav-item:not(.hidden)').each(function () {
            ids.push(String($(this).attr('data-id')));
        });
        $.each(ids, function (index, id) {
            that.close(id);
        });
        if (targetTab && that.getTab(targetTab.id)) {
            that.open(targetTab, false);
        }
    };

    Tabs.prototype.closeRight = function(tabId) {
        var that = this;
        var targetTab = that.getTab(tabId);
        var ids = [];
        that.getTabNav(tabId).nextAll('.tab-nav-item:not(.hidden)').each(function () {
            ids.push(String($(this).attr('data-id')));
        });
        $.each(ids, function (index, id) {
            that.close(id);
        });
        if (targetTab && that.getTab(targetTab.id)) {
            that.open(targetTab, false);
        }
    };

    Tabs.prototype.closeAll = function() {
        var that = this;
        var ids = [];
        that.$nav.find('.tab-nav-link:not(.hidden)').each(function () {
            ids.push(String($(this).attr('data-id')));
        });
        $.each(ids, function (index, id) {
            that.close(id);
        });
    };

    Tabs.prototype.reopen = function() {
        var that = this;
        if(that.closedTabs.length) {
            that.open(that.closedTabs.pop(), true);
        }
    };

    // Extense jquery element
    $.fn.tabs = function(option) {
        // arguments 在 each 回调内会被回调自身的 arguments 遮蔽，须在外层先保存方法参数
        var args = Array.prototype.slice.call(arguments, 1);
        return this.each(function() {
            var $this = $(this);
            var data = $this.data(NAME);
            var options = typeof option == 'object' && option;

            if(!data) $this.data(NAME, (data = new Tabs(this, options)));

            if(typeof option == 'string') data[option].apply(data, args);
        });
    };

    Tabs.NAME = NAME;
    $.fn.tabs.Constructor = Tabs;
}(jQuery));

