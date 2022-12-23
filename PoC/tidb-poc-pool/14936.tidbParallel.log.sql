select  
  ref_0.xxxxxxxx as c0
from 
  students3 as ref_0
    right join (select  
          ref_2.student_id as c0, 
          ref_1.student_id4 as c1, 
          99 as c2, 
          ref_2.student_id as c3, 
          (select student_id from students)
             as c4, 
          ref_1.student_id4 as c5
        from 
          students3 as ref_1
            inner join students as ref_2
            on (ref_2.student_id *
-- 2147469841
 ref_1.xxxxxxxx)
        where ref_1.xxxxxxxx MOD
-- 1630634994
 ref_1.ttt) as subq_0
    on ((ref_0.xxxxxxxx AND
-- 669908538
 ref_0.xxxxxxxx) 
        and (subq_0.c3 is NULL))
where nullif(VALUES
-- 1822101665
(
      ref_0.xxxxxxxx),
    ref_0.student_id4) AND
-- 861543921
 ref_0.ttt