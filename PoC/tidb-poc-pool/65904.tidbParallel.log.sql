select  
  subq_0.c3 as c0, 
  subq_0.c7 as c1
from 
  (select  
        ref_4.student_id3 as c0, 
        ref_3.ttt as c1, 
        ref_1.ttt as c2, 
        ref_2.student_id3 as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_0.ttt as c5, 
        ref_3.ttt as c6, 
        (select ttt from students3)
           as c7
      from 
        students3 as ref_0
              left join students3 as ref_1
              on ((ref_1.xxxxxxxx =
-- 1827462271
 ref_1.ttt) 
                  or (ref_0.xxxxxxxx is not NULL))
            right join students as ref_2
              left join students3 as ref_3
              on (ref_3.ttt =
-- 1221216242
 ref_3.ttt)
            on ((49 =
-- 1984459928
 ref_0.ttt) 
                or (ref_2.student_id2 OR
-- 1921633998
 ref_0.ttt))
          right join students as ref_4
          on (ref_1.student_id4 = ref_4.student_id )
      where ref_0.xxxxxxxx <=
-- 141056561
 ref_0.xxxxxxxx) as subq_0
where VALUES
-- 1499833713
(
    subq_0.c3) %
-- 498900178
 subq_0.c1