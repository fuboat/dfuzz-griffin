select  
  ref_5.ttt as c0, 
  nullif(ref_1.student_id,
    nullif(subq_1.c7,
      ref_1.student_id2)) as c1, 
  subq_1.c22 as c2, 
  case when (1=1) then nullif(ref_6.ttt,
      coalesce(subq_1.c3,
        subq_1.c17)) else nullif(ref_6.ttt,
      coalesce(subq_1.c3,
        subq_1.c17)) end
     as c3
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where ref_0.student_id =
-- 2138061273
 case when ref_0.student_id is not NULL then ref_0.student_id2 else ref_0.student_id2 end
            ) as subq_0
    right join students as ref_1
        right join students3 as ref_2
            inner join students3 as ref_3
            on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
          inner join students as ref_4
          on (ref_2.xxxxxxxx <=
-- 2022102749
 ref_3.ttt)
        on (ref_1.student_id = ref_3.student_id4 )
      right join students3 as ref_5
          left join students3 as ref_6
          on (ref_5.student_id4 = ref_6.student_id4 )
        inner join (select  
              ref_7.student_id4 as c0, 
              ref_7.ttt as c1, 
              ref_7.ttt as c2, 
              ref_7.ttt as c3, 
              ref_7.xxxxxxxx as c4, 
              ref_7.student_id4 as c5, 
              ref_7.student_id4 as c6, 
              ref_7.student_id4 as c7, 
              ref_7.xxxxxxxx as c8, 
              58 as c9, 
              ref_7.ttt as c10, 
              ref_7.xxxxxxxx as c11, 
              ref_7.student_id4 as c12, 
              ref_7.xxxxxxxx as c13, 
              (select student_id3 from students)
                 as c14, 
              ref_7.ttt as c15, 
              ref_7.xxxxxxxx as c16, 
              ref_7.ttt as c17, 
              ref_7.student_id4 as c18, 
              (select student_id2 from students)
                 as c19, 
              ref_7.student_id4 as c20, 
              ref_7.student_id4 as c21, 
              (select student_id2 from students)
                 as c22
            from 
              students3 as ref_7
            where ref_7.ttt =
-- 978229010
 null) as subq_1
        on ((subq_1.c11 OR
-- 1148307840
 ref_5.xxxxxxxx) 
            and (ref_5.student_id4 %
-- 2110518776
 subq_1.c2))
      on ((subq_1.c10 LIKE
-- 1967948818
 subq_1.c4) 
          and (ref_2.student_id4 >
-- 249322792
 subq_1.c15))
    on ((ref_2.xxxxxxxx <=
-- 2022102749
 subq_1.c17) 
        or (subq_1.c11 XOR
-- 1320295809
 ref_4.student_id2))
where ref_6.ttt ||
-- 1482606669
 VALUES
-- 1962847194
(
    ref_5.xxxxxxxx)