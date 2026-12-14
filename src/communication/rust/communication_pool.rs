// OmniGuard 通信池 Rust 实现
// 基于图档要求完善通信池模块

use std::net::TcpListener;
use std::io::{Read, Write};
use std::thread;
use std::time::Duration;

// 通信序列
#[derive(Debug, Clone)]
pub struct Message {
    pub id: String,
    pub timestamp: u64,
    pub source: String,
    pub target: String,
    pub data: String,
    pub priority: u32
}

// 通信通道
pub struct CommunicationChannel {
    pub address: String,
    pub port: u16,
    pub is_active: bool
}

impl CommunicationChannel {
    // 创建新的通信通道
    pub fn new(address: &str, port: u16) -> CommunicationChannel {
        CommunicationChannel {
            address: address.to_string(),
            port: port,
            is_active: false
        }
    }
    
    // 启动通信服务
    pub fn start(&mut self) -> bool {
        let addr = format!("{}:{}", self.address, self.port);
        match TcpListener::bind(&addr) {
            Ok(listener) => {
                self.is_active = true;
                
                // 处理连接
                for stream in listener.incoming() {
                    match stream {
                        Ok(stream) => {
                            thread::spawn(move || {
                                self.handle_connection(stream);
                            });
                        }
                        Err(e) => {
                            eprintln!("错误: {}", e);
                        }
                    }
                }
                true
            }
            Err(e) => {
                eprintln!("错误: {}", e);
                false
            }
        }
    }
    
    // 停止通信
    pub fn stop(&mut self) {
        self.is_active = false;
    }
    
    // 处理连接
    fn handle_connection(&self, mut stream: std::net::TcpStream) {
        // 使用标准库处理通信
        loop {
            let mut buffer = [0; 1024];
            match stream.read(&mut buffer) {
                Ok(n) => {
                    if n == 0 {
                        break; // 连接关闭
                    }
                    let data = String::from_utf8_lossy(&buffer[0..n]).to_string();
                    println!("收到消息: {}", data);
                }
                Err(e) => {
                    eprintln!("读取错误: {}", e);
                    break;
                }
            }
        }
    }
}

// 创建通信池
pub struct CommunicationPool {
    pub channels: Vec<CommunicationChannel>,
    pub is_running: bool
}

impl CommunicationPool {
    // 创建新的通信池
    pub fn new() -> CommunicationPool {
        CommunicationPool {
            channels: Vec::new(),
            is_running: false
        }
    }
    
    // 添加通道
    pub fn add_channel(&mut self, address: &str, port: u16) {
        let channel = CommunicationChannel::new(address, port);
        self.channels.push(channel);
    }
    
    // 启动所有通道
    pub fn start(&mut self) -> bool {
        self.is_running = true;
        for channel in &mut self.channels {
            if !channel.start() {
                return false;
            }
        }
        true
    }
    
    // 停止所有通道
    pub fn stop(&mut self) {
        self.is_running = false;
        for channel in &mut self.channels {
            channel.stop();
        }
    }
}

fn main() {
    let mut pool = CommunicationPool::new();
    pool.add_channel("127.0.0.1", 8080);
    pool.add_channel("127.0.0.1", 8081);
    
    if pool.start() {
        println!("通信池已启动");
    } else {
        println!("通信池启动失败");
    }
    
    // 保持运行
    thread::sleep(Duration::from_secs(10));
    
    pool.stop();
}
