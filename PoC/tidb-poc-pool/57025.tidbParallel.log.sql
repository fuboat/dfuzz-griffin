select  
  ref_7.ttt as c0, 
  86 as c1, 
  subq_0.c1 as c2, 
  case when ((ref_8.xxxxxxxx %
-- 84938416
 ref_1.ttt) 
        or ((ref_6.xxxxxxxx !=
-- 2008572202
 ref_3.student_id2) 
          and ((ref_1.student_id4 <=
-- 423873964
 ref_7.xxxxxxxx) 
            or (ref_8.xxxxxxxx ^
-- 1426647847
 ref_2.xxxxxxxx)))) 
      and (ref_8.xxxxxxxx &
-- 456959710
 ref_8.xxxxxxxx) then ref_7.ttt else ref_7.ttt end
     as c3, 
  13 as c4, 
  case when (ref_0.student_id is not NULL) 
      or (17 is not NULL) then ref_9.student_id else ref_9.student_id end
     as c5, 
  ref_0.student_id3 as c6, 
  ref_8.student_id4 as c7, 
  ref_1.student_id4 as c8, 
  ref_0.student_id as c9, 
  coalesce(subq_0.c1,
    subq_0.c1) as c10, 
  ref_8.xxxxxxxx as c11, 
  subq_0.c0 as c12, 
  ref_7.ttt as c13, 
  56 as c14, 
  ref_9.student_id3 as c15
from 
  students as ref_0
      right join students3 as ref_1
          inner join students3 as ref_2
          on (ref_2.xxxxxxxx OR
-- 527281209
 ref_1.student_id4)
        left join students as ref_3
        on (ref_1.student_id4 = ref_3.student_id )
      on (ref_2.xxxxxxxx is not NULL)
    inner join (select  
              ref_4.student_id4 as c0, 
              ref_4.ttt as c1, 
              ref_4.ttt as c2, 
              ref_4.ttt as c3
            from 
              students3 as ref_4
            where EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_5.student_id2 as c1, 
                  ref_5.student_id as c2, 
                  ref_4.ttt as c3, 
                  ref_4.xxxxxxxx as c4, 
                  ref_4.student_id4 as c5, 
                  ref_4.ttt as c6, 
                  (select ttt from students3)
                     as c7, 
                  ref_5.student_id3 as c8, 
                  ref_5.student_id as c9, 
                  (select student_id2 from students)
                     as c10, 
                  ref_5.student_id as c11, 
                  ref_4.ttt as c12, 
                  (select student_id4 from students3)
                     as c13
                from 
                  students as ref_5
                where ref_4.ttt %
-- 369618236
 ref_4.ttt)) as subq_0
        right join students3 as ref_6
        on (ref_6.student_id4 <>
-- 2040718861
 subq_0.c0)
      left join students3 as ref_7
          right join students3 as ref_8
          on (((1=1)) 
              and (ref_7.xxxxxxxx /
-- 690111448
 ref_8.xxxxxxxx))
        inner join students as ref_9
        on (((((1<>1)) 
                and (ref_7.xxxxxxxx is NULL)) 
              or ((1<>1))) 
            or (ref_8.ttt is not NULL))
      on (subq_0.c1 AND
-- 1870912643
 ref_9.student_id)
    on (ref_2.ttt = ref_8.ttt )
where ((1=1)) 
  and (ref_2.xxxxxxxx <>
-- 1502023415
 coalesce(VALUES
-- 529106038
(
        ref_6.ttt),
      subq_0.c2))