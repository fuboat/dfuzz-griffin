WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_0.c0 as c2, 
    (select student_id2 from students)
       as c3, 
    ref_1.student_id as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id as c6
  from 
    students as ref_0
      inner join students as ref_1
        inner join (select  
              ref_2.student_id as c0, 
              ref_2.student_id2 as c1, 
              61 as c2
            from 
              students as ref_2
            where (ref_2.student_id >
-- 133319862
 ref_2.student_id) 
              or (ref_2.student_id !=
-- 1042137798
 ref_2.student_id)) as subq_0
        on ((subq_0.c0 =
-- 1191428862
 ref_1.student_id) 
            or (subq_0.c0 <
-- 962672025
 ref_1.student_id))
      on (((select student_id from students)
               <=
-- 1552858089
 ref_1.student_id) 
          or (ref_0.student_id2 is not NULL))
  where ref_0.student_id <>
-- 1831172301
 ref_1.student_id), 

jennifer_1 AS (select  
    34 as c0
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id2 as c3
        from 
          students as ref_3
            inner join students as ref_4
            on ((ref_3.student_id2 LIKE
-- 926987596
 ref_3.student_id2) 
                or (ref_3.student_id >=
-- 1016685695
 ref_4.student_id))
        where ref_3.student_id <>
-- 1831172301
 ref_3.student_id) as subq_1
  where (subq_1.c2 is not NULL) 
    and (subq_1.c2 is not NULL)), 

jennifer_2 AS (select  
    17 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_8.student_id as c0
                from 
                  students as ref_9
                where EXISTS (
                  select  
                      ref_7.student_id as c0, 
                      ref_8.student_id as c1, 
                      (select student_id2 from students)
                         as c2, 
                      10 as c3, 
                      ref_8.student_id2 as c4
                    from 
                      students as ref_10
                    where (ref_5.student_id >
-- 133319862
 ref_8.student_id) 
                      and (ref_7.student_id LIKE
-- 1694539746
 ref_5.student_id))) then ref_5.student_id2 else ref_5.student_id2 end
             as c0
        from 
          students as ref_5
              inner join students as ref_6
              on ((1<>1))
            left join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id = ref_8.student_id )
            on ((ref_6.student_id is not NULL) 
                or ((1=1)))
        where ref_8.student_id MOD
-- 1596390851
 ref_6.student_id) as subq_2
  where (select student_id from students)
       MOD
-- 1596390851
 cast(nullif(UPPER
-- 1787171368
(
        cast(subq_2.c0 as TEXT)),
      IDENT_INCR
-- 754300597
(
        cast(subq_2.c0 as TEXT))) as DOUBLE)), 

jennifer_3 AS (select  
    subq_3.c0 as c0, 
    case when subq_3.c0 >=
-- 1016685695
 subq_3.c0 then subq_3.c0 else subq_3.c0 end
       as c1, 
    ref_12.student_id as c2
  from 
    (select  
            ref_11.student_id as c0
          from 
            students as ref_11
          where ref_11.student_id !=
-- 1042137798
 ref_11.student_id) as subq_3
      left join students as ref_12
      on ((1<>1))
  where subq_3.c0 <>
-- 1831172301
 ref_12.student_id), 

jennifer_4 AS (select  
    ref_14.student_id as c0, 
    ref_14.student_id as c1, 
    ref_14.student_id as c2
  from 
    students as ref_13
      right join students as ref_14
      on (ref_13.student_id <
-- 962672025
 (select student_id from students)
            )
  where ref_13.student_id2 is NULL)
select  
    FROM_UNIXTIME
-- 333883724
(
      cast(ref_16.c0 as DOUBLE),
      cast(ref_15.student_id2 as TEXT)) as c0
  from 
    students as ref_15
          right join jennifer_4 as ref_16
          on (ref_16.c1 LIKE
-- 317497243
 ref_15.student_id2)
        inner join students as ref_17
        on (ref_15.student_id = ref_17.student_id )
      inner join jennifer_2 as ref_18
      on (ref_16.c1 is not NULL)
  where ((ref_15.student_id ==
-- 1453801203
 ref_17.student_id) 
      and (ref_15.student_id2 LIKE
-- 926987596
 ref_18.c2)) 
    and (case when ref_16.c1 is not NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
         <=
-- 1552858089
 ref_15.student_id)
