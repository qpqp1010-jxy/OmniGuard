// OmniGuard 网络安全扫描 Rust 实现
// 实现网络威胁检测功能

use std::net::TcpStream;
use std::io::{Read, Write};
use std::thread;

// 网络扫描结构
pub struct NetworkScanner {
    pub ip_address: String,
    pub port: u16,
    pub is_scanning: bool
}

// 扫描结果
#[derive(Debug)]
pub struct ScanResult {
    pub ip: String,
    pub port: u16,
    pub is_open: bool,
    pub service: String,
    pub version: String
}

impl NetworkScanner {
    // 创建新的扫描器
    pub fn new(ip_address: &str, port: u16) -> NetworkScanner {
        NetworkScanner {
            ip_address: ip_address.to_string(),
            port: port,
            is_scanning: false
        }
    }
    
    // 扫描端口
    pub fn scan_port(&self, ip: &str, port: u16) -> ScanResult {
        let mut result = ScanResult {
            ip: ip.to_string(),
            port: port,
            is_open: false,
            service: String::new(),
            version: String::new()
        };
        
        // 连接到端口
        match TcpStream::connect(format!("{}:{}", ip, port)) {
            Ok(_) => {
                result.is_open = true;
                // 获取服务信息
                result.service = self.get_service_name(port);
            }
            Err(_) => {
                result.is_open = false;
            }
        }
        
        result
    }
    
    // 获取服务名称
    fn get_service_name(&self, port: u16) -> String {
        match port {
            21 => "FTP".to_string(),
            22 => "SSH".to_string(),
            23 => "Telnet".to_string(),
            80 => "HTTP".to_string(),
            443 => "HTTPS".to_string(),
            _ => "Unknown".to_string()
        }
    }
    
    // 扫描多个端口
    pub fn scan_ports(&self, start_port: u16, end_port: u16) -> Vec<ScanResult> {
        let mut results = Vec::new();
        let mut channels = Vec::new();
        
        // 创建扫描线程
        for port in start_port..=end_port {
            let scanner = self.clone();
            let handle = thread::spawn(move || {
                scanner.scan_port(&scanner.ip_address, port)
            });
            channels.push(handle);
        }
        
        // 收集结果
        for handle in channels {
            if let Ok(result) = handle.join() {
                if result.is_open {
                    results.push(result);
                }
            }
        }
        
        results
    }
    
    // 克隆扫描器
    fn clone(&self) -> NetworkScanner {
        NetworkScanner {
            ip_address: self.ip_address.clone(),
            port: self.port,
            is_scanning: self.is_scanning
        }
    }
}

fn main() {
    let scanner = NetworkScanner::new("192.168.1.100", 80);
    
    // 扫描常用端口
    let results = scanner.scan_ports(1, 100);
    
    println!("扫描完成，发现 {} 个开放端口", results.len());
    for result in results {
        println!("IP: {}, Port: {}, Service: {}", result.ip, result.port, result.service);
    }
}
