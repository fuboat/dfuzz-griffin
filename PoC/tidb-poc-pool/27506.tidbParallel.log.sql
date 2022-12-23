select  
  subq_2.c12 as c0, 
  ref_3.student_id4 as c1, 
  ref_3.xxxxxxxx as c2, 
  nullif(ref_3.student_id4,
    subq_0.c3) as c3, 
  case when null <
-- 1062526110
 subq_0.c2 then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c4, 
  (select student_id from students)
     as c5, 
  subq_0.c2 as c6
from 
  (select  
                ref_0.student_id3 as c0, 
                ref_1.student_id3 as c1, 
                ref_0.student_id2 as c2, 
                ref_1.student_id2 as c3
              from 
                students as ref_0
                  left join students as ref_1
                  on (ref_0.student_id = ref_1.student_id )
              where null ||
-- 1753390924
 null) as subq_0
          right join students3 as ref_2
            inner join students3 as ref_3
            on (ref_2.ttt is not NULL)
          on (subq_0.c1 = ref_3.student_id4 )
        right join (select  
              ref_4.student_id as c0, 
              ref_4.student_id3 as c1, 
              (select student_id from students)
                 as c2, 
              ref_4.student_id3 as c3
            from 
              students as ref_4
            where (select xxxxxxxx from students3)
                 LIKE
-- 195678776
 (select ttt from students3)
                ) as subq_1
        on (ref_3.ttt &&
-- 1756996798
 ref_2.xxxxxxxx)
      right join (select  
            ref_5.student_id as c0, 
            25 as c1, 
            (select student_id3 from students)
               as c2, 
            ref_5.student_id as c3, 
            ref_5.student_id2 as c4, 
            ref_5.student_id3 as c5, 
            (select student_id2 from students)
               as c6, 
            ref_5.student_id3 as c7, 
            ref_5.student_id2 as c8, 
            ref_5.student_id3 as c9, 
            ref_5.student_id3 as c10, 
            ref_5.student_id as c11, 
            ref_5.student_id2 as c12, 
            ref_5.student_id as c13
          from 
            students as ref_5
          where (select xxxxxxxx from students3)
               =
-- 576897007
 (select ttt from students3)
              ) as subq_2
      on (ref_3.ttt !=
-- 604443639
 subq_0.c3)
    inner join (select  
          ref_8.student_id2 as c0, 
          ref_7.student_id as c1, 
          ref_6.student_id4 as c2
        from 
          students3 as ref_6
            left join students as ref_7
              inner join students as ref_8
                left join students as ref_9
                on ((select ttt from students3)
                       |
-- 751713665
 ref_8.student_id)
              on ((select ttt from students3)
                     !=
-- 848164490
 (select ttt from students3)
                    )
            on (ref_6.ttt ||
-- 1116194002
 null)
        where ref_6.xxxxxxxx XOR
-- 1817367798
 ref_6.xxxxxxxx) as subq_3
    on (null !=
-- 426704581
 subq_1.c3)
where (((EXISTS (
        select  
            subq_1.c1 as c0, 
            subq_3.c0 as c1, 
            ref_2.ttt as c2, 
            ref_10.ttt as c3, 
            ref_2.student_id4 as c4
          from 
            students3 as ref_10
          where ref_3.ttt <=
-- 143772480
 null)) 
      and (ref_2.ttt !=
-- 848164490
 ref_2.ttt)) 
    and ((subq_2.c12 *
-- 1819544518
 ref_3.xxxxxxxx) 
      or (VALUES
-- 1407875045
(
          ref_2.ttt) &&
-- 1756996798
 ref_2.xxxxxxxx))) 
  or ((1<>1))