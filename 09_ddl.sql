# DDL (Data Definition Language)
# - 데이터베이스 스키마(객체)를
#   만들고, 수정하고, 삭제하는 구문
# update : 전체수정
# modify : 부분수정
# alter : 바꾸다 (구조수정)
# 만들고(create), 수정하고(alter), 삭제(drop)하는 구문
# -DDL 구문은 실행 시 바로 DB에 반영됨


# [주의사항]
# *** 절대 DML과 DDL을 혼용해서 작성하지 말자 ***
# 1. DML 구문 수행 -> 트랜잭션에 담김
# 2. 중간에 DDL 구문 수행
# 3. 트랜잭션 내용이 자동 COMMIT

# =========================
### create table
/* [작성법]
   create table [if not exists] 테이블명(
    칼럼1 자료형 [제약조건|auto increment] [default] [comment],
    칼럼2 자료형 [제약조건] [default] [comment],
    칼럼3 자료형 [제약조건] [default] [comment]
   );
 */


# auto_increment : 숫자 자동 증가 옵션
# 기본적으로 pk

create table product(
    id int primary key auto_increment comment '상품식별코드',
    name varchar(100) not null comment '상품명',
    price int not null default 0 comment '상품가격',
    created_at datetime default current_timestamp comment '상품등록일시'
);

# 생선한 테이블 조회
select * from product;

# 생성한 테이블 DDL 구문 확인
show create table product;

# 생성한 테이블 설명 조회
desc product;

# 테이블의 메타정보를 조회하는 구문
select
    *
from
    information_schema.tables
where
    table_schema = 'menudb'
and
    table_name = 'product';


# product 테이블에 데이터 추가 (insert)
insert into product(name) values('텀블러');
insert into product(name, price) values(name '머그컵',price 5000)

select * from product;

commit;
DROP TABLE IF EXITS user notnull;
CREATE TABLE IF NOT EXISTS user_notnull (
    user_no INT NOT_NULL,
    user_id VARCHAR(255) NOT NULL,
    ...
)

commit;

# =================================
### 제약 조건(constraint)
# - 테이블 칼럼에 붙어
#   INSERT, UPDATE 시 각 칼럼에 기록되는 값에 대한 조건을 설정하는 방법
# - 데이터 무결성을 보장하는 목적으로 사용
# - 종류 : NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK

desc product;

select
     *
from
    information_schema.TABLE_CONSTRAINTS
where
    constraint_schema = 'menudb'
and
    table_name = 'product'

# NOT NULL : 지정된 컬럼은 NULL일 수 없다 == 값 필수
# UNIQUE : 지정된 컬럼에는 중복되는 값을 저장할 수 없다

DROP TABLE IF EXISTS user_notnull;


CREATE TABLE IF NOT EXISTS user_notnull (
    user_no INT NOT NULL,
    user_id VARCHAR(255) NOT NULL, # 컬럼레벨 제약조건 설정
    user_pwd VARCHAR(255) NOT NULL,
    user_name VARCHAR(255) NOT NULL,
    gender VARCHAR(3),
    phone VARCHAR(255) NOT NULL UNIQUE,  # 컬럼레벨 제약 조건
    email VARCHAR(255)
    # , UNIQUE (phone) # 테이블 레벨 제약 조건 설정
) ENGINE=INNODB;

INSERT INTO user_notnull
(user_no, user_id, user_pwd, user_name, gender, phone, email)
VALUES
(1, 'user01', 'pass01', '홍길동', '남', '010-1234-5678', 'hong123@gmail.com'),
(2, 'user02', 'pass02', '유관순', '여', '010-777-7777', 'yu77@gmail.com');

SELECT * FROM user_notnull;

# UIQUE 제약 조건 위배
INSERT INTO user_notnull
(user_no, user_id, user_pwd, user_name, gender, phone, email)
VALUES
(3, 'user03', null, '이순신', '남', '010-222-2222', 'lee222@gmail.com');
# Duplicate entry '010-777-7777' for key 'user_unique.phone'


# phone 값 변경 -> UNIQUE 제약 조건 위배 해결
# + NOT NULL 제약 조건 위배
INSERT INTO user_notnull
(user_no, user_id, user_pwd, user_name, gender, phone, email)
VALUES
(3, 'user03', null, '이순신', '남', '010-222-2222', 'lee222@gmail.com');
# [23000][1048] Column 'user_pwd' cannot be null

# NOT NULL 제약 조건 해결
# INSERT INTO user_notnull
(user_no, user_id, user_pwd, user_name, gender, phone, email)
VALUES
(3, 'user01', 0404, '이순신', '남', '010-222-2222', 'lee222@gmail.com');

#### 구조 이해 못한 거 같음...복습!!!

select * from user_unique;

# PRIMARY KEY (중요)
# - 테이블 내 행을 구별하기 위한
#   식별자 역할의 컬럼에 추가하는 제약조건
# - NOT NULL + UNIQUE 특징을 가짐 : 중복 되지 않는 값 필수
#   단, PK 설정이 적용되는 칼럼은 1개 또는 여러 개 묶음 (복합키) 가능

DROP TABLE IF EXISTS user_unique;
CREATE TABLE IF NOT EXISTS user_unique (
    user_no INT NOT NULL,
    user_id VARCHAR(255) NOT NULL,
    user_pwd VARCHAR(255) NOT NULL,
    user_name VARCHAR(255) NOT NULL,
    gender VARCHAR(3),
    phone VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255)
    # , UNIQUE (phone)
) ENGINE=INNODB;

INSERT INTO user_unique
(user_no, user_id, user_pwd, user_name, gender, phone, email)
VALUES
(1, 'user01', 'pass01', '홍길동', '남', '010-1234-5678', 'hong123@gmail.com'),
(2, 'user02', 'pass02', '유관순', '여', '010-777-7777', 'yu77@gmail.com');

SELECT * FROM user_unique;

# PK 칼럼에 중복값 작성
create table order_composite_pk (
    user_id int,
    prod_id int,
    count int default 1,
    ordered_at datetime default (current_timestamp),
    primary key(user_id, prod_id, ordered_at)
);
insert into order_composite_pk
values (1, 1, 10, now());
insert into order_composite_pk
values (2, 1, 5, now());
insert into order_composite_pk
values (3, 100, default, now());

### FOREIGN KEY(외래키)
# 참조(REFERENCE)된 다른 테이블에서 제공하는 값만 사용 가능
# 참조 무결성을 위배하지 않기 위해 사용
# 다른 테이블의 PK 또는 UNIQUE가 설정된 칼럼만 참조 가능하다
# FK 제약조건 설정 시 두 테이블 간의 간계가 형성된다
#   부모 테이블 : 참조를 당해서 컬럼값을 제공하는 테이블
#   자식 테이블 : 참조를 이용해서 다른 테이블의 컬럼 값을 사용하는 테이블
DROP TABLE IF EXISTS user_grade;
CREATE TABLE IF NOT EXISTS user_grade (
    grade_code INT NOT NULL UNIQUE,
    grade_name VARCHAR(255) NOT NULL
) ENGINE=INNODB;

INSERT INTO user_grade
VALUES
(10, '일반회원'),
(20, '우수회원'),
(30, '특별회원');

SELECT * FROM user_grade;


DROP TABLE IF EXISTS user_foreignkey1;
CREATE TABLE IF NOT EXISTS user_foreignkey1 (
    user_no INT PRIMARY KEY,
    user_id VARCHAR(255) NOT NULL,
    user_pwd VARCHAR(255) NOT NULL,
    user_name VARCHAR(255) NOT NULL,
    gender VARCHAR(3),
    phone VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    grade_code INT ,
    FOREIGN KEY (grade_code)
		REFERENCES user_grade (grade_code)
) ENGINE=INNODB;

# 부모 테이블에서 제공되지 않는 값(50)  삽입
INSERT INTO user_foreignkey1
(user_no, user_id, user_pwd, user_name, gender, phone, email, grade_code)
VALUES
(1, 'user01', 'pass01', '홍길동', '남', '010-1234-5678', 'hong123@gmail.com', 10),
(2, 'user02', 'pass02', '유관순', '여', '010-777-7777', 'yu77@gmail.com', 20);

SELECT * FROM user_foreignkey1;

INSERT INTO user_foreignkey1
(user_no, user_id, user_pwd, user_name, gender, phone, email, grade_code)
VALUES
(3, 'user03', 'pass03', '이순신', '남', '010-777-7777', 'lee222@gmail.com', 50);
# Cannot add or update a child row:
# a foreign key  constraint fails
# ('menudb'.'user+foreignkey1',


### FK 삭제 옵션 설정
# - 기본값 : 부모 컬럼 값을 자식이 참조 중이면 변경, 삭제 불가능

# - UPDATE/DELETE SET NULL:
# 부모 컬럼 값을 자식이 참조 중이면 변경, 삭제 시
# 자식 컬럼 값을 NULL로 변경

# - UPDATE/DELETE CASCADE:
#   부모 컬럼 값을 자식이 참조 중이면 변경, 삭제 시
#   자식 테이블에서 참조 값이 포함된 모든 행을 삭제

DROP TABLE IF EXISTS user_foreignkey2;
CREATE TABLE IF NOT EXISTS user_foreignkey2 (
    user_no INT PRIMARY KEY,
    user_id VARCHAR(255) NOT NULL,
    user_pwd VARCHAR(255) NOT NULL,
    user_name VARCHAR(255) NOT NULL,
    gender VARCHAR(3),
    phone VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    grade_code INT ,
    FOREIGN KEY (grade_code)
		REFERENCES user_grade (grade_code)
        ON UPDATE SET NULL
        ON DELETE SET NULL
) ENGINE=INNODB;

INSERT INTO user_foreignkey2
(user_no, user_id, user_pwd, user_name, gender, phone, email, grade_code)
VALUES
(1, 'user01', 'pass01', '홍길동', '남', '010-1234-5678', 'hong123@gmail.com', 10),
(2, 'user02', 'pass02', '유관순', '여', '010-777-7777', 'yu77@gmail.com', 20);

SELECT * FROM user_foreignkey2;


### 부모 테이블의 grade_code 수정
DROP TABLE IF EXISTS user_foreignkey1;

UPDATE user_grade
SET grade_code = 50
WHERE grade_code = 10;

-- 자식 테이블의 grade_code가 10이 었던 회원의 grade_code값이 NULL이 된 것을 확인
SELECT * FROM user_foreignkey2;

### 부모 테이블의 행 삭제
DELETE FROM user_grade
WHERE grade_code = 20;

-- 자식 테이블의 grade_code가 20이 었던 회원의 grade_code값이 NULL이 된 것을 확인
SELECT * FROM user_foreignkey2;


# ==============================================
### check 제약조건
# 컬럼에 삽입될 수 있는 값에 대한 조건을 설정

DROP TABLE IF EXISTS user_check;
CREATE TABLE IF NOT EXISTS user_check (
    user_no INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL,
    gender VARCHAR(3) CHECK (gender IN ('남','여')),
    age INT CHECK (age >= 19)
) ENGINE=INNODB;

INSERT INTO user_check
VALUES
    (null, '홍길동', '남', 25),
    (null, '이순신', '남', 33);

SELECT * FROM user_check;

# 조건 에러 발생
INSERT INTO user_check
VALUES (null, '안중근', '남성', 27);

# ==================================================
# alter 테이블 수정
-- alter table 테이블명 [서브명령어] ....
-- - add 컬럼/제약조건 추가
-- - drop 컬럼/제약조건 삭제
-- - modify 컬럼 자료형/not null/기본값 변경
-- - change 컬럼명 변경
-- - rename 테이블명 변경

select * from product;


# 컬럼 추가
alter table product
add description varchar(255)
not null
default '설명 없음'
after price;

select * from product;

# 컬럼 삭제
alter table product
drop description;

select * from product;


# 제약 조건 삭제
alter table product
drop primary key;


# 제약 조건 추가
alter table product
add unique (name);

desc product;

# 제약 조건 삭제 (name unique 삭제)
alter table product
drop constraint ;

desc product;


# not null은 modify만 가능
desc product;

alter table_product
modify name varchar(100) null;

# 컬럼명 변경
alter table product
change name product_name varchar(100) not null;


# ===================================
### DROP : 버림
DROP TABLE IF EXISTS product;

desc product;

