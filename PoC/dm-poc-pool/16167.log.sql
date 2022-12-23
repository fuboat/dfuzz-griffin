WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    case when subq_1.c0 !=
-- 733053144
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c3, 
    54 as c4, 
    54 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    subq_1.c0 as c10
  from 
    (select  
          subq_0.c2 as c0
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4
              from 
                students as ref_0
              where ref_0.student_id >
-- 1780172261
 ref_0.student_id) as subq_0
        where subq_0.c0 is not NULL) as subq_1
  where (subq_1.c0 <
-- 672655340
 cast(coalesce(cast(null as DOUBLE),
        subq_1.c0) as DOUBLE)) 
    or ((subq_1.c0 !=
-- 733053144
 subq_1.c0) 
      or (subq_1.c0 !=
-- 733053144
 subq_1.c0))), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1
  from 
    (select  
          ref_1.student_id2 as c0, 
          case when (ref_1.student_id is not NULL) 
              and (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_2.student_id as c1
                  from 
                    students as ref_2
                  where ref_2.student_id LIKE
-- 410409117
 ref_1.student_id2)) then ref_1.student_id2 else ref_1.student_id2 end
             as c1
        from 
          students as ref_1
        where (ref_1.student_id ==
-- 1081174232
 ref_1.student_id) 
          and (ref_1.student_id2 is NULL)) as subq_2
  where (select student_id from students)
       =
-- 337453826
 cast(coalesce(case when cast(nullif((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE) <=
-- 1900553541
 case when ((select student_id from students)
                   =
-- 337453826
 (select student_id from students)
                  ) 
              or (subq_2.c1 is NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
             then (select student_id from students)
           else (select student_id from students)
           end
        ,
      CONCAT_WS
-- 1983228458
(
        cast(subq_2.c1 as TEXT),
        cast(cast(nullif((select student_id from students)
            ,
          case when cast(null as DOUBLE) <
-- 672655340
 (select student_id from students)
                 then (select student_id from students)
               else (select student_id from students)
               end
            ) as DOUBLE) as DOUBLE))) as DOUBLE)), 

jennifer_2 AS (select  
    subq_3.c1 as c0, 
    14 as c1
  from 
    (select  
          ref_6.student_id as c0, 
          ref_6.student_id2 as c1
        from 
          students as ref_3
                inner join students as ref_4
                on ((1=1))
              right join students as ref_5
              on ((select student_id from students)
                     <
-- 672655340
 ref_3.student_id)
            right join students as ref_6
            on (((ref_4.student_id >
-- 1780172261
 cast(null as DOUBLE)) 
                  or (ref_4.student_id >=
-- 1450956042
 ref_5.student_id)) 
                and (ref_4.student_id2 LIKE
-- 847228023
 ref_3.student_id))
        where EXISTS (
          select  
              ref_6.student_id as c0, 
              ref_4.student_id2 as c1
            from 
              students as ref_7
            where (1<>1))) as subq_3
  where subq_3.c1 is NULL)
select  
    RIGHT
-- 1470332231
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast(REGEXP_INSTR
-- 525829204
(
        cast(case when EXISTS (
            select  
                ref_9.c1 as c0, 
                subq_4.c1 as c1, 
                ref_9.c1 as c2, 
                subq_4.c2 as c3, 
                ref_9.c0 as c4, 
                subq_4.c1 as c5, 
                subq_4.c0 as c6, 
                ref_9.c1 as c7, 
                ref_9.c0 as c8
              from 
                jennifer_1 as ref_9
              where ref_9.c1 is not NULL) then (select student_id from students)
             else (select student_id from students)
             end
           as DOUBLE),
        cast(subq_4.c2 as TEXT)) as DOUBLE)) as c0, 
    subq_4.c2 as c1, 
    ExtractValue
-- 773319847
(
      cast(subq_4.c2 as TEXT),
      cast(subq_4.c2 as TEXT)) as c2
  from 
    (select  
          ref_8.c1 as c0, 
          ref_8.c1 as c1, 
          ref_8.c0 as c2
        from 
          jennifer_2 as ref_8
        where (cast(null as DOUBLE) ==
-- 1081174232
 cast(null as DOUBLE)) 
          and (((select student_id from students)
                 <=
-- 1900553541
 (select student_id from students)
                ) 
            and (((select student_id from students)
                   LIKE
-- 1941690360
 (select student_id from students)
                  ) 
              and (ref_8.c0 LIKE
-- 1516266761
 ref_8.c0)))) as subq_4
  where (select student_id from students)
       MOD
-- 1866000081
 cast(coalesce(case when subq_4.c1 is not NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
        ,
      LENGTH
-- 337745691
(
        cast(subq_4.c2 as TEXT))) as DOUBLE)
