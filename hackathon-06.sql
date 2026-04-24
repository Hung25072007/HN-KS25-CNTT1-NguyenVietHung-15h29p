CREATE DATABASE hackathon;
USE hackathon;

CREATE TABLE Users(
	user_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Categories (
	category_id VARCHAR(5) PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Book (
	book_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(100) NOT NULL UNIQUE,
    category_id VARCHAR(5),
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY(category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Borrows (
	borrow_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    book_id VARCHAR(5) NOT NULL,
    status ENUM('Borrowing', 'Returned', 'Lost') NOT NULL,
    borrow_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

INSERT INTO Users(user_id,full_name,email,phone)
VALUES
('U01','Nguyễn Văn An','a@m.com',0912345678),
('U02','Trần Thị Bích','b@m.com', 0923456789),
('U03','Lê Hoàng Minh','mi@m.com',0934567890),
('U04','Phạm Thu Hà','h@m.com',0945678901),
('U05','Võ Quốc Huy','hu@gmail.com',0956789012);

INSERT INTO Categories(category_id,category_name)
VALUES
('C01','IT'),
('C02','Literature '),
('C03','Science '),
('C04','History ');

INSERT INTO Book(book_id,title,category_id,price,stock)
VALUES
('B01','Clean Code', 'C01', 250000.00, 10),
('B02','Design Pattern', 'C01', 300000.00, 5),
('B03','Tat Den', 'C02', 50000.00, 20),
('B04','Universe', 'C03', 150000.00, 8),
('B05','Sapiens', 'C04', 200000.00, 15);

INSERT INTO Borrows(borrow_id,user_id,book_id,borrow_date,status)
VALUES
(1,'U01','B01', '2025-10-01','Borrowing'),
(2,'U02','B03', '2025-10-02','Returned'),
(3,'U03','B02', '2025-10-03','Returned'),
(4,'U04','B05', '2025-10-04','Lost'),
(5,'U05','B01', '2025-10-05','Borrowing');

-- Sách 'Sapiens' vừa được nhập thêm hàng, hãy tăng stock thêm 10 quyển và tăng price lên 5% 
UPDATE Book
SET stock = stock + 10 AND price = price*0.95
WHERE title = 'Sapiens';

-- Cập nhật số điện thoại của user có `user_id = 'U03'` thành `"0999999999"`
UPDATE Users
SET phone = "0999999999"
WHERE user_id = 'U03';

-- Xóa tất cả các bản ghi mượn sách trong bảng Borrow có trạng thái là 'Returned' và mượn trước ngày '2025-10-03
DELETE FROM Borrows
WHERE status = 'Returned' AND borrow_date < '2025-10-03';

-- Liệt kê các sách gồm book_id, title, price có giá đền bù từ 100,000 đến 250,000 và đang có stock > 0. 
SELECT book_id,title,price FROM Book
WHERE price BETWEEN 100000 AND 250000 AND stock > 0;

-- Lấy thông tin full_name, email của những người dùng có họ là 'Nguyen'
SELECT full_name,email FROM Users
WHERE full_name LIKE '%Nguyen%';

-- Hiển thị danh sách mượn sách gồm borrow_id, user_id, borrow_date. Sắp xếp theo borrow_date giảm dần
SELECT borrow_id, user_id, borrow_date FROM Borrows
ORDER BY borrow_date DESC;

-- Lấy ra 3 sách có giá đền bù (price) đắt nhất trong thư viện
SELECT book_id,title,price FROM Book
ORDER BY price DESC
LIMIT 3;

-- Hiển thị danh sách title, stock từ bảng Book, bỏ qua 2 sách đầu tiên và lấy 2 sách tiếp theo (Phân trang). 
SELECT title,stock FROM Book
LIMIT 2 OFFSET 2;

-- Hiển thị danh sách gồm: borrow_id, full_name (của user), title (của book) và borrow_date. Chỉ lấy những phiếu đang có trạng thái 'Borrowing'
SELECT  borrow_id, full_name, title, borrow_date FROM Borrows b
JOIN Users u
ON u.user_id = b.user_id
JOIN Book b2
ON b.book_id = b2.book_id
WHERE b.status = 'Borrowing'
GROUP BY borrow_id, full_name;

-- Lấy thông tin chi tiết các cuốn sách (book_id, title, price) có giá đền bù nhỏ hơn giá đền bù trung bình của tất cả các cuốn sách trong thư viện
SELECT book_id,title,price FROM Book
WHERE price < (SELECT AVG(price) FROM Book);

-- Tính tổng số lượt mượn sách theo từng trạng thái (status). Kết quả gồm hai cột: status và Total_Borrows
SELECT status, COUNT(*) AS Total_Borrows FROM Borrows
GROUP BY status;


