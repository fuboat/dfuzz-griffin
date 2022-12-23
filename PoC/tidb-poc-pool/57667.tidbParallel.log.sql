select  
  95 as c0, 
  subq_0.c5 as c1, 
  subq_0.c5 as c2, 
  subq_0.c3 as c3, 
  subq_0.c1 as c4, 
  subq_0.c4 as c5, 
  subq_0.c1 as c6, 
  subq_0.c2 as c7, 
  case when ((((subq_0.c3 >=
-- 1520223205
 subq_0.c0) 
            or (subq_0.c1 is not NULL)) 
          or (subq_0.c2 is not NULL)) 
        or (((1=1)) 
          and (8 XOR
-- 1251300606
 subq_0.c5))) 
      and ((BIN_TO_UUID
-- 2058907361
(
            subq_0.c4) AND
-- 624549797
 subq_0.c3) 
        and ((1=1))) then subq_0.c5 else subq_0.c5 end
     as c8, 
  coalesce(subq_0.c5,
    subq_0.c5) as c9
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_4.student_id4 as c1, 
        ref_1.student_id3 as c2, 
        ref_3.ttt as c3, 
        ref_4.student_id4 as c4, 
        ref_4.student_id4 as c5
      from 
        students as ref_0
                left join students as ref_1
                on (EXISTS (
                    select  
                        ref_1.student_id as c0
                      from 
                        students3 as ref_2
                      where null >
-- 1371499336
 (select student_id4 from students3)
                          ))
              inner join students3 as ref_3
                inner join students3 as ref_4
                on (ref_4.ttt /
-- 841148365
 ref_3.xxxxxxxx)
              on ((1=1))
            inner join students as ref_5
            on (ref_0.student_id2 = ref_5.student_id )
          right join students as ref_6
          on (ref_0.student_id2 >
-- 1414647625
 ref_3.ttt)
      where EXISTS (
        select  
            ref_6.student_id3 as c0
          from 
            students3 as ref_7
              inner join students3 as ref_8
                left join students3 as ref_9
                on (42 is not NULL)
              on ((ref_0.student_id2 is NULL) 
                  and (ref_9.ttt is NULL))
          where ref_9.ttt is NULL)) as subq_0
where (((subq_0.c5 is not NULL) 
      or ((subq_0.c3 >=
-- 1520223205
 subq_0.c0) 
        and (subq_0.c3 LIKE
-- 1583571043
 VALUES
-- 1028676782
(
            subq_0.c3)))) 
    or ((subq_0.c0 /
-- 1987231011
 subq_0.c0) 
      or (subq_0.c0 LIKE
-- 1113502215
 subq_0.c3))) 
  or (subq_0.c1 is NULL)