select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  subq_0.c1 as c2, 
  subq_0.c4 as c3, 
  subq_0.c3 as c4, 
  72 as c5, 
  subq_0.c0 as c6, 
  subq_0.c3 as c7
from 
  (select  
        ref_0.student_id as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_3.student_id as c2, 
        case when ref_4.student_id4 >
-- 560130791
 ref_1.xxxxxxxx then ref_5.student_id4 else ref_5.student_id4 end
           as c3, 
        ref_2.student_id3 as c4
      from 
        students as ref_0
              left join students3 as ref_1
              on ((1<>1))
            inner join students as ref_2
            on ((1<>1))
          right join students as ref_3
            left join students3 as ref_4
              inner join students3 as ref_5
              on ((ref_4.ttt /
-- 1653567869
 ref_5.xxxxxxxx) 
                  and (ref_4.ttt &
-- 140921664
 ref_4.student_id4))
            on (ref_5.xxxxxxxx /
-- 213576803
 ref_5.xxxxxxxx)
          on (ref_1.ttt !=
-- 1648230642
 ref_1.xxxxxxxx)
      where ref_1.xxxxxxxx MOD
-- 1921633998
 ref_1.ttt) as subq_0
where ((20 ||
-- 292594697
 subq_0.c0) 
    or ((1=1))) 
  and (VALUES
-- 1439046852
(
      subq_0.c3) OR
-- 1287483036
 subq_0.c1)