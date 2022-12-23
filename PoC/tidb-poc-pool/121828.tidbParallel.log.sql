select  
  ref_7.student_id3 as c0, 
  ref_7.student_id2 as c1, 
  subq_0.c2 as c2, 
  ref_2.student_id as c3, 
  ref_8.student_id4 as c4, 
  subq_1.c2 as c5, 
  ref_7.student_id3 as c6
from 
  (select  
            (select student_id2 from students)
               as c0, 
            ref_0.ttt as c1, 
            ref_0.ttt as c2, 
            ref_0.ttt as c3
          from 
            students3 as ref_0
          where ref_0.ttt ^
-- 2069110699
 ref_0.ttt) as subq_0
      right join students3 as ref_1
          inner join students as ref_2
          on ((ref_1.ttt OR
-- 1874799051
 ref_2.student_id3) 
              or (ref_1.student_id4 >=
-- 1309383303
 (select xxxxxxxx from students3)
                  ))
        right join (select  
              (select student_id4 from students3)
                 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id2 as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id3 as c4, 
              80 as c5
            from 
              students as ref_3
            where EXISTS (
              select  
                  ref_4.ttt as c0, 
                  ref_4.xxxxxxxx as c1, 
                  ref_4.student_id4 as c2, 
                  (select student_id3 from students)
                     as c3
                from 
                  students3 as ref_4
                where (EXISTS (
                    select  
                        ref_4.xxxxxxxx as c0, 
                        ref_4.ttt as c1
                      from 
                        students3 as ref_5
                      where (ref_3.student_id2 &&
-- 364228444
 ref_4.ttt) 
                        and (ref_5.ttt LIKE
-- 1113502215
 ref_4.xxxxxxxx))) 
                  or (ref_3.student_id3 !=
-- 35005211
 ref_4.xxxxxxxx))) as subq_1
        on (ref_1.student_id4 = subq_1.c0 )
      on (ref_1.xxxxxxxx <=
-- 2113903881
 ref_1.xxxxxxxx)
    left join students as ref_6
      inner join students as ref_7
          inner join students3 as ref_8
          on (ref_7.student_id2 is NULL)
        left join (select  
              98 as c0, 
              ref_9.ttt as c1, 
              ref_9.ttt as c2, 
              ref_9.xxxxxxxx as c3, 
              ref_9.student_id4 as c4, 
              ref_9.xxxxxxxx as c5, 
              72 as c6
            from 
              students3 as ref_9
            where ref_9.ttt >=
-- 648031326
 null) as subq_2
        on (ref_8.student_id4 = subq_2.c0 )
      on (ref_6.student_id2 = ref_7.student_id )
    on (ref_2.student_id3 is NULL)
where VALUES
-- 782630773
(
    ref_1.xxxxxxxx) %
-- 137806862
 subq_2.c5