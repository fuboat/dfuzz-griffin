select  
  subq_0.c0 as c0, 
  subq_1.c3 as c1
from 
  (select  
          ref_2.ttt as c0, 
          ref_1.xxxxxxxx as c1, 
          66 as c2
        from 
          students3 as ref_0
              left join students3 as ref_1
              on (null &&
-- 1866993342
 ref_1.ttt)
            left join students3 as ref_2
            on (ref_2.xxxxxxxx is not NULL)
        where ((ref_2.xxxxxxxx >=
-- 519614992
 ref_2.student_id4) 
            or (ref_0.xxxxxxxx is not NULL)) 
          and (60 is not NULL)) as subq_0
    left join (select  
          ref_3.xxxxxxxx as c0, 
          ref_3.ttt as c1, 
          ref_3.student_id4 as c2, 
          ref_3.xxxxxxxx as c3
        from 
          students3 as ref_3
        where ref_3.student_id4 !=
-- 1201105622
 ref_3.ttt) as subq_1
    on (subq_0.c2 is not NULL)
where case when subq_0.c0 ^
-- 830284060
 UNCOMPRESSED_LENGTH
-- 828556318
(
        subq_1.c3) then subq_1.c2 else subq_1.c2 end
     XOR
-- 1606016843
 VALUES
-- 1840304726
(
    subq_1.c3)