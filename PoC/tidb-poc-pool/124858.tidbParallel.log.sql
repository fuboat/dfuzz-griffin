WITH 
jennifer_0 AS (select  
    case when ref_2.ttt %
-- 608413784
 ref_6.xxxxxxxx then subq_0.c1 else subq_0.c1 end
       as c0, 
    ref_2.xxxxxxxx as c1, 
    case when (ref_4.xxxxxxxx <=
-- 620145550
 coalesce(ref_2.ttt,
            ref_5.ttt)) 
        or (ref_2.xxxxxxxx is NULL) then ref_8.student_id else ref_8.student_id end
       as c2
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_1.student_id3 as c1
          from 
            students as ref_0
              right join students as ref_1
              on ((select xxxxxxxx from students3)
                     <=
-- 711845894
 (select xxxxxxxx from students3)
                    )
          where (select xxxxxxxx from students3)
               ||
-- 1269400346
 (select ttt from students3)
              ) as subq_0
      left join students3 as ref_2
            inner join students as ref_3
            on ((((select xxxxxxxx from students3)
                       &&
-- 1572276965
 ref_3.student_id) 
                  or ((ref_2.ttt <>
-- 1973387981
 (select ttt from students3)
                        ) 
                    or (ref_3.student_id OR
-- 1051858969
 ref_2.ttt))) 
                or (ref_3.student_id3 is NULL))
          left join students3 as ref_4
          on (ref_4.ttt <>
-- 1973387981
 null)
        inner join students3 as ref_5
            right join students3 as ref_6
            on ((ref_6.ttt &
-- 1477171087
 ref_5.xxxxxxxx) 
                or (ref_5.ttt <
-- 680466996
 ref_5.ttt))
          left join students as ref_7
            right join students as ref_8
            on (ref_8.student_id3 AND
-- 861543921
 null)
          on (ref_6.student_id4 is NULL)
        on (ref_5.ttt &&
-- 1194953865
 ref_6.xxxxxxxx)
      on (subq_0.c0 |
-- 991810563
 null)
  where ref_2.xxxxxxxx LIKE
-- 672655340
 ref_7.student_id)
select  
    subq_1.c1 as c0, 
    nullif(case when subq_1.c11 <=
-- 1346811305
 subq_1.c0 then subq_1.c7 else subq_1.c7 end
        ,
      subq_1.c8) as c1
  from 
    (select  
          ref_9.student_id2 as c0, 
          ref_9.student_id2 as c1, 
          ref_10.c2 as c2, 
          ref_10.c2 as c3, 
          ref_10.c1 as c4, 
          ref_11.student_id4 as c5, 
          ref_10.c2 as c6, 
          (select student_id4 from students3)
             as c7, 
          ref_10.c2 as c8, 
          ref_9.student_id2 as c9, 
          ref_11.student_id4 as c10, 
          (select ttt from students3)
             as c11, 
          ref_11.student_id4 as c12, 
          ref_11.student_id4 as c13
        from 
          students as ref_9
              left join jennifer_0 as ref_10
              on (ref_9.student_id LIKE
-- 1472576335
 (select ttt from students3)
                    )
            inner join students3 as ref_11
            on ((1<>1))
        where null LIKE
-- 672655340
 ref_9.student_id) as subq_1
  where (null XOR
-- 478034945
 case when (((1<>1)) 
            and ((select xxxxxxxx from students3)
                 <=
-- 620145550
 subq_1.c11)) 
          and ((subq_1.c0 is NULL) 
            or ((EXISTS (
                select  
                    ref_12.c1 as c0, 
                    subq_1.c3 as c1, 
                    subq_1.c13 as c2, 
                    subq_1.c13 as c3, 
                    ref_12.c1 as c4, 
                    ref_12.c2 as c5, 
                    subq_1.c4 as c6, 
                    subq_1.c4 as c7, 
                    subq_1.c8 as c8, 
                    subq_1.c0 as c9, 
                    subq_1.c3 as c10, 
                    subq_1.c7 as c11
                  from 
                    jennifer_0 as ref_12
                  where (1<>1))) 
              and (subq_1.c11 *
-- 1573363368
 subq_1.c10))) then MAKE_SET
-- 582513990
(
          subq_1.c11,
          VALUES
-- 146266066
(
            subq_1.c4)) else MAKE_SET
-- 582513990
(
          subq_1.c11,
          VALUES
-- 146266066
(
            subq_1.c4)) end
        ) 
    and ((select xxxxxxxx from students3)
         &
-- 855636226
 subq_1.c11)
