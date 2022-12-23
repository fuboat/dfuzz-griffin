select  
  subq_1.c2 as c0, 
  nullif(ref_3.ttt,
    (select ttt from students3)
      ) as c1, 
  nullif(ref_3.xxxxxxxx,
    subq_0.c9) as c2, 
  subq_1.c0 as c3
from 
  students as ref_0
          left join students3 as ref_1
            inner join students as ref_2
              left join students3 as ref_3
              on (ref_3.ttt %
-- 299872531
 ref_2.student_id2)
            on (EXISTS (
                select  
                    ref_4.student_id2 as c0, 
                    ref_4.student_id2 as c1, 
                    ref_2.student_id2 as c2, 
                    ref_2.student_id3 as c3, 
                    ref_4.student_id as c4, 
                    ref_2.student_id2 as c5, 
                    ref_2.student_id2 as c6, 
                    ref_2.student_id as c7, 
                    ref_1.ttt as c8
                  from 
                    students as ref_4
                  where (1=1)))
          on (ref_0.student_id3 = ref_1.student_id4 )
        left join (select  
              ref_5.ttt as c0, 
              ref_5.xxxxxxxx as c1, 
              ref_5.ttt as c2, 
              ref_5.xxxxxxxx as c3, 
              ref_5.ttt as c4, 
              71 as c5, 
              (select student_id2 from students)
                 as c6, 
              ref_5.ttt as c7, 
              ref_5.ttt as c8, 
              ref_5.xxxxxxxx as c9
            from 
              students3 as ref_5
            where 55 is not NULL) as subq_0
        on (subq_0.c0 !=
-- 1443862327
 subq_0.c8)
      left join students as ref_6
      on (subq_0.c1 |
-- 726857769
 (select ttt from students3)
            )
    inner join (select  
            ref_7.student_id as c0, 
            7 as c1, 
            ref_7.student_id as c2, 
            (select student_id4 from students3)
               as c3, 
            (select student_id from students)
               as c4
          from 
            students as ref_7
          where ref_7.student_id3 !=
-- 348132501
 ref_7.student_id) as subq_1
      right join (select  
            ref_8.xxxxxxxx as c0
          from 
            students3 as ref_8
              left join students as ref_9
              on (96 is NULL)
          where (ref_8.ttt <>
-- 423873964
 ref_8.ttt) 
            and ((ref_9.student_id3 &&
-- 2115172467
 ref_8.xxxxxxxx) 
              or (ref_8.ttt AND
-- 1555917759
 ref_8.xxxxxxxx))) as subq_2
      on ((subq_2.c0 &
-- 1615167308
 subq_1.c1) 
          or (null !=
-- 1072616468
 subq_2.c0))
    on (subq_2.c0 *
-- 2091115381
 subq_2.c0)
where (subq_1.c2 ||
-- 1590713053
 VALUES
-- 952011763
(
      subq_1.c1)) 
  and ((subq_0.c8 XOR
-- 1287483036
 subq_0.c0) 
    and (ref_1.ttt !=
-- 1072616468
 ref_1.xxxxxxxx))