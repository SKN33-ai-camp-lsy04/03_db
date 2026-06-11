#%%
### set operators(집합 연산)
# - 두 개 이상의 select 결과 (ResultSet)

# UNION  : 합집합

SELECT
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10
UNION
SELECT
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000;


# INTERSECT(교집합)


# UNION ALL(합집합+교집합)

#-- ===================================
#-- SUBQUERY
#-- ===================================
#-- 하나의 SQL문(main-query) 안에 포함되어 있는 또 다른 SQL문(sub-query)
#-- 존재하지 않는 조건에 근거한 값들을 검색하고자 할때 사용.
#-- 메인 쿼리가 서브 쿼리를 포함하는 종속적인 관계이다.
#-- 메인 쿼리 실행중에 서브 쿼리를 실행해서 그 결과값을 다시 메인쿼리에 전달하는 방식이다.

# 서브쿼리(SUBQUERY) 유형
#-- 1. 일반 서브쿼리
#-- 2. 상관 서브쿼리
#-- 3. 인라인뷰(파생테이블)

# 규칙
#-- 서브쿼리는 반드시 소괄호로 묶어야 함 - (SELECT ... ) 형태
#-- 서브쿼리는 연산자의 오른쪽에 위치 해야 함
#-- 서브쿼리 내에서 order by 문법은 지원 안됨

#2. 메뉴테이블에서 카테고리 코드가 4인 메뉴 조회
select *
from tbl_menu
where category_code = 4;

#3. 메뉴 테이블에서
# '민트미역국'과 같은 카테고리의 메뉴를 조회
select *
from tbl_menu
where category_code = (
    select category_code
    from tbl_menu
    where menu_name = '민트미역국'
);


# 메뉴테이블에서 '민트미역국'보다 비싼 메뉴를
# 가격 내림차순으로 조회


# 다중행 단일열 서브쿼리
# -> 서브쿼리가 여러 개의 값을 반환

# 카테고리 테이블에서
# ref_category_code 값이 1인 카테고리 코드를 찾아
# 메뉴 테이블에서
# 같은 카테고리의 메뉴를 모두 조회

select category_code
from tbl_category
where ref_category_code = 1;
#4, 5, 6, 7

select *
from tbl_menu
where category_code in(
    select category_code
    from tbl_category
    where ref_category_code = 1
    );


# 카테고리별 가장 비싼 메뉴 조회
# 1.4번 카테고리 메뉴 중 가장 비싼 메뉴 조회

select max(menu_price)
from tbl_menu
where category_code = 4;

#1-2. 5,6,7,...10번 카테고리 메뉴 중 가장 비싼 메뉴 조회

#2. 메뉴 테이블 전체 조회
select *
from tbl_menu;
where menu_price =(
    select max(menu_price)
    from tbl_menu sub
    where sub.category_code = main.category_code
);

# 카테고리별 평균 금액보다 비싼 메뉴만 조회
select *
from tbl_menu main
where menu_price > (
    select avg(menu_price)
    from tbl_menu sub
    where sub.category_code = main.category_code
    )

# 스칼라 서브쿼리
# - select 절에서 사용하는 결과 값이 1개인 서브쿼리 

select
    menu_name,
    category_code,
    (select category_name
     from tbl_category sub
     where sub.category_code = main.category_code) category_name
from
    tbl_menu main;

### 인라인 뷰 (inline view)
# FROM절에 작성된 서브쿼리
# 서브쿼리의 결과 집합(ResultSet)을 테이블처럼 사용
SELECT *
from (
    select
        m.menu_code, m.menu_name, c.category_name
    from tbl_menu m
    join tbl_category c
        on(m.category_code = c.category_code)
     ) menu_view;
where category_name = "한식";

# 인라인뷰를 이용하여 기존 테이블의 컬럼명을 별칭으로 변겨 가능
# (원본 테이블 컬럼명 은닉)

SELECT
    *
from (
    select
        m.menu_code as 메뉴코드,
        m.menu_name as 메뉴명,
        c.category_name as 카테고리명
    from tbl_menu m
    join tbl_category c
        on(m.category_code = c.category_code)
     ) menu_view
where
    카테고리명 = '한식';

### CTE(Common Table Expression)
# - 인라인뷰로 사용할 서브쿼리를
# 테이블 변수에 저장하고, 사용할 수 있게 하는 문법
/*ㅔ [작성법]
    with 변수명 as (서브쿼리)
    select *
    from 변수명
  */

with menu_view as (
    select
        m.menu_code as 메뉴코드,
        m.menu_name as 메뉴명,
        c.category_name as 카테고리명
    from tbl_menu m
    join tbl_category c
        on(m.category_code = c.category_code)
)
SELECT *
from menu_view
where 카테고리명 = '한식';

