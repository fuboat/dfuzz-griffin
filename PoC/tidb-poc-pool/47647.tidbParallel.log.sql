select  
  ref_9.ttt as c0
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_5.student_id as c2, 
          ref_4.ttt as c3
        from 
          students as ref_0
              inner join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id2 /
-- 350091751
 ref_2.student_id4)
              on (ref_2.xxxxxxxx /
-- 1635051986
 ref_2.student_id4)
            inner join students as ref_3
                inner join students3 as ref_4
                  left join students as ref_5
                  on (ref_5.student_id2 OR
-- 212993805
 ref_5.student_id2)
                on (ref_3.student_id2 is not NULL)
              right join students3 as ref_6
              on ((select ttt from students3)
                     LIKE
-- 356359602
 ref_4.ttt)
            on (ref_4.student_id4 is NULL)
        where ((ref_4.ttt is not NULL) 
            and (EXISTS (
              select distinct 
                  ref_1.student_id2 as c0
                from 
                  students3 as ref_7
                where ref_4.student_id4 ^
-- 799009241
 ref_2.xxxxxxxx))) 
          and (ref_4.ttt |
-- 261360755
 ref_4.ttt)) as subq_0
    right join students3 as ref_8
      left join students3 as ref_9
            inner join students as ref_10
            on ((select ttt from students3)
                   >
-- 1687332873
 null)
          inner join students3 as ref_11
          on ((ref_9.xxxxxxxx /
-- 785915741
 ref_9.xxxxxxxx) 
              or ((1=1)))
        right join students as ref_12
        on (ref_9.xxxxxxxx is NULL)
      on ((1<>1))
    on (((select student_id from students)
             |
-- 1561397607
 ref_8.ttt) 
        and (ref_12.student_id is NULL))
where VALUES
-- 744409802
(
    ref_9.xxxxxxxx) /
-- 356314592
 ref_11.ttt