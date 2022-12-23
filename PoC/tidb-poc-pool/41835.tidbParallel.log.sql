select  
  case when case when ref_2.student_id3 !=
-- 2143288218
 subq_2.c1 then (select student_id from students)
           else (select student_id from students)
           end
         =
-- 1471551939
 ref_1.student_id3 then ref_0.ttt else ref_0.ttt end
     as c0, 
  subq_0.c0 as c1, 
  (select student_id4 from students3)
     as c2, 
  ref_2.student_id as c3, 
  ref_1.student_id2 as c4, 
  subq_2.c0 as c5
from 
  students3 as ref_0
          inner join students as ref_1
            inner join students as ref_2
            on ((ref_1.student_id3 >
-- 1990377500
 ref_2.student_id) 
                or ((1<>1)))
          on (((1=1)) 
              and (ref_2.student_id LIKE
-- 746263266
 ref_0.student_id4))
        right join (select  
              ref_3.student_id4 as c0
            from 
              students3 as ref_3
            where ref_3.xxxxxxxx is not NULL) as subq_0
        on (ref_1.student_id = subq_0.c0 )
      left join students3 as ref_4
      on ((1=1))
    left join (select  
            ref_5.xxxxxxxx as c0, 
            ref_6.xxxxxxxx as c1, 
            ref_6.xxxxxxxx as c2, 
            ref_5.student_id4 as c3, 
            ref_5.student_id4 as c4, 
            ref_5.student_id4 as c5, 
            ref_6.ttt as c6
          from 
            students3 as ref_5
              left join students3 as ref_6
              on ((ref_6.ttt <
-- 273683402
 ref_5.ttt) 
                  and (ref_5.ttt OR
-- 248573965
 ref_5.xxxxxxxx))
          where (ref_5.student_id4 XOR
-- 75993010
 ref_6.student_id4) 
            and ((ref_5.xxxxxxxx is not NULL) 
              and (ref_6.ttt &&
-- 17435164
 ref_5.student_id4))) as subq_1
      inner join (select  
            ref_7.ttt as c0, 
            ref_7.xxxxxxxx as c1
          from 
            students3 as ref_7
          where ((ref_7.ttt |
-- 2015142536
 ref_7.student_id4) 
              and (ref_7.student_id4 >=
-- 1808141220
 ref_7.student_id4)) 
            or (ref_7.student_id4 is NULL)) as subq_2
      on (subq_1.c2 = subq_2.c1 )
    on (ref_0.ttt is not NULL)
where ((ref_2.student_id <=
-- 592164090
 ref_0.ttt) 
    and (((ref_1.student_id |
-- 1544378032
 ref_0.ttt) 
        and (subq_1.c4 AND
-- 1021697246
 ref_0.ttt)) 
      and (subq_1.c2 *
-- 1137363926
 subq_1.c6))) 
  or ((subq_1.c2 <
-- 317335177
 ref_1.student_id3) 
    and ((ref_4.xxxxxxxx AND
-- 1463845539
 subq_1.c6) 
      or (VALUES
-- 1962847194
(
          ref_4.student_id4) XOR
-- 1148307840
 ref_0.xxxxxxxx)))