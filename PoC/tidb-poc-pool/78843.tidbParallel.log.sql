select  
  ref_13.xxxxxxxx as c0
from 
  students as ref_0
        left join students as ref_1
                  left join students as ref_2
                  on (null >=
-- 1741886670
 (select ttt from students3)
                        )
                right join students as ref_3
                on (EXISTS (
                    select  
                        ref_4.ttt as c0, 
                        ref_4.xxxxxxxx as c1, 
                        ref_4.student_id4 as c2, 
                        ref_4.ttt as c3, 
                        ref_2.student_id3 as c4, 
                        ref_1.student_id2 as c5, 
                        ref_3.student_id2 as c6, 
                        ref_4.xxxxxxxx as c7, 
                        ref_4.xxxxxxxx as c8, 
                        ref_1.student_id2 as c9, 
                        ref_1.student_id3 as c10
                      from 
                        students3 as ref_4
                      where EXISTS (
                        select  
                            ref_3.student_id2 as c0
                          from 
                            students3 as ref_5
                          where (1=1))))
              inner join students3 as ref_6
              on (ref_6.xxxxxxxx &
-- 735272127
 ref_2.student_id2)
            left join students as ref_7
              right join students3 as ref_8
              on ((1<>1))
            on (ref_8.ttt is not NULL)
          inner join students3 as ref_9
          on (ref_6.xxxxxxxx OR
-- 1787171368
 ref_6.ttt)
        on (ref_9.xxxxxxxx is not NULL)
      right join (select  
              75 as c0, 
              ref_11.xxxxxxxx as c1, 
              ref_10.student_id3 as c2, 
              ref_10.student_id3 as c3, 
              ref_10.student_id2 as c4, 
              ref_10.student_id2 as c5
            from 
              students as ref_10
                right join students3 as ref_11
                on (ref_11.ttt &
-- 1815368623
 ref_11.xxxxxxxx)
            where ((ref_11.ttt |
-- 2001571236
 ref_11.ttt) 
                and ((1=1))) 
              or ((1=1))) as subq_0
        right join students3 as ref_12
            inner join students3 as ref_13
            on (EXISTS (
                select  
                    ref_13.student_id4 as c0
                  from 
                    students3 as ref_14
                  where (1=1)))
          inner join students as ref_15
          on (EXISTS (
              select  
                  ref_16.student_id4 as c0
                from 
                  students3 as ref_16
                where ref_16.ttt *
-- 17435164
 ref_16.ttt))
        on (subq_0.c1 =
-- 2004850422
 ref_13.xxxxxxxx)
      on ((1<>1))
    inner join (select  
            ref_17.ttt as c0, 
            ref_17.student_id4 as c1, 
            ref_17.student_id4 as c2, 
            ref_17.xxxxxxxx as c3, 
            ref_17.ttt as c4, 
            ref_17.xxxxxxxx as c5
          from 
            students3 as ref_17
          where ref_17.student_id4 &
-- 1049280148
 ref_17.xxxxxxxx) as subq_1
      right join students3 as ref_18
      on (subq_1.c2 <>
-- 905890241
 subq_1.c5)
    on (ref_18.xxxxxxxx %
-- 962672025
 ref_13.xxxxxxxx)
where ref_1.student_id2 *
-- 362740180
 VALUES
-- 2057359363
(
    ref_7.student_id)