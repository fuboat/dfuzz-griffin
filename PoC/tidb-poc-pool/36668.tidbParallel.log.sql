select  
  subq_1.c2 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  ref_0.student_id4 as c2, 
  69 as c3, 
  DATEDIFF
-- 1228271702
(
    subq_0.c0,
    subq_1.c1) as c4
from 
  students3 as ref_0
      left join (select  
            ref_2.student_id2 as c0, 
            ref_1.student_id2 as c1
          from 
            students as ref_1
              left join students as ref_2
              on (ref_1.student_id2 !=
-- 960657146
 null)
          where (select ttt from students3)
               <>
-- 195197077
 null) as subq_0
      on ((subq_0.c1 LIKE
-- 872800250
 ref_0.ttt) 
          and ((ref_0.xxxxxxxx <
-- 996029941
 ref_0.student_id4) 
            and ((1=1))))
    inner join (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          case when (null OR
-- 812135661
 (select ttt from students3)
                  ) 
              or (EXISTS (
                select  
                    ref_4.student_id2 as c0, 
                    54 as c1, 
                    ref_3.student_id as c2, 
                    ref_3.student_id3 as c3, 
                    ref_3.student_id3 as c4, 
                    ref_3.student_id3 as c5, 
                    ref_4.student_id2 as c6, 
                    (select xxxxxxxx from students3)
                       as c7, 
                    ref_3.student_id as c8, 
                    (select student_id4 from students3)
                       as c9, 
                    ref_4.student_id2 as c10, 
                    ref_3.student_id2 as c11, 
                    ref_3.student_id3 as c12
                  from 
                    students as ref_4
                  where (66 >
-- 867769063
 null) 
                    or ((1<>1)))) then ref_3.student_id else ref_3.student_id end
             as c2
        from 
          students as ref_3
        where (select ttt from students3)
             XOR
-- 1141010563
 (select xxxxxxxx from students3)
            ) as subq_1
    on (subq_1.c1 <=
-- 1600371097
 case when ref_0.student_id4 =
-- 647336451
 ref_0.xxxxxxxx then ref_0.ttt else ref_0.ttt end
          )
where subq_0.c1 >=
-- 2136418493
 VALUES
-- 1368887374
(
    ref_0.ttt)