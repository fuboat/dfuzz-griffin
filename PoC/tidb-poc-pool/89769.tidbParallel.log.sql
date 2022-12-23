select  
  subq_0.c3 as c0, 
  subq_0.c0 as c1, 
  subq_0.c3 as c2, 
  subq_0.c2 as c3
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_3.student_id as c2, 
        ref_3.student_id2 as c3
      from 
        students3 as ref_0
          inner join students3 as ref_1
              inner join students3 as ref_2
                inner join students as ref_3
                on (ref_2.xxxxxxxx <
-- 52165898
 ref_2.ttt)
              on (ref_2.ttt =
-- 17170620
 ref_2.student_id4)
            right join students as ref_4
            on (ref_2.student_id4 = ref_4.student_id )
          on ((1=1))
      where (1=1)) as subq_0
where subq_0.c0 *
-- 1470490118
 case when (subq_0.c2 &&
-- 281844238
 subq_0.c3) 
      or (subq_0.c1 *
-- 1470490118
 null) then case when VALUES
-- 110826703
(
          subq_0.c2) |
-- 1004012459
 (select ttt from students3)
           then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when VALUES
-- 110826703
(
          subq_0.c2) |
-- 1004012459
 (select ttt from students3)
           then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    