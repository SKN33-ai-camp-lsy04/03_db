-- =============================
-- JOIN
-- =============================
-- 두개 이상의 테이블의 레코드(행)를 연결해서 가상테이블(relation) 생성
-- 연관성을 가지고 있는 컬럼을 기준(데이터)으로 조합

# relation을 생성하는 2가지 방법
-- 1. join : 특정컬럼 기준으로 행과 행을 연결한다. (가로)
-- 2. union : 컬럼과 컬럼을 연결한다.(세로)
-- join은 두 테이블의 행사이의 공통된 데이터를 기준으로 **선을 연결해서** 새로운 하나의 행을 만든다.

# JOIN 구분
-- 1. Equi JOIN : 일반적으로 사용하는 Equality Condition(=)에 의한 조인
-- 2. Non-Equi JOIN : 동등조건(=)이 아닌 BETWEEN AND, IS NULL, IS NOT NULL, IN, NOT IN, !=  등으로 사용.

# EQUI JOIN 구분
-- 1. INNER JOIN(내부 조인) : 교집합 (일반적으로 사용하는 JOIN)
-- 2. OUTER JOIN(외부 조인) : 합집합
        -- LEFT (OUTER) JOIN (왼쪽 외부 조인)
        -- RIGHT (OUTER) JOIN (오른쪽 외부 조인)
-- 3. CROSS JOIN
-- 4. SELF JOIN(자가 조인)
-- 5. MULTIPLE JOIN(다중 조인)


## inner join(내부 조인)
# - 두 테이블의 교집합을 반환하는 SQL JOIN
# - == 조인에 사용될 두 테이블의 특정 컬럼 값이 같은 행만 JOIN

# tbl_menu, tbl_category 두 테이블을 inner join
# 조인 조건: category_code 값이 같은 행 끼리 join
select
    *
from
    tbl_menu a # 별칭 a
inner join     # inner 생략 가능
    tbl_category b # 별칭 b
on
    a.category_code =  b.category_code;


# 메뉴명, 가격, 카테고리명 가격 내림차순 조회
select
    b.menu_name,
    b.menu_price,
    a.category_name
from
    tbl_category a
join
    tbl_menu b
on
    a.category_code = b.category_code
order by
    b.menu_price desc;


# ======================================
# outer join
# - 좌/우측 기준 테이블의 모든 행을 relation에 포함하는 join
# - left  [outer] join
# - right [outer] join

# employeedb로 변경
# employee 테이블 조회
select
    emp_name, dept_code
from
    employee;

# department 테이블 조회
select
    *
from
    department;


# employee 테이블과 department 테이블 inner join
# -> employee (23행), department(9행)
# -> join 결과 : 21행
# 원인: employuee.dept_code 에 값이 없는(NULL)
#       하동운, 이오리 두 행이 조인 결과(relation) 포함되지 않음

select
    a.emp_id, a.emp_name, a.dept_code,
    b.dept_id, b.dept_title
from
    employee a
inner join
    department b
on
    a.dept_code = b.dept_id
order by
    a.emp_id asc;

## left outer join ##
# join 구문 기준 왼쪽에 작성된 테이블의 모든 행이
# relation에 포함되게 하기
# - inner join 결과 21행 + employee join 안된 2행 = 23행
select
    a.emp_id, a.emp_name, a.dept_code,
    b.dept_id, b.dept_title
from
    employee a left outer join department b
on
    a.dept_code = b.dept_id
order by
    a.emp_id asc;


## right outer join ##
# join 구문 기준 오른쪽에 작성된 테이블의 모든 행이
# relation에 포함되게 하기
# - inner join 결과 21행 + department join 안된 3행 = 24행
select
    a.emp_id, a.emp_name, a.dept_code,
    b.dept_id, b.dept_title
from
    employee a right outer join department b
on
    a.dept_code = b.dept_id
order by
    a.emp_id asc;

# cross join
# 조인 되는 두 테이블의 모든 경우의 수를 처리한 것

select
    *
from
    tbl_menu
cross join
        tbl_category;

# self join
# - 하나의 테이블에서
#   한 행이 다른 행을 참조하는 관계가 있는 경우
#   같은 테이블끼리 조인하는 것
select * from tbl_category;
# [tip] 똑같은 테이블이 2개 있다고 생각하면 쉬움

from
    tbl_category child
join
    tbl_categiry parent

on
    child.ref_category)code = parent.category_code

while
    parent.category_name = '식사';

# multiple join


# 현재 시간 조회


# multiple joint(다종 조인)
# -  3개 이상의 테이블을 조인하는 것
# - 조인의 순서가 매우 중요함
# 예시) a job b joinc

select * from tbl_order;
select * from tbl_order_menu;
select * from tbl_menu;

select
    *
from
    tbl_order o
join
    tbl_order_menu om
on
    o.order_code = om.order_code
right join
    tbl_menu m
on
    m.menu_code = om.menu_code;

# employee로 변경
select * from employee;
select * from department;
select * from location;

select * from employee e
join department d 1..n <-> 1: on e. dept_code = d.dept_id
join location l 1..n<-> 1: on d. location_id = l.local_code

