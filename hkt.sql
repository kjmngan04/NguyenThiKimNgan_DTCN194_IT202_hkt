create database hkthon;
use hkthon;
-- bảng Teams (đội bóng)
create table Teams(
team_id varchar(5) primary key,
team_name varchar(100) not null,
stadium varchar(100) not null, -- sân vận động
coach varchar(100) not null , -- huấn luyện viên trưởng
market_value DECIMAL(15,2) not null check(market_value > 0), -- giá trị đội hình
status VARCHAR(20) not null default 'Active'
);

-- Bảng Players (cầu thủ)
create table Players (
player_id varchar(5) primary key,
full_name varchar(100) not null,
position varchar(50) not null ,
nationality varchar(50) not null,
team_id VARCHAR(5),
salary DECIMAL(15,2) not null,
birth_year int,
foreign key (team_id) references Teams(team_id)
);

-- Bảng Matches (Trận đấu)
create table Matches(
match_id int primary key auto_increment,
team_id  varchar(5) not null,
opponent_name varchar(100) not null,
match_date datetime not null ,
ticket_sold int, -- số vé đã bán
foreign key (team_id) references Teams(team_id)
);

--  Bảng Statistics (Thống kê cầu thủ)
create table Statistics (
stat_id int primary key auto_increment,
match_id int not null,
player_id varchar(5) not null,
goals int not null ,
assists int not null,
foreign key (match_id) references Matches(match_id),
foreign key (player_id) references Players(player_id)
);
-- PHẦN 2: Chèn dữ liệu và Thao tác dùng insert into ... values
insert into Teams (team_id, team_name, stadium, coach, market_value,status )
values
('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'), 
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'), 
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'), 
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'), 
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');

insert into Players (player_id, full_name, position, nationality, team_id, salary, birth_year)
values
('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000), 
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001), 
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992), 
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994), 
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002); 

insert into Matches (match_id, team_id, opponent_name, match_date, ticket_sold)
values
(1, 'T01', 'Arsenal', '2025-11-10 20:00:00', 55000), 
(2, 'T03', 'Manchester United', '2025-11-12 18:30:00', 60000), 
(3, 'T05', 'Manchester City', '2025-11-15 22:00:00', 40000), 
(4, 'T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

insert into Statistics (stat_id,match_id,player_id,goals,assists )
values
(1, 1, 'P01', 2, 0),
(2, 1, 'P02', 1, 1), 
(3, 2, 'P03', 1, 0), 
(4, 3, 'P01', 1, 0),
(5, 3, 'P05', 0, 1);

-- Cập nhật coach của đội bóng 'T04' thành 'Ruud van Nistelrooy'
update Teams
set coach = 'Ruud van Nistelrooy'
where team_id = 'T04';

-- Tăng lương tuần (salary) thêm 10% cho tất cả cầu thủ có quốc tịch 'Anh'.
update Players
set salary = salary * 1.1
where nationality = 'Anh';

-- Xóa các thống kê (Statistics) của cầu thủ không ghi bàn và không kiến tạo (goals = 0 và assists = 0).
delete from Statistics
where goals = 0 and assists = 0;

-- Cập nhật status của các đội bóng có giá trị đội hình dưới 900,000,000 thành 'Relegated'.
update Teams
set status = 'Relegated'
where market_value < 900000000;

-- Cập nhật ticket_sold thành 0 cho các trận đấu diễn ra trong tháng 11/2025 mà số vé đang để trống (NULL).
update Matches
set ticket_sold = 0
where match_date like '%11%' and ticket_sold is null;

-- PHẦN 3: Truy vấn dữ liệu (55 điểm)
-- câu 1 Liệt kê các cầu thủ có mức lương tuần từ 200,000 đến 400,000 Euro.
select player_id, full_name
from Players 
where salary between 200.000 and 400.000;

-- câu 2 Lấy full_name, position của cầu thủ có họ 'b' .
select full_name, position
from Players 
where full_name like 'b%';

-- câu 3 Hiển thị team_name, stadium, sắp xếp theo market_value giảm dần.
select team_name, stadium
from Teams  
order by market_value desc;

-- câu 4 Lấy ra 3 cầu thủ trẻ nhất (dựa trên birth_year).
select player_id, full_name, birth_year
from Players   
order by birth_year asc
limit 3;

-- câu 5 Tính tổng số tiền lương tuần mà mỗi đội bóng phải chi trả (dựa trên danh sách cầu thủ hiện có).
select sum(salary) as 'tổng số tiền lương'
from Players;

-- câu 5 Hiển thị danh sách các trận đấu diễn ra trong tháng 11/2025.
select match_id, opponent_name , match_date
from Matches    
where match_date like '%11%';

-- câu 6 Tìm đội bóng có tên bắt đầu bằng 'Man' hoặc kết thúc bằng 'City'
select match_id, opponent_name
from Matches     
where opponent_name like 'Man%' or opponent_name like '%City';

-- câu 7 Lấy thông tin cầu thủ có số bàn thắng trong một trận đấu từ 1 đến 3 bàn.
select p.player_id, p.full_name, s.goals
from Players p     
join Statistics s on p.player_id = s.player_id
having s.goals between 1 and 3;

-- câu 8 Sắp xếp danh sách đội bóng theo tên sân vận động (stadium) từ A-Z..
select team_id, team_name, stadium
from Teams
order by stadium asc;

-- Nâng cao (30 điểm):
-- câu 1 Hiển thị match_id, full_name (cầu thủ), goals, match_date của các cầu thủ thuộc quốc tịch 'Na Uy'.
select m.match_id, p.full_name, s.goals, m.match_date, p.nationality
from Players p
join Matches m ON p.team_id = m.team_id
join Statistics s on p.player_id = s.player_id 
WHERE p.nationality = 'Na Uy';

-- câu 7 Tìm cầu thủ có mức lương tuần cao nhất giải đấu.
select nationality, COUNT(*) as 'cầu thủ'
from Players
group by nationality;


