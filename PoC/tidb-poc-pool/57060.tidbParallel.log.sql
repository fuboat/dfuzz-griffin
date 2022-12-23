select  
  ref_4.student_id3 as c0, 
  case when ref_4.student_id3 LIKE
-- 1866684974
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c1, 
  ref_3.student_id4 as c2, 
  ref_4.student_id as c3, 
  31 as c4, 
  ref_4.student_id as c5, 
  (select student_id from students)
     as c6, 
  subq_1.c4 as c7, 
  case when EXISTS (
      select  
          ref_9.student_id3 as c0, 
          ref_7.student_id4 as c1
        from 
          students3 as ref_7
            left join students3 as ref_8
              left join students as ref_9
              on (subq_0.c0 OR
-- 248513445
 ref_3.xxxxxxxx)
            on (ref_8.ttt >=
-- 603293055
 ref_7.xxxxxxxx)
        where VALUES
-- 889861644
(
            ref_9.student_id2) >=
-- 1895836978
 ref_7.xxxxxxxx) then subq_0.c0 else subq_0.c0 end
     as c8, 
  2 as c9, 
  ref_4.student_id3 as c10, 
  subq_1.c6 as c11, 
  (select student_id4 from students3)
     as c12, 
  coalesce(subq_1.c1,
    subq_1.c3) as c13, 
  ref_3.ttt as c14, 
  subq_1.c6 as c15, 
  ref_3.student_id4 as c16, 
  subq_1.c5 as c17, 
  coalesce(subq_1.c4,
    nullif(subq_1.c5,
      subq_1.c3)) as c18, 
  subq_1.c7 as c19, 
  58 as c20, 
  subq_1.c6 as c21, 
  subq_1.c3 as c22, 
  subq_0.c1 as c23, 
  ref_3.ttt as c24, 
  subq_0.c2 as c25, 
  ref_3.student_id4 as c26, 
  ref_4.student_id as c27, 
  subq_0.c2 as c28, 
  ref_3.xxxxxxxx as c29, 
  subq_1.c1 as c30, 
  6 as c31, 
  ref_3.student_id4 as c32
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_0.xxxxxxxx as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_1.student_id as c2, 
              ref_1.student_id as c3, 
              ref_2.student_id3 as c4, 
              ref_2.student_id3 as c5
            from 
              students as ref_1
                inner join students as ref_2
                on (ref_0.ttt MOD
-- 1411738193
 null)
            where (1<>1))) as subq_0
    right join students3 as ref_3
      inner join students as ref_4
        right join (select  
              (select student_id from students)
                 as c0, 
              ref_5.student_id2 as c1, 
              ref_5.student_id as c2, 
              ref_5.student_id2 as c3, 
              89 as c4, 
              83 as c5, 
              ref_5.student_id2 as c6, 
              ref_5.student_id3 as c7
            from 
              students as ref_5
            where ref_5.student_id is not NULL) as subq_1
        on (subq_1.c5 &&
-- 541088978
 (select ttt from students3)
              )
      on ((EXISTS (
            select  
                subq_1.c0 as c0, 
                ref_3.ttt as c1, 
                subq_1.c5 as c2, 
                ref_6.student_id2 as c3, 
                subq_1.c1 as c4, 
                subq_1.c1 as c5, 
                ref_6.student_id as c6
              from 
                students as ref_6
              where (1=1))) 
          and (subq_1.c1 is NULL))
    on (((1=1)) 
        and (ref_4.student_id3 is not NULL))
where (select ttt from students3)
     /
-- 158155310
 ref_3.xxxxxxxx