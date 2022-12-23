select  
  subq_0.c8 as c0, 
  subq_0.c8 as c1
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id as c2, 
        ref_1.student_id as c3, 
        55 as c4, 
        ref_0.student_id as c5, 
        ref_1.student_id3 as c6, 
        ref_1.student_id3 as c7, 
        ref_0.student_id as c8, 
        ref_3.student_id3 as c9
      from 
        students as ref_0
          left join students as ref_1
              left join students as ref_2
              on ((ref_2.student_id <=
-- 1674286585
 null) 
                  or ((select ttt from students3)
                       ||
-- 1121659524
 null))
            left join students as ref_3
            on ((select xxxxxxxx from students3)
                   |
-- 1510318460
 ref_1.student_id)
          on (ref_0.student_id = ref_2.student_id )
      where ATAN
-- 417788168
(
          ref_3.student_id2,
          case when (ref_3.student_id2 is NULL) 
              or (ref_1.student_id3 is NULL) then null else null end
            ) %
-- 216125060
 VALUES
-- 1240639467
(
          ref_3.student_id3)) as subq_0
where nullif(subq_0.c6,
    subq_0.c9) %
-- 1191428862
 case when case when (subq_0.c4 is not NULL) 
          and ((1<>1)) then (select ttt from students3)
           else (select ttt from students3)
           end
         AND
-- 1021995857
 null then case when subq_0.c0 <=
-- 1674286585
 least
-- 922527672
(
          subq_0.c4,
          null) then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when subq_0.c0 <=
-- 1674286585
 least
-- 922527672
(
          subq_0.c4,
          null) then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    