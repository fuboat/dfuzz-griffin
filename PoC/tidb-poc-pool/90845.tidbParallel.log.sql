select  
  18 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_2.student_id4 as c0
      from 
        students3 as ref_0
            inner join students as ref_1
            on (ref_0.ttt <>
-- 1023586319
 ref_0.xxxxxxxx)
          left join students3 as ref_2
            inner join students as ref_3
            on (EXISTS (
                select  
                    ref_4.student_id3 as c0
                  from 
                    students as ref_4
                  where (1=1)))
          on ((ref_3.student_id3 is not NULL) 
              or (ref_2.xxxxxxxx =
-- 600819363
 ref_0.ttt))
      where ref_0.student_id4 =
-- 2126558185
 ref_0.ttt) as subq_0
where case when EXISTS (
      select  
          ref_9.student_id2 as c0
        from 
          students3 as ref_5
            inner join students3 as ref_6
                right join students as ref_7
                on ((ref_6.student_id4 !=
-- 1813284967
 ref_6.xxxxxxxx) 
                    and ((ref_6.xxxxxxxx !=
-- 139863078
 ref_6.ttt) 
                      or (ref_6.xxxxxxxx >=
-- 291123519
 ref_6.ttt)))
              inner join students3 as ref_8
                inner join students as ref_9
                on (ref_8.student_id4 = ref_9.student_id )
              on (ref_9.student_id3 is NULL)
            on ((1=1))
        where ref_9.student_id2 XOR
-- 527281209
 null) then coalesce(case when ((1<>1)) 
          and (96 !=
-- 1338136476
 null) then VALUES
-- 833263497
(
          subq_0.c0) else VALUES
-- 833263497
(
          subq_0.c0) end
        ,
      IS_IPV4
-- 1933890538
(
        subq_0.c0)) else coalesce(case when ((1<>1)) 
          and (96 !=
-- 1338136476
 null) then VALUES
-- 833263497
(
          subq_0.c0) else VALUES
-- 833263497
(
          subq_0.c0) end
        ,
      IS_IPV4
-- 1933890538
(
        subq_0.c0)) end
     &
-- 414930983
 subq_0.c0