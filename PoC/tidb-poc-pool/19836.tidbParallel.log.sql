select  
  LOCATE
-- 675279239
(
    subq_0.c0,
    nullif((select student_id from students)
        ,
      (select student_id from students)
        )) as c0
from 
  (select  
        ref_7.ttt as c0
      from 
        students as ref_0
                left join students3 as ref_1
                on ((1<>1))
              right join students3 as ref_2
                left join students as ref_3
                on ((1=1))
              on (ref_0.student_id3 = ref_3.student_id )
            inner join students as ref_4
              left join students as ref_5
              on (ref_4.student_id %
-- 1395668112
 (select xxxxxxxx from students3)
                    )
            on (ref_3.student_id2 = ref_5.student_id )
          left join students3 as ref_6
            left join students3 as ref_7
              right join students as ref_8
                right join students as ref_9
                on ((select ttt from students3)
                       /
-- 155438144
 (select xxxxxxxx from students3)
                      )
              on (ref_7.ttt XOR
-- 236300691
 ref_9.student_id2)
            on (((1=1)) 
                and ((ref_9.student_id =
-- 1348601478
 ref_7.ttt) 
                  and (ref_7.student_id4 &&
-- 79854224
 ref_6.xxxxxxxx)))
          on (ref_0.student_id OR
-- 1765097602
 ref_5.student_id3)
      where ref_8.student_id3 is not NULL) as subq_0
where subq_0.c0 /
-- 1846158627
 coalesce(VALUES
-- 915427417
(
      subq_0.c0),
    case when (select student_id4 from students3)
           <>
-- 121101940
 case when subq_0.c0 LIKE
-- 842217685
 subq_0.c0 then null else null end
           then coalesce(33,
        63) else coalesce(33,
        63) end
      )