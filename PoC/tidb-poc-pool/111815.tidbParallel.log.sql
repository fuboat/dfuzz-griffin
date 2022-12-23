select  
  ref_2.student_id3 as c0, 
  ref_0.student_id3 as c1
from 
  students as ref_0
        left join students as ref_1
          inner join students as ref_2
          on ((select ttt from students3)
                 =
-- 1875036381
 ref_1.student_id)
        on (ref_0.student_id2 = ref_2.student_id )
      left join (select  
            ref_3.student_id as c0, 
            ref_4.student_id4 as c1, 
            ref_4.xxxxxxxx as c2, 
            ref_4.ttt as c3, 
            ref_4.ttt as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id2 as c6, 
            ref_3.student_id3 as c7, 
            ref_3.student_id as c8, 
            ref_4.ttt as c9, 
            ref_4.xxxxxxxx as c10, 
            ref_3.student_id as c11, 
            ref_4.ttt as c12, 
            ref_4.student_id4 as c13, 
            ref_3.student_id2 as c14, 
            ref_3.student_id2 as c15
          from 
            students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id3 is not NULL)
          where ref_3.student_id3 is not NULL) as subq_0
      on (subq_0.c12 OR
-- 643212957
 subq_0.c11)
    inner join (select  
          (select student_id2 from students)
             as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id as c2, 
          ref_5.student_id3 as c3, 
          (select student_id from students)
             as c4, 
          ref_5.student_id2 as c5, 
          ref_5.student_id2 as c6, 
          ref_5.student_id2 as c7, 
          ref_5.student_id2 as c8, 
          ref_5.student_id as c9, 
          ref_5.student_id2 as c10, 
          (select student_id3 from students)
             as c11, 
          ref_5.student_id3 as c12, 
          ref_5.student_id as c13, 
          ref_5.student_id as c14, 
          ref_5.student_id2 as c15, 
          ref_5.student_id as c16, 
          ref_5.student_id2 as c17, 
          ref_5.student_id3 as c18, 
          ref_5.student_id as c19, 
          ref_5.student_id2 as c20, 
          ref_5.student_id as c21, 
          ref_5.student_id as c22, 
          ref_5.student_id2 as c23, 
          ref_5.student_id as c24, 
          ref_5.student_id3 as c25, 
          20 as c26
        from 
          students as ref_5
        where (1<>1)) as subq_1
    on ((1<>1))
where VALUES
-- 822660461
(
    subq_0.c3) LIKE
-- 826804266
 subq_0.c9