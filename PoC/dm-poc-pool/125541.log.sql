WITH 
jennifer_0 AS (select  
    71 as c0, 
    subq_0.c0 as c1, 
    6 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          case when ((EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      ref_0.student_id2 as c1, 
                      ref_1.student_id as c2
                    from 
                      students as ref_2
                    where ref_1.student_id LIKE
-- 1602182790
 ref_1.student_id2)) 
                or (((1=1)) 
                  and (ref_0.student_id is NULL))) 
              or (ref_0.student_id >=
-- 861746410
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
            left join students as ref_1
            on (ref_1.student_id >=
-- 861746410
 cast(null as DOUBLE))
        where (((ref_1.student_id <>
-- 1460674641
 ref_1.student_id) 
              and (ref_1.student_id2 is not NULL)) 
            or (EXISTS (
              select  
                  ref_0.student_id2 as c0
                from 
                  students as ref_3
                where ref_0.student_id MOD
-- 1135386147
 ref_3.student_id))) 
          or (((ref_0.student_id LIKE
-- 1602182790
 ref_1.student_id2) 
              or ((1=1))) 
            and (ref_1.student_id >
-- 270617569
 ref_0.student_id))) as subq_0
  where ((subq_0.c0 <>
-- 1460674641
 subq_0.c0) 
      and (case when (select student_id from students)
               <>
-- 1460674641
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
           =
-- 1607967721
 subq_0.c0)) 
    or (cast(nullif(subq_0.c0,
        subq_0.c0) as DOUBLE) !=
-- 159037710
 subq_0.c0)), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    ref_4.student_id as c1
  from 
    students as ref_4
  where REPLACE
-- 429857344
(
      cast(ref_4.student_id2 as TEXT),
      cast(ref_4.student_id2 as TEXT)) MOD
-- 1135386147
 ref_4.student_id)
select  
    ref_15.student_id2 as c0, 
    ref_8.student_id as c1, 
    ref_10.c0 as c2, 
    ref_10.c1 as c3, 
    (select student_id2 from students)
       as c4
  from 
    students as ref_5
              inner join jennifer_1 as ref_6
              on (((1=1)) 
                  and ((1=1)))
            inner join jennifer_0 as ref_7
              inner join students as ref_8
                inner join jennifer_0 as ref_9
                on ((1<>1))
              on ((ref_7.c3 is not NULL) 
                  or (ref_9.c1 !=
-- 159037710
 ref_8.student_id))
            on (ref_8.student_id LIKE
-- 1602182790
 ref_5.student_id2)
          inner join jennifer_0 as ref_10
          on ((1<>1))
        inner join (select  
              ref_11.student_id as c0, 
              ref_11.student_id as c1, 
              ref_11.student_id2 as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_11.student_id as c4, 
              ref_11.student_id2 as c5
            from 
              students as ref_11
            where ref_11.student_id2 LIKE
-- 481387902
 ref_11.student_id) as subq_1
        on ((1<>1))
      inner join students as ref_12
            inner join students as ref_13
              inner join students as ref_14
              on (ref_13.student_id2 is NULL)
            on (ref_12.student_id is not NULL)
          inner join students as ref_15
          on (ref_15.student_id ==
-- 2063762111
 (select student_id from students)
                )
        inner join students as ref_16
        on (ref_16.student_id LIKE
-- 1602182790
 ref_14.student_id2)
      on (subq_1.c1 <
-- 339335164
 cast(null as DOUBLE))
  where ref_12.student_id2 LIKE
-- 2124149955
 subq_1.c3
