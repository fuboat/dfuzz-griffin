select  
  subq_2.c1 as c0, 
  subq_1.c1 as c1
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id3 as c1
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_1.student_id2 as c0, 
                ref_0.student_id2 as c1
              from 
                students as ref_1
              where null /
-- 414256629
 null)) as subq_0
      left join (select  
            ref_2.student_id4 as c0, 
            (select student_id from students)
               as c1, 
            ref_2.ttt as c2, 
            ref_2.ttt as c3, 
            ref_2.xxxxxxxx as c4
          from 
            students3 as ref_2
          where ((ref_2.student_id4 LIKE
-- 750737802
 ref_2.ttt) 
              or (ref_2.xxxxxxxx /
-- 700450376
 ref_2.xxxxxxxx)) 
            and (ref_2.xxxxxxxx is not NULL)) as subq_1
      on (case when subq_1.c2 /
-- 414256629
 subq_1.c2 then subq_1.c3 else subq_1.c3 end
             *
-- 979977447
 subq_1.c1)
    left join (select  
          ref_6.xxxxxxxx as c0, 
          ref_5.ttt as c1, 
          ref_3.student_id4 as c2, 
          ref_5.student_id4 as c3, 
          ref_5.student_id4 as c4, 
          ref_5.xxxxxxxx as c5, 
          ref_3.xxxxxxxx as c6
        from 
          students3 as ref_3
            inner join students as ref_4
                inner join students3 as ref_5
                on (ref_5.student_id4 is not NULL)
              left join students3 as ref_6
              on ((ref_6.ttt %
-- 282779386
 ref_4.student_id) 
                  and (EXISTS (
                    select  
                        ref_4.student_id as c0, 
                        ref_6.student_id4 as c1, 
                        ref_7.ttt as c2, 
                        ref_7.ttt as c3, 
                        ref_6.student_id4 as c4, 
                        ref_7.student_id4 as c5, 
                        ref_5.student_id4 as c6, 
                        ref_6.student_id4 as c7, 
                        ref_5.xxxxxxxx as c8
                      from 
                        students3 as ref_7
                      where ref_7.student_id4 *
-- 1223479515
 ref_7.ttt)))
            on ((select ttt from students3)
                   =
-- 48081041
 ref_5.xxxxxxxx)
        where (ref_5.student_id4 is NULL) 
          and (ref_3.xxxxxxxx is NULL)) as subq_2
    on ((subq_1.c2 XOR
-- 378769585
 case when subq_1.c4 ^
-- 1571043872
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
            ) 
        and (subq_0.c0 is not NULL))
where subq_1.c4 XOR
-- 2047144572
 VALUES
-- 134406340
(
    subq_2.c5)