select  
  (select xxxxxxxx from students3)
     as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_4.student_id3 as c2, 
        ref_1.xxxxxxxx as c3
      from 
        students3 as ref_0
          inner join students3 as ref_1
            inner join students3 as ref_2
                left join students3 as ref_3
                on (ref_3.xxxxxxxx is NULL)
              left join students as ref_4
              on (ref_2.ttt <>
-- 981712364
 ref_3.student_id4)
            on (ref_1.xxxxxxxx OR
-- 334390700
 ref_3.ttt)
          on (((ref_2.xxxxxxxx >
-- 1171538404
 ref_3.xxxxxxxx) 
                or (ref_0.student_id4 =
-- 987036107
 ref_4.student_id3)) 
              or ((ref_4.student_id3 is not NULL) 
                or (((1<>1)) 
                  and (EXISTS (
                    select  
                        ref_2.xxxxxxxx as c0, 
                        ref_3.xxxxxxxx as c1
                      from 
                        students as ref_5
                      where (ref_2.xxxxxxxx <
-- 86291477
 ref_0.ttt) 
                        and (((select ttt from students3)
                               =
-- 557465977
 ref_0.ttt) 
                          and ((1<>1))))))))
      where ref_3.xxxxxxxx OR
-- 681501660
 ref_0.student_id4) as subq_0
where VALUES
-- 859154317
(
    subq_0.c1) LIKE
-- 972776057
 case when (select ttt from students3)
         <
-- 1763476884
 subq_0.c2 then null else null end
    