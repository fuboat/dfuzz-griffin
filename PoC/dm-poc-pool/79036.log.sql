WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c2 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    subq_0.c5 as c3
  from 
    (select  
          HEX
-- 851985402
(
            cast(ref_0.student_id as INT)) as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          40 as c3, 
          ref_0.student_id3 as c4, 
          cast(coalesce(ref_0.student_id,
            ref_0.student_id3) as INT) as c5, 
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  ref_0.student_id3 as c1, 
                  ref_1.xxxxxxxx as c2, 
                  ref_0.student_id3 as c3
                from 
                  students3 as ref_1
                where (ref_0.student_id >=
-- 2029902733
 ref_0.student_id) 
                  and (ref_1.xxxxxxxx LIKE
-- 1081603703
 ref_1.xxxxxxxx)) then ref_0.student_id3 else ref_0.student_id3 end
             as c6
        from 
          students as ref_0
        where ref_0.student_id3 MOD
-- 1981180037
 ref_0.student_id3) as subq_0
  where ((subq_0.c4 <>
-- 1045164646
 case when EXISTS (
            select  
                ref_2.xxxxxxxx as c0, 
                1 as c1, 
                ref_2.xxxxxxxx as c2
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx is not NULL) then subq_0.c3 else subq_0.c3 end
          ) 
      or ((select student_id from students)
           >=
-- 2029902733
 subq_0.c1)) 
    and (EXISTS (
      select  
          ref_3.xxxxxxxx as c0, 
          subq_0.c6 as c1, 
          subq_0.c2 as c2, 
          subq_0.c6 as c3, 
          subq_0.c3 as c4, 
          cast(coalesce(subq_0.c6,
            subq_0.c4) as INT) as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_3.xxxxxxxx as c7
        from 
          students3 as ref_3
        where EXISTS (
          select  
              ref_4.student_id as c0, 
              subq_0.c1 as c1, 
              subq_0.c4 as c2
            from 
              students as ref_4
            where subq_0.c6 ==
-- 72914491
 subq_0.c5))))
select  
    subq_1.c8 as c0, 
    subq_1.c8 as c1, 
    subq_1.c7 as c2, 
    subq_1.c5 as c3, 
    (select xxxxxxxx from students3)
       as c4, 
    subq_1.c6 as c5, 
    subq_1.c5 as c6, 
    subq_1.c0 as c7, 
    (select xxxxxxxx from students3)
       as c8
  from 
    (select  
          ref_8.xxxxxxxx as c0, 
          ref_8.xxxxxxxx as c1, 
          WEEKDAY
-- 1588122949
(
            cast(ref_7.xxxxxxxx as TEXT)) as c2, 
          34 as c3, 
          ref_6.student_id2 as c4, 
          ref_7.xxxxxxxx as c5, 
          ref_6.student_id2 as c6, 
          ref_7.xxxxxxxx as c7, 
          ref_6.student_id as c8
        from 
          students as ref_5
            left join students as ref_6
              right join students3 as ref_7
                inner join students3 as ref_8
                on (((select student_id from students)
                         <=
-- 1247821949
 52) 
                    and (98 >
-- 751266410
 23))
              on (84 <=
-- 1247821949
 ref_6.student_id2)
            on (cast(null as TEXT) LIKE
-- 1531755837
 ref_5.student_id)
        where EXISTS (
          select  
              ref_5.student_id2 as c0, 
              ref_6.student_id as c1, 
              ref_5.student_id2 as c2
            from 
              jennifer_0 as ref_9
            where (ref_5.student_id2 is not NULL) 
              or (ref_5.student_id3 LIKE
-- 1575339747
 ref_6.student_id2))) as subq_1
  where (subq_1.c4 >
-- 751266410
 subq_1.c8) 
    or (((subq_1.c3 LIKE
-- 651131545
 subq_1.c5) 
        and ((1<>1))) 
      and (subq_1.c2 =
-- 61395503
 subq_1.c6))
