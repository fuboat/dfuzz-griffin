select  
  subq_1.c1 as c0, 
  ref_3.xxxxxxxx as c1, 
  BIN_TO_UUID
-- 1731190922
(
    subq_1.c0,
    ref_1.ttt) as c2, 
  subq_0.c10 as c3, 
  ref_1.student_id4 as c4, 
  ref_3.ttt as c5, 
  59 as c6
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id3 as c6, 
            ref_0.student_id3 as c7, 
            ref_0.student_id3 as c8, 
            ref_0.student_id as c9, 
            ref_0.student_id3 as c10
          from 
            students as ref_0
          where ((1=1)) 
            and ((select ttt from students3)
                 <
-- 1333726965
 ref_0.student_id3)) as subq_0
      right join students3 as ref_1
        right join (select  
              ref_2.xxxxxxxx as c0, 
              (select student_id from students)
                 as c1
            from 
              students3 as ref_2
            where (1<>1)) as subq_1
        on ((subq_1.c0 is not NULL) 
            or (((subq_1.c1 /
-- 1445913373
 ref_1.xxxxxxxx) 
                and (((subq_1.c0 !=
-- 1098526873
 (select ttt from students3)
                        ) 
                    and ((select student_id from students)
                         <
-- 614650272
 null)) 
                  or (8 is not NULL))) 
              and (ref_1.student_id4 >
-- 370751884
 ref_1.xxxxxxxx)))
      on (subq_0.c4 =
-- 1948223782
 subq_1.c0)
    inner join students3 as ref_3
    on ((1=1))
where ((1<>1)) 
  or ((LEFT
-- 1496070927
(
        subq_1.c0,
        ref_3.ttt) >
-- 605419535
 coalesce(VALUES
-- 709248977
(
          ref_1.ttt),
        ref_1.xxxxxxxx)) 
    and (subq_0.c7 <=
-- 207805037
 subq_0.c1))