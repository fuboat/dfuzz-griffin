select  
  subq_0.c2 as c0, 
  (select student_id3 from students)
     as c1
from 
  (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id3 as c2, 
          ref_2.xxxxxxxx as c3
        from 
          students3 as ref_0
            right join students as ref_1
              inner join students3 as ref_2
              on ((ref_2.ttt is NULL) 
                  and (ref_1.student_id &
-- 1883490248
 ref_2.xxxxxxxx))
            on (ref_2.student_id4 is not NULL)
        where ref_0.xxxxxxxx is NULL) as subq_0
    right join (select  
          ref_3.student_id as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id2 as c3, 
          FLOOR
-- 311379661
(
            34) as c4, 
          ref_3.student_id3 as c5
        from 
          students as ref_3
        where ref_3.student_id3 >
-- 416292561
 coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              )) as subq_1
    on (subq_0.c2 is not NULL)
where ((subq_0.c3 XOR
-- 132520821
 subq_0.c0) 
    or ((1=1))) 
  and (case when subq_1.c2 <
-- 2056796100
 null then (select ttt from students3)
         else (select ttt from students3)
         end
       %
-- 98247530
 case when subq_0.c3 &
-- 511066057
 subq_0.c3 then VALUES
-- 1023720679
(
        subq_1.c0) else VALUES
-- 1023720679
(
        subq_1.c0) end
      )