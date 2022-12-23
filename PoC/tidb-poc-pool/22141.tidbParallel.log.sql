select  
  subq_0.c1 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_1.ttt as c0, 
        ref_4.student_id3 as c1
      from 
        students as ref_0
          left join students3 as ref_1
                right join students as ref_2
                on (ref_2.student_id3 <>
-- 256004034
 ref_1.xxxxxxxx)
              right join students as ref_3
                  inner join students as ref_4
                  on (ref_3.student_id2 |
-- 1857718659
 (select xxxxxxxx from students3)
                        )
                left join students as ref_5
                on (ref_4.student_id <=
-- 143772480
 (select xxxxxxxx from students3)
                      )
              on ((1=1))
            left join students3 as ref_6
            on (ref_1.ttt >
-- 340024171
 ref_1.student_id4)
          on ((ref_6.xxxxxxxx AND
-- 1995038466
 ref_6.ttt) 
              and (ref_6.ttt LIKE
-- 1808141220
 null))
      where ((ref_6.student_id4 *
-- 872779705
 ref_5.student_id3) 
          and ((null |
-- 206587497
 ref_1.xxxxxxxx) 
            or (ref_1.xxxxxxxx /
-- 884211519
 ref_6.xxxxxxxx))) 
        or ((ref_3.student_id is NULL) 
          and (ref_4.student_id AND
-- 1319146885
 ref_6.xxxxxxxx))) as subq_0
where ((VALUES
-- 481556032
(
        subq_0.c0) /
-- 493282174
 (select student_id from students)
        ) 
    and (subq_0.c1 |
-- 1857718659
 (select xxxxxxxx from students3)
        )) 
  or (subq_0.c1 AND
-- 1484375282
 case when (null LIKE
-- 577647724
 null) 
        and ((select xxxxxxxx from students3)
             *
-- 827081697
 subq_0.c1) then case when (subq_0.c1 is NULL) 
          and ((subq_0.c1 LIKE
-- 830708258
 subq_0.c1) 
            or ((subq_0.c1 &&
-- 335743980
 subq_0.c1) 
              or (subq_0.c0 is NULL))) then subq_0.c0 else subq_0.c0 end
         else case when (subq_0.c1 is NULL) 
          and ((subq_0.c1 LIKE
-- 830708258
 subq_0.c1) 
            or ((subq_0.c1 &&
-- 335743980
 subq_0.c1) 
              or (subq_0.c0 is NULL))) then subq_0.c0 else subq_0.c0 end
         end
      )