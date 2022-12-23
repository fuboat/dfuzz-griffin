WITH 
jennifer_0 AS (select  
    cast(nullif(subq_0.c1,
      subq_0.c2) as INT) as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c2 as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6, 
    subq_0.c2 as c7
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when ((((ref_0.student_id3 >
-- 19063328
 (select student_id from students)
                        ) 
                    or (ref_0.student_id3 =
-- 1665676898
 ref_0.student_id)) 
                  or ((ref_0.student_id3 LIKE
-- 1123716509
 ref_0.student_id) 
                    or (EXISTS (
                      select  
                          ref_1.xxxxxxxx as c0, 
                          ref_0.student_id as c1, 
                          ref_0.student_id as c2, 
                          ref_1.xxxxxxxx as c3
                        from 
                          students3 as ref_1
                        where (select xxxxxxxx from students3)
                             LIKE
-- 2063018202
 ref_0.student_id3)))) 
                and (ref_0.student_id2 =
-- 1665676898
 ref_0.student_id2)) 
              or ((ref_0.student_id2 ==
-- 878786386
 85) 
                or (((select student_id from students)
                       <>
-- 1197477949
 (select student_id from students)
                      ) 
                  or ((select student_id from students)
                       !=
-- 871328242
 ref_0.student_id2))) then ref_0.student_id3 else ref_0.student_id3 end
             as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where ref_0.student_id2 is not NULL) as subq_0
  where case when (1<>1) then LCASE
-- 1616757669
(
        cast(cast(null as TEXT) as TEXT)) else LCASE
-- 1616757669
(
        cast(cast(null as TEXT) as TEXT)) end
       LIKE
-- 257164626
 case when subq_0.c2 ==
-- 878786386
 subq_0.c0 then case when case when (30 >=
-- 1833469976
 subq_0.c1) 
              or ((EXISTS (
                  select  
                      subq_0.c1 as c0, 
                      subq_0.c1 as c1, 
                      subq_0.c1 as c2, 
                      ref_2.student_id2 as c3, 
                      ref_2.student_id2 as c4, 
                      subq_0.c2 as c5, 
                      ref_2.student_id3 as c6, 
                      subq_0.c0 as c7, 
                      subq_0.c2 as c8
                    from 
                      students as ref_2
                    where EXISTS (
                      select  
                          ref_3.student_id3 as c0, 
                          ref_2.student_id as c1
                        from 
                          students as ref_3
                        where (1=1)))) 
                and (subq_0.c0 <
-- 352964522
 subq_0.c1)) then subq_0.c2 else subq_0.c2 end
             LIKE
-- 1123716509
 subq_0.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when case when (30 >=
-- 1833469976
 subq_0.c1) 
              or ((EXISTS (
                  select  
                      subq_0.c1 as c0, 
                      subq_0.c1 as c1, 
                      subq_0.c1 as c2, 
                      ref_2.student_id2 as c3, 
                      ref_2.student_id2 as c4, 
                      subq_0.c2 as c5, 
                      ref_2.student_id3 as c6, 
                      subq_0.c0 as c7, 
                      subq_0.c2 as c8
                    from 
                      students as ref_2
                    where EXISTS (
                      select  
                          ref_3.student_id3 as c0, 
                          ref_2.student_id as c1
                        from 
                          students as ref_3
                        where (1=1)))) 
                and (subq_0.c0 <
-- 352964522
 subq_0.c1)) then subq_0.c2 else subq_0.c2 end
             LIKE
-- 1123716509
 subq_0.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )
select  
    case when subq_3.c2 <>
-- 1197477949
 POSITION
-- 1366405247
(
          cast(ref_13.c4 as INT),
          cast(subq_1.c7 as TEXT)) then ref_11.student_id3 else ref_11.student_id3 end
       as c0, 
    ref_9.student_id2 as c1, 
    ref_11.student_id3 as c2, 
    ref_13.c6 as c3, 
    ref_9.student_id as c4, 
    ref_9.student_id3 as c5, 
    ref_13.c4 as c6, 
    14 as c7, 
    subq_2.c2 as c8, 
    ref_13.c3 as c9, 
    case when ((subq_3.c0 =
-- 1665676898
 ref_13.c2) 
          or ((ref_13.c0 is not NULL) 
            or (EXISTS (
              select  
                  ref_6.xxxxxxxx as c0, 
                  ref_11.student_id as c1, 
                  ref_8.student_id as c2
                from 
                  students3 as ref_15
                where 27 ==
-- 878786386
 ref_13.c7)))) 
        or ((ref_13.c7 !=
-- 871328242
 ref_8.student_id) 
          or (ref_8.student_id !=
-- 871328242
 ref_11.student_id3)) then subq_3.c2 else subq_3.c2 end
       as c10, 
    ref_9.student_id as c11, 
    ref_11.student_id3 as c12, 
    case when (1<>1) then ref_8.student_id2 else ref_8.student_id2 end
       as c13, 
    ref_11.student_id3 as c14, 
    subq_1.c15 as c15, 
    ref_6.xxxxxxxx as c16
  from 
    (select  
              ref_4.xxxxxxxx as c0, 
              ref_4.xxxxxxxx as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_4.xxxxxxxx as c3, 
              ref_4.xxxxxxxx as c4, 
              ref_4.xxxxxxxx as c5, 
              ref_4.xxxxxxxx as c6, 
              ref_4.xxxxxxxx as c7, 
              ref_4.xxxxxxxx as c8, 
              ref_4.xxxxxxxx as c9, 
              ref_4.xxxxxxxx as c10, 
              ref_4.xxxxxxxx as c11, 
              (select xxxxxxxx from students3)
                 as c12, 
              ref_4.xxxxxxxx as c13, 
              ref_4.xxxxxxxx as c14, 
              (select student_id3 from students)
                 as c15, 
              ref_4.xxxxxxxx as c16
            from 
              students3 as ref_4
            where EXISTS (
              select  
                  68 as c0
                from 
                  students3 as ref_5
                where 61 LIKE
-- 1123716509
 71)) as subq_1
        left join students3 as ref_6
          inner join (select  
                ref_7.xxxxxxxx as c0, 
                ref_7.xxxxxxxx as c1, 
                ref_7.xxxxxxxx as c2, 
                ref_7.xxxxxxxx as c3, 
                ref_7.xxxxxxxx as c4
              from 
                students3 as ref_7
              where 72 <=
-- 1483732493
 (select student_id from students)
                  ) as subq_2
          on (ref_6.xxxxxxxx is not NULL)
        on (subq_1.c15 <=
-- 1483732493
 subq_1.c15)
      left join students as ref_8
            right join students as ref_9
            on ((ref_8.student_id3 LIKE
-- 1764756387
 cast(null as TEXT)) 
                and (EXISTS (
                  select  
                      ref_8.student_id3 as c0, 
                      ref_8.student_id2 as c1, 
                      ref_9.student_id as c2, 
                      ref_9.student_id as c3, 
                      ref_10.student_id2 as c4, 
                      24 as c5
                    from 
                      students as ref_10
                    where 64 is NULL)))
          left join students as ref_11
            inner join students as ref_12
            on ((1=1))
          on ((1=1))
        inner join jennifer_0 as ref_13
          left join (select  
                ref_14.student_id as c0, 
                ref_14.student_id as c1, 
                ref_14.student_id3 as c2, 
                ref_14.student_id as c3
              from 
                students as ref_14
              where ref_14.student_id2 is not NULL) as subq_3
          on (subq_3.c1 =
-- 1665676898
 ref_13.c5)
        on (ref_13.c7 <=
-- 1483732493
 ref_13.c0)
      on (subq_1.c15 LIKE
-- 1764756387
 subq_1.c14)
  where ref_11.student_id <>
-- 1197477949
 case when (subq_1.c1 LIKE
-- 2063018202
 (select student_id from students)
            ) 
        and (ref_11.student_id2 >=
-- 1833469976
 ref_9.student_id2) then ref_8.student_id else ref_8.student_id end
      
