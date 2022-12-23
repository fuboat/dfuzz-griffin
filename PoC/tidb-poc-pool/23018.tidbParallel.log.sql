select  
  (select student_id from students)
     as c0, 
  subq_0.c20 as c1, 
  subq_0.c11 as c2, 
  subq_0.c11 as c3
from 
  (select  
        ref_3.ttt as c0, 
        ref_9.student_id as c1, 
        ref_2.student_id3 as c2, 
        ref_6.student_id2 as c3, 
        ref_4.student_id2 as c4, 
        ref_2.student_id2 as c5, 
        ref_9.student_id as c6, 
        ref_9.student_id3 as c7, 
        ref_8.student_id as c8, 
        ref_0.student_id4 as c9, 
        ref_7.ttt as c10, 
        ref_3.ttt as c11, 
        ref_7.student_id4 as c12, 
        ref_3.ttt as c13, 
        56 as c14, 
        LEAST
-- 2123016228
(
          ref_1.xxxxxxxx,
          ref_7.ttt) as c15, 
        ref_0.xxxxxxxx as c16, 
        ref_0.student_id4 as c17, 
        ref_0.ttt as c18, 
        ref_6.student_id as c19, 
        ref_5.student_id2 as c20
      from 
        students3 as ref_0
            inner join students3 as ref_1
              inner join students as ref_2
              on (((1=1)) 
                  or (ref_1.xxxxxxxx OR
-- 1243439214
 ref_1.ttt))
            on ((1=1))
          right join students3 as ref_3
              inner join students as ref_4
                inner join students as ref_5
                on (ref_5.student_id2 LIKE
-- 12895151
 ref_4.student_id3)
              on (ref_3.ttt LIKE
-- 1395132002
 ref_3.xxxxxxxx)
            inner join students as ref_6
                  left join students3 as ref_7
                  on (null &&
-- 1255179497
 ref_7.xxxxxxxx)
                left join students as ref_8
                on ((((1=1)) 
                      or ((null >=
-- 1520223205
 ref_7.student_id4) 
                        and (ref_7.xxxxxxxx &&
-- 1255179497
 ref_7.xxxxxxxx))) 
                    and ((ref_7.xxxxxxxx OR
-- 1095966189
 ref_7.xxxxxxxx) 
                      or ((ref_7.student_id4 &
-- 356426808
 (select student_id from students)
                            ) 
                        or (((1=1)) 
                          or (ref_7.ttt <
-- 532670688
 ref_8.student_id2)))))
              right join students as ref_9
              on (ref_7.ttt is not NULL)
            on (ref_3.xxxxxxxx AND
-- 1448703729
 (select ttt from students3)
                  )
          on (ref_0.xxxxxxxx <=
-- 1273911899
 ref_1.xxxxxxxx)
      where EXISTS (
        select  
            ref_1.ttt as c0, 
            ref_2.student_id as c1, 
            ref_5.student_id as c2, 
            ref_0.student_id4 as c3
          from 
            students3 as ref_10
              left join students3 as ref_11
                inner join students as ref_12
                on (ref_7.ttt is not NULL)
              on (ref_5.student_id2 is NULL)
          where (select student_id from students)
               >
-- 1197352298
 ref_4.student_id2)) as subq_0
where subq_0.c2 <
-- 1359512183
 DAYNAME
-- 959162035
(
    VALUES
-- 2070199088
(
      subq_0.c14))