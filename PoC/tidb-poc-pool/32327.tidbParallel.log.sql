select  
  ref_9.student_id4 as c0, 
  ref_8.student_id2 as c1, 
  ref_7.student_id3 as c2, 
  subq_0.c2 as c3, 
  ref_2.student_id2 as c4, 
  (select student_id from students)
     as c5
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_1.student_id3 as c1, 
            ref_0.xxxxxxxx as c2, 
            (select student_id from students)
               as c3
          from 
            students3 as ref_0
              right join students as ref_1
              on ((select xxxxxxxx from students3)
                     |
-- 502996626
 ref_0.ttt)
          where ref_1.student_id2 <=
-- 1257860798
 ref_1.student_id) as subq_0
      left join students as ref_2
      on ((1=1))
    inner join students3 as ref_3
        inner join students3 as ref_4
          right join students as ref_5
          on (ref_5.student_id2 MOD
-- 1919285430
 ref_5.student_id2)
        on (ref_4.student_id4 ||
-- 1041320959
 ref_5.student_id2)
      inner join students as ref_6
        inner join students as ref_7
            inner join students as ref_8
            on ((((1<>1)) 
                  or ((ref_7.student_id3 <
-- 1834612208
 ref_8.student_id2) 
                    and ((1=1)))) 
                and ((ref_7.student_id2 is not NULL) 
                  or ((select xxxxxxxx from students3)
                       =
-- 49003117
 null)))
          inner join students3 as ref_9
          on (EXISTS (
              select  
                  ref_8.student_id as c0
                from 
                  students as ref_10
                where (1=1)))
        on (((select ttt from students3)
                 <=
-- 670269905
 ref_9.ttt) 
            and (ref_9.ttt >=
-- 1090826265
 ref_9.xxxxxxxx))
      on (ref_3.ttt /
-- 1551167996
 ref_3.student_id4)
    on (ref_4.xxxxxxxx is not NULL)
where VALUES
-- 1475795976
(
    ref_3.ttt) =
-- 596684635
 ref_4.xxxxxxxx