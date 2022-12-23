select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1, 
  subq_1.c1 as c2, 
  17 as c3, 
  subq_1.c0 as c4, 
  case when subq_1.c0 XOR
-- 1145336947
 subq_1.c0 then subq_1.c2 else subq_1.c2 end
     as c5, 
  subq_1.c2 as c6
from 
  (select  
        subq_0.c3 as c0, 
        ref_1.ttt as c1, 
        subq_0.c3 as c2
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                (select student_id3 from students)
                   as c2, 
                ref_0.student_id2 as c3
              from 
                students as ref_0
              where ref_0.student_id |
-- 169916240
 (select ttt from students3)
                  ) as subq_0
          right join students3 as ref_1
          on ((((ref_1.xxxxxxxx &
-- 1950622654
 ref_1.xxxxxxxx) 
                  and (ref_1.xxxxxxxx !=
-- 1802148194
 subq_0.c0)) 
                and ((1<>1))) 
              or (ref_1.ttt is not NULL))
      where (ref_1.xxxxxxxx &&
-- 376358898
 ref_1.student_id4) 
        or (ref_1.ttt <>
-- 1411681975
 ref_1.xxxxxxxx)) as subq_1
where VALUES
-- 1993393988
(
    subq_1.c2) |
-- 1799906078
 subq_1.c0