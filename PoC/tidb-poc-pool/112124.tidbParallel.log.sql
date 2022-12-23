select  
  subq_0.c4 as c0, 
  subq_0.c0 as c1, 
  COALESCE
-- 831666251
(
    null,
    case when (null &
-- 402636444
 (select xxxxxxxx from students3)
            ) 
        or (case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
             LIKE
-- 376914763
 CONCAT_WS
-- 467527633
(
            subq_0.c9,
            (select xxxxxxxx from students3)
              )) then case when EXISTS (
          select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id2 = ref_4.student_id4 )
            where null %
-- 1518546560
 null) then decode
-- 529443257
(
          subq_0.c4,
          null) else decode
-- 529443257
(
          subq_0.c4,
          null) end
         else case when EXISTS (
          select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id2 = ref_4.student_id4 )
            where null %
-- 1518546560
 null) then decode
-- 529443257
(
          subq_0.c4,
          null) else decode
-- 529443257
(
          subq_0.c4,
          null) end
         end
      ) as c2
from 
  (select  
          70 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          WEEKOFYEAR
-- 472733357
(
            ref_0.student_id) as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          case when EXISTS (
              select  
                  ref_0.student_id3 as c0, 
                  ref_1.student_id2 as c1, 
                  (select xxxxxxxx from students3)
                     as c2, 
                  ref_1.student_id3 as c3, 
                  ref_0.student_id3 as c4, 
                  ref_0.student_id3 as c5, 
                  ref_1.student_id3 as c6, 
                  ref_1.student_id as c7, 
                  (select student_id from students)
                     as c8
                from 
                  students as ref_1
                where null >=
-- 1822738887
 null) then ref_0.student_id else ref_0.student_id end
             as c6, 
          65 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id3 as c9
        from 
          students as ref_0
        where null =
-- 1767957793
 null) as subq_0
    right join students as ref_2
    on ((((select xxxxxxxx from students3)
               !=
-- 1853549355
 subq_0.c7) 
          and ((select xxxxxxxx from students3)
               |
-- 1930028522
 (select xxxxxxxx from students3)
              )) 
        or ((1=1)))
where MONTHNAME
-- 1553650806
(
    null) %
-- 800166
 case when case when SUBTIME
-- 1337442492
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c5) /
-- 1952420668
 case when null OR
-- 1337192080
 subq_0.c7 then (select ttt from students3)
               else (select ttt from students3)
               end
             then null else null end
         *
-- 1582822813
 subq_0.c6 then HOUR
-- 355306594
(
      VALUES
-- 104633482
(
        subq_0.c2)) else HOUR
-- 355306594
(
      VALUES
-- 104633482
(
        subq_0.c2)) end
    