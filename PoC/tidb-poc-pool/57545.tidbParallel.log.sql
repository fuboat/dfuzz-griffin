WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id3 as c1, 
    ref_1.student_id2 as c2, 
    subq_0.c3 as c3, 
    case when null ||
-- 187483587
 (select xxxxxxxx from students3)
           then ref_1.student_id2 else ref_1.student_id2 end
       as c4, 
    subq_0.c1 as c5, 
    subq_0.c3 as c6, 
    case when (select ttt from students3)
           %
-- 934215677
 (select ttt from students3)
           then 21 else 21 end
       as c7, 
    subq_0.c2 as c8, 
    subq_0.c1 as c9
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id3 as c6
          from 
            students as ref_0
          where ref_0.student_id *
-- 1055798844
 null) as subq_0
      right join students as ref_1
      on ((select xxxxxxxx from students3)
             AND
-- 2147414141
 nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ))
  where null %
-- 553363473
 TIME_FORMAT
-- 34671478
(
      ref_1.student_id,
      ref_1.student_id2))
select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    54 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    15 as c7
  from 
    (select  
          ref_3.xxxxxxxx as c0
        from 
          students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id4 >=
-- 206805558
 ref_3.xxxxxxxx)
            right join students3 as ref_4
              left join students as ref_5
                right join students3 as ref_6
                on (((1<>1)) 
                    or (ref_6.ttt %
-- 934215677
 ref_6.ttt))
              on (ref_6.ttt is not NULL)
            on (ref_2.xxxxxxxx = ref_6.xxxxxxxx )
        where EXISTS (
          select  
              ref_2.student_id4 as c0, 
              ref_5.student_id3 as c1, 
              ref_7.ttt as c2
            from 
              students3 as ref_7
            where ref_3.xxxxxxxx |
-- 1708660993
 ref_6.xxxxxxxx)) as subq_1
  where (nullif(nullif((select ttt from students3)
            ,
          case when (select ttt from students3)
                 <
-- 429798218
 subq_1.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            ),
        (select ttt from students3)
          ) &
-- 1178641342
 subq_1.c0) 
    or (power
-- 1556407494
(
        subq_1.c0,
        case when (1=1) then case when null =
-- 1618544319
 58 then null else null end
             else case when null =
-- 1618544319
 58 then null else null end
             end
          ) XOR
-- 1819133654
 nullif(case when subq_1.c0 OR
-- 1369529120
 (select student_id4 from students3)
               then VALUES
-- 1330274305
(
            subq_1.c0) else VALUES
-- 1330274305
(
            subq_1.c0) end
          ,
        65))
