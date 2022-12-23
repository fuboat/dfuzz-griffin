select  
  subq_0.c1 as c0
from 
  students3 as ref_0
      right join (select  
            ref_2.student_id as c0, 
            ref_2.student_id as c1, 
            ref_4.student_id2 as c2, 
            ref_1.ttt as c3
          from 
            students3 as ref_1
                right join students as ref_2
                on ((ref_2.student_id3 ||
-- 2136797417
 ref_2.student_id3) 
                    or (ref_1.ttt <>
-- 431484170
 ref_1.xxxxxxxx))
              left join students as ref_3
                right join students as ref_4
                on (EXISTS (
                    select  
                        29 as c0, 
                        76 as c1, 
                        ref_3.student_id3 as c2, 
                        ref_3.student_id as c3, 
                        ref_3.student_id as c4
                      from 
                        students3 as ref_5
                      where 57 is not NULL))
              on (ref_1.student_id4 is not NULL)
          where ((ref_1.xxxxxxxx <=
-- 1996214048
 ref_1.ttt) 
              or (((ref_1.xxxxxxxx OR
-- 1891260695
 ref_1.xxxxxxxx) 
                  and (((1<>1)) 
                    or (ref_1.xxxxxxxx XOR
-- 1195376944
 ref_3.student_id))) 
                or (ref_4.student_id3 is not NULL))) 
            or (ref_1.xxxxxxxx !=
-- 1165098628
 ref_1.xxxxxxxx)) as subq_0
      on (subq_0.c2 is NULL)
    left join (select  
            ref_6.student_id3 as c0, 
            ref_7.xxxxxxxx as c1
          from 
            students as ref_6
              left join students3 as ref_7
              on (ref_7.ttt ||
-- 132807297
 ref_7.xxxxxxxx)
          where ref_7.xxxxxxxx ^
-- 1072675177
 75) as subq_1
      inner join students as ref_8
      on ((subq_1.c1 ^
-- 2019597553
 (select ttt from students3)
              ) 
          or (subq_1.c0 ^
-- 1054739193
 subq_1.c0))
    on (ref_0.xxxxxxxx >=
-- 587953612
 subq_1.c1)
where ref_0.xxxxxxxx ^
-- 2019597553
 VALUES
-- 88705981
(
    subq_1.c0)