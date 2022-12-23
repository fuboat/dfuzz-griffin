select  
  subq_0.c7 as c0
from 
  (select  
        ref_4.student_id3 as c0, 
        ref_1.student_id as c1, 
        ref_5.student_id4 as c2, 
        ref_4.student_id2 as c3, 
        ref_4.student_id2 as c4, 
        ref_0.student_id as c5, 
        ref_5.student_id4 as c6, 
        ref_4.student_id as c7, 
        ref_1.student_id2 as c8, 
        coalesce((select xxxxxxxx from students3)
            ,
          ref_5.xxxxxxxx) as c9, 
        ref_6.student_id2 as c10, 
        case when 14 is NULL then ref_0.student_id2 else ref_0.student_id2 end
           as c11, 
        ref_0.student_id3 as c12
      from 
        students as ref_0
          left join students as ref_1
                left join students as ref_2
                  inner join students3 as ref_3
                  on ((1=1))
                on ((1<>1))
              left join students as ref_4
                inner join students3 as ref_5
                on ((ref_4.student_id *
-- 111537764
 (select xxxxxxxx from students3)
                        ) 
                    and (ref_5.ttt |
-- 786039021
 ref_5.student_id4))
              on (((1<>1)) 
                  or (ref_3.xxxxxxxx ||
-- 1615935710
 ref_2.student_id))
            inner join students as ref_6
            on ((ref_4.student_id is not NULL) 
                or (ref_5.ttt LIKE
-- 1739000681
 ref_5.ttt))
          on (((1=1)) 
              or ((select student_id from students)
                   is not NULL))
      where ref_5.ttt &
-- 760313750
 ref_5.xxxxxxxx) as subq_0
where ((null LIKE
-- 1739000681
 IFNULL
-- 791251530
(
        subq_0.c9,
        JSON_KEYS
-- 1222827834
(
          subq_0.c9))) 
    or (subq_0.c9 AND
-- 1395132002
 subq_0.c9)) 
  or (((subq_0.c9 *
-- 1911165193
 concat_ws
-- 693807394
(
          subq_0.c4,
          VALUES
-- 332682669
(
            subq_0.c9))) 
      or ((1<>1))) 
    and (EXISTS (
      select  
          subq_0.c12 as c0, 
          subq_0.c2 as c1
        from 
          students3 as ref_7
        where subq_0.c1 ||
-- 1502781486
 subq_0.c4)))