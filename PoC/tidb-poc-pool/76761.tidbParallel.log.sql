select  
  (select xxxxxxxx from students3)
     as c0, 
  subq_0.c2 as c1, 
  subq_0.c5 as c2, 
  subq_0.c5 as c3, 
  subq_0.c9 as c4, 
  subq_0.c4 as c5, 
  subq_0.c5 as c6, 
  subq_0.c9 as c7, 
  JSON_UNQUOTE
-- 909118513
(
    (select xxxxxxxx from students3)
      ) as c8, 
  (select student_id4 from students3)
     as c9, 
  subq_0.c6 as c10, 
  92 as c11, 
  subq_0.c1 as c12
from 
  (select  
        ref_3.student_id as c0, 
        (select student_id from students)
           as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id as c3, 
        ref_2.student_id4 as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_2.xxxxxxxx as c6, 
        ref_0.student_id as c7, 
        ref_2.ttt as c8, 
        ref_1.student_id4 as c9
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_1.xxxxxxxx is NULL)
          right join students3 as ref_2
            left join students as ref_3
            on ((1<>1))
          on (ref_2.ttt AND
-- 7937732
 ref_3.student_id)
      where (ref_1.xxxxxxxx &&
-- 237123558
 ref_1.xxxxxxxx) 
        and (ref_1.ttt is NULL)) as subq_0
where VALUES
-- 1650184072
(
    subq_0.c7) OR
-- 1305369615
 case when ((subq_0.c5 MOD
-- 1440727863
 subq_0.c8) 
        and ((subq_0.c1 *
-- 2033279397
 subq_0.c6) 
          and ((select ttt from students3)
               XOR
-- 1443908254
 subq_0.c7))) 
      or ((subq_0.c8 is NULL) 
        or (subq_0.c8 |
-- 827910825
 subq_0.c5)) then subq_0.c6 else subq_0.c6 end
    