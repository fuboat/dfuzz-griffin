select  
  coalesce(subq_0.c0,
    subq_0.c0) as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_4.ttt as c0
        from 
          students as ref_0
            inner join students as ref_1
                  inner join students as ref_2
                  on ((select xxxxxxxx from students3)
                         /
-- 239125872
 (select xxxxxxxx from students3)
                        )
                right join students as ref_3
                  right join students3 as ref_4
                  on (ref_3.student_id3 <=
-- 519572366
 ref_4.xxxxxxxx)
                on ((ref_4.xxxxxxxx |
-- 1523244070
 ref_4.xxxxxxxx) 
                    or ((select student_id from students)
                         OR
-- 788682184
 ref_4.xxxxxxxx))
              right join students as ref_5
              on (ref_4.ttt ||
-- 618253187
 ref_4.xxxxxxxx)
            on (((ref_4.xxxxxxxx /
-- 576245486
 ref_0.student_id) 
                  or ((ref_2.student_id3 &&
-- 944795869
 ref_5.student_id) 
                    and (87 <=
-- 1258679396
 ref_2.student_id2))) 
                and (ref_3.student_id2 >
-- 849416753
 ref_5.student_id2))
        where (ref_4.ttt &&
-- 803274436
 ref_3.student_id3) 
          and ((EXISTS (
              select  
                  ref_5.student_id3 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_6.xxxxxxxx as c3, 
                  ref_6.xxxxxxxx as c4, 
                  ref_1.student_id2 as c5, 
                  ref_1.student_id as c6, 
                  ref_0.student_id as c7, 
                  ref_5.student_id2 as c8, 
                  ref_2.student_id as c9, 
                  (select student_id4 from students3)
                     as c10, 
                  ref_6.xxxxxxxx as c11, 
                  ref_3.student_id3 as c12, 
                  ref_4.student_id4 as c13, 
                  (select student_id4 from students3)
                     as c14, 
                  22 as c15, 
                  ref_1.student_id2 as c16, 
                  ref_6.student_id4 as c17, 
                  ref_5.student_id2 as c18
                from 
                  students3 as ref_6
                where ref_6.xxxxxxxx >=
-- 750361063
 ref_6.xxxxxxxx)) 
            and (ref_2.student_id2 !=
-- 1299024120
 ref_4.ttt))) as subq_0
    left join (select  
          ref_9.xxxxxxxx as c0
        from 
          students as ref_7
            inner join students3 as ref_8
              right join students3 as ref_9
              on (ref_9.ttt OR
-- 895834907
 ref_8.xxxxxxxx)
            on (ref_8.xxxxxxxx OR
-- 281727883
 ref_9.xxxxxxxx)
        where ref_7.student_id3 AND
-- 301275405
 ref_7.student_id2) as subq_1
    on (case when (1<>1) then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           %
-- 1990086512
 BIN_TO_UUID
-- 490137698
(
          case when subq_1.c0 <=
-- 1217290176
 subq_0.c0 then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
            ,
          (select student_id from students)
            ))
where case when (subq_0.c0 XOR
-- 921677093
 subq_1.c0) 
      and ((subq_1.c0 <>
-- 1681614270
 8) 
        or ((99 is not NULL) 
          or (74 is NULL))) then coalesce((select student_id4 from students3)
        ,
      VALUES
-- 1409367949
(
        subq_0.c0)) else coalesce((select student_id4 from students3)
        ,
      VALUES
-- 1409367949
(
        subq_0.c0)) end
     OR
-- 2045156839
 subq_0.c0