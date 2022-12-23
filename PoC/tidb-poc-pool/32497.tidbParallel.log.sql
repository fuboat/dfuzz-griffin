select  
  (select student_id2 from students)
     as c0
from 
  (select  
        ref_0.student_id4 as c0
      from 
        students3 as ref_0
              right join students as ref_1
              on (((select student_id from students)
                       <
-- 52165898
 ref_0.ttt) 
                  and ((ref_0.student_id4 ^
-- 766531234
 ref_1.student_id3) 
                    and (ref_1.student_id2 is NULL)))
            right join students as ref_2
              inner join students as ref_3
              on ((((select xxxxxxxx from students3)
                         &&
-- 2115172467
 (select ttt from students3)
                        ) 
                    and (ref_2.student_id is not NULL)) 
                  and (ref_2.student_id &
-- 204439060
 null))
            on (ref_0.student_id4 = ref_2.student_id )
          inner join students3 as ref_4
          on (ref_1.student_id2 = ref_4.student_id4 )
      where (1=1)) as subq_0
where case when subq_0.c0 is not NULL then case when subq_0.c0 |
-- 998597238
 subq_0.c0 then CHARACTER_LENGTH
-- 357801442
(
        (select xxxxxxxx from students3)
          ) else CHARACTER_LENGTH
-- 357801442
(
        (select xxxxxxxx from students3)
          ) end
       else case when subq_0.c0 |
-- 998597238
 subq_0.c0 then CHARACTER_LENGTH
-- 357801442
(
        (select xxxxxxxx from students3)
          ) else CHARACTER_LENGTH
-- 357801442
(
        (select xxxxxxxx from students3)
          ) end
       end
     &
-- 1615167308
 case when case when subq_0.c0 is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         AND
-- 1579789124
 coalesce((select xxxxxxxx from students3)
          ,
        null) then VALUES
-- 943639044
(
      subq_0.c0) else VALUES
-- 943639044
(
      subq_0.c0) end
    