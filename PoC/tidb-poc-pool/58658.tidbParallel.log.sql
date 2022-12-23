select  
  ref_0.student_id4 as c0
from 
  students3 as ref_0
where EXISTS (
  select  
      subq_0.c2 as c0
    from 
      (select  
            ref_1.student_id4 as c0, 
            ref_4.student_id3 as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id2 as c3, 
            ref_5.ttt as c4, 
            ref_1.ttt as c5, 
            29 as c6
          from 
            students3 as ref_1
                left join students as ref_2
                on (((ref_2.student_id3 %
-- 1975410584
 ref_0.ttt) 
                      and (ref_1.student_id4 &
-- 1135304773
 ref_1.xxxxxxxx)) 
                    and ((EXISTS (
                        select  
                            99 as c0, 
                            ref_3.student_id3 as c1, 
                            ref_2.student_id as c2, 
                            ref_2.student_id as c3
                          from 
                            students as ref_3
                          where ref_3.student_id3 is NULL)) 
                      and (ref_0.ttt MOD
-- 1731282077
 ref_1.xxxxxxxx)))
              inner join students as ref_4
                right join students3 as ref_5
                on (ref_0.ttt OR
-- 363238199
 ref_5.ttt)
              on (ref_1.ttt LIKE
-- 2001625606
 ref_1.xxxxxxxx)
          where ref_0.xxxxxxxx >=
-- 448624706
 ref_4.student_id2) as subq_0
    where subq_0.c1 <>
-- 1342845040
 VALUES
-- 787462801
(
        subq_0.c3))