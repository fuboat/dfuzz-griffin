select  
  ref_4.student_id3 as c0, 
  subq_0.c1 as c1
from 
  (select  
          greatest
-- 164688046
(
            ref_0.ttt,
            ref_2.ttt) as c0, 
          ref_0.student_id4 as c1, 
          ref_3.ttt as c2
        from 
          students3 as ref_0
            right join students as ref_1
                right join students3 as ref_2
                on ((ref_2.ttt is NULL) 
                    and (ref_1.student_id2 %
-- 1856130939
 ref_2.ttt))
              left join students3 as ref_3
              on ((select ttt from students3)
                     |
-- 1148917313
 ref_2.ttt)
            on (ref_0.ttt XOR
-- 236300691
 ref_3.ttt)
        where (ref_3.student_id4 is NULL) 
          and ((ref_0.xxxxxxxx OR
-- 1956246677
 (select ttt from students3)
                ) 
            and ((ref_2.xxxxxxxx >=
-- 2057116473
 ref_0.ttt) 
              or (ref_3.xxxxxxxx LIKE
-- 1519235462
 ref_0.ttt)))) as subq_0
    right join students as ref_4
    on ((ref_4.student_id is NULL) 
        and (subq_0.c2 XOR
-- 1894120867
 ref_4.student_id2))
where (VALUES
-- 191860517
(
      subq_0.c2) LIKE
-- 1543173172
 ref_4.student_id) 
  or (subq_0.c1 MOD
-- 815859315
 subq_0.c2)