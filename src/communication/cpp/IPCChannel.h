// OmniGuard 核心通信模块 (C++)
// 实现管道通信基础功能

#pragma once
#include <windows.h>
#include <iostream>
#include <string>
#include <atomic>

namespace OmniGuard {
    namespace Communication {
        class IPCChannel {
        private:
            HANDLE write_handle_;
            HANDLE read_handle_;
            std::wstring pipe_name_;
            std::atomic<bool> connected_;
            
        public:
            IPCChannel(const std::wstring& name) : 
                write_handle_(INVALID_HANDLE_VALUE),
                read_handle_(INVALID_HANDLE_VALUE),
                pipe_name_(name),
                connected_(false) {}
            
            ~IPCChannel() {
                Close();
            }
            
            bool Connect() {
                try {
                    write_handle_ = CreateFile(
                        pipe_name_.c_str(),
                        GENERIC_WRITE,
                        0,
                        NULL,
                        OPEN_EXISTING,
                        FILE_ATTRIBUTE_NORMAL,
                        NULL
                    );
                    
                    if (write_handle_ == INVALID_HANDLE_VALUE) {
                        std::cerr << "Failed to connect to pipe: " << pipe_name_ << std::endl;
                        return false;
                    }
                    
                    connected_ = true;
                    return true;
                } catch (...) {
                    return false;
                }
            }
            
            bool Disconnect() {
                if (write_handle_ != INVALID_HANDLE_VALUE) {
                    CloseHandle(write_handle_);
                    write_handle_ = INVALID_HANDLE_VALUE;
                }
                if (read_handle_ != INVALID_HANDLE_VALUE) {
                    CloseHandle(read_handle_);
                    read_handle_ = INVALID_HANDLE_VALUE;
                }
                connected_ = false;
                return true;
            }
            
            bool Send(const std::string& data) {
                if (!connected_) {
                    if (!Connect()) {
                        return false;
                    }
                }
                
                DWORD bytes_written;
                if (!WriteFile(write_handle_, data.c_str(), data.length(), &bytes_written, NULL)) {
                    return false;
                }
                return true;
            }
            
            int IsConnected() const {
                return connected_.load();
            }
            
            void Close() {
                Disconnect();
            }
        };
    }
}
