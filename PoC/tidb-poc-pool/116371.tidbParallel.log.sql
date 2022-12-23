select  
  ref_1.student_id3 as c0, 
  subq_0.c1 as c1, 
  ref_2.student_id3 as c2
from 
  students as ref_0
        inner join students as ref_1
          left join students as ref_2
                inner join students as ref_3
                on (39 MOD
-- 1184214677
 (select ttt from students3)
                      )
              inner join students3 as ref_4
              on (ref_3.student_id2 /
-- 1350573793
 ref_3.student_id2)
            left join students as ref_5
            on (ref_4.ttt !=
-- 1957747793
 ref_3.student_id)
          on (ref_2.student_id3 is NULL)
        on (ref_0.student_id3 = ref_2.student_id )
      left join students as ref_6
      on (ref_4.xxxxxxxx ||
-- 1265122573
 ref_4.xxxxxxxx)
    inner join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id as c1, 
            ref_7.student_id as c2, 
            ref_7.student_id2 as c3
          from 
            students as ref_7
          where (select xxxxxxxx from students3)
               <
-- 1285228804
 null) as subq_0
      inner join (select  
            ref_8.student_id4 as c0, 
            43 as c1, 
            ref_8.student_id4 as c2, 
            ref_8.xxxxxxxx as c3, 
            (select student_id2 from students)
               as c4, 
            ref_8.ttt as c5, 
            (select ttt from students3)
               as c6, 
            ref_8.xxxxxxxx as c7, 
            ref_8.ttt as c8, 
            ref_8.student_id4 as c9, 
            ref_9.ttt as c10, 
            ref_9.xxxxxxxx as c11, 
            ref_8.student_id4 as c12, 
            ref_8.ttt as c13
          from 
            students3 as ref_8
              left join students3 as ref_9
              on (ref_8.xxxxxxxx is not NULL)
          where ((1=1)) 
            or (ref_8.student_id4 is NULL)) as subq_1
      on (subq_1.c8 LIKE
-- 1387036159
 subq_1.c13)
    on (subq_1.c4 ||
-- 1909850543
 subq_1.c5)
where VALUES
-- 336428585
(
    subq_1.c4) XOR
-- 1930772757
 subq_1.c6