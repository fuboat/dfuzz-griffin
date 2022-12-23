select  
  subq_0.c2 as c0
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_5.student_id as c1, 
        ref_6.student_id3 as c2
      from 
        students3 as ref_0
                inner join students as ref_1
                on (ref_0.student_id4 is not NULL)
              left join students as ref_2
                  right join students3 as ref_3
                  on (ref_2.student_id2 = ref_3.student_id4 )
                right join students3 as ref_4
                on ((select ttt from students3)
                       >=
-- 452867621
 ref_2.student_id3)
              on ((ref_3.xxxxxxxx &
-- 1956297539
 ref_0.xxxxxxxx) 
                  and (ref_4.xxxxxxxx !=
-- 1315634022
 ref_4.xxxxxxxx))
            right join students as ref_5
            on (ref_2.student_id2 = ref_5.student_id )
          left join students as ref_6
            right join students as ref_7
            on ((select ttt from students3)
                   %
-- 608413784
 (select xxxxxxxx from students3)
                  )
          on (ref_5.student_id3 = ref_6.student_id )
      where ((ref_0.xxxxxxxx <
-- 6939507
 ref_0.xxxxxxxx) 
          and ((((select xxxxxxxx from students3)
                   is NULL) 
              or ((ref_3.xxxxxxxx |
-- 2032894977
 ref_4.xxxxxxxx) 
                or (ref_7.student_id3 is NULL))) 
            or (ref_3.ttt OR
-- 1276673168
 ref_0.student_id4))) 
        or (ref_4.ttt ||
-- 1543324176
 ref_3.ttt)) as subq_0
where subq_0.c0 MOD
-- 1433102829
 VALUES
-- 1594643385
(
    subq_0.c2)