WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    ref_0.student_id3 as c1, 
    ref_2.student_id2 as c2, 
    (select student_id3 from students)
       as c3, 
    ln
-- 1868007561
(
      subq_0.c0) as c4, 
    ref_0.student_id3 as c5, 
    subq_0.c13 as c6, 
    ref_0.student_id3 as c7, 
    case when (1=1) then OCT
-- 1948736763
(
        subq_0.c3) else OCT
-- 1948736763
(
        subq_0.c3) end
       as c8
  from 
    students as ref_0
        right join (select  
              80 as c0, 
              ref_1.ttt as c1, 
              ref_1.xxxxxxxx as c2, 
              78 as c3, 
              32 as c4, 
              ref_1.xxxxxxxx as c5, 
              ref_1.student_id4 as c6, 
              ref_1.ttt as c7, 
              ref_1.xxxxxxxx as c8, 
              ref_1.ttt as c9, 
              ref_1.student_id4 as c10, 
              ref_1.ttt as c11, 
              ref_1.xxxxxxxx as c12, 
              ref_1.ttt as c13, 
              ref_1.ttt as c14, 
              ref_1.student_id4 as c15, 
              ref_1.ttt as c16
            from 
              students3 as ref_1
            where ref_1.xxxxxxxx is not NULL) as subq_0
        on (subq_0.c12 &&
-- 1927647495
 subq_0.c2)
      left join students as ref_2
      on (subq_0.c7 !=
-- 1323524
 ref_2.student_id)
  where ref_0.student_id2 is not NULL)
select  
    JSON_VALID
-- 1897234431
(
      subq_1.c0) as c0, 
    subq_1.c0 as c1, 
    97 as c2, 
    (select student_id2 from students)
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9
  from 
    (select  
          ref_3.c2 as c0
        from 
          jennifer_0 as ref_3
        where (1=1)) as subq_1
  where (null <=
-- 423873964
 subq_1.c0) 
    and (subq_1.c0 ||
-- 788415147
 VALUES
-- 1616090023
(
        subq_1.c0))
