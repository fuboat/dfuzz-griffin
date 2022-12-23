select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12
from 
  (select  
        ref_1.xxxxxxxx as c0
      from 
        students as ref_0
                left join students3 as ref_1
                on ((1=1))
              right join students as ref_2
              on (ref_1.xxxxxxxx >=
-- 767066249
 ref_0.student_id2)
            inner join students3 as ref_3
                right join students as ref_4
                on (ref_3.student_id4 = ref_4.student_id )
              inner join students as ref_5
              on (ref_5.student_id2 <=
-- 1143408282
 ref_3.ttt)
            on ((((1<>1)) 
                  or (ref_5.student_id is NULL)) 
                or (((ref_3.xxxxxxxx ^
-- 1047372231
 ref_3.ttt) 
                    and (ref_3.xxxxxxxx ||
-- 120306710
 ref_3.xxxxxxxx)) 
                  or (((1=1)) 
                    or (ref_0.student_id3 is NULL))))
          inner join students as ref_6
            right join students as ref_7
            on ((select ttt from students3)
                   ^
-- 452456682
 null)
          on (ref_3.xxxxxxxx ||
-- 217871137
 ref_1.ttt)
      where ref_3.xxxxxxxx /
-- 1432114613
 ref_1.ttt) as subq_0
where VALUES
-- 1851329519
(
    subq_0.c0) LIKE
-- 1780172261
 subq_0.c0