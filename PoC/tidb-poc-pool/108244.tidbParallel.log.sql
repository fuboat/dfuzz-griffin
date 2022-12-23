select  
  subq_0.c2 as c0, 
  (select student_id2 from students)
     as c1, 
  subq_0.c3 as c2, 
  subq_0.c4 as c3, 
  subq_0.c0 as c4, 
  subq_0.c6 as c5, 
  subq_0.c9 as c6, 
  86 as c7, 
  subq_0.c4 as c8
from 
  (select  
        63 as c0, 
        ref_1.student_id4 as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id3 as c3, 
        ref_2.student_id4 as c4, 
        WEEK
-- 1479549128
(
          ref_2.ttt,
          ref_2.xxxxxxxx) as c5, 
        VALUES
-- 142225129
(
          ref_1.ttt) as c6, 
        ref_2.student_id4 as c7, 
        ref_0.student_id as c8, 
        ref_3.student_id as c9, 
        ref_1.student_id4 as c10
      from 
        students as ref_0
          right join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.xxxxxxxx %
-- 930369539
 ref_2.ttt)
            inner join students as ref_3
            on ((((ref_2.student_id4 is NULL) 
                    or (ref_1.ttt /
-- 1062526110
 ref_2.ttt)) 
                  and ((1<>1))) 
                and (ref_1.ttt is not NULL))
          on (ref_0.student_id2 = ref_1.student_id4 )
      where null <=
-- 1700684580
 ref_2.xxxxxxxx) as subq_0
where (subq_0.c5 %
-- 1850408031
 (select ttt from students3)
      ) 
  or (case when (select ttt from students3)
           XOR
-- 160720214
 null then case when subq_0.c3 ||
-- 1482606669
 subq_0.c10 then null else null end
         else case when subq_0.c3 ||
-- 1482606669
 subq_0.c10 then null else null end
         end
       !=
-- 114928237
 subq_0.c6)