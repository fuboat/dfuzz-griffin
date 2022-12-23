select  
  ref_2.xxxxxxxx as c0, 
  subq_0.c2 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_1.student_id3 as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
            inner join students as ref_1
            on (ref_0.ttt <>
-- 711845894
 ref_0.ttt)
        where ref_0.ttt <=
-- 1569229320
 ref_0.xxxxxxxx) as subq_0
    right join students3 as ref_2
    on (((1=1)) 
        or (ref_2.ttt |
-- 786039021
 ref_2.xxxxxxxx))
where ((((1<>1)) 
      and (((subq_0.c0 is not NULL) 
          and ((((select student_id from students)
                   OR
-- 318561886
 ref_2.ttt) 
              and (ref_2.ttt *
-- 1631518149
 ref_2.xxxxxxxx)) 
            and (EXISTS (
              select  
                  ref_3.xxxxxxxx as c0, 
                  56 as c1, 
                  ref_3.xxxxxxxx as c2
                from 
                  students3 as ref_3
                where ref_2.ttt is not NULL)))) 
        and (ref_2.xxxxxxxx MOD
-- 1630634994
 subq_0.c2))) 
    and ((EXISTS (
        select  
            ref_7.ttt as c0
          from 
            students as ref_4
                inner join students3 as ref_5
                on ((1=1))
              right join students as ref_6
                inner join students3 as ref_7
                on (subq_0.c2 XOR
-- 1675518157
 subq_0.c2)
              on (ref_5.xxxxxxxx =
-- 231602422
 ref_7.ttt)
          where (EXISTS (
              select  
                  ref_8.student_id as c0, 
                  ref_6.student_id2 as c1
                from 
                  students as ref_8
                where (1<>1))) 
            and (((1=1)) 
              or (subq_0.c2 %
-- 1827336327
 ref_4.student_id3)))) 
      or (subq_0.c2 is NULL))) 
  or (subq_0.c1 >
-- 1566288819
 VALUES
-- 298662559
(
      subq_0.c0))