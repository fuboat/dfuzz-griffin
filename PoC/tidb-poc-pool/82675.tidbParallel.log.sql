select  
  subq_0.c3 as c0, 
  ref_0.student_id2 as c1, 
  case when (subq_1.c3 <>
-- 1827462271
 subq_1.c3) 
      or (((subq_1.c2 &
-- 281844238
 subq_0.c2) 
          or (((subq_0.c3 >=
-- 778070285
 subq_1.c4) 
              and (EXISTS (
                select  
                    48 as c0, 
                    subq_1.c0 as c1, 
                    (select student_id4 from students3)
                       as c2, 
                    ref_5.student_id3 as c3, 
                    ref_0.student_id as c4, 
                    ref_5.student_id3 as c5, 
                    subq_0.c3 as c6, 
                    subq_1.c1 as c7, 
                    subq_1.c2 as c8, 
                    subq_0.c1 as c9, 
                    ref_5.student_id as c10, 
                    34 as c11, 
                    ref_0.student_id2 as c12, 
                    subq_0.c2 as c13, 
                    subq_0.c1 as c14, 
                    ref_5.student_id2 as c15, 
                    subq_0.c3 as c16, 
                    ref_0.student_id as c17, 
                    ref_5.student_id as c18, 
                    ref_0.student_id3 as c19, 
                    subq_0.c0 as c20, 
                    subq_1.c1 as c21, 
                    (select student_id3 from students)
                       as c22, 
                    ref_0.student_id2 as c23, 
                    subq_0.c3 as c24
                  from 
                    students as ref_5
                  where (subq_1.c2 ||
-- 227068632
 subq_0.c3) 
                    and (subq_1.c3 ||
-- 2099898397
 subq_0.c0)))) 
            or (subq_1.c1 XOR
-- 716256340
 subq_0.c0))) 
        and (subq_0.c2 is NULL)) then (select student_id from students)
       else (select student_id from students)
       end
     as c2, 
  case when (subq_1.c3 %
-- 807869899
 19) 
      or (ref_0.student_id <
-- 240263333
 (select student_id from students)
          ) then case when ref_0.student_id2 /
-- 2002144529
 subq_0.c3 then ref_0.student_id2 else ref_0.student_id2 end
       else case when ref_0.student_id2 /
-- 2002144529
 subq_0.c3 then ref_0.student_id2 else ref_0.student_id2 end
       end
     as c3, 
  ref_0.student_id3 as c4, 
  subq_0.c0 as c5
from 
  students as ref_0
    right join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.student_id4 as c1, 
            ref_2.student_id4 as c2, 
            (select ttt from students3)
               as c3
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on ((select xxxxxxxx from students3)
                     |
-- 34956713
 ref_2.ttt)
          where ref_2.ttt <
-- 545320585
 ref_1.ttt) as subq_0
      inner join (select distinct 
            ref_4.student_id4 as c0, 
            ref_3.student_id4 as c1, 
            ref_4.ttt as c2, 
            ref_3.xxxxxxxx as c3, 
            ref_3.ttt as c4
          from 
            students3 as ref_3
              left join students3 as ref_4
              on (ref_4.ttt <=
-- 546677694
 ref_3.ttt)
          where ref_4.xxxxxxxx /
-- 402263674
 (select ttt from students3)
              ) as subq_1
      on ((subq_0.c1 is NULL) 
          and (subq_0.c0 is not NULL))
    on (ref_0.student_id3 = subq_0.c1 )
where (((subq_1.c3 OR
-- 225627540
 ref_0.student_id2) 
      or ((subq_1.c4 is not NULL) 
        and ((subq_1.c0 AND
-- 527271028
 subq_1.c3) 
          or (ref_0.student_id is not NULL)))) 
    or (ref_0.student_id *
-- 296638053
 VALUES
-- 648494676
(
        subq_1.c3))) 
  and (subq_1.c2 AND
-- 752027138
 subq_1.c3)