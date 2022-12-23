select  
  ref_4.student_id as c0, 
  ref_1.student_id3 as c1, 
  subq_0.c0 as c2
from 
  students as ref_0
      left join students as ref_1
      on (ref_0.student_id3 = ref_1.student_id )
    left join (select  
            ref_3.student_id3 as c0
          from 
            students3 as ref_2
              inner join students as ref_3
              on ((select ttt from students3)
                     >
-- 446340713
 ref_2.ttt)
          where ref_3.student_id3 >=
-- 1908518808
 ref_2.ttt) as subq_0
      right join students as ref_4
      on ((select xxxxxxxx from students3)
             *
-- 350322227
 (select xxxxxxxx from students3)
            )
    on (ref_0.student_id2 = ref_4.student_id )
where case when ref_0.student_id3 &
-- 1780695788
 null then VALUES
-- 2070199088
(
      ref_0.student_id3) else VALUES
-- 2070199088
(
      ref_0.student_id3) end
     XOR
-- 471990783
 cos
-- 1347001914
(
    nullif((select ttt from students3)
        ,
      case when (ref_4.student_id3 ||
-- 1500474762
 ref_1.student_id3) 
          or (null ||
-- 524305153
 ref_4.student_id2) then (select ttt from students3)
           else (select ttt from students3)
           end
        ))