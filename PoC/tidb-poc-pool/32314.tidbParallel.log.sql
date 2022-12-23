select  
  subq_0.c1 as c0
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id as c1, 
        (select student_id3 from students)
           as c2, 
        ref_2.xxxxxxxx as c3
      from 
        students3 as ref_0
              left join students as ref_1
              on (ref_1.student_id3 is NULL)
            left join students3 as ref_2
            on (ref_0.ttt = ref_2.ttt )
          right join students as ref_3
          on (ref_1.student_id !=
-- 643434610
 ref_0.ttt)
      where ref_2.ttt LIKE
-- 592841559
 ref_0.xxxxxxxx) as subq_0
where case when subq_0.c0 is NULL then subq_0.c3 else subq_0.c3 end
     *
-- 710437044
 case when case when ((select ttt from students3)
               LIKE
-- 947253929
 (select ttt from students3)
              ) 
          or (null !=
-- 410407814
 (select ttt from students3)
              ) then subq_0.c1 else subq_0.c1 end
         is NULL then VALUES
-- 797089569
(
      subq_0.c2) else VALUES
-- 797089569
(
      subq_0.c2) end
    