select  
  subq_1.c0 as c0
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_4.ttt as c3, 
          ref_5.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_2.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_3.ttt as c8, 
          ref_2.student_id3 as c9, 
          ref_4.ttt as c10, 
          ref_4.student_id4 as c11, 
          ref_4.ttt as c12, 
          ref_5.student_id3 as c13, 
          ref_3.ttt as c14, 
          ref_5.student_id as c15, 
          ref_0.student_id2 as c16, 
          ref_0.student_id2 as c17, 
          ref_5.student_id3 as c18, 
          ref_3.ttt as c19, 
          ref_0.student_id2 as c20, 
          (select student_id4 from students3)
             as c21, 
          36 as c22
        from 
          students as ref_0
                right join students3 as ref_1
                  left join students as ref_2
                  on (((1<>1)) 
                      or ((ref_2.student_id2 <=
-- 705933122
 ref_1.xxxxxxxx) 
                        or ((null >=
-- 280039399
 ref_2.student_id2) 
                          or (null <>
-- 1226497232
 ref_1.xxxxxxxx))))
                on (ref_1.ttt is not NULL)
              left join students3 as ref_3
                right join students3 as ref_4
                on ((select student_id3 from students)
                       is NULL)
              on (ref_1.ttt <=
-- 896454818
 ref_2.student_id2)
            inner join students as ref_5
            on (ref_3.xxxxxxxx <
-- 32548430
 ref_3.xxxxxxxx)
        where ref_2.student_id2 !=
-- 2002754308
 ref_4.xxxxxxxx) as subq_0
    right join (select  
          ref_6.ttt as c0, 
          ref_7.ttt as c1
        from 
          students3 as ref_6
            inner join students3 as ref_7
            on ((1=1))
        where ref_7.student_id4 >=
-- 2141337759
 ref_7.ttt) as subq_1
    on (subq_0.c14 = subq_1.c0 )
where (nullif(case when subq_0.c21 is NULL then case when subq_1.c1 is not NULL then case when ((select xxxxxxxx from students3)
                   <=
-- 1646081003
 subq_1.c1) 
              or (subq_1.c0 is NULL) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ((select xxxxxxxx from students3)
                   <=
-- 1646081003
 subq_1.c1) 
              or (subq_1.c0 is NULL) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           else case when subq_1.c1 is not NULL then case when ((select xxxxxxxx from students3)
                   <=
-- 1646081003
 subq_1.c1) 
              or (subq_1.c0 is NULL) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ((select xxxxxxxx from students3)
                   <=
-- 1646081003
 subq_1.c1) 
              or (subq_1.c0 is NULL) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           end
        ,
      (select xxxxxxxx from students3)
        ) %
-- 1212757121
 subq_0.c7) 
  and ((subq_1.c1 is not NULL) 
    and (subq_0.c0 >
-- 782070222
 coalesce(VALUES
-- 392446682
(
          subq_0.c15),
        null)))