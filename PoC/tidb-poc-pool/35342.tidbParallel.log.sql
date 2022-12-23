select  
  ref_2.student_id2 as c0, 
  ref_1.xxxxxxxx as c1, 
  ref_6.student_id3 as c2, 
  ref_10.student_id4 as c3, 
  subq_1.c2 as c4
from 
  (select  
              ref_0.ttt as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.xxxxxxxx as c2
            from 
              students3 as ref_0
            where (1=1)) as subq_0
        inner join students3 as ref_1
            left join students as ref_2
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx >
-- 1682085273
 ref_3.ttt)
            on (82 <
-- 1096689772
 ref_3.ttt)
          right join students as ref_4
            left join students as ref_5
              inner join students as ref_6
              on ((select ttt from students3)
                     ||
-- 1319041805
 (select xxxxxxxx from students3)
                    )
            on (EXISTS (
                select  
                    ref_7.student_id3 as c0, 
                    ref_7.student_id3 as c1, 
                    ref_5.student_id3 as c2, 
                    ref_4.student_id as c3, 
                    ref_7.student_id2 as c4, 
                    ref_4.student_id as c5, 
                    ref_6.student_id3 as c6, 
                    (select student_id4 from students3)
                       as c7, 
                    ref_6.student_id2 as c8, 
                    ref_4.student_id3 as c9, 
                    ref_5.student_id2 as c10
                  from 
                    students as ref_7
                  where (1=1)))
          on (ref_3.xxxxxxxx LIKE
-- 1407392292
 ref_1.xxxxxxxx)
        on (ref_3.xxxxxxxx OR
-- 104152274
 ref_2.student_id3)
      right join students3 as ref_8
      on ((select ttt from students3)
             &
-- 1374344043
 ref_8.xxxxxxxx)
    right join (select  
            ref_9.student_id as c0, 
            ref_9.student_id as c1, 
            ref_9.student_id3 as c2, 
            ref_9.student_id as c3, 
            ref_9.student_id as c4, 
            ref_9.student_id2 as c5, 
            ref_9.student_id3 as c6, 
            ref_9.student_id3 as c7
          from 
            students as ref_9
          where ref_9.student_id AND
-- 661761152
 (select ttt from students3)
              ) as subq_1
      right join students3 as ref_10
      on (subq_1.c7 = ref_10.student_id4 )
    on (subq_0.c1 /
-- 352118606
 subq_0.c2)
where (VALUES
-- 420544861
(
      ref_2.student_id3) |
-- 1291554098
 case when subq_0.c1 =
-- 917679292
 (select xxxxxxxx from students3)
           then subq_1.c2 else subq_1.c2 end
      ) 
  or (ref_6.student_id >=
-- 653448036
 case when (1=1) then subq_0.c2 else subq_0.c2 end
      )