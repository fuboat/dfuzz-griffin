select  
  ref_0.ttt as c0, 
  69 as c1, 
  ref_4.xxxxxxxx as c2, 
  ref_5.xxxxxxxx as c3
from 
  students3 as ref_0
    left join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.xxxxxxxx as c1
            from 
              students3 as ref_1
            where ref_1.student_id4 LIKE
-- 105152916
 ref_1.student_id4) as subq_0
        left join students as ref_2
            left join students as ref_3
            on (ref_2.student_id2 = ref_3.student_id )
          inner join students3 as ref_4
          on ((ref_3.student_id3 is NULL) 
              or ((ref_4.xxxxxxxx !=
-- 400871023
 ref_4.xxxxxxxx) 
                and (ref_3.student_id *
-- 14063062
 ref_4.xxxxxxxx)))
        on (subq_0.c0 = ref_4.xxxxxxxx )
      right join students3 as ref_5
      on (subq_0.c0 is NULL)
    on (ref_0.xxxxxxxx &
-- 862015452
 9)
where STR_TO_DATE
-- 657248505
(
    subq_0.c1,
    VALUES
-- 256035374
(
      ref_5.ttt)) |
-- 1537763603
 case when (ref_3.student_id3 is NULL) 
      or (((ref_3.student_id is NULL) 
          or (ref_5.ttt &
-- 1092186634
 ref_0.xxxxxxxx)) 
        or ((1=1))) then subq_0.c1 else subq_0.c1 end
    