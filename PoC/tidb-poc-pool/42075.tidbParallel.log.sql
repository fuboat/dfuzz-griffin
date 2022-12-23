select  
  subq_0.c8 as c0
from 
  (select  
        ref_2.ttt as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_7.student_id2 as c2, 
        ref_7.student_id2 as c3, 
        ref_1.ttt as c4, 
        ref_0.student_id as c5, 
        ref_1.student_id4 as c6, 
        ref_9.student_id as c7, 
        ref_0.student_id as c8, 
        ref_5.student_id3 as c9, 
        ref_0.student_id2 as c10, 
        VALUES
-- 1221626687
(
          ref_6.xxxxxxxx) as c11, 
        ref_2.xxxxxxxx as c12, 
        ref_3.student_id2 as c13, 
        (select student_id from students)
           as c14, 
        ref_2.xxxxxxxx as c15
      from 
        students as ref_0
            inner join students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.ttt =
-- 2001621158
 ref_1.xxxxxxxx)
              right join students as ref_3
              on (ref_2.ttt is not NULL)
            on ((EXISTS (
                  select distinct 
                      ref_2.xxxxxxxx as c0, 
                      ref_0.student_id3 as c1
                    from 
                      students as ref_4
                    where (1<>1))) 
                and ((1=1)))
          inner join students as ref_5
              inner join students3 as ref_6
                inner join students as ref_7
                on (EXISTS (
                    select  
                        ref_8.student_id as c0
                      from 
                        students as ref_8
                      where ref_8.student_id ^
-- 1536932342
 (select xxxxxxxx from students3)
                          ))
              on (ref_6.xxxxxxxx <=
-- 231684179
 ref_6.ttt)
            right join students as ref_9
            on (ref_6.ttt &&
-- 17435164
 ref_6.xxxxxxxx)
          on (ref_1.xxxxxxxx XOR
-- 324295909
 ref_6.xxxxxxxx)
      where ref_0.student_id >=
-- 1808141220
 ref_9.student_id2) as subq_0
where (((subq_0.c0 /
-- 1342709943
 subq_0.c15) 
      and (subq_0.c11 ||
-- 1622453485
 subq_0.c11)) 
    and (subq_0.c11 is NULL)) 
  or (case when null &&
-- 1367426141
 subq_0.c14 then case when (select student_id4 from students3)
             is NULL then subq_0.c15 else subq_0.c15 end
         else case when (select student_id4 from students3)
             is NULL then subq_0.c15 else subq_0.c15 end
         end
       ^
-- 1753390924
 subq_0.c12)