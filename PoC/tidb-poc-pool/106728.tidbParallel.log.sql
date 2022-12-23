select distinct 
  subq_0.c2 as c0, 
  subq_0.c6 as c1, 
  subq_0.c3 as c2, 
  subq_0.c3 as c3, 
  subq_0.c8 as c4
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_2.student_id as c2, 
        ref_3.student_id as c3, 
        ref_3.student_id3 as c4, 
        100 as c5, 
        ref_3.student_id as c6, 
        83 as c7, 
        ref_4.student_id4 as c8, 
        ref_3.student_id as c9, 
        ref_0.xxxxxxxx as c10, 
        ref_1.xxxxxxxx as c11
      from 
        students3 as ref_0
          inner join students3 as ref_1
            inner join students as ref_2
                right join students as ref_3
                on (ref_3.student_id3 *
-- 150122846
 (select ttt from students3)
                      )
              left join students3 as ref_4
              on ((select ttt from students3)
                     LIKE
-- 1722060049
 null)
            on (ref_4.xxxxxxxx XOR
-- 1336092622
 ref_1.xxxxxxxx)
          on (ref_2.student_id3 <
-- 1012502954
 ref_0.ttt)
      where VALUES
-- 2070199088
(
          ref_4.xxxxxxxx) =
-- 570073850
 ref_2.student_id2) as subq_0
where ((null |
-- 1859031536
 nullif(subq_0.c4,
        subq_0.c5)) 
    or (subq_0.c4 &&
-- 2114738097
 subq_0.c7)) 
  and (case when null %
-- 608413784
 subq_0.c10 then subq_0.c0 else subq_0.c0 end
       is NULL)