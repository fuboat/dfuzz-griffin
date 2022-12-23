select  
  ref_3.student_id3 as c0, 
  ref_0.student_id4 as c1, 
  ref_0.xxxxxxxx as c2, 
  case when ((ref_0.xxxxxxxx |
-- 151519934
 ref_0.ttt) 
        and (subq_0.c6 >=
-- 150517567
 ref_0.xxxxxxxx)) 
      and ((((ref_0.xxxxxxxx |
-- 151519934
 ref_0.ttt) 
            or (subq_0.c2 OR
-- 1095966189
 ref_0.ttt)) 
          or (((1<>1)) 
            and ((subq_0.c8 is NULL) 
              or ((ref_0.xxxxxxxx >=
-- 1034514500
 ref_0.ttt) 
                or (((ref_0.ttt is not NULL) 
                    or (ref_0.xxxxxxxx |
-- 151519934
 ref_0.ttt)) 
                  and ((1=1))))))) 
        or (ref_3.student_id3 >
-- 630668850
 subq_0.c7)) then ref_0.student_id4 else ref_0.student_id4 end
     as c3, 
  coalesce(subq_0.c4,
    subq_0.c1) as c4, 
  subq_0.c1 as c5, 
  ref_3.student_id2 as c6, 
  ref_0.ttt as c7, 
  ref_0.ttt as c8, 
  ref_3.student_id2 as c9, 
  ref_3.student_id3 as c10
from 
  students3 as ref_0
    inner join (select  
            ref_2.student_id2 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id3 as c3, 
            (select student_id4 from students3)
               as c4, 
            ref_1.student_id2 as c5, 
            ref_2.student_id2 as c6, 
            ref_2.student_id as c7, 
            ref_1.student_id2 as c8, 
            ref_1.student_id2 as c9, 
            ref_2.student_id2 as c10
          from 
            students as ref_1
              inner join students as ref_2
              on (ref_1.student_id is NULL)
          where ((1=1)) 
            or (null OR
-- 1232056856
 null)) as subq_0
      left join students as ref_3
      on (null ^
-- 235745791
 subq_0.c9)
    on (ref_0.xxxxxxxx =
-- 917679292
 ref_0.ttt)
where case when ref_0.xxxxxxxx *
-- 8936987
 16 then VALUES
-- 1716727459
(
      ref_0.xxxxxxxx) else VALUES
-- 1716727459
(
      ref_0.xxxxxxxx) end
     ||
-- 107734713
 nullif(ref_0.ttt,
    ref_0.ttt)