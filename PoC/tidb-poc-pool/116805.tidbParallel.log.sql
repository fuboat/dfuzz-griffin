select  
  ref_0.ttt as c0, 
  ref_0.student_id4 as c1, 
  ref_1.student_id as c2, 
  ref_2.student_id as c3, 
  ref_2.student_id3 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  ref_1.student_id2 as c7, 
  nullif(coalesce(subq_0.c2,
      subq_0.c3),
    ref_1.student_id) as c8, 
  ref_2.student_id as c9, 
  ref_2.student_id as c10, 
  ref_2.student_id as c11, 
  22 as c12, 
  round
-- 220674984
(
    ref_1.student_id2,
    ref_0.ttt) as c13, 
  subq_0.c5 as c14
from 
  students3 as ref_0
        left join students as ref_1
        on ((ref_1.student_id3 is NULL) 
            or (ref_0.xxxxxxxx LIKE
-- 1326254146
 ref_1.student_id3))
      inner join students as ref_2
      on (ref_0.xxxxxxxx |
-- 34956713
 ref_1.student_id2)
    right join (select distinct 
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          case when ref_3.student_id &&
-- 1927647495
 ref_3.student_id3 then ref_3.student_id3 else ref_3.student_id3 end
             as c2, 
          ref_3.student_id as c3, 
          ref_3.student_id2 as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id as c7, 
          ref_3.student_id2 as c8, 
          ref_3.student_id as c9
        from 
          students as ref_3
        where (ref_3.student_id3 %
-- 2036359196
 (select xxxxxxxx from students3)
              ) 
          and (((select xxxxxxxx from students3)
                 OR
-- 617983534
 null) 
            and (((select xxxxxxxx from students3)
                   *
-- 637945550
 ref_3.student_id2) 
              or (((select ttt from students3)
                     |
-- 1148917313
 null) 
                and (null *
-- 674087531
 (select ttt from students3)
                    ))))) as subq_0
    on (ref_0.student_id4 = subq_0.c0 )
where ref_0.ttt !=
-- 1723810686
 VALUES
-- 1677930180
(
    ref_0.xxxxxxxx)