select  
  coalesce(ref_8.student_id2,
    ref_2.student_id4) as c0
from 
  (select  
          subq_0.c6 as c0, 
          subq_0.c9 as c1, 
          subq_0.c5 as c2, 
          8 as c3, 
          subq_0.c0 as c4
        from 
          (select  
                ref_0.student_id3 as c0, 
                13 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id3 as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id2 as c8, 
                ref_0.student_id as c9
              from 
                students as ref_0
              where null MOD
-- 1900553541
 null) as subq_0
        where ((null *
-- 1275373743
 (select xxxxxxxx from students3)
                ) 
            or ((subq_0.c2 is NULL) 
              and ((subq_0.c8 is NULL) 
                and ((select xxxxxxxx from students3)
                     =
-- 619054081
 (select ttt from students3)
                    )))) 
          and (subq_0.c4 is not NULL)) as subq_1
    inner join students3 as ref_1
        inner join students3 as ref_2
                left join students as ref_3
                  right join students3 as ref_4
                  on (ref_4.xxxxxxxx =
-- 619054081
 ref_4.ttt)
                on (ref_2.student_id4 = ref_3.student_id )
              left join students as ref_5
              on (ref_4.xxxxxxxx <
-- 1789376348
 ref_4.ttt)
            left join students3 as ref_6
              inner join students as ref_7
                right join students as ref_8
                on ((1=1))
              on (ref_6.xxxxxxxx !=
-- 2145174067
 ref_8.student_id)
            on (ref_4.xxxxxxxx LIKE
-- 1407392292
 ref_8.student_id2)
          left join (select  
                ref_9.student_id2 as c0, 
                20 as c1, 
                ref_9.student_id3 as c2, 
                ref_9.student_id as c3, 
                ref_9.student_id as c4, 
                ref_9.student_id2 as c5, 
                ref_9.student_id3 as c6, 
                ref_9.student_id3 as c7, 
                ref_9.student_id2 as c8, 
                85 as c9, 
                ref_9.student_id3 as c10, 
                ref_9.student_id3 as c11
              from 
                students as ref_9
              where null OR
-- 885799631
 null) as subq_2
          on (ref_5.student_id2 = subq_2.c0 )
        on (ref_2.xxxxxxxx >
-- 1017679567
 ref_5.student_id2)
      right join students as ref_10
      on (ref_7.student_id2 &
-- 2053999932
 ref_4.xxxxxxxx)
    on ((ref_1.xxxxxxxx &
-- 2040651434
 ref_4.xxxxxxxx) 
        or (ref_1.ttt <=
-- 1447267605
 ref_1.ttt))
where ref_2.xxxxxxxx ||
-- 1909850543
 VALUES
-- 1594643385
(
    ref_8.student_id3)