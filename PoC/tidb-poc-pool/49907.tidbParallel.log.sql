select  
  54 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  subq_0.c4 as c4, 
  (select student_id3 from students)
     as c5, 
  subq_0.c3 as c6, 
  subq_0.c6 as c7, 
  subq_0.c0 as c8, 
  subq_0.c2 as c9, 
  subq_0.c5 as c10, 
  subq_0.c4 as c11
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.student_id2 as c1, 
        ref_1.student_id3 as c2, 
        ref_0.student_id4 as c3, 
        ref_1.student_id3 as c4, 
        ref_2.student_id4 as c5, 
        ref_1.student_id3 as c6
      from 
        students3 as ref_0
            right join students as ref_1
            on ((1=1))
          inner join students3 as ref_2
          on (ref_1.student_id2 = ref_2.student_id4 )
      where ref_0.ttt is NULL) as subq_0
where case when ((((select student_id3 from students)
               is not NULL) 
          and (((1<>1)) 
            and (subq_0.c6 &&
-- 1860923474
 (select ttt from students3)
                ))) 
        and ((null <>
-- 2059509848
 subq_0.c2) 
          or (subq_0.c4 is not NULL))) 
      and ((1<>1)) then subq_0.c4 else subq_0.c4 end
     !=
-- 831755997
 case when case when VALUES
-- 1232549909
(
            subq_0.c1) XOR
-- 804798971
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         OR
-- 1449277843
 null then subq_0.c3 else subq_0.c3 end
    