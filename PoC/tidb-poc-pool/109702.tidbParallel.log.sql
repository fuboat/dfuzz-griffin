select  
  ref_9.student_id3 as c0, 
  subq_1.c1 as c1, 
  subq_0.c2 as c2, 
  subq_1.c0 as c3, 
  subq_0.c0 as c4, 
  ref_5.student_id as c5
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_2.student_id3 as c2
          from 
            students3 as ref_0
                left join students as ref_1
                  left join students as ref_2
                  on (ref_1.student_id3 = ref_2.student_id )
                on (((1<>1)) 
                    or (ref_0.ttt *
-- 1140551921
 ref_1.student_id2))
              right join students as ref_3
              on (ref_0.student_id4 = ref_3.student_id )
          where EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_4.student_id4 as c1, 
                ref_3.student_id3 as c2, 
                ref_3.student_id3 as c3, 
                ref_2.student_id as c4, 
                ref_2.student_id as c5, 
                ref_2.student_id2 as c6, 
                ref_4.student_id4 as c7, 
                (select ttt from students3)
                   as c8, 
                ref_3.student_id3 as c9, 
                ref_4.xxxxxxxx as c10, 
                ref_2.student_id3 as c11, 
                ref_3.student_id3 as c12
              from 
                students3 as ref_4
              where (ref_4.ttt OR
-- 1944378903
 ref_4.ttt) 
                and (ref_2.student_id <>
-- 1875036381
 ref_0.ttt))) as subq_0
      left join students as ref_5
        inner join students as ref_6
          inner join (select  
                ref_7.student_id as c0, 
                ref_7.student_id2 as c1
              from 
                students as ref_7
                  inner join students3 as ref_8
                  on (ref_8.ttt /
-- 2001252297
 (select ttt from students3)
                        )
              where ((1=1)) 
                or (ref_8.student_id4 XOR
-- 299296727
 ref_8.xxxxxxxx)) as subq_1
          on (ref_6.student_id3 = subq_1.c0 )
        on ((1<>1))
      on ((subq_0.c1 >
-- 1990377500
 subq_0.c1) 
          and (subq_0.c1 !=
-- 1278893608
 null))
    left join students as ref_9
    on ((1<>1))
where VALUES
-- 1972418881
(
    subq_0.c1) ||
-- 1299665654
 case when ref_9.student_id3 >
-- 854499373
 ref_9.student_id3 then subq_1.c1 else subq_1.c1 end
    