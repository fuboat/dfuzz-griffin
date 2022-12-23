select  
  ref_0.ttt as c0, 
  ref_0.student_id4 as c1, 
  subq_0.c4 as c2, 
  ref_0.student_id4 as c3
from 
  students3 as ref_0
    left join students3 as ref_1
      inner join (select  
            (select ttt from students3)
               as c0, 
            ref_5.ttt as c1, 
            ref_4.student_id4 as c2, 
            ref_2.student_id2 as c3, 
            ref_3.student_id4 as c4, 
            ref_3.ttt as c5
          from 
            students as ref_2
              inner join students3 as ref_3
                  right join students3 as ref_4
                  on ((ref_3.xxxxxxxx is NULL) 
                      or ((1=1)))
                inner join students3 as ref_5
                on (ref_3.xxxxxxxx |
-- 581045979
 ref_5.xxxxxxxx)
              on (ref_2.student_id = ref_4.student_id4 )
          where ((ref_4.ttt ^
-- 91431327
 ref_3.xxxxxxxx) 
              and (ref_3.student_id4 is NULL)) 
            and ((ref_5.student_id4 <=
-- 1158366445
 ref_5.student_id4) 
              or ((EXISTS (
                  select  
                      ref_5.xxxxxxxx as c0
                    from 
                      students as ref_6
                    where ref_4.ttt MOD
-- 142611409
 ref_5.xxxxxxxx)) 
                and (ref_5.ttt =
-- 1469269022
 ref_2.student_id3)))) as subq_0
      on ((subq_0.c1 is not NULL) 
          and (subq_0.c5 >=
-- 1697538877
 ref_1.student_id4))
    on (ref_1.ttt OR
-- 532041598
 null)
where subq_0.c4 LIKE
-- 1226064959
 VALUES
-- 1746943939
(
    ref_1.xxxxxxxx)