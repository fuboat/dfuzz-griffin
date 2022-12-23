select  
  ref_4.student_id2 as c0, 
  (select student_id4 from students3)
     as c1, 
  ref_10.ttt as c2, 
  ref_11.student_id2 as c3, 
  ref_10.xxxxxxxx as c4, 
  subq_1.c3 as c5, 
  case when subq_2.c0 is not NULL then ref_8.student_id else ref_8.student_id end
     as c6, 
  ref_7.xxxxxxxx as c7, 
  ref_8.student_id as c8, 
  subq_0.c0 as c9
from 
  (select  
              ref_1.student_id3 as c0
            from 
              students3 as ref_0
                  right join students as ref_1
                  on (ref_0.student_id4 = ref_1.student_id )
                right join students3 as ref_2
                on (ref_2.ttt <=
-- 310123202
 ref_2.xxxxxxxx)
            where EXISTS (
              select  
                  ref_2.student_id4 as c0, 
                  ref_0.student_id4 as c1, 
                  74 as c2
                from 
                  students as ref_3
                where ref_2.xxxxxxxx OR
-- 2074374581
 ref_3.student_id3)) as subq_0
        inner join students as ref_4
        on ((subq_0.c0 is NULL) 
            or (((1<>1)) 
              and ((select ttt from students3)
                   &&
-- 1645722402
 null)))
      inner join (select  
              ref_6.student_id4 as c0, 
              ref_6.ttt as c1, 
              ref_6.ttt as c2, 
              ref_6.ttt as c3
            from 
              students3 as ref_5
                inner join students3 as ref_6
                on (ref_6.xxxxxxxx &
-- 1385006734
 ref_6.student_id4)
            where ref_6.ttt ||
-- 227068632
 ref_5.xxxxxxxx) as subq_1
        right join students3 as ref_7
            left join students as ref_8
            on (ref_7.student_id4 = ref_8.student_id )
          right join students as ref_9
              left join students3 as ref_10
              on ((ref_10.ttt XOR
-- 617983534
 ref_10.ttt) 
                  or (ref_10.student_id4 OR
-- 1765097602
 (select student_id from students)
                      ))
            inner join students as ref_11
            on (ref_10.ttt /
-- 368163787
 ref_10.ttt)
          on (ref_7.student_id4 = ref_9.student_id )
        on ((select ttt from students3)
               <>
-- 976112927
 subq_1.c3)
      on (ref_10.ttt AND
-- 330588736
 ref_10.xxxxxxxx)
    right join (select  
          ref_12.student_id2 as c0
        from 
          students as ref_12
            right join students as ref_13
            on (ref_12.student_id2 AND
-- 307294213
 null)
        where (1<>1)) as subq_2
    on (VALUES
-- 383986452
(
          subq_0.c0) <
-- 1425530777
 ref_7.xxxxxxxx)
where ref_7.xxxxxxxx <>
-- 1215149023
 subq_1.c1