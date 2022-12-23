select  
  subq_0.c2 as c0, 
  ref_12.xxxxxxxx as c1
from 
  students3 as ref_0
      right join (select  
            ref_1.student_id4 as c0, 
            ref_1.ttt as c1, 
            ref_1.student_id4 as c2, 
            ref_1.student_id4 as c3, 
            ref_2.student_id2 as c4, 
            3 as c5, 
            99 as c6, 
            ref_2.student_id3 as c7, 
            ref_2.student_id3 as c8, 
            24 as c9, 
            ref_1.ttt as c10
          from 
            students3 as ref_1
              inner join students as ref_2
              on (ref_1.xxxxxxxx |
-- 606199759
 ref_2.student_id3)
          where ref_1.ttt is not NULL) as subq_0
      on (case when (subq_0.c1 *
-- 2040332871
 subq_0.c3) 
              or (subq_0.c5 %
-- 149798315
 subq_0.c5) then (select student_id from students)
               else (select student_id from students)
               end
             ||
-- 409544918
 subq_0.c6)
    right join students3 as ref_3
        inner join students as ref_4
            right join students as ref_5
            on ((select student_id4 from students3)
                   |
-- 586235379
 null)
          inner join (select  
                ref_6.student_id2 as c0, 
                70 as c1, 
                ref_6.student_id3 as c2
              from 
                students as ref_6
              where (select xxxxxxxx from students3)
                   =
-- 711645630
 (select xxxxxxxx from students3)
                  ) as subq_1
          on (ref_4.student_id2 %
-- 412776091
 (select xxxxxxxx from students3)
                )
        on (ref_5.student_id3 AND
-- 474613996
 ref_4.student_id2)
      inner join students3 as ref_7
          left join students as ref_8
            inner join students as ref_9
              left join students as ref_10
              on ((select student_id from students)
                     AND
-- 1671294892
 (select ttt from students3)
                    )
            on (ref_8.student_id /
-- 213975407
 (select ttt from students3)
                  )
          on (ref_7.xxxxxxxx &
-- 2053999932
 ref_7.ttt)
        inner join (select  
                ref_11.student_id2 as c0, 
                ref_11.student_id as c1, 
                ref_11.student_id3 as c2, 
                ref_11.student_id3 as c3
              from 
                students as ref_11
              where ref_11.student_id3 is not NULL) as subq_2
          inner join students3 as ref_12
          on (subq_2.c3 = ref_12.student_id4 )
        on (ref_10.student_id3 /
-- 213975407
 ref_7.ttt)
      on (ref_8.student_id XOR
-- 993967637
 ref_3.xxxxxxxx)
    on ((1=1))
where ref_9.student_id3 <
-- 1172755590
 VALUES
-- 761267672
(
    ref_0.xxxxxxxx)