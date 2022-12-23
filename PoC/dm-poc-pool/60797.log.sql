WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c3 as c1, 
    case when 28 ==
-- 224588579
 75 then subq_0.c1 else subq_0.c1 end
       as c2
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          case when ((EXISTS (
                  select  
                      ref_1.student_id as c0, 
                      ref_1.student_id2 as c1
                    from 
                      students as ref_1
                    where (1=1))) 
                and ((1=1))) 
              or (26 ==
-- 224588579
 (select student_id from students)
                  ) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          case when EXISTS (
              select  
                  ref_0.xxxxxxxx as c0, 
                  ref_2.student_id3 as c1, 
                  ref_2.student_id3 as c2, 
                  ref_0.xxxxxxxx as c3, 
                  (select xxxxxxxx from students3)
                     as c4
                from 
                  students as ref_2
                where (ref_2.student_id3 LIKE
-- 1407281165
 ref_0.xxxxxxxx) 
                  and ((1<>1))) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c4
        from 
          students3 as ref_0
        where 39 >
-- 589500839
 (select student_id from students)
            ) as subq_0
  where case when cast(coalesce(77,
          case when 35 <
-- 1668740609
 26 then (select student_id from students)
               else (select student_id from students)
               end
            ) as INT) <>
-- 1196159703
 (select student_id from students)
           then cast(coalesce(cast(coalesce(COALESCE
-- 345536379
(
            cast(24 as INT),
            cast(subq_0.c0 as TEXT)),
          cast(coalesce(38,
            47) as INT)) as INT),
        cast(coalesce(case when (select xxxxxxxx from students3)
                 LIKE
-- 1538840775
 subq_0.c4 then (select student_id from students)
               else (select student_id from students)
               end
            ,
          case when (1<>1) then 9 else 9 end
            ) as INT)) as INT) else cast(coalesce(cast(coalesce(COALESCE
-- 345536379
(
            cast(24 as INT),
            cast(subq_0.c0 as TEXT)),
          cast(coalesce(38,
            47) as INT)) as INT),
        cast(coalesce(case when (select xxxxxxxx from students3)
                 LIKE
-- 1538840775
 subq_0.c4 then (select student_id from students)
               else (select student_id from students)
               end
            ,
          case when (1<>1) then 9 else 9 end
            ) as INT)) as INT) end
       >
-- 589500839
 23), 

jennifer_1 AS (select  
    case when (ref_3.student_id <=
-- 1037949114
 ref_3.student_id3) 
        or (subq_1.c1 LIKE
-- 1538840775
 subq_1.c0) then ref_3.student_id else ref_3.student_id end
       as c0
  from 
    students as ref_3
      left join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.xxxxxxxx as c1
          from 
            students3 as ref_4
          where ((select student_id from students)
                 <
-- 1668740609
 (select student_id from students)
                ) 
            or (EXISTS (
              select  
                  ref_5.student_id3 as c0, 
                  ref_5.student_id as c1, 
                  ref_4.xxxxxxxx as c2, 
                  ref_5.student_id3 as c3, 
                  ref_4.xxxxxxxx as c4, 
                  ref_4.xxxxxxxx as c5, 
                  ref_5.student_id3 as c6
                from 
                  students as ref_5
                where ref_5.student_id3 <>
-- 1196159703
 ref_5.student_id))) as subq_1
      on (ref_3.student_id <=
-- 1037949114
 ref_3.student_id2)
  where ref_3.student_id3 >
-- 589500839
 (select student_id from students)
      ), 

jennifer_2 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    case when case when subq_2.c0 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           LIKE
-- 1538840775
 (select xxxxxxxx from students3)
           then subq_2.c0 else subq_2.c0 end
       as c1, 
    70 as c2, 
    subq_2.c0 as c3, 
    subq_2.c1 as c4, 
    cast(nullif(subq_2.c0,
      subq_2.c0) as INT) as c5, 
    subq_2.c0 as c6
  from 
    (select  
          ref_8.student_id3 as c0, 
          ref_8.student_id3 as c1
        from 
          students as ref_6
              left join students3 as ref_7
              on (((1<>1)) 
                  or (ref_6.student_id3 LIKE
-- 1407281165
 ref_7.xxxxxxxx))
            inner join students as ref_8
            on (ref_6.student_id = ref_8.student_id )
        where ref_6.student_id3 >
-- 589500839
 ref_8.student_id3) as subq_2
  where subq_2.c0 is not NULL), 

jennifer_3 AS (select  
    case when subq_3.c0 <>
-- 1196159703
 (select student_id from students)
           then subq_3.c0 else subq_3.c0 end
       as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3
  from 
    (select  
          ref_9.student_id3 as c0
        from 
          students as ref_9
            left join students as ref_10
            on (ref_10.student_id ==
-- 224588579
 ref_9.student_id)
        where 24 <
-- 1668740609
 ref_9.student_id) as subq_3
  where subq_3.c0 !=
-- 493161505
 subq_3.c0)
select  
    ref_11.c0 as c0, 
    ref_11.c0 as c1, 
    ref_11.c0 as c2, 
    65 as c3, 
    IFNULL
-- 1267890444
(
      cast(case when (1<>1) then UPPER
-- 341225491
(
          cast(ref_11.c0 as INT)) else UPPER
-- 341225491
(
          cast(ref_11.c0 as INT)) end
         as TEXT),
      cast(ref_11.c0 as INT)) as c4, 
    ref_11.c0 as c5, 
    33 as c6, 
    ref_11.c0 as c7, 
    ref_11.c0 as c8, 
    77 as c9, 
    ref_11.c0 as c10, 
    ref_11.c0 as c11, 
    ref_11.c0 as c12, 
    91 as c13, 
    ref_11.c0 as c14, 
    case when (EXISTS (
          select  
              ref_11.c0 as c0, 
              ref_11.c0 as c1, 
              ref_11.c0 as c2, 
              ref_12.c2 as c3, 
              ref_11.c0 as c4, 
              ref_12.c0 as c5, 
              ref_12.c1 as c6, 
              (select xxxxxxxx from students3)
                 as c7, 
              ref_11.c0 as c8, 
              ref_11.c0 as c9
            from 
              jennifer_0 as ref_12
            where ((((1<>1)) 
                  and ((1<>1))) 
                or (ref_11.c0 is not NULL)) 
              and ((1=1)))) 
        and ((1<>1)) then ref_11.c0 else ref_11.c0 end
       as c15, 
    ref_11.c0 as c16, 
    ref_11.c0 as c17
  from 
    jennifer_1 as ref_11
  where ref_11.c0 LIKE
-- 1407281165
 case when ref_11.c0 <>
-- 1196159703
 ref_11.c0 then cast(null as TEXT) else cast(null as TEXT) end
      
