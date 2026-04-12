# Giao tiếp USART với PC Simulator KIT IOT
## Giới thiệu

Dự án xây dựng hệ thống giao tiếp giữa vi điều khiển STM32F401RE và phần mềm PC_Simulator_KIT thông qua UART.  
Hệ thống cho phép nhận lệnh từ máy tính để điều khiển thiết bị và gửi dữ liệu cảm biến ngược lại.  

## Mục tiêu
Xây dựng giao thức truyền UART theo frame  
Điều khiển LED và buzzer từ PC  
Hiển thị nội dung lên LCD  
Gửi dữ liệu cảm biến về PC   
Xử lý dữ liệu bằng state machine  

## Phần cứng sử dụng
STM32F401RE  
LED RGB  
Buzzer  
Cảm biến nhiệt độ – độ ẩm  
Cảm biến ánh sáng  
LCD   
PC Simulator KIT  
## Giao tiếp sử dụng

Sử dụng UART (USART2) để truyền dữ liệu  
Baudrate: 57600  
TX: PA2   
RX: PA3  

## Giao thức truyền dữ liệu

Frame truyền có cấu trúc:  

Start → Length → Option → CmdID → CmdType → Data → Sequence → CXOR  

Trong đó:  

Start là byte bắt đầu, giá trị 0xB1  
Length là độ dài frame (không tính Start)  
Option dùng dự phòng  
CmdID xác định module  
CmdType xác định loại lệnh  
Data là dữ liệu  
Sequence là số thứ tự frame  
CXOR là byte kiểm tra lỗi  

### Công thức:  
CXOR = 0xFF ^ OPT ^ CMDID ^ CMDTYPE ^ DATA ^ SEQUENCE  

## Nguyên lý hoạt động

Chương trình hoạt động theo vòng lặp chính:  

- Xử lý timer  
- Xử lý event  
- Nhận dữ liệu UART  
- Phân tích frame  
- Thực thi lệnh  
- Dữ liệu UART được lưu vào FIFO buffer và xử lý bằng state machine.  

### State Machine UART

Quá trình nhận dữ liệu gồm 3 trạng thái:  

RX_STATE_START_BYTE   
RX_STATE_DATA_BYTES  
RX_STATE_CXOR_BYTE  

Nếu frame hợp lệ thì xử lý, nếu sai thì bỏ qua.  

## Chức năng chính
### Điều khiển LED  

Cho phép bật/tắt và đổi màu LED từ PC.  
Có thể điều chỉnh độ sáng.   

Ví dụ frame:  
B1 07 00 01 02 00 FF 00 03  

### Điều khiển Buzzer  

Cho phép bật còi và phát âm thanh khi nhận lệnh từ PC.  

Ví dụ frame:  
B1 07 00 04 02 FF 00 00 06  

### Đọc cảm biến  

Đọc dữ liệu từ cảm biến:  

Nhiệt độ  
Độ ẩm  
Ánh sáng  

Chu kỳ đọc là 1 giây và gửi về PC dưới dạng RESPONSE.  

### Hiển thị LCD  
 
Nhận dữ liệu text từ PC và hiển thị lên LCD.   
Chuỗi kết thúc bằng ký tự 0x0D.    

### Điều khiển bằng Button  
Button 1 điều khiển LED đỏ  
Button 2 điều khiển LED xanh  
Button 4 điều khiển LED trắng  
Button 5 điều khiển LED xanh dương  
Giữ nút để tăng hoặc giảm độ sáng
Multi Sensor Mode:   
Khi nhấn button 3 đủ 5 lần:  

Hiển thị thông tin hệ thống  
Bật chế độ đọc cảm biến   
Cập nhật LCD  
Gửi dữ liệu lên PC  
#### Hiển thị LCD

LCD có thể hiển thị:

Thông tin hệ thống
Nhiệt độ
Độ ẩm
Ánh sáng
Nội dung từ PC
## Xử lý UART

Dữ liệu được xử lý theo các bước:

Nhận bằng interrupt
Lưu vào buffer FIFO
Parse bằng PollRxBuff
Xử lý trong processSerialReceiverCustom
