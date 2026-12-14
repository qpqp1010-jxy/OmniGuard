// OmniGuard 监控系统 Python 实现
// 实现行为分析功能

import os
import json
import time
from datetime import datetime

class BehaviorAnalyzer:
    """行为分析器"""
    
    def __init__(self):
        self.events = []
        self.monitoring = False
        
    def start_monitoring(self):
        """开始行为监控"""
        self.monitoring = True
        print("行为监控已启动")
        
    def stop_monitoring(self):
        """停止行为监控"""
        self.monitoring = False
        print("行为监控已停止")
        
    def analyze_behavior(self, process_info):
        """分析进程行为"""
        if not self.monitoring:
            return None
            
        analysis = {
            'process_name': process_info.get('name', ''),
            'pid': process_info.get('pid', 0),
            'timestamp': time.time(),
            'behavior_score': self.calculate_behavior_score(process_info),
            'threat_level': None
        }
        
        # 判断威胁等级
        score = analysis['behavior_score']
        if score >= 0.7:
            analysis['threat_level'] = 'high'
        elif score >= 0.4:
            analysis['threat_level'] = 'medium'
        else:
            analysis['threat_level'] = 'low'
            
        self.events.append(analysis)
        return analysis
    
    def calculate_behavior_score(self, process_info):
        """计算行为分数"""
        score = 0.0
        
        # 检查可疑行为
        actions = process_info.get('actions', [])
        if len(actions) > 2:
            score += 0.3
            
        # 检查网络连接
        connections = process_info.get('connections', [])
        if len(connections) > 1:
            score += 0.3
            
        # 检查文件操作
        file_ops = process_info.get('file_operations', [])
        if len(file_ops) > 3:
            score += 0.2
            
        # 检查注册表操作
        registry_ops = process_info.get('registry_operations', [])
        if len(registry_ops) > 2:
            score += 0.2
            
        return min(score, 1.0)
    
    def get_analysis_events(self):
        """获取分析事件"""
        return self.events
    
    def export_analysis(self, path):
        """导出分析结果"""
        try:
            with open(path, 'w') as f:
                json.dump(self.events, f, indent=2)
            return True
        except Exception as e:
            print(f"导出失败: {e}")
            return False

# 监控系统集成
class MonitorSystem:
    """监控系统集成"""
    
    def __init__(self):
        self.behavior_analyzer = BehaviorAnalyzer()
        self.process_list = []
        
    def initialize(self):
        """初始化监控系统"""
        self.behavior_analyzer.start_monitoring()
        
    def monitor_process(self, process_info):
        """监控进程"""
        analysis = self.behavior_analyzer.analyze_behavior(process_info)
        if analysis:
            print(f"发现可疑行为: {analysis['threat_level']}")
        return analysis
