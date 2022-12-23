select  
  subq_0.c3 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  (select student_id3 from students)
     as c3
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_4.student_id4 as c1, 
        ref_2.xxxxxxxx as c2, 
        ref_1.student_id4 as c3, 
        ref_4.student_id4 as c4
      from 
        students as ref_0
          right join students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.ttt = ref_2.ttt )
              left join students as ref_3
              on ((1<>1))
            right join students3 as ref_4
            on (ref_4.ttt &
-- 610515434
 ref_3.student_id2)
          on (ref_1.student_id4 LIKE
-- 1503885238
 ref_4.xxxxxxxx)
      where ref_1.xxxxxxxx LIKE
-- 1402961682
 ref_2.xxxxxxxx) as subq_0
where ((((subq_0.c0 is NULL) 
        or (EXISTS (
          select  
              ref_5.xxxxxxxx as c0
            from 
              students3 as ref_5
                  left join students as ref_6
                  on (((1<>1)) 
                      and (subq_0.c2 &&
-- 791698927
 ref_5.ttt))
                inner join students as ref_7
                on (ref_5.ttt /
-- 1476153275
 subq_0.c2)
            where subq_0.c2 %
-- 511702305
 ref_5.ttt))) 
      or ((subq_0.c2 <>
-- 588219756
 (select ttt from students3)
            ) 
        and (case when subq_0.c4 is NULL then subq_0.c4 else subq_0.c4 end
             AND
-- 861543921
 subq_0.c0))) 
    and (subq_0.c0 LIKE
-- 1722060049
 null)) 
  or (subq_0.c1 MOD
-- 1748349614
 VALUES
-- 761267672
(
      subq_0.c3))