select  
  subq_1.c1 as c0, 
  case when subq_1.c2 XOR
-- 1087848999
 subq_1.c2 then subq_1.c4 else subq_1.c4 end
     as c1, 
  subq_1.c1 as c2
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_2.student_id as c1, 
        case when (select student_id4 from students3)
               AND
-- 812227480
 ref_1.ttt then ref_1.ttt else ref_1.ttt end
           as c2, 
        ref_2.student_id3 as c3, 
        VALUES
-- 965419147
(
          ref_3.student_id2) as c4, 
        ref_2.student_id as c5
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id2 as c3
              from 
                students as ref_0
              where ref_0.student_id2 is NULL) as subq_0
          left join students3 as ref_1
              left join students as ref_2
              on ((1=1))
            right join students as ref_3
            on (ref_3.student_id3 is not NULL)
          on (ref_1.ttt <
-- 1012395799
 ref_1.ttt)
      where EXISTS (
        select  
            ref_1.student_id4 as c0, 
            ref_1.student_id4 as c1, 
            ref_5.student_id2 as c2
          from 
            students3 as ref_4
              inner join students as ref_5
              on (ref_4.ttt <
-- 955513616
 93)
          where ref_1.ttt &
-- 1144680264
 ref_5.student_id)) as subq_1
where (((subq_1.c1 *
-- 1053205362
 subq_1.c1) 
      and ((subq_1.c2 AND
-- 991571080
 subq_1.c0) 
        or (subq_1.c3 XOR
-- 859586793
 subq_1.c2))) 
    and (case when subq_1.c3 ^
-- 5896640
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
         ||
-- 1477207840
 subq_1.c5)) 
  or (subq_1.c2 OR
-- 1065569095
 subq_1.c4)