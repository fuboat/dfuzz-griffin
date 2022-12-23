select  
  subq_2.c8 as c0, 
  subq_1.c0 as c1
from 
  (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id3 as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.ttt as c4, 
                ref_1.student_id as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_1.student_id3 as c7, 
                ref_1.student_id3 as c8, 
                ref_1.student_id3 as c9, 
                ref_1.student_id2 as c10, 
                ref_0.ttt as c11, 
                ref_0.ttt as c12, 
                ref_0.student_id4 as c13
              from 
                students3 as ref_0
                  left join students as ref_1
                  on (ref_0.student_id4 = ref_1.student_id )
              where (1<>1)) as subq_0
          left join students as ref_2
          on ((select xxxxxxxx from students3)
                 /
-- 1909002904
 subq_0.c0)
        right join students3 as ref_3
        on (subq_0.c10 = ref_3.student_id4 )
      left join students as ref_4
        inner join (select  
              ref_5.ttt as c0, 
              ref_6.student_id2 as c1
            from 
              students3 as ref_5
                inner join students as ref_6
                on (ref_5.xxxxxxxx <>
-- 1469262009
 ref_6.student_id)
            where ref_5.xxxxxxxx |
-- 1215828993
 ref_5.xxxxxxxx) as subq_1
        on (null &
-- 855636226
 subq_1.c0)
      on (subq_0.c12 &&
-- 959997301
 (select student_id from students)
            )
    left join (select  
          ref_8.xxxxxxxx as c0, 
          ref_7.student_id4 as c1, 
          ref_8.xxxxxxxx as c2, 
          ref_8.student_id4 as c3, 
          coalesce(ref_7.student_id4,
            ref_7.student_id4) as c4, 
          ref_7.ttt as c5, 
          ref_7.xxxxxxxx as c6, 
          ref_8.student_id4 as c7, 
          ref_8.xxxxxxxx as c8, 
          ref_7.ttt as c9
        from 
          students3 as ref_7
            inner join students3 as ref_8
            on (ref_8.ttt &&
-- 959997301
 ref_7.student_id4)
        where ((1=1)) 
          and ((1=1))) as subq_2
    on (subq_0.c3 ||
-- 1269400346
 null)
where subq_1.c0 &
-- 610515434
 VALUES
-- 962564682
(
    subq_2.c5)