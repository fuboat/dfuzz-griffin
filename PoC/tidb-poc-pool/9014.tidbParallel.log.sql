select  
  ref_6.xxxxxxxx as c0
from 
  (select  
            (select xxxxxxxx from students3)
               as c0, 
            100 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id3 as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id3 as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            ref_1.student_id3 as c8, 
            ref_0.student_id2 as c9, 
            ref_0.student_id2 as c10, 
            ref_0.student_id3 as c11, 
            ref_0.student_id3 as c12, 
            ref_1.student_id3 as c13, 
            ref_1.student_id3 as c14, 
            (select xxxxxxxx from students3)
               as c15, 
            ref_1.student_id3 as c16, 
            ref_1.student_id2 as c17, 
            ref_1.student_id3 as c18, 
            ref_0.student_id as c19, 
            ref_0.student_id2 as c20, 
            ref_0.student_id2 as c21
          from 
            students as ref_0
              left join students as ref_1
              on (ref_0.student_id ||
-- 233704423
 null)
          where ref_1.student_id3 *
-- 116982279
 ref_1.student_id3) as subq_0
      inner join students as ref_2
        inner join students as ref_3
          right join students as ref_4
              right join students3 as ref_5
              on (ref_4.student_id MOD
-- 643212957
 ref_5.xxxxxxxx)
            right join students3 as ref_6
            on ((null |
-- 43383731
 ref_5.student_id4) 
                or (ref_5.xxxxxxxx is NULL))
          on (EXISTS (
              select  
                  ref_4.student_id as c0, 
                  ref_7.student_id as c1, 
                  ref_6.student_id4 as c2, 
                  ref_5.ttt as c3
                from 
                  students as ref_7
                where EXISTS (
                  select  
                      46 as c0, 
                      ref_5.student_id4 as c1, 
                      ref_4.student_id3 as c2, 
                      ref_6.ttt as c3, 
                      ref_4.student_id3 as c4
                    from 
                      students3 as ref_8
                    where (1=1))))
        on (ref_5.xxxxxxxx is NULL)
      on (subq_0.c7 *
-- 1137363926
 subq_0.c15)
    left join students as ref_9
    on ((subq_0.c16 <=
-- 1230293640
 ref_6.ttt) 
        and (((((ref_5.ttt ||
-- 1731461381
 subq_0.c0) 
                and ((1=1))) 
              and ((subq_0.c0 /
-- 1000080523
 (select xxxxxxxx from students3)
                    ) 
                or (((subq_0.c13 <=
-- 1329044020
 ref_6.xxxxxxxx) 
                    or (((subq_0.c19 OR
-- 1817367798
 ref_5.ttt) 
                        and (ref_4.student_id3 >=
-- 645112812
 subq_0.c5)) 
                      or ((1=1)))) 
                  and (ref_5.ttt >
-- 1479214144
 ref_6.ttt)))) 
            and (ref_2.student_id2 is NULL)) 
          and (subq_0.c10 LIKE
-- 749856158
 ref_3.student_id2)))
where subq_0.c18 <
-- 1570784101
 case when VALUES
-- 381562171
(
        ref_5.ttt) *
-- 116982279
 ref_9.student_id2 then SUBDATE
-- 823579582
(
      subq_0.c15,
      ref_6.ttt) else SUBDATE
-- 823579582
(
      subq_0.c15,
      ref_6.ttt) end
    