WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_0.c9 as c2, 
    (select student_id from students)
       as c3, 
    subq_0.c7 as c4, 
    subq_0.c5 as c5, 
    subq_0.c1 as c6
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10, 
          (select student_id from students)
             as c11
        from 
          students as ref_0
        where (((1<>1)) 
            or ((ref_0.student_id is not NULL) 
              or (((ref_0.student_id =
-- 1607967721
 ref_0.student_id) 
                  or (ref_0.student_id MOD
-- 1135386147
 ref_0.student_id)) 
                and (((1<>1)) 
                  and ((ref_0.student_id =
-- 1607967721
 ref_0.student_id) 
                    or (ref_0.student_id !=
-- 159037710
 ref_0.student_id)))))) 
          or (ref_0.student_id MOD
-- 1135386147
 ref_0.student_id)) as subq_0
  where subq_0.c7 !=
-- 159037710
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    ref_1.student_id as c0, 
    RPAD
-- 900205108
(
      cast(ref_1.student_id2 as TEXT),
      cast(ref_1.student_id as DOUBLE)) as c1, 
    REPLICATE
-- 127340947
(
      cast(ref_1.student_id as DOUBLE),
      cast(ref_1.student_id as DOUBLE)) as c2, 
    ref_1.student_id as c3, 
    ref_1.student_id as c4, 
    ref_1.student_id2 as c5, 
    LOG10
-- 1517244564
(
      cast(ref_1.student_id as DOUBLE)) as c6, 
    ref_1.student_id as c7, 
    ref_1.student_id2 as c8, 
    ref_1.student_id as c9, 
    ref_1.student_id as c10, 
    case when COALESCE
-- 1135787096
(
          cast(ref_1.student_id as DOUBLE)) MOD
-- 1135386147
 cast(null as DOUBLE) then ref_1.student_id else ref_1.student_id end
       as c11, 
    ref_1.student_id2 as c12, 
    ref_1.student_id2 as c13, 
    (select student_id2 from students)
       as c14, 
    ref_1.student_id as c15
  from 
    students as ref_1
  where ref_1.student_id <>
-- 1460674641
 LOCATE
-- 1066075704
(
      cast(ref_1.student_id as DOUBLE),
      cast(ref_1.student_id as DOUBLE))), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_3.student_id as c0
        from 
          students as ref_2
              inner join students as ref_3
                  inner join students as ref_4
                  on (ref_4.student_id LIKE
-- 1602182790
 ref_4.student_id2)
                right join students as ref_5
                on (ref_5.student_id <=
-- 1918386023
 ref_3.student_id)
              on (ref_2.student_id LIKE
-- 1602182790
 ref_3.student_id2)
            right join students as ref_6
            on ((1<>1))
        where ref_3.student_id <>
-- 1460674641
 ref_6.student_id) as subq_1
  where case when subq_1.c0 >
-- 270617569
 subq_1.c0 then (select student_id2 from students)
         else (select student_id2 from students)
         end
       LIKE
-- 2124149955
 case when subq_1.c0 LIKE
-- 1805816260
 subq_1.c0 then cast(null as TEXT) else cast(null as TEXT) end
      ), 

jennifer_3 AS (select  
    TAN
-- 2030678241
(
      cast(subq_2.c3 as DOUBLE)) as c0, 
    subq_2.c2 as c1
  from 
    (select  
          ref_8.student_id as c0, 
          ref_13.student_id2 as c1, 
          ref_11.student_id2 as c2, 
          ref_7.student_id as c3
        from 
          students as ref_7
              inner join students as ref_8
              on (ref_7.student_id LIKE
-- 1805816260
 ref_7.student_id)
            left join students as ref_9
                right join students as ref_10
                  right join students as ref_11
                  on ((ref_11.student_id LIKE
-- 1602182790
 ref_10.student_id2) 
                      and (EXISTS (
                        select  
                            ref_12.student_id as c0, 
                            ref_11.student_id as c1
                          from 
                            students as ref_12
                          where (1=1))))
                on (((1<>1)) 
                    or (ref_9.student_id <
-- 339335164
 ref_9.student_id))
              inner join students as ref_13
                inner join students as ref_14
                on ((1=1))
              on (ref_10.student_id LIKE
-- 1805816260
 ref_13.student_id)
            on (ref_9.student_id <
-- 339335164
 ref_7.student_id)
        where (ref_10.student_id ==
-- 2063762111
 ref_7.student_id) 
          or (((1=1)) 
            and (ref_14.student_id LIKE
-- 1602182790
 ref_14.student_id2))) as subq_2
  where subq_2.c3 is not NULL), 

jennifer_4 AS (select  
    subq_3.c1 as c0
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_15.student_id as c1, 
          ref_15.student_id2 as c2, 
          ref_16.student_id2 as c3
        from 
          students as ref_15
            right join students as ref_16
            on (ref_15.student_id =
-- 1607967721
 ref_15.student_id)
        where ref_16.student_id <
-- 339335164
 cast(null as DOUBLE)) as subq_3
  where (((select student_id from students)
           !=
-- 159037710
 subq_3.c1) 
      or (subq_3.c1 LIKE
-- 1805816260
 subq_3.c1)) 
    or ((subq_3.c1 MOD
-- 1135386147
 subq_3.c1) 
      or ((select student_id from students)
           >
-- 270617569
 subq_3.c1))), 

jennifer_5 AS (select  
    subq_4.c2 as c0, 
    subq_4.c0 as c1, 
    subq_4.c2 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_18.student_id2 as c0, 
                  ref_18.student_id as c1, 
                  ref_17.student_id2 as c2
                from 
                  students as ref_18
                where ref_18.student_id LIKE
-- 1805816260
 ref_18.student_id) then 75 else 75 end
             as c0, 
          ref_17.student_id as c1, 
          ref_17.student_id as c2
        from 
          students as ref_17
        where (ref_17.student_id LIKE
-- 1602182790
 ref_17.student_id2) 
          or (ref_17.student_id >=
-- 861746410
 ref_17.student_id)) as subq_4
  where cast(coalesce(DIFFERENCE
-- 714481123
(
        cast(case when EXISTS (
            select  
                subq_4.c2 as c0, 
                ref_19.student_id as c1, 
                subq_4.c2 as c2, 
                subq_4.c0 as c3, 
                ref_19.student_id2 as c4, 
                subq_4.c2 as c5, 
                ref_19.student_id2 as c6, 
                subq_4.c0 as c7
              from 
                students as ref_19
              where subq_4.c2 <
-- 339335164
 subq_4.c2) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as TEXT),
        cast(cast(null as TEXT) as TEXT)),
      subq_4.c2) as DOUBLE) !=
-- 159037710
 subq_4.c2), 

jennifer_6 AS (select  
    ref_20.student_id2 as c0
  from 
    students as ref_20
  where ref_20.student_id ==
-- 2063762111
 ref_20.student_id), 

jennifer_7 AS (select  
    case when ref_22.student_id2 LIKE
-- 2124149955
 ref_22.student_id2 then subq_5.c0 else subq_5.c0 end
       as c0
  from 
    (select  
            ref_21.student_id as c0
          from 
            students as ref_21
          where ((ref_21.student_id <
-- 339335164
 ref_21.student_id) 
              or (ref_21.student_id2 is NULL)) 
            and (ref_21.student_id LIKE
-- 1805816260
 ref_21.student_id)) as subq_5
      inner join students as ref_22
      on (subq_5.c0 >=
-- 861746410
 subq_5.c0)
  where ref_22.student_id >=
-- 861746410
 subq_5.c0)
select  
    ref_23.c9 as c0, 
    ref_23.c15 as c1, 
    subq_6.c0 as c2, 
    subq_6.c3 as c3, 
    ref_23.c15 as c4, 
    ref_23.c4 as c5, 
    ref_23.c11 as c6
  from 
    jennifer_1 as ref_23
      left join (select  
            ref_24.c0 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_24.c0 as c2, 
            ref_25.c1 as c3
          from 
            jennifer_5 as ref_24
              inner join jennifer_5 as ref_25
              on ((1=1))
          where ref_25.c2 =
-- 1607967721
 ref_24.c2) as subq_6
      on (subq_6.c2 LIKE
-- 1602182790
 ref_23.c13)
  where ref_23.c11 !=
-- 159037710
 ref_23.c7
