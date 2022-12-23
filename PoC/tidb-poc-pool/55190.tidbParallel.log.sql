select  
  ref_5.ttt as c0, 
  subq_0.c2 as c1, 
  subq_1.c1 as c2, 
  ref_5.xxxxxxxx as c3, 
  ref_2.student_id2 as c4
from 
  (select  
          (select student_id4 from students3)
             as c0, 
          44 as c1, 
          JSON_PRETTY
-- 656184096
(
            null) as c2, 
          ref_0.student_id3 as c3
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
    left join (select  
              ref_1.student_id2 as c0, 
              (select student_id2 from students)
                 as c1
            from 
              students as ref_1
            where (1<>1)) as subq_1
        left join students as ref_2
        on (EXISTS (
            select  
                ref_3.student_id4 as c0, 
                subq_1.c1 as c1, 
                (select ttt from students3)
                   as c2, 
                subq_1.c0 as c3, 
                ref_3.ttt as c4, 
                ref_2.student_id3 as c5, 
                subq_1.c0 as c6, 
                subq_1.c0 as c7, 
                ref_2.student_id3 as c8, 
                ref_3.student_id4 as c9, 
                ref_3.xxxxxxxx as c10, 
                95 as c11, 
                subq_1.c0 as c12, 
                ref_3.ttt as c13, 
                ref_2.student_id2 as c14, 
                ref_2.student_id3 as c15, 
                ref_3.xxxxxxxx as c16, 
                (select student_id from students)
                   as c17, 
                ref_2.student_id3 as c18, 
                (select student_id2 from students)
                   as c19, 
                subq_1.c0 as c20, 
                ref_2.student_id3 as c21, 
                subq_1.c1 as c22
              from 
                students3 as ref_3
              where ref_3.ttt <=
-- 745425661
 ref_3.ttt))
      right join students3 as ref_4
        right join students3 as ref_5
          right join students as ref_6
          on (ref_5.xxxxxxxx <>
-- 1799878206
 ref_5.xxxxxxxx)
        on (ref_6.student_id2 is NULL)
      on (JSON_VALID
-- 1529695171
(
            ref_5.xxxxxxxx) is NULL)
    on (ref_6.student_id MOD
-- 696947386
 ref_5.xxxxxxxx)
where (coalesce(ref_2.student_id2,
      subq_1.c1) !=
-- 35005211
 ref_5.xxxxxxxx) 
  and (((1=1)) 
    and (VALUES
-- 332682669
(
        subq_0.c0) *
-- 200747796
 ref_5.xxxxxxxx))