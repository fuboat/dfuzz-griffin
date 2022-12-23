select  
  ref_3.ttt as c0, 
  subq_0.c11 as c1, 
  subq_0.c6 as c2, 
  ref_6.student_id4 as c3
from 
  (select distinct 
              ref_0.student_id3 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id as c5, 
              61 as c6, 
              ref_0.student_id3 as c7, 
              ref_0.student_id as c8, 
              ref_0.student_id as c9, 
              ref_0.student_id as c10, 
              ref_0.student_id as c11, 
              ref_0.student_id as c12, 
              ref_0.student_id2 as c13, 
              ref_0.student_id3 as c14, 
              ref_0.student_id2 as c15, 
              ref_0.student_id as c16
            from 
              students as ref_0
            where (null <>
-- 76645762
 ref_0.student_id2) 
              or ((ref_0.student_id3 is not NULL) 
                and ((43 is not NULL) 
                  and ((select ttt from students3)
                       XOR
-- 374902204
 null)))) as subq_0
        inner join students3 as ref_1
        on (subq_0.c2 = ref_1.student_id4 )
      right join students as ref_2
        inner join students3 as ref_3
        on (ref_3.ttt <>
-- 2062468989
 ref_3.xxxxxxxx)
      on ((ref_3.ttt MOD
-- 1341470686
 ref_1.ttt) 
          and ((subq_0.c1 is not NULL) 
            or (ref_1.student_id4 is not NULL)))
    right join (select  
            ref_4.student_id3 as c0
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               MOD
-- 1316216098
 null) as subq_1
      left join (select  
              ref_5.student_id4 as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_5.ttt as c2, 
              ref_5.xxxxxxxx as c3, 
              (select student_id3 from students)
                 as c4, 
              ref_5.student_id4 as c5, 
              (select student_id3 from students)
                 as c6, 
              ref_5.xxxxxxxx as c7, 
              ref_5.student_id4 as c8, 
              ref_5.xxxxxxxx as c9, 
              ref_5.ttt as c10, 
              ref_5.ttt as c11, 
              ref_5.student_id4 as c12, 
              ref_5.ttt as c13
            from 
              students3 as ref_5
            where ref_5.xxxxxxxx &&
-- 1696009183
 ref_5.ttt) as subq_2
        right join students3 as ref_6
        on (subq_2.c0 = ref_6.student_id4 )
      on (subq_2.c1 >=
-- 1217745659
 subq_2.c2)
    on ((select ttt from students3)
           <>
-- 870826427
 subq_2.c11)
where ref_6.ttt OR
-- 610090555
 case when subq_1.c0 is NULL then VALUES
-- 1521926649
(
      ref_3.xxxxxxxx) else VALUES
-- 1521926649
(
      ref_3.xxxxxxxx) end
    