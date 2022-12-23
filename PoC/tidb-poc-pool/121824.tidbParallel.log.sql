WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c2 as c1, 
    subq_0.c4 as c2, 
    case when subq_0.c5 &&
-- 485560280
 (select xxxxxxxx from students3)
           then subq_0.c0 else subq_0.c0 end
       as c3, 
    subq_0.c5 as c4
  from 
    (select  
          2 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where ref_0.ttt &&
-- 485560280
 ref_0.xxxxxxxx) as subq_0
  where (subq_0.c5 ||
-- 991810563
 subq_0.c5) 
    and (subq_0.c4 |
-- 1372261796
 subq_0.c3))
select  
    subq_1.c3 as c0, 
    subq_2.c5 as c1, 
    nullif(subq_2.c2,
      subq_2.c3) as c2, 
    subq_2.c2 as c3, 
    ref_4.xxxxxxxx as c4, 
    subq_2.c0 as c5, 
    subq_2.c4 as c6
  from 
    (select  
              ref_3.student_id as c0, 
              ref_1.ttt as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_1.ttt as c3, 
              ref_1.xxxxxxxx as c4, 
              ref_1.ttt as c5, 
              ref_3.student_id as c6
            from 
              students3 as ref_1
                  left join students3 as ref_2
                  on (ref_2.student_id4 ^
-- 1858504292
 ref_1.xxxxxxxx)
                inner join students as ref_3
                on ((ref_1.ttt &
-- 1585990364
 ref_2.xxxxxxxx) 
                    and (ref_2.student_id4 %
-- 1424268980
 ref_1.xxxxxxxx))
            where ref_2.xxxxxxxx <>
-- 1943327684
 ref_1.ttt) as subq_1
        right join students3 as ref_4
        on (subq_1.c3 AND
-- 624549797
 ref_4.student_id4)
      left join (select  
            ref_5.student_id3 as c0, 
            ref_5.student_id3 as c1, 
            ref_5.student_id2 as c2, 
            ref_5.student_id2 as c3, 
            ref_5.student_id3 as c4, 
            ref_5.student_id3 as c5, 
            ref_5.student_id as c6, 
            ref_5.student_id as c7, 
            ref_5.student_id as c8, 
            ref_5.student_id as c9, 
            ref_5.student_id3 as c10, 
            ref_5.student_id3 as c11
          from 
            students as ref_5
          where null ||
-- 1319041805
 ref_5.student_id3) as subq_2
      on (subq_2.c8 %
-- 2038664370
 subq_2.c0)
  where (((1<>1)) 
      and ((subq_1.c0 is not NULL) 
        and (ref_4.xxxxxxxx XOR
-- 2039723618
 ref_4.xxxxxxxx))) 
    or (VALUES
-- 395738724
(
        ref_4.ttt) &&
-- 603570492
 (select student_id4 from students3)
        )
