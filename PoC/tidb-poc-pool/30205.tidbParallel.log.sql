WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_0.student_id4 as c3, 
          ref_0.student_id4 as c4, 
          ref_0.xxxxxxxx as c5
        from 
          students3 as ref_0
        where ref_0.student_id4 /
-- 1117321065
 ref_0.xxxxxxxx) as subq_0
  where subq_0.c0 is NULL)
select  
    subq_1.c4 as c0, 
    case when (subq_2.c7 <>
-- 1876346180
 FROM_UNIXTIME
-- 1720253259
(
            subq_2.c9)) 
        and (ref_2.ttt is not NULL) then subq_2.c7 else subq_2.c7 end
       as c1, 
    ref_2.student_id4 as c2, 
    subq_2.c0 as c3
  from 
    (select  
              ref_1.ttt as c0, 
              ref_1.ttt as c1, 
              ref_1.xxxxxxxx as c2, 
              ref_1.xxxxxxxx as c3, 
              ref_1.xxxxxxxx as c4, 
              ref_1.xxxxxxxx as c5
            from 
              students3 as ref_1
            where ref_1.xxxxxxxx >
-- 61885299
 (select student_id from students)
                ) as subq_1
        right join students3 as ref_2
        on (((ref_2.student_id4 XOR
-- 1778945451
 subq_1.c0) 
              and ((((1<>1)) 
                  and ((1<>1))) 
                and (ref_2.student_id4 OR
-- 207934105
 ref_2.student_id4))) 
            and ((ref_2.student_id4 >
-- 1074140385
 subq_1.c4) 
              or (ref_2.student_id4 AND
-- 162336853
 ref_2.student_id4)))
      left join (select  
            ref_5.student_id2 as c0, 
            ref_4.student_id4 as c1, 
            ref_5.student_id3 as c2, 
            ref_5.student_id2 as c3, 
            ref_5.student_id2 as c4, 
            ref_4.ttt as c5, 
            ref_3.student_id as c6, 
            ref_4.ttt as c7, 
            ref_5.student_id2 as c8, 
            ref_3.student_id3 as c9, 
            ref_4.xxxxxxxx as c10, 
            ref_5.student_id3 as c11, 
            ref_4.ttt as c12, 
            ref_4.xxxxxxxx as c13, 
            ref_5.student_id2 as c14, 
            ref_5.student_id3 as c15, 
            ref_5.student_id3 as c16
          from 
            students as ref_3
                left join students3 as ref_4
                on ((1=1))
              inner join students as ref_5
              on ((67 is not NULL) 
                  and (ref_4.xxxxxxxx >=
-- 677301926
 ref_3.student_id2))
          where ref_4.ttt !=
-- 298780371
 ref_4.xxxxxxxx) as subq_2
      on (subq_2.c10 MOD
-- 1580247068
 subq_2.c14)
  where (ref_2.xxxxxxxx =
-- 1646005542
 subq_2.c7) 
    or (coalesce(subq_2.c5,
        subq_2.c7) MOD
-- 398349697
 VALUES
-- 777444843
(
        subq_2.c13))
