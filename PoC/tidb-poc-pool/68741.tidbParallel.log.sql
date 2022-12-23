select  
  subq_0.c2 as c0, 
  coalesce(subq_0.c3,
    71) as c1
from 
  (select  
        coalesce(56,
          ref_2.student_id2) as c0, 
        ref_3.student_id4 as c1, 
        (select student_id from students)
           as c2, 
        (select student_id3 from students)
           as c3, 
        ref_1.student_id2 as c4, 
        ref_0.student_id4 as c5, 
        ref_0.xxxxxxxx as c6
      from 
        students3 as ref_0
            left join students as ref_1
              left join students as ref_2
              on (ref_1.student_id3 OR
-- 193977139
 null)
            on ((ref_0.xxxxxxxx %
-- 1834942419
 ref_2.student_id3) 
                and ((select ttt from students3)
                     XOR
-- 1176604391
 ref_1.student_id))
          inner join students3 as ref_3
          on (ref_0.student_id4 AND
-- 599693987
 ref_1.student_id3)
      where ref_1.student_id XOR
-- 2123676661
 ref_3.ttt) as subq_0
where subq_0.c5 %
-- 851659840
 case when coalesce(null,
        (select ttt from students3)
          ) ^
-- 2012128497
 subq_0.c2 then SUBTIME
-- 1461017685
(
      null,
      case when (EXISTS (
            select  
                subq_0.c2 as c0, 
                subq_0.c6 as c1, 
                subq_0.c2 as c2
              from 
                students3 as ref_4
                  left join students as ref_5
                  on (ref_5.student_id2 &&
-- 2132683493
 ref_4.xxxxxxxx)
              where ref_4.xxxxxxxx <
-- 1302781474
 ref_4.ttt)) 
          and (subq_0.c6 >
-- 381321256
 null) then VALUES
-- 1677309097
(
          subq_0.c2) else VALUES
-- 1677309097
(
          subq_0.c2) end
        ) else SUBTIME
-- 1461017685
(
      null,
      case when (EXISTS (
            select  
                subq_0.c2 as c0, 
                subq_0.c6 as c1, 
                subq_0.c2 as c2
              from 
                students3 as ref_4
                  left join students as ref_5
                  on (ref_5.student_id2 &&
-- 2132683493
 ref_4.xxxxxxxx)
              where ref_4.xxxxxxxx <
-- 1302781474
 ref_4.ttt)) 
          and (subq_0.c6 >
-- 381321256
 null) then VALUES
-- 1677309097
(
          subq_0.c2) else VALUES
-- 1677309097
(
          subq_0.c2) end
        ) end
    