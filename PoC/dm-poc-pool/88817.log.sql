WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when (ref_0.student_id !=
-- 2039788742
 ref_0.student_id) 
              and (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    27 as c1
                  from 
                    students as ref_1
                  where (ref_0.student_id LIKE
-- 1281177503
 ref_0.student_id2) 
                    and ((ref_1.student_id2 LIKE
-- 287617471
 ref_1.student_id) 
                      or (ref_1.student_id <=
-- 2129285946
 ref_1.student_id)))) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where ref_0.student_id2 LIKE
-- 130651648
 ref_0.student_id2) as subq_0
  where POSITION
-- 718616116
(
      cast(case when (1=1) then cast(coalesce((select student_id from students)
            ,
          cast(null as DOUBLE)) as DOUBLE) else cast(coalesce((select student_id from students)
            ,
          cast(null as DOUBLE)) as DOUBLE) end
         as DOUBLE),
      cast(case when (subq_0.c0 is NULL) 
          and (EXISTS (
            select  
                ref_2.student_id as c0, 
                subq_0.c0 as c1, 
                ref_2.student_id2 as c2
              from 
                students as ref_2
              where (1=1))) then subq_0.c0 else subq_0.c0 end
         as TEXT)) >=
-- 921881557
 cast(coalesce(case when cast(null as DOUBLE) MOD
-- 2127254477
 case when cast(null as DOUBLE) <>
-- 944411965
 cast(null as DOUBLE) then (select student_id from students)
               else (select student_id from students)
               end
             then case when ((select student_id from students)
                 <>
-- 944411965
 cast(null as DOUBLE)) 
            and (cast(null as DOUBLE) <
-- 641263347
 cast(null as DOUBLE)) then (select student_id from students)
             else (select student_id from students)
             end
           else case when ((select student_id from students)
                 <>
-- 944411965
 cast(null as DOUBLE)) 
            and (cast(null as DOUBLE) <
-- 641263347
 cast(null as DOUBLE)) then (select student_id from students)
             else (select student_id from students)
             end
           end
        ,
      case when case when cast(null as DOUBLE) =
-- 1391999209
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
             MOD
-- 2127254477
 (select student_id from students)
             then (select student_id from students)
           else (select student_id from students)
           end
        ) as DOUBLE)), 

jennifer_1 AS (select  
    subq_1.c3 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_1.c4 as c2, 
    case when (subq_1.c2 is not NULL) 
        and (subq_1.c1 =
-- 1391999209
 subq_1.c1) then (select student_id from students)
         else (select student_id from students)
         end
       as c3, 
    subq_1.c2 as c4, 
    subq_1.c4 as c5, 
    subq_1.c0 as c6, 
    subq_1.c2 as c7
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_3.student_id as c1, 
          ref_7.student_id2 as c2, 
          (select student_id2 from students)
             as c3, 
          ref_4.student_id2 as c4, 
          57 as c5
        from 
          students as ref_3
              left join students as ref_4
                left join students as ref_5
                on ((EXISTS (
                      select  
                          ref_4.student_id as c0, 
                          ref_6.student_id2 as c1, 
                          ref_6.student_id as c2, 
                          ref_4.student_id as c3, 
                          ref_4.student_id2 as c4, 
                          ref_5.student_id as c5, 
                          ref_4.student_id as c6, 
                          (select student_id from students)
                             as c7, 
                          ref_5.student_id2 as c8
                        from 
                          students as ref_6
                        where ref_6.student_id2 LIKE
-- 130651648
 ref_5.student_id2)) 
                    and (ref_4.student_id2 LIKE
-- 130651648
 ref_5.student_id2))
              on (((1<>1)) 
                  and ((1<>1)))
            inner join students as ref_7
            on ((ref_5.student_id2 LIKE
-- 130651648
 ref_5.student_id2) 
                and (ref_7.student_id <>
-- 944411965
 ref_4.student_id))
        where (1=1)) as subq_1
  where subq_1.c1 >
-- 1797745971
 subq_1.c1), 

jennifer_2 AS (select  
    subq_2.c4 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c2 as c4, 
    (select student_id2 from students)
       as c5, 
    subq_2.c0 as c6, 
    subq_2.c2 as c7, 
    subq_2.c0 as c8, 
    subq_2.c3 as c9, 
    99 as c10, 
    subq_2.c2 as c11, 
    subq_2.c4 as c12, 
    subq_2.c0 as c13, 
    subq_2.c0 as c14, 
    subq_2.c2 as c15, 
    subq_2.c2 as c16, 
    subq_2.c1 as c17, 
    subq_2.c1 as c18, 
    subq_2.c0 as c19, 
    IFNULL
-- 32839987
(
      cast(subq_2.c0 as DOUBLE),
      cast(case when (1<>1) then case when subq_2.c3 <>
-- 944411965
 (select student_id from students)
               then (select student_id2 from students)
             else (select student_id2 from students)
             end
           else case when subq_2.c3 <>
-- 944411965
 (select student_id from students)
               then (select student_id2 from students)
             else (select student_id2 from students)
             end
           end
         as TEXT)) as c20, 
    subq_2.c1 as c21, 
    (select student_id from students)
       as c22, 
    subq_2.c3 as c23, 
    subq_2.c1 as c24, 
    subq_2.c1 as c25, 
    subq_2.c2 as c26
  from 
    (select  
          ref_8.student_id as c0, 
          ref_8.student_id as c1, 
          ref_8.student_id as c2, 
          ref_8.student_id as c3, 
          ref_8.student_id as c4
        from 
          students as ref_8
        where ref_8.student_id =
-- 1391999209
 ref_8.student_id) as subq_2
  where subq_2.c4 >=
-- 921881557
 subq_2.c3), 

jennifer_3 AS (select  
    cast(coalesce(case when subq_4.c3 <>
-- 944411965
 cast(null as DOUBLE) then subq_4.c0 else subq_4.c0 end
        ,
      subq_4.c0) as TEXT) as c0, 
    subq_4.c2 as c1, 
    subq_4.c0 as c2, 
    subq_4.c1 as c3, 
    subq_4.c4 as c4, 
    subq_4.c4 as c5, 
    82 as c6, 
    subq_4.c0 as c7, 
    case when subq_4.c2 <>
-- 944411965
 subq_4.c4 then 16 else 16 end
       as c8, 
    subq_4.c1 as c9, 
    subq_4.c0 as c10, 
    subq_4.c5 as c11, 
    subq_4.c5 as c12, 
    subq_4.c1 as c13
  from 
    (select  
          subq_3.c0 as c0, 
          subq_3.c0 as c1, 
          subq_3.c6 as c2, 
          (select student_id from students)
             as c3, 
          subq_3.c5 as c4, 
          subq_3.c2 as c5
        from 
          (select  
                ref_10.student_id2 as c0, 
                ref_9.student_id as c1, 
                ref_9.student_id2 as c2, 
                ref_10.student_id2 as c3, 
                ref_9.student_id2 as c4, 
                ref_10.student_id as c5, 
                ref_10.student_id as c6
              from 
                students as ref_9
                  inner join students as ref_10
                  on (ref_10.student_id MOD
-- 2127254477
 ref_9.student_id)
              where ref_9.student_id MOD
-- 2127254477
 ref_9.student_id) as subq_3
        where subq_3.c5 LIKE
-- 1281177503
 subq_3.c0) as subq_4
  where case when subq_4.c2 !=
-- 2039788742
 subq_4.c3 then subq_4.c3 else subq_4.c3 end
       <>
-- 944411965
 (select student_id from students)
      ), 

jennifer_4 AS (select  
    ROUND
-- 1221376152
(
      cast(subq_5.c1 as DOUBLE),
      cast(subq_5.c0 as TEXT)) as c0, 
    subq_5.c0 as c1, 
    subq_5.c1 as c2, 
    subq_5.c0 as c3, 
    subq_5.c1 as c4, 
    cast(nullif(subq_5.c1,
      (select student_id from students)
        ) as DOUBLE) as c5, 
    subq_5.c0 as c6, 
    subq_5.c0 as c7, 
    subq_5.c0 as c8, 
    subq_5.c1 as c9, 
    subq_5.c1 as c10, 
    subq_5.c1 as c11, 
    subq_5.c1 as c12, 
    42 as c13, 
    case when subq_5.c1 LIKE
-- 2116019425
 subq_5.c1 then subq_5.c0 else subq_5.c0 end
       as c14, 
    subq_5.c0 as c15, 
    case when (select student_id from students)
           >=
-- 921881557
 subq_5.c1 then subq_5.c1 else subq_5.c1 end
       as c16, 
    LOWER
-- 1542444649
(
      cast(subq_5.c1 as DOUBLE)) as c17, 
    subq_5.c0 as c18, 
    subq_5.c1 as c19, 
    subq_5.c0 as c20, 
    subq_5.c1 as c21, 
    subq_5.c0 as c22, 
    subq_5.c0 as c23, 
    subq_5.c0 as c24, 
    RIGHT
-- 751954494
(
      cast(subq_5.c0 as TEXT),
      cast(subq_5.c1 as DOUBLE)) as c25, 
    case when subq_5.c1 >=
-- 921881557
 subq_5.c1 then subq_5.c0 else subq_5.c0 end
       as c26
  from 
    (select  
          ref_11.student_id2 as c0, 
          ref_12.student_id as c1
        from 
          students as ref_11
            inner join students as ref_12
            on ((ref_11.student_id ==
-- 1599340755
 ref_11.student_id) 
                or (ref_12.student_id <=
-- 2129285946
 ref_11.student_id))
        where ref_11.student_id ==
-- 1599340755
 ref_12.student_id) as subq_5
  where case when ((1=1)) 
        or (subq_5.c1 ==
-- 1599340755
 (select student_id from students)
            ) then (select student_id from students)
         else (select student_id from students)
         end
       >
-- 1797745971
 subq_5.c1), 

jennifer_5 AS (select  
    (select student_id from students)
       as c0, 
    case when ref_13.student_id LIKE
-- 2116019425
 ref_13.student_id then ref_13.student_id else ref_13.student_id end
       as c1, 
    ref_13.student_id as c2, 
    ref_13.student_id as c3, 
    ref_13.student_id as c4, 
    RTRIM
-- 1065645050
(
      cast(ref_13.student_id as DOUBLE),
      cast(ref_13.student_id2 as TEXT)) as c5, 
    ref_13.student_id as c6, 
    ref_13.student_id2 as c7
  from 
    students as ref_13
  where ref_13.student_id ==
-- 1599340755
 ref_13.student_id)
select  
    subq_6.c0 as c0, 
    subq_6.c0 as c1, 
    subq_6.c0 as c2, 
    subq_6.c0 as c3, 
    subq_6.c1 as c4, 
    case when ((subq_6.c0 ==
-- 1599340755
 subq_6.c1) 
          and (subq_6.c1 >
-- 1797745971
 subq_6.c1)) 
        and ((subq_6.c0 is not NULL) 
          and (EXISTS (
            select  
                ref_15.student_id2 as c0, 
                ref_15.student_id as c1, 
                ref_15.student_id as c2
              from 
                students as ref_15
              where subq_6.c1 is NULL))) then case when (EXISTS (
            select  
                subq_6.c0 as c0, 
                subq_6.c0 as c1, 
                subq_6.c0 as c2, 
                ref_16.c0 as c3, 
                ref_16.c0 as c4, 
                ref_16.c0 as c5, 
                subq_6.c1 as c6, 
                28 as c7
              from 
                jennifer_0 as ref_16
              where (1<>1))) 
          and ((select student_id2 from students)
               LIKE
-- 130651648
 (select student_id2 from students)
              ) then subq_6.c1 else subq_6.c1 end
         else case when (EXISTS (
            select  
                subq_6.c0 as c0, 
                subq_6.c0 as c1, 
                subq_6.c0 as c2, 
                ref_16.c0 as c3, 
                ref_16.c0 as c4, 
                ref_16.c0 as c5, 
                subq_6.c1 as c6, 
                28 as c7
              from 
                jennifer_0 as ref_16
              where (1<>1))) 
          and ((select student_id2 from students)
               LIKE
-- 130651648
 (select student_id2 from students)
              ) then subq_6.c1 else subq_6.c1 end
         end
       as c5, 
    subq_6.c0 as c6, 
    subq_6.c1 as c7, 
    subq_6.c1 as c8, 
    subq_6.c0 as c9, 
    subq_6.c1 as c10, 
    subq_6.c1 as c11, 
    subq_6.c1 as c12, 
    subq_6.c0 as c13, 
    subq_6.c1 as c14
  from 
    (select  
          ref_14.c2 as c0, 
          ref_14.c3 as c1
        from 
          jennifer_5 as ref_14
        where ref_14.c3 <=
-- 2129285946
 ref_14.c4) as subq_6
  where subq_6.c1 ==
-- 1599340755
 subq_6.c0
