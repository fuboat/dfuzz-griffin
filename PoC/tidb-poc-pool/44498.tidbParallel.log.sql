select  
  ref_1.student_id as c0, 
  subq_0.c1 as c1, 
  ref_5.xxxxxxxx as c2, 
  subq_0.c1 as c3, 
  ref_6.student_id3 as c4, 
  ref_1.student_id3 as c5
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          coalesce(ref_0.student_id3,
            ref_0.student_id) as c3, 
          ref_0.student_id3 as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          case when (select xxxxxxxx from students3)
                 AND
-- 1974806403
 (select xxxxxxxx from students3)
                 then ref_0.student_id2 else ref_0.student_id2 end
             as c6, 
          ref_0.student_id3 as c7, 
          (select student_id3 from students)
             as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          (select student_id3 from students)
             as c12
        from 
          students as ref_0
        where ((select ttt from students3)
               |
-- 1605539862
 ref_0.student_id3) 
          or (null MOD
-- 564325578
 null)) as subq_0
    left join students as ref_1
      right join (select  
              ref_3.student_id as c0, 
              ref_3.student_id3 as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id3 as c3, 
              ref_2.student_id2 as c4, 
              ref_3.student_id3 as c5, 
              ref_3.student_id3 as c6, 
              ref_2.student_id2 as c7
            from 
              students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 *
-- 1117142618
 null)
            where (select ttt from students3)
                 ^
-- 1858504292
 (select xxxxxxxx from students3)
                ) as subq_1
        inner join students as ref_4
            left join students3 as ref_5
            on (ref_5.student_id4 <
-- 1544617505
 ref_5.ttt)
          right join students as ref_6
            right join students as ref_7
              inner join students3 as ref_8
              on (ref_8.ttt ^
-- 1404196431
 ref_7.student_id3)
            on ((ref_8.ttt *
-- 1120048829
 ref_8.ttt) 
                and (ref_8.ttt MOD
-- 1866000081
 ref_8.xxxxxxxx))
          on ((select xxxxxxxx from students3)
                 |
-- 216588711
 ref_7.student_id2)
        on (ref_5.xxxxxxxx !=
-- 1315634022
 ref_8.xxxxxxxx)
      on ((select student_id from students)
             ||
-- 431530126
 ref_8.ttt)
    on (ref_8.ttt OR
-- 1156541312
 subq_0.c5)
where (ref_5.ttt <>
-- 937370163
 (select ttt from students3)
      ) 
  or ((ref_5.ttt ||
-- 1959343768
 ref_8.ttt) 
    and (VALUES
-- 420544861
(
        ref_8.ttt) >
-- 452867621
 ref_8.student_id4))