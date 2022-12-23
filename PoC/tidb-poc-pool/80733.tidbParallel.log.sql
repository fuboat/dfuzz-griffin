select  
  case when subq_0.c5 *
-- 1760243555
 subq_0.c5 then RANDOM_BYTES
-- 1124220263
(
      subq_0.c0) else RANDOM_BYTES
-- 1124220263
(
      subq_0.c0) end
     as c0, 
  subq_0.c4 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  subq_0.c0 as c4, 
  subq_0.c5 as c5, 
  subq_0.c0 as c6, 
  subq_0.c3 as c7, 
  case when (select xxxxxxxx from students3)
         is NULL then subq_0.c1 else subq_0.c1 end
     as c8
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        encode
-- 83821533
(
          ref_0.student_id3,
          ref_1.xxxxxxxx) as c1, 
        (select ttt from students3)
           as c2, 
        ref_1.student_id4 as c3, 
        VALUES
-- 571876647
(
          ref_2.ttt) as c4, 
        ref_0.student_id2 as c5, 
        ref_1.ttt as c6, 
        57 as c7
      from 
        students as ref_0
          right join students3 as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx &
-- 1984210012
 ref_2.ttt)
          on (ref_0.student_id3 &&
-- 1633108117
 ref_1.student_id4)
      where ref_2.ttt &&
-- 593209441
 ref_2.xxxxxxxx) as subq_0
where subq_0.c4 <=
-- 1431419379
 case when subq_0.c1 is NULL then (select ttt from students3)
       else (select ttt from students3)
       end
    