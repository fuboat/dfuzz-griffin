select  
  subq_3.c5 as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c7 as c2, 
  MD5
-- 138508548
(
    case when subq_1.c0 ||
-- 1211802274
 subq_1.c2 then subq_0.c0 else subq_0.c0 end
      ) as c3, 
  subq_1.c3 as c4
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_0.student_id as c2, 
            ref_1.student_id3 as c3, 
            61 as c4, 
            ref_1.student_id2 as c5, 
            ref_0.student_id3 as c6, 
            ref_1.student_id as c7, 
            ref_0.student_id3 as c8, 
            ref_0.student_id3 as c9
          from 
            students as ref_0
              inner join students as ref_1
              on (null <=
-- 1619752215
 ref_1.student_id)
          where ref_1.student_id is NULL) as subq_0
      right join (select  
              ref_3.xxxxxxxx as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.ttt as c2, 
              ref_3.ttt as c3, 
              ref_2.xxxxxxxx as c4
            from 
              students3 as ref_2
                left join students3 as ref_3
                on (((ref_3.xxxxxxxx AND
-- 843264520
 ref_3.ttt) 
                      or (ref_2.student_id4 >=
-- 186107265
 ref_2.ttt)) 
                    or ((ref_2.ttt |
-- 664531776
 ref_3.student_id4) 
                      or (ref_2.xxxxxxxx is NULL)))
            where ref_2.student_id4 is not NULL) as subq_1
        right join (select  
              ref_4.student_id3 as c0, 
              ref_4.student_id3 as c1
            from 
              students as ref_4
            where null /
-- 1695911314
 (select xxxxxxxx from students3)
                ) as subq_2
        on ((1=1))
      on ((subq_1.c3 OR
-- 162287894
 subq_1.c2) 
          or (subq_2.c1 %
-- 251558983
 subq_0.c8))
    left join (select  
          ref_9.student_id as c0, 
          ref_6.student_id as c1, 
          ref_9.student_id2 as c2, 
          (select student_id2 from students)
             as c3, 
          ref_6.student_id as c4, 
          ref_7.student_id3 as c5
        from 
          students as ref_5
              inner join students as ref_6
                inner join students as ref_7
                on (ref_7.student_id2 <
-- 202744525
 (select ttt from students3)
                      )
              on (ref_6.student_id3 is NULL)
            right join students3 as ref_8
              inner join students as ref_9
              on (ref_9.student_id ||
-- 277563832
 ref_9.student_id3)
            on (ref_7.student_id2 ||
-- 1660341662
 ref_8.xxxxxxxx)
        where (1<>1)) as subq_3
    on (subq_1.c0 <
-- 777904624
 subq_1.c2)
where (subq_1.c2 ^
-- 727756081
 VALUES
-- 476732631
(
      subq_1.c3)) 
  or ((subq_1.c3 |
-- 1796585278
 subq_1.c1) 
    or (((1=1)) 
      and ((subq_1.c0 &
-- 1953195361
 subq_1.c1) 
        and ((1=1)))))