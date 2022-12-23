select  
  subq_0.c0 as c0, 
  case when nullif(AES_DECRYPT
-- 980356728
(
          subq_0.c0,
          ref_1.student_id),
        null) >=
-- 1280321648
 (select ttt from students3)
         then ref_1.student_id else ref_1.student_id end
     as c1, 
  ref_1.student_id2 as c2, 
  ref_1.student_id2 as c3, 
  subq_0.c0 as c4, 
  case when ref_1.student_id =
-- 555996658
 null then subq_0.c0 else subq_0.c0 end
     as c5, 
  ref_1.student_id as c6, 
  (select student_id2 from students)
     as c7
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where nullif((select xxxxxxxx from students3)
              ,
            null) *
-- 8936987
 null) as subq_0
    right join students as ref_1
    on (EXISTS (
        select  
            ref_3.student_id2 as c0, 
            ref_2.ttt as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id3 as c3, 
            subq_0.c0 as c4
          from 
            students3 as ref_2
              left join students as ref_3
              on (ref_2.xxxxxxxx !=
-- 336465782
 ref_2.ttt)
          where ref_3.student_id2 is NULL))
where (subq_0.c0 OR
-- 1314218593
 (select ttt from students3)
      ) 
  or (null ^
-- 1452888574
 case when subq_0.c0 XOR
-- 478034945
 case when ref_1.student_id <
-- 601385644
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           then VALUES
-- 1001271361
(
        ref_1.student_id) else VALUES
-- 1001271361
(
        ref_1.student_id) end
      )