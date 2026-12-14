// OmniGuard 看门狗模块 (C)
// 实现系统监控和自动恢复功能

#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <srvapi.h>

#ifndef WATCHDOG_H
#define WATCHDOG_H

// 看门狗状态
typedef enum {
    WG_OK = 0,
    WG_ERROR,
    WG_WARNING,
    WG_CRITICAL
} WG_STATE;

// 组件信息结构
typedef struct {
    char name[64];
    HANDLE process_handle;
    DWORD process_id;
    WG_STATE state;
    unsigned long last_heartbeat;
    unsigned long timeout;
} WG_COMPONENT;

// 看门狗上下文
typedef struct {
    WG_COMPONENT* components;
    int component_count;
    HANDLE global_watchdog;
    int is_running;
} WG_CONTEXT;

// 看门狗初始化
int wg_init(WG_CONTEXT* ctx);

// 看门狗启动
int wg_start(WG_CONTEXT* ctx);

// 看门狗停止
int wg_stop(WG_CONTEXT* ctx);

// 组件状态检查
WG_STATE wg_check_component(WG_CONTEXT* ctx, int index);

// 健康检查
int wg_health_check(WG_CONTEXT* ctx);

// 自动恢复
int wg_auto_recover(WG_CONTEXT* ctx, int component_index);

// 服务注册
int wg_register_service();

// 日志记录
int wg_log(const char* message);

#endif // WATCHDOG_H
