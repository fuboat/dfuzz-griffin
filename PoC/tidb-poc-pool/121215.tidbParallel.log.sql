select  
  ref_5.ttt as c0, 
  ref_0.student_id2 as c1, 
  ref_6.student_id3 as c2, 
  subq_1.c7 as c3, 
  ref_3.xxxxxxxx as c4, 
  coalesce(ref_3.ttt,
    ref_3.ttt) as c5, 
  ref_0.student_id3 as c6, 
  ref_2.student_id3 as c7, 
  ref_4.student_id2 as c8, 
  subq_0.c1 as c9, 
  29 as c10, 
  subq_1.c3 as c11
from 
  students as ref_0
        inner join (select  
                39 as c0, 
                ref_1.student_id4 as c1, 
                ref_1.student_id4 as c2
              from 
                students3 as ref_1
              where (35 is NULL) 
                and ((1<>1))) as subq_0
          inner join students as ref_2
              left join students3 as ref_3
              on ((ref_3.ttt &&
-- 1194953865
 ref_3.xxxxxxxx) 
                  and (15 is NULL))
            right join students as ref_4
              left join students3 as ref_5
              on (ref_5.xxxxxxxx !=
-- 1315634022
 (select xxxxxxxx from students3)
                    )
            on ((select ttt from students3)
                   <=
-- 1977648522
 ref_3.xxxxxxxx)
          on (ref_3.ttt |
-- 395279207
 ref_3.xxxxxxxx)
        on (ref_0.student_id3 = ref_2.student_id )
      inner join students as ref_6
      on (ref_2.student_id = ref_6.student_id )
    left join (select  
          ref_7.student_id as c0, 
          ref_9.student_id as c1, 
          ref_8.xxxxxxxx as c2, 
          ref_7.student_id as c3, 
          ref_9.student_id3 as c4, 
          ref_7.student_id3 as c5, 
          ref_9.student_id3 as c6, 
          ref_9.student_id2 as c7, 
          ref_7.student_id as c8, 
          ref_7.student_id2 as c9, 
          ref_8.xxxxxxxx as c10, 
          ref_8.ttt as c11, 
          51 as c12, 
          ref_8.student_id4 as c13
        from 
          students as ref_7
              right join students3 as ref_8
              on ((select xxxxxxxx from students3)
                     &
-- 855636226
 ref_8.ttt)
            right join students as ref_9
            on (EXISTS (
                select  
                    ref_7.student_id as c0, 
                    ref_8.ttt as c1, 
                    ref_8.student_id4 as c2, 
                    ref_9.student_id3 as c3, 
                    72 as c4, 
                    ref_8.ttt as c5
                  from 
                    students as ref_10
                  where (1<>1)))
        where ref_7.student_id3 is not NULL) as subq_1
    on (ref_0.student_id2 = subq_1.c0 )
where VALUES
-- 30817357
(
    ref_3.xxxxxxxx) *
-- 350322227
 subq_1.c10