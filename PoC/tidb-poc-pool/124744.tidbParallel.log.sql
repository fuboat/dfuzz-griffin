select  
  subq_2.c23 as c0, 
  subq_0.c0 as c1, 
  subq_2.c28 as c2, 
  subq_1.c5 as c3
from 
  (select  
            (select student_id from students)
               as c0, 
            ref_0.student_id3 as c1, 
            30 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id as c5
          from 
            students as ref_0
          where null <>
-- 16369845
 (select student_id4 from students3)
              ) as subq_0
      inner join students3 as ref_1
        inner join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id3 as c2, 
              5 as c3, 
              ref_2.student_id2 as c4, 
              ref_2.student_id2 as c5
            from 
              students as ref_2
            where 97 is NULL) as subq_1
        on (ref_1.xxxxxxxx >=
-- 1389822840
 ref_1.ttt)
      on ((ref_1.student_id4 &&
-- 1866993342
 ref_1.xxxxxxxx) 
          or (subq_1.c0 ||
-- 2016448347
 subq_1.c0))
    right join (select  
          ref_3.xxxxxxxx as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_3.ttt as c2, 
          ref_3.xxxxxxxx as c3, 
          ref_3.student_id4 as c4, 
          ref_3.student_id4 as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_3.student_id4 as c7, 
          ref_3.student_id4 as c8, 
          ref_3.ttt as c9, 
          ref_3.student_id4 as c10, 
          ref_3.student_id4 as c11, 
          ref_3.xxxxxxxx as c12, 
          ref_3.xxxxxxxx as c13, 
          ref_3.ttt as c14, 
          ref_3.ttt as c15, 
          ref_3.ttt as c16, 
          ref_3.xxxxxxxx as c17, 
          ref_3.xxxxxxxx as c18, 
          ref_3.ttt as c19, 
          ref_3.ttt as c20, 
          ref_3.student_id4 as c21, 
          ref_3.ttt as c22, 
          ref_3.xxxxxxxx as c23, 
          (select student_id2 from students)
             as c24, 
          ref_3.xxxxxxxx as c25, 
          ref_3.ttt as c26, 
          ref_3.ttt as c27, 
          ref_3.student_id4 as c28
        from 
          students3 as ref_3
        where ref_3.ttt XOR
-- 286790860
 ref_3.student_id4) as subq_2
    on ((subq_0.c2 &
-- 1360583517
 ref_1.ttt) 
        and (subq_2.c28 OR
-- 1691424345
 subq_2.c13))
where case when VALUES
-- 1424018007
(
        subq_2.c22) &&
-- 431081340
 subq_1.c2 then case when EXISTS (
        select  
            subq_1.c2 as c0, 
            ref_4.student_id as c1, 
            subq_0.c2 as c2, 
            subq_1.c3 as c3
          from 
            students as ref_4
          where (1=1)) then subq_2.c12 else subq_2.c12 end
       else case when EXISTS (
        select  
            subq_1.c2 as c0, 
            ref_4.student_id as c1, 
            subq_0.c2 as c2, 
            subq_1.c3 as c3
          from 
            students as ref_4
          where (1=1)) then subq_2.c12 else subq_2.c12 end
       end
     >
-- 853806455
 subq_2.c3